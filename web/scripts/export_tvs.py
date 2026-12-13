import json
import os
import struct

REPO_ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
ARQUIVOS_DIR = os.path.join(REPO_ROOT, "branches", "2007-04-20", "Arquivos")
IMAGENS_DIR = os.path.join(REPO_ROOT, "docs", "Imagens")
OUT_JSON = os.path.join(REPO_ROOT, "web", "data", "pokedex.json")


def read_short_string(buf, offset, max_len):
    length = min(buf[offset], max_len)
    return buf[offset + 1 : offset + 1 + length].decode("cp1252", errors="replace")


def parse_tipos():
    data = open(os.path.join(ARQUIVOS_DIR, "Tipo.tvs"), "rb").read()
    # TTipo = record Tipo: string[10]; end; -> 11 bytes
    rec_size = 11
    count = len(data) // rec_size
    tipos = []
    for i in range(count):
        tipos.append(read_short_string(data, i * rec_size, 10))
    return tipos


def parse_habilidades():
    data = open(os.path.join(ARQUIVOS_DIR, "Abilidad2.tvs"), "rb").read()
    # THabilidade = record habil: string[15]; descabil: string[255]; end; -> 16 + 256 = 272 bytes
    rec_size = 272
    count = len(data) // rec_size
    habilidades = []
    for i in range(count):
        off = i * rec_size
        habilidades.append(
            {
                "id": i,
                "nome": read_short_string(data, off, 15),
                "desc": read_short_string(data, off + 16, 255),
            }
        )
    return habilidades


def parse_golpes():
    data = open(os.path.join(ARQUIVOS_DIR, "Golpe.tvs"), "rb").read()
    # TGolpe = record
    #   nome: string[20];        // 0..20 (21 bytes), pad 3 -> 24
    #   tipo, forca, acerto, pp: integer; // 24..39 (16 bytes)
    #   desc: string[100];       // 40..140 (101 bytes), pad 3 -> 144
    # end;
    rec_size = 144
    count = len(data) // rec_size
    golpes = []
    for i in range(count):
        off = i * rec_size
        nome = read_short_string(data, off, 20)
        tipo, forca, acerto, pp = struct.unpack_from("<iiii", data, off + 24)
        desc = read_short_string(data, off + 40, 100)
        golpes.append(
            {
                "id": i,
                "nome": nome,
                "tipo": tipo,
                "forca": forca,
                "acerto": acerto,
                "pp": pp,
                "desc": desc,
            }
        )
    return golpes


def parse_evolucoes():
    data = open(os.path.join(ARQUIVOS_DIR, "Evolucao.tvs"), "rb").read()
    # TEvolucao = record
    #   de, para: integer;       // 0..7 (8 bytes)
    #   como: string[20];        // 8..28 (21 bytes), pad 3 -> 32
    # end;
    rec_size = 32
    count = len(data) // rec_size
    evolucoes = []
    for i in range(count):
        off = i * rec_size
        de, para = struct.unpack_from("<ii", data, off)
        como = read_short_string(data, off + 8, 20)
        evolucoes.append({"de": de, "para": para, "como": como})
    return evolucoes


def parse_golpes_pokemon(filename, num_pokemon):
    data = open(os.path.join(ARQUIVOS_DIR, filename), "rb").read()
    # TGolpedoPokemon = record golpe: 0..400 (uint16); nivel: 0..102 (uint8); pad 1; end; -> 4 bytes
    rec_size = 4
    result = {}
    for p_idx in range(num_pokemon):
        moves = []
        for slot in range(100):
            rec_idx = p_idx * 100 + slot
            off = rec_idx * rec_size
            if off + rec_size > len(data):
                break
            golpe_id, nivel = struct.unpack_from("<HB", data, off)
            if golpe_id >= 400:
                break
            moves.append([golpe_id, nivel])
        result[p_idx] = moves
    return result


def build_sprite_lookup():
    # Map lowercase filename (without extension) -> exact png filename we'll generate
    lookup = {}
    for fn in sorted(os.listdir(IMAGENS_DIR)):
        if fn.lower().endswith(".bmp"):
            stem = os.path.splitext(fn)[0]
            lookup[fn.lower()] = stem.lower() + ".png"
            lookup[stem.lower()] = stem.lower() + ".png"
    return lookup


def parse_pokemons(sprite_lookup):
    data = open(os.path.join(ARQUIVOS_DIR, "Pokemons.tvs"), "rb").read()
    # TPokemon layout (Delphi 32-bit, default 8-byte alignment):
    # 0:    foto: string[255]        (256 bytes)
    # 256:  shiny: string[255]       (256 bytes)
    # 512:  num: integer             (4 bytes)
    # 516:  nome: string[10]         (11 bytes)
    # 527:  especie: string[20]      (21 bytes)
    # 548:  habil1, habil2: byte     (2 bytes)
    # 550..551: pad 2 (to 8-byte boundary 552)
    # 552:  altura: real (double)    (8 bytes)
    # 560:  peso: real (double)      (8 bytes)
    # 568:  tipo1, tipo2: byte       (2 bytes)
    # 570:  desc: string[255]        (256 bytes)
    # 826:  local: string[255]       (256 bytes)
    # 1082: hp, ataque, defesa, velocidade, espataq, espdef: byte (6 bytes)
    # 1088: grupo1, grupo2: byte     (2 bytes)
    # 1090..1095: pad 6 (to 8-byte boundary 1096)
    # 1096: machos: real (double)    (8 bytes)
    # 1104: effort: array[0..5] of byte (6 bytes)
    # 1110..1111: pad 2 (to 4-byte boundary 1112)
    # 1112: passos: integer          (4 bytes)
    # 1116: 14 booleans (green..diamond) (14 bytes -> 1130)
    # 1130..1135: pad 6 (to 8-byte struct size 1136)
    rec_size = 1136
    assert len(data) % rec_size == 0, f"Unexpected Pokemons.tvs size: {len(data)}"
    count = len(data) // rec_size
    version_names = [
        ("GREEN", 0),
        ("RED", 1),
        ("BLUE", 2),
        ("YELLOW", 3),
        ("GOLD", 4),
        ("SILVER", 5),
        ("CRISTAL", 6),
        ("RUBY", 7),
        ("SAPHIRE", 8),
        ("EMERALD", 9),
        ("FIRE RED", 10),
        ("LEAF GREEN", 11),
        ("PEARL", 12),
        ("DIAMOND", 13),
    ]
    pokemons = []
    for i in range(count):
        off = i * rec_size
        foto = read_short_string(data, off + 0, 255)
        shiny = read_short_string(data, off + 256, 255)
        (num,) = struct.unpack_from("<i", data, off + 512)
        nome = read_short_string(data, off + 516, 10)
        especie = read_short_string(data, off + 527, 20)
        habil1, habil2 = struct.unpack_from("<BB", data, off + 548)
        altura, peso = struct.unpack_from("<dd", data, off + 552)
        tipo1, tipo2 = struct.unpack_from("<BB", data, off + 568)
        desc = read_short_string(data, off + 570, 255)
        local = read_short_string(data, off + 826, 255)
        hp, ataque, defesa, velocidade, espataq, espdef = struct.unpack_from("<6B", data, off + 1082)
        grupo1, grupo2 = struct.unpack_from("<BB", data, off + 1088)
        (machos,) = struct.unpack_from("<d", data, off + 1096)
        effort = list(struct.unpack_from("<6B", data, off + 1104))
        (passos,) = struct.unpack_from("<i", data, off + 1112)
        flags = struct.unpack_from("<14B", data, off + 1116)
        versoes = [label for label, idx in version_names if flags[idx]]

        # Resolve sprite filename
        sprite = None
        if foto:
            base = os.path.basename(foto.replace("\\", "/")).lower()
            sprite = sprite_lookup.get(base)
        if not sprite and nome:
            sprite = sprite_lookup.get(nome.lower())

        pokemons.append(
            {
                "id": i,
                "num": num,
                "nome": nome,
                "especie": especie,
                "sprite": sprite,
                "habil1": habil1,
                "habil2": habil2,
                "altura": round(altura, 4),
                "peso": round(peso, 4),
                "tipo1": tipo1,
                "tipo2": tipo2,
                "desc": desc,
                "local": local,
                "stats": {
                    "hp": hp,
                    "ataque": ataque,
                    "defesa": defesa,
                    "espataq": espataq,
                    "espdef": espdef,
                    "velocidade": velocidade,
                },
                "grupo1": grupo1,
                "grupo2": grupo2,
                "machos": round(machos, 4),
                "effort": effort,
                "passos": passos,
                "versoes": versoes,
            }
        )
    return pokemons


def main():
    sprite_lookup = build_sprite_lookup()
    tipos = parse_tipos()
    habilidades = parse_habilidades()
    golpes = parse_golpes()
    evolucoes = parse_evolucoes()
    pokemons = parse_pokemons(sprite_lookup)
    golpes_rs = parse_golpes_pokemon("GolpePkm.tvs", len(pokemons))
    golpes_frlg = parse_golpes_pokemon("GolpesFrLg.tvs", len(pokemons))

    for p in pokemons:
        p["golpesRS"] = golpes_rs.get(p["id"], [])
        p["golpesFRLG"] = golpes_frlg.get(p["id"], [])

    os.makedirs(os.path.dirname(OUT_JSON), exist_ok=True)
    payload = {
        "tipos": tipos,
        "habilidades": habilidades,
        "golpes": golpes,
        "evolucoes": evolucoes,
        "pokemons": pokemons,
    }
    with open(OUT_JSON, "w", encoding="utf-8") as f:
        json.dump(payload, f, ensure_ascii=False, separators=(",", ":"))

    print(
        f"Exported {len(pokemons)} pokemon, {len(golpes)} moves, {len(habilidades)} abilities, {len(evolucoes)} evolutions, {len(tipos)} types."
    )
    missing_sprites = [p["nome"] for p in pokemons[1:] if not p["sprite"]]
    print(f"Missing sprites (excluding #0): {len(missing_sprites)} -> {missing_sprites[:10]}")
    # Spot-check against screenshots: #9 Blastoise, #133 Eevee, #150 Mewtwo, #274 Nuzleaf
    for idx in [0, 9, 133, 150, 274]:
        p = pokemons[idx]
        print(
            f"#{p['id']} {p['nome']} | num={p['num']} | esp={p['especie']} | h={p['altura']} w={p['peso']} | sprite={p['sprite']} | tipos={tipos[p['tipo1']]}/{tipos[p['tipo2']]} | stats={p['stats']} | versoes={p['versoes']} | rs_moves={len(p['golpesRS'])} frlg_moves={len(p['golpesFRLG'])}"
        )


if __name__ == "__main__":
    main()
