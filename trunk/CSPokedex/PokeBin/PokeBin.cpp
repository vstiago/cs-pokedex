// PokeBin.cpp : Defines the entry point for the console application.
//
#include "stdafx.h"
#include "pokemon.h"

Habilidade h[150];
Golpe g[470];

int writeBinHabil(const char *csv,const char *tvs){
	char linha[150];
	FILE *fin = fopen(csv,"rt");
	FILE *fout = fopen(tvs,"wb");

	int i = 0, c;
	while(fscanf(fin,"%[^\n]\n",linha)!=EOF){
		printf("linha: %s\n",linha);
		if(sscanf(linha,"%d ; %[^;] ; %[^;];\n",&c, h[i].name, h[i].desc)==3){
			printf("#%d \t %s \t %s\n",i,h[i].name,h[i].desc);
			i++;
		}
	}
	fwrite(h, sizeof(Habilidade), i, fout);
	
	fclose(fin);
	fclose(fout);
	return !EOF;
}


int compareTipo (const void * a, const void * b){
	return strcmp(((Tipo*)a)->name, ((Tipo*)b)->name);
}

int mysearch( const void * key, const void * base, size_t num, size_t size, int ( * comparator ) ( const void *, const void * ) ){
	int i;
	char *base0 = (char*)base;
	void *item;
	for (i = 0; i < num; i++){
		item = base0;
		if(comparator(item,key)==0)return i;

		base0 = base0+size;
	}
	return -1;
}

int writeBinGolpe(const char *csv,const char *tvs){
	char linha[150];
	FILE *fin = fopen(csv,"rt");
	FILE *fout = fopen(tvs,"wb");

	char name[20];
	char tipo[12];
	char categoria[20];
	char contest[20];
	int pp;
	char poder[20];
	char precisao[20];


	int i = 0, c;
	Tipo t;
	while(fscanf(fin,"%[^\n]\n",linha)!=EOF){
		//printf("linha: %s\n",linha);
		// 447 ; Grass Knot ; Grass ; Especial ; Smart ; 20 ; Var. ; 100%;
		if(sscanf(linha,"%d ; %[^;]  ; %s  ; %s  ; %s  ; %d ; %s  ; %[^;];\n",&c, g[i].name,t.name,categoria,contest,&pp, poder, precisao)==8){
			c = strlen(g[i].name);
			g[i].name[c-1] = '\0';
			printf("lidos:%d:%s:%s:%s:%s:%d:%s:%s:\n",i,g[i].name,t.name,categoria,contest,pp, poder, precisao);
			
			g[i].tipo = mysearch(&t,tipos,20,sizeof(Tipo),compareTipo);
			printf("%d %s\n",g[i].tipo, t.name);
			g[i].categoria = mysearch(categoria,categorias,3,10,(int(*)(const void*,const void*))strcmp);
			printf("%d %s\n",g[i].categoria, categoria);
			g[i].contest = mysearch(contest,contests,5,10,(int(*)(const void*,const void*))strcmp);
			printf("%d %s\n",g[i].contest , contest);
			
			g[i].poder = 0;
			if(strcmp(poder,"---")){
				if(!strcmp(poder,"Var.")){
					g[i].poder = -1; 
				}else{
					g[i].poder = atoi(poder);
				}
			}
			printf("%d %s\n",g[i].poder, poder);

			g[i].precisao = 0;
			if(strcmp(precisao,"---")){
				g[i].precisao = atoi(precisao);
			}
			printf("%d %s\n",g[i].precisao, precisao);
			i++;
			
		}

	}

	fwrite(g, sizeof(Golpe), i, fout);
	
	fclose(fin);
	fclose(fout);
	return !EOF;
}


int _tmain(int argc, _TCHAR* argv[])
{
//	writeBinHabil("..\\pokeget\\csv\\habilidades.csv","..\\pokeget\\bin\\habilidades.tvs");
	writeBinGolpe("..\\pokeget\\csv\\golpes2.csv","..\\pokeget\\bin\\golpes.tvs");
	getchar();
	return 0;
}

