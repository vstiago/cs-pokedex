typedef struct versao{
	char nome[20];
	char name[20];
	char geracao;
} Versao;

typedef struct tipo{
	char nome[12];
	char name[12];
} Tipo;

Tipo tipos[] = {{"",""},
				  {"Normal","Normal"},
				  {"Fogo","Fire"},
				  {"Água","Water"},
				  {"Elétrico","Electric"},
				  {"Grama","Grass"},
				  {"Gelo","Ice"},
				  {"Lutador","Fighting"},
				  {"Venenoso","Poison"},
				  {"Terra","Ground"},
				  {"Voador","Flying"},
				  {"Psíquico","Psychic"},
				  {"Inseto","Bug"},
				  {"Pedra","Rock"},
				  {"Fantasma","Ghost"},
				  {"Dragão","Dragon"},
				  {"Noturno","Dark"},
				  {"Metálico","Steel"},
				  {"???","???"},
				  {"Sombra","Shadow"}};

char eficacia[20][20] = {
//     N F W E G I F P G F P B R G D D S ? S
//     o i a l r c i o r l s u o h r a t ? h
//     r r t e a e g i o y y g c o a r e ? a
//     m e e t s . h s u i c . k s g k e . d
//     a . r r s . t o n n h . . t o . l . o
//     l . . i . . i n d g i . . . n . . . w
//     . . . c . . n . . . c . . . . . . . .
//     . . . . . . g . . . . . . . . . . . .
	{2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2},	
	{2,2,2,2,2,2,2,2,2,2,2,2,2,1,0,2,2,1,2,2}, //normal
	{2,2,1,1,2,4,4,2,2,2,2,2,4,1,2,1,2,4,2,2}, //fire
	{2,2,4,1,2,1,2,2,2,4,2,2,2,4,2,1,2,2,2,2}, //water
	{2,2,2,4,1,1,2,2,2,0,4,2,2,2,2,1,2,2,2,2}, //electric
	{2,2,1,4,2,1,2,2,1,4,1,2,1,4,2,1,2,1,2,2}, //grass
	{2,2,1,1,2,4,1,2,2,4,4,2,2,2,2,4,2,1,2,2}, //ice
	{2,4,2,2,2,2,4,2,1,2,1,1,1,4,0,2,4,4,2,2}, //fighting
	{2,2,2,2,2,4,2,2,1,1,2,2,2,1,1,2,2,0,2,2}, //poison	
	{2,2,4,2,4,1,2,2,4,2,0,2,1,4,2,2,2,2,2,2}, //ground
	{2,2,2,2,1,4,2,4,2,2,2,2,4,1,2,2,2,1,2,2}, //flying
	{2,2,2,2,2,2,2,4,4,2,2,1,2,2,2,2,0,1,2,2}, //psychic
	{2,2,1,2,2,4,2,1,1,2,1,4,2,2,1,2,4,1,2,2}, //bug
	{2,2,4,2,2,2,4,1,2,1,4,2,4,2,2,2,2,1,2,2}, //rock
	{2,0,2,2,2,2,2,2,2,2,2,4,2,2,4,2,1,1,2,2}, //ghost
	{2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,4,2,1,2,2}, //dragon
	{2,2,2,2,2,2,2,1,2,2,2,4,2,2,4,2,1,1,2,2}, //dark
	{2,1,1,1,1,2,4,2,2,2,2,2,2,4,2,2,2,1,2,2}, //steel
	{2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2}, //???
	{2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2}}; //shadow

char categorias[3][10] = {"Físico","Especial","Suporte"};
char contests[5][10] = {"Cool","Beauty","Cute","Smart","Tough"};

typedef struct golpe{
	char name[12];
	char tipo;
	char categoria;
	char contest;
	char pp;
	unsigned char poder;
	char precisao;
	char desc[200];
} Golpe;

typedef struct egggroup{
	char nome[14];
	char name[14];	
} EggGroup;

EggGroup eggs[16]{
	{"",""},
	{"Monstro","Monster"},
	{"Água 1", "Water 1"},
	{"Inseto", "Bug"},
	{"Voador", "Flying"},
	{"Terrestre","Ground"},
	{"Fada","Fairy"},
	{"Planta","Plant"},
	{"Humano","Humanshape"},
	{"Água 3","Water 3"},
	{"Mineral","Mineral"},
	{"Indeterminado","Indeterminate"},
	{"Água 2","Water 2"},
	{"Ditto", "Ditto"},
	{"Dragão", "Dragon"},
	{"Não procria", "No eggs"},
}

typedef struct pokemon{
	short kanto, johto, hoen, sinnoh;
	char name[11];
	char img[20];
	unsigned char hp,ataque,defesa,
		espAtaque,espDefesa,velocidade,especial;
	char desc[1000];
} Pokemon;

#define PkmnRB 0x80
#define PkmnYe 0x40
#define PkmnGS 0x20
#define PkmnRS 0x10
#define PkmnFL 0x08
#define PkmnDP 0x04
#define PkmnPt 0x02
#define PkmnHS 0x01

typedef struct golpePkmn{
	short pkmn;
	short golpe;
	char mode;
	char version;
} GolpePkmn;

typedef struct Habilidade{
	char name[20];
	char desc[120];
} Habilidade;

typedef struct habilPoke{
	short habil;
	short poke;
} HabilPoke;
