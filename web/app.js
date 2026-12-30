/* CaracaSoft PokéDex — Client-side app powered by the original 2009 .tvs database */

(function () {
  "use strict";

  const EGG_GROUPS = [
    "—",
    "Monstro",
    "Água 1",
    "Inseto",
    "Voador",
    "Campo",
    "Fada",
    "Planta",
    "Humanoide",
    "Água 3",
    "Mineral",
    "Amorfo",
    "Água 2",
    "Ditto",
    "Dragão",
    "Desconhecido",
  ];

  function getPokemonOfTheDay(totalCount) {
    const now = new Date();
    const key = `${now.getFullYear()}-${now.getMonth() + 1}-${now.getDate()}`;
    let hash = 2166136261;
    for (let i = 0; i < key.length; i++) {
      hash ^= key.charCodeAt(i);
      hash = Math.imul(hash, 16777619);
    }
    // Pick from #1..#(totalCount-1), skipping #0 MISSINGNO
    const usable = Math.max(1, totalCount - 1);
    return (Math.abs(hash) % usable) + 1;
  }

  let db = null;
  let selectedPokeIdx = 1;
  let activeTab = "pokemon";
  let learnsetMode = "rs"; // 'rs' (Ruby/Saphire/Emerald) or 'frlg' (Fire Red/Leaf Green)
  let selectedMoveSlot = 0;
  let selectedGlobalMoveId = 0;
  let globalMoveFilter = "";

  // DOM helpers
  const $ = (id) => document.getElementById(id);

  function formatNivel(num) {
    if (num === 0) return "TM";
    if (num === 1) return "Breed";
    if (num === 2) return "Nivel:--";
    if (num === 101) return "Tutor F/L";
    if (num === 102) return "Tutor E";
    return `Nivel:${num}`;
  }

  function formatNumberBR(val) {
    if (val === 0) return "0";
    // Format like Delphi FloatToStr with Brazilian comma
    return String(Number(val.toFixed(2))).replace(".", ",");
  }

  function normalize(str) {
    return (str || "")
      .toLowerCase()
      .normalize("NFD")
      .replace(/[\u0300-\u036f]/g, "");
  }

  function getPokemonMoves(poke) {
    return learnsetMode === "rs" ? poke.golpesRS : poke.golpesFRLG;
  }

  function updateHash() {
    const hash = `#pokemon=${selectedPokeIdx}&tab=${activeTab}`;
    if (window.location.hash !== hash) {
      history.replaceState(null, "", hash);
    }
  }

  function readHash() {
    const h = window.location.hash.replace(/^#/, "");
    if (!h) return;
    const params = new URLSearchParams(h);
    const p = parseInt(params.get("pokemon"), 10);
    if (!Number.isNaN(p) && p >= 0 && p < db.pokemons.length) {
      selectedPokeIdx = p;
    }
    const t = params.get("tab");
    if (["pokemon", "status", "golpes", "habilidade", "criacao"].includes(t)) {
      activeTab = t;
    }
  }

  // Render the left Pokémon list once
  function renderPokeList() {
    const container = $("poke-list");
    const frag = document.createDocumentFragment();
    db.pokemons.forEach((p, idx) => {
      const div = document.createElement("div");
      div.className = "list-row";
      div.dataset.idx = String(idx);
      div.setAttribute("role", "option");
      div.textContent = `${p.id} - ${p.nome}`;
      div.addEventListener("click", () => selectPokemon(idx, false));
      frag.appendChild(div);
    });
    container.innerHTML = "";
    container.appendChild(frag);
  }

  function selectPokemon(idx, scrollIntoView = true) {
    if (!db || idx < 0 || idx >= db.pokemons.length) return;
    selectedPokeIdx = idx;
    selectedMoveSlot = 0;

    // Highlight in list
    const listEl = $("poke-list");
    const prev = listEl.querySelector(".list-row.selected");
    if (prev) {
      prev.classList.remove("selected");
      prev.setAttribute("aria-selected", "false");
    }
    const cur = listEl.children[idx];
    if (cur) {
      cur.classList.add("selected");
      cur.setAttribute("aria-selected", "true");
      if (scrollIntoView) {
        cur.scrollIntoView({ block: "nearest" });
      }
    }

    renderSelectedPokemon();
    updateHash();
  }

  function renderSelectedPokemon() {
    const p = db.pokemons[selectedPokeIdx];
    $("window-title").textContent = `PokeDéx: ${p.nome}`;
    document.title = `PokeDéx: ${p.nome} — CaracaSoft`;

    // Sprite (normal + shiny)
    const spriteImg = $("poke-sprite");
    if (p.sprite) {
      spriteImg.src = `assets/sprites/${p.sprite}`;
      spriteImg.alt = p.nome;
    } else {
      spriteImg.src = "assets/icons/interrogacao.png";
      spriteImg.alt = "Sem imagem";
    }

    document.querySelectorAll(".shiny-box img").forEach((img) => {
      if (p.shiny) {
        img.src = `assets/shiny/${p.shiny}`;
        img.alt = `${p.nome} (Shiny)`;
        img.parentElement.title = `${p.nome} (Shiny)`;
      } else {
        img.src = "assets/icons/interrogacao.png";
        img.alt = "Sem sprite Shiny";
        img.parentElement.title = "Sem sprite Shiny";
      }
    });

    // Versions
    $("poke-versions").textContent = p.versoes.join("\n");

    // Tab 1: Pokémon
    $("p1-num").textContent = String(p.id);
    $("p1-nome").textContent = p.nome;
    $("p1-especie").textContent = p.especie;
    $("p1-altura").textContent = formatNumberBR(p.altura);
    $("p1-peso").textContent = formatNumberBR(p.peso);
    $("p1-desc").textContent = p.desc;

    // Tab 2: Status + Evoluções
    $("st-hp").textContent = String(p.stats.hp);
    $("st-ataque").textContent = String(p.stats.ataque);
    $("st-defesa").textContent = String(p.stats.defesa);
    $("st-espataq").textContent = String(p.stats.espataq);
    $("st-espdef").textContent = String(p.stats.espdef);
    $("st-velocidade").textContent = String(p.stats.velocidade);

    const evolEl = $("st-evol");
    evolEl.innerHTML = "";
    const relatedEvols = db.evolucoes.filter(
      (e) => e.de === p.id || e.para === p.id
    );
    relatedEvols.forEach((e) => {
      const fromPoke = db.pokemons[e.de];
      const toPoke = db.pokemons[e.para];
      if (!fromPoke || !toPoke) return;
      const row = document.createElement("div");
      row.className = "evol-row";
      row.textContent = `${fromPoke.nome}>>${e.como}>>${toPoke.nome}`;
      const targetId = e.de === p.id ? e.para : e.de;
      row.title = `Clique duplo para ir para ${db.pokemons[targetId].nome}`;
      row.addEventListener("dblclick", () => selectPokemon(targetId, true));
      evolEl.appendChild(row);
    });

    // Tab 3: Golpes
    $("gp-nome").textContent = p.nome;
    const moves = getPokemonMoves(p);
    const moveListEl = $("gp-list");
    const frag = document.createDocumentFragment();
    moves.forEach(([golpeId, nivel], slotIdx) => {
      const g = db.golpes[golpeId];
      if (!g) return;
      const div = document.createElement("div");
      div.className = "list-row";
      div.dataset.slot = String(slotIdx);
      div.textContent = `${formatNivel(nivel)} - ${g.nome}`;
      div.title = "Clique duplo para ver todos os Pokémon que aprendem este golpe";
      div.addEventListener("click", () => selectPokemonMove(slotIdx));
      div.addEventListener("dblclick", () => {
        selectedGlobalMoveId = golpeId;
        globalMoveFilter = "";
        $("golpes-filter").value = "";
        openGolpesDialog();
      });
      frag.appendChild(div);
    });
    moveListEl.innerHTML = "";
    moveListEl.appendChild(frag);
    if (moves.length > 0) {
      selectPokemonMove(0);
    } else {
      $("gp-tipo").textContent = "";
      $("gp-pp").textContent = "";
      $("gp-forca").textContent = "";
      $("gp-acerto").textContent = "";
      $("gp-desc").textContent = "";
    }

    // Tab 4: Habilidade
    $("hb-nome").textContent = p.nome;
    $("hb-tipo1").textContent = db.tipos[p.tipo1] || "";
    $("hb-tipo2").textContent = db.tipos[p.tipo2] || "";
    $("hb-num-nat").textContent = String(p.id);
    $("hb-num-hoenn").textContent = String(p.num);

    const h1 = db.habilidades[p.habil1];
    const h2 = db.habilidades[p.habil2];
    $("hb-1-nome").textContent = h1 ? h1.nome : "";
    $("hb-1-desc").textContent = h1 ? h1.desc : "";
    $("hb-2-nome").textContent = h2 ? h2.nome : "";
    $("hb-2-desc").textContent = h2 ? h2.desc : "";

    // Tab 5: Criação
    if (p.id === 0) {
      $("cr-machos").textContent = "—";
      $("cr-femeas").textContent = "—";
    } else if (p.machos === null || p.machos === undefined) {
      $("cr-machos").textContent = "Sem gênero";
      $("cr-femeas").textContent = "Sem gênero";
    } else {
      $("cr-machos").textContent = `${formatNumberBR(p.machos)}%`;
      $("cr-femeas").textContent = `${formatNumberBR(100 - p.machos)}%`;
    }
    $("cr-grupo1").textContent = p.grupo1 ? EGG_GROUPS[p.grupo1] || "" : "";
    $("cr-grupo2").textContent = p.grupo2 ? EGG_GROUPS[p.grupo2] || "" : "";
    $("cr-passos").textContent = `${p.passos} passos para chocar um ovo`;
    $("cr-local").textContent = p.local || "";
  }

  function selectPokemonMove(slotIdx) {
    const p = db.pokemons[selectedPokeIdx];
    const moves = getPokemonMoves(p);
    if (slotIdx < 0 || slotIdx >= moves.length) return;
    selectedMoveSlot = slotIdx;

    const listEl = $("gp-list");
    const prev = listEl.querySelector(".list-row.selected");
    if (prev) prev.classList.remove("selected");
    const cur = listEl.children[slotIdx];
    if (cur) {
      cur.classList.add("selected");
      cur.scrollIntoView({ block: "nearest" });
    }

    const [golpeId] = moves[slotIdx];
    const g = db.golpes[golpeId];
    if (!g) return;
    $("gp-tipo").textContent = db.tipos[g.tipo] || "";
    $("gp-pp").textContent = String(g.pp);
    $("gp-forca").textContent = g.forca === 0 ? "" : String(g.forca);
    $("gp-acerto").textContent = g.acerto === 0 ? "" : String(g.acerto);
    $("gp-desc").textContent = g.desc;
  }

  function switchTab(tabName) {
    activeTab = tabName;
    document.querySelectorAll(".tab-btn").forEach((btn) => {
      const isMatch = btn.dataset.tab === tabName;
      btn.classList.toggle("active", isMatch);
      btn.setAttribute("aria-selected", String(isMatch));
    });
    document.querySelectorAll(".tab-panel").forEach((panel) => {
      panel.classList.toggle("active", panel.id === `panel-${tabName}`);
    });
    updateHash();
  }

  function setLearnsetMode(mode) {
    learnsetMode = mode;
    $("check-rs").textContent = mode === "rs" ? "✓" : "";
    $("check-frlg").textContent = mode === "frlg" ? "✓" : "";
    $("status-dataset").textContent =
      mode === "rs"
        ? "Versão Golpes: Ruby/Saphire/Emerald"
        : "Versão Golpes: Fire Red/Leaf Green";
    renderSelectedPokemon();
    if (!$("golpes-backdrop").classList.contains("hidden")) {
      selectGlobalMove(selectedGlobalMoveId, false);
    }
  }

  // ===== Tela de Golpes (UGolpe) =====
  function openGolpesDialog() {
    $("golpes-backdrop").classList.remove("hidden");
    renderGlobalMovesList();
    selectGlobalMove(selectedGlobalMoveId, true);
    if (!window.matchMedia || !window.matchMedia("(pointer: coarse)").matches) {
      $("golpes-filter").focus();
    }
  }

  function renderGlobalMovesList() {
    const listEl = $("all-golpes-list");
    const q = normalize(globalMoveFilter);
    const frag = document.createDocumentFragment();
    db.golpes.forEach((g) => {
      if (!g.nome || !g.nome.trim()) return;
      if (q && !normalize(g.nome).includes(q) && !String(g.id).includes(q)) {
        return;
      }
      const row = document.createElement("div");
      row.className = "list-row golpe-row-indexed";
      row.dataset.id = String(g.id);
      if (g.id === selectedGlobalMoveId) row.classList.add("selected");
      const idxSpan = document.createElement("span");
      idxSpan.className = "golpe-idx";
      idxSpan.textContent = String(g.id);
      const nameSpan = document.createElement("span");
      nameSpan.textContent = g.nome;
      row.appendChild(idxSpan);
      row.appendChild(nameSpan);
      row.addEventListener("click", () => selectGlobalMove(g.id, false));
      frag.appendChild(row);
    });
    listEl.innerHTML = "";
    listEl.appendChild(frag);
  }

  function selectGlobalMove(moveId, scrollIntoView = true) {
    const g = db.golpes[moveId];
    if (!g) return;
    selectedGlobalMoveId = moveId;

    const listEl = $("all-golpes-list");
    listEl.querySelectorAll(".list-row.selected").forEach((el) =>
      el.classList.remove("selected")
    );
    const cur = listEl.querySelector(`.list-row[data-id="${moveId}"]`);
    if (cur) {
      cur.classList.add("selected");
      if (scrollIntoView) cur.scrollIntoView({ block: "nearest" });
    }

    $("dlg-g-tipo").textContent = db.tipos[g.tipo] || "";
    $("dlg-g-forca").textContent = String(g.forca);
    $("dlg-g-acerto").textContent = String(g.acerto);
    $("dlg-g-pp").textContent = String(g.pp);
    $("dlg-g-desc").textContent = g.desc;

    // Find all Pokémon that learn this move
    const pokesEl = $("dlg-g-pokes");
    const frag = document.createDocumentFragment();
    db.pokemons.forEach((p) => {
      const moves = getPokemonMoves(p);
      moves.forEach(([gid, nivel]) => {
        if (gid === moveId) {
          const row = document.createElement("div");
          row.className = "list-row";
          row.textContent = `${formatNivel(nivel)} ${p.nome}`;
          row.title = `Clique duplo para abrir ${p.nome}`;
          row.addEventListener("dblclick", () => {
            closeModal("golpes-backdrop");
            selectPokemon(p.id, true);
          });
          frag.appendChild(row);
        }
      });
    });
    pokesEl.innerHTML = "";
    pokesEl.appendChild(frag);
  }

  // ===== Localizar Dialog =====
  function openFindDialog(mode = "nome") {
    $("find-mode").value = mode;
    $("find-backdrop").classList.remove("hidden");
    $("find-input").value = "";
    runFind();
    $("find-input").focus();
  }

  function runFind() {
    const mode = $("find-mode").value;
    const q = normalize($("find-input").value.trim());
    const resultsEl = $("find-results");
    const matches = [];

    db.pokemons.forEach((p) => {
      if (!q) {
        matches.push(p);
        return;
      }
      if (mode === "nome") {
        if (normalize(p.nome).includes(q) || String(p.id) === q) {
          matches.push(p);
        }
      } else if (mode === "tipo") {
        const t1 = normalize(db.tipos[p.tipo1]);
        const t2 = normalize(db.tipos[p.tipo2]);
        if (t1.includes(q) || t2.includes(q)) matches.push(p);
      } else if (mode === "habilidade") {
        const h1 = normalize(db.habilidades[p.habil1]?.nome);
        const h2 = normalize(db.habilidades[p.habil2]?.nome);
        if (h1.includes(q) || h2.includes(q)) matches.push(p);
      } else if (mode === "golpe") {
        const moves = getPokemonMoves(p);
        const hasMove = moves.some(([gid]) =>
          normalize(db.golpes[gid]?.nome).includes(q)
        );
        if (hasMove) matches.push(p);
      }
    });

    $("find-count").textContent = `${matches.length} Pokémon encontrado(s)`;
    const frag = document.createDocumentFragment();
    matches.forEach((p) => {
      const row = document.createElement("div");
      row.className = "list-row";
      row.textContent = `${p.id} - ${p.nome}`;
      row.addEventListener("click", () => {
        selectPokemon(p.id, true);
        closeModal("find-backdrop");
      });
      frag.appendChild(row);
    });
    resultsEl.innerHTML = "";
    resultsEl.appendChild(frag);
  }

  // ===== Modals & Menus =====
  function closeModal(id) {
    $(id).classList.add("hidden");
  }

  function closeAllMenus() {
    document.querySelectorAll(".menu-item.open").forEach((el) =>
      el.classList.remove("open")
    );
  }

  function handleAction(action) {
    closeAllMenus();
    switch (action) {
      case "open-golpes":
        openGolpesDialog();
        break;
      case "cache-offline":
        cacheAllSpritesOffline();
        break;
      case "open-about":
        $("about-backdrop").classList.remove("hidden");
        break;
      case "find-nome":
        openFindDialog("nome");
        break;
      case "find-tipo":
        openFindDialog("tipo");
        break;
      case "find-golpe":
        openFindDialog("golpe");
        break;
      case "find-habilidade":
        openFindDialog("habilidade");
        break;
      case "tab-pokemon":
        switchTab("pokemon");
        break;
      case "tab-status":
        switchTab("status");
        break;
      case "tab-golpes":
        switchTab("golpes");
        break;
      case "tab-habilidade":
        switchTab("habilidade");
        break;
      case "tab-criacao":
        switchTab("criacao");
        break;
      case "set-rs":
        setLearnsetMode("rs");
        switchTab("golpes");
        break;
      case "set-frlg":
        setLearnsetMode("frlg");
        switchTab("golpes");
        break;
    }
  }

  function bindEvents() {
    // Tabs
    document.querySelectorAll(".tab-btn").forEach((btn) => {
      btn.addEventListener("click", () => switchTab(btn.dataset.tab));
    });

    // Menu bar triggers (click to toggle, hover to switch when a menu is already open)
    document.querySelectorAll(".menu-trigger").forEach((trigger) => {
      trigger.addEventListener("click", (e) => {
        e.stopPropagation();
        const item = trigger.closest(".menu-item");
        const wasOpen = item.classList.contains("open");
        closeAllMenus();
        if (!wasOpen) item.classList.add("open");
      });
      trigger.addEventListener("mouseenter", () => {
        const anyOpen = document.querySelector(".menu-item.open");
        const item = trigger.closest(".menu-item");
        if (anyOpen && anyOpen !== item) {
          closeAllMenus();
          item.classList.add("open");
        }
      });
    });

    document.addEventListener("click", closeAllMenus);

    // Menu actions & quick buttons
    document.querySelectorAll("[data-action]").forEach((el) => {
      el.addEventListener("click", (e) => {
        e.stopPropagation();
        handleAction(el.dataset.action);
      });
    });

    // Window controls
    $("btn-max").addEventListener("click", () => {
      $("main-window").classList.toggle("expanded");
    });
    $("btn-close").addEventListener("click", () => {
      $("about-backdrop").classList.remove("hidden");
    });

    // Close modal buttons & backdrop click
    document.querySelectorAll("[data-close]").forEach((btn) => {
      btn.addEventListener("click", () => closeModal(btn.dataset.close));
    });
    document.querySelectorAll(".win-modal-backdrop").forEach((bd) => {
      bd.addEventListener("click", (e) => {
        if (e.target === bd) bd.classList.add("hidden");
      });
    });

    // Keyboard navigation in Pokémon list
    $("poke-list").addEventListener("keydown", (e) => {
      if (e.key === "ArrowDown") {
        e.preventDefault();
        selectPokemon(Math.min(db.pokemons.length - 1, selectedPokeIdx + 1));
      } else if (e.key === "ArrowUp") {
        e.preventDefault();
        selectPokemon(Math.max(0, selectedPokeIdx - 1));
      } else if (e.key === "Home") {
        e.preventDefault();
        selectPokemon(0);
      } else if (e.key === "End") {
        e.preventDefault();
        selectPokemon(db.pokemons.length - 1);
      } else if (e.key === "PageDown") {
        e.preventDefault();
        selectPokemon(Math.min(db.pokemons.length - 1, selectedPokeIdx + 15));
      } else if (e.key === "PageUp") {
        e.preventDefault();
        selectPokemon(Math.max(0, selectedPokeIdx - 15));
      }
    });

    // Keyboard navigation in Pokémon moves list
    $("gp-list").addEventListener("keydown", (e) => {
      const moves = getPokemonMoves(db.pokemons[selectedPokeIdx]);
      if (e.key === "ArrowDown") {
        e.preventDefault();
        selectPokemonMove(Math.min(moves.length - 1, selectedMoveSlot + 1));
      } else if (e.key === "ArrowUp") {
        e.preventDefault();
        selectPokemonMove(Math.max(0, selectedMoveSlot - 1));
      }
    });

    // Global shortcuts (F1 = Sobre, F3 = Localizar, Escape = close modals)
    document.addEventListener("keydown", (e) => {
      if (e.key === "F1") {
        e.preventDefault();
        handleAction("open-about");
      } else if (e.key === "F3") {
        e.preventDefault();
        handleAction("find-nome");
      } else if (e.key === "Escape") {
        closeAllMenus();
        document
          .querySelectorAll(".win-modal-backdrop")
          .forEach((bd) => bd.classList.add("hidden"));
      }
    });

    // Golpes dialog filter & keyboard navigation
    $("golpes-filter").addEventListener("input", (e) => {
      globalMoveFilter = e.target.value;
      renderGlobalMovesList();
    });
    $("golpes-find-btn").addEventListener("click", () => {
      $("golpes-filter").focus();
    });
    $("all-golpes-list").addEventListener("keydown", (e) => {
      const rows = Array.from($("all-golpes-list").querySelectorAll(".list-row"));
      if (!rows.length) return;
      const curIdx = rows.findIndex((r) => Number(r.dataset.id) === selectedGlobalMoveId);
      if (e.key === "ArrowDown") {
        e.preventDefault();
        const next = rows[Math.min(rows.length - 1, curIdx + 1)];
        if (next) selectGlobalMove(Number(next.dataset.id), true);
      } else if (e.key === "ArrowUp") {
        e.preventDefault();
        const prev = rows[Math.max(0, curIdx - 1)];
        if (prev) selectGlobalMove(Number(prev.dataset.id), true);
      }
    });

    // Clickable status bar learnset toggle (RS/E <-> FR/LG)
    const statusDatasetEl = $("status-dataset");
    statusDatasetEl.classList.add("clickable-status");
    statusDatasetEl.title = "Clique para alternar entre Ruby/Saphire/Emerald e Fire Red/Leaf Green";
    statusDatasetEl.addEventListener("click", () => {
      setLearnsetMode(learnsetMode === "rs" ? "frlg" : "rs");
    });

    // Find dialog events
    $("find-input").addEventListener("input", runFind);
    $("find-mode").addEventListener("change", runFind);
    $("find-input").addEventListener("keydown", (e) => {
      const rows = Array.from($("find-results").querySelectorAll(".list-row"));
      if (!rows.length) return;
      const curIdx = rows.findIndex((r) => r.classList.contains("selected"));
      if (e.key === "ArrowDown") {
        e.preventDefault();
        const nextIdx = Math.min(rows.length - 1, curIdx + 1);
        rows.forEach((r, i) => r.classList.toggle("selected", i === nextIdx));
        rows[nextIdx].scrollIntoView({ block: "nearest" });
      } else if (e.key === "ArrowUp") {
        e.preventDefault();
        const prevIdx = Math.max(0, curIdx <= 0 ? 0 : curIdx - 1);
        rows.forEach((r, i) => r.classList.toggle("selected", i === prevIdx));
        rows[prevIdx].scrollIntoView({ block: "nearest" });
      } else if (e.key === "Enter") {
        const target = rows[curIdx >= 0 ? curIdx : 0];
        if (target) target.click();
      }
    });
  }

  let isCachingOffline = false;

  async function cacheAllSpritesOffline() {
    if (isCachingOffline || !db) return;
    const statusEl = $("status-count");
    if (!("caches" in window)) {
      statusEl.textContent = "Cache offline indisponível neste navegador";
      return;
    }
    isCachingOffline = true;
    const urls = [];
    const seen = new Set();
    db.pokemons.forEach((p) => {
      if (p.sprite) {
        const u = `assets/sprites/${p.sprite}`;
        if (!seen.has(u)) {
          seen.add(u);
          urls.push(u);
        }
      }
      if (p.shiny) {
        const u = `assets/shiny/${p.shiny}`;
        if (!seen.has(u)) {
          seen.add(u);
          urls.push(u);
        }
      }
    });

    const total = urls.length;
    let done = 0;
    let failed = 0;
    statusEl.textContent = `Baixando sprites offline: 0/${total}...`;

    try {
      const cache = await caches.open("cs-pokedex-v2.5");
      const batchSize = 12;
      for (let i = 0; i < urls.length; i += batchSize) {
        const batch = urls.slice(i, i + batchSize);
        await Promise.all(
          batch.map(async (url) => {
            try {
              const existing = await cache.match(url);
              if (!existing) {
                const resp = await fetch(url);
                if (resp.ok) await cache.put(url, resp);
                else failed++;
              }
            } catch {
              failed++;
            } finally {
              done++;
            }
          })
        );
        statusEl.textContent = `Baixando sprites offline: ${done}/${total}...`;
      }
      if (failed === 0) {
        statusEl.textContent = `Offline pronto ✓ (${total} sprites em cache)`;
      } else {
        statusEl.textContent = `Offline parcial (${total - failed}/${total} sprites em cache)`;
      }
    } catch {
      statusEl.textContent = "Erro ao salvar sprites offline";
    } finally {
      isCachingOffline = false;
    }
  }

  function isStandaloneMode() {
    return (
      (window.matchMedia && window.matchMedia("(display-mode: standalone)").matches) ||
      window.navigator.standalone === true
    );
  }

  function syncStandaloneMode() {
    const standalone = isStandaloneMode();
    document.documentElement.classList.toggle("pwa-standalone", standalone);
    return standalone;
  }

  function sizeStandaloneDesktopWindow() {
    if (!isStandaloneMode()) return;
    const isCoarse = window.matchMedia && window.matchMedia("(pointer: coarse)").matches;
    if (isCoarse || window.screen.availWidth < 640) return;
    const chromeW = Math.max(0, window.outerWidth - window.innerWidth);
    const chromeH = Math.max(0, window.outerHeight - window.innerHeight);
    const targetW = Math.min(window.screen.availWidth, 650 + chromeW);
    const targetH = Math.min(window.screen.availHeight, 384 + chromeH);
    try {
      window.resizeTo(targetW, targetH);
    } catch {
      // Ignore if the browser blocks programmatic resizing
    }
  }

  async function init() {
    syncStandaloneMode();
    if (window.matchMedia) {
      const standaloneQuery = window.matchMedia("(display-mode: standalone)");
      if (standaloneQuery.addEventListener) {
        standaloneQuery.addEventListener("change", syncStandaloneMode);
      }
    }
    requestAnimationFrame(sizeStandaloneDesktopWindow);
    bindEvents();
    const resp = await fetch("data/pokedex.json");
    db = await resp.json();
    selectedPokeIdx = getPokemonOfTheDay(db.pokemons.length);
    readHash();
    renderPokeList();
    switchTab(activeTab);
    selectPokemon(selectedPokeIdx, true);
  }

  init().catch((err) => {
    console.error("Erro ao carregar PokéDex:", err);
    $("p1-desc").textContent = "Erro ao carregar base de dados da PokéDex.";
  });

  if ("serviceWorker" in navigator) {
    window.addEventListener("load", () => {
      navigator.serviceWorker.register("./sw.js").catch(() => {});
    });
  }
})();
