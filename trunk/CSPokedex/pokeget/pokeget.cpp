// pokeget.cpp : Defines the entry point for the console application.
//

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "stdafx.h"
#include "pokemon.h"

#define QUEBRAS 5
#define CAMPOS 2

#define automato(str,pos,c) {if(c == str[pos]) pos++;\
							else if (c == str[0]) pos = 1;\
							else pos = 0;}


int readUntil(FILE *f,const char *str){
	int len = strlen(str);
	int leitor = 0;
	char c;
	
	while(leitor < len){
		if((c = fgetc(f))==EOF) return EOF;
		if(c == str[leitor]) leitor++;
		else if (c == str[0]) leitor = 1;
		else leitor = 0;
	}

	return !EOF;
}

int nextUrl(char *str,const char *ref,int MAX, FILE *f){
	int leitor = 0;

	readUntil(f, ref);

	char c = fgetc(f);
	while(c != '\"'){
		str[leitor++] = c;
		if((c = fgetc(f))==EOF) return EOF;
	}
	str[leitor] = '\0';

	return !EOF;
}

int getFiles(const char *linksFile, const char *nameFile){
	FILE *fp = fopen(nameFile,"rt");
	FILE *f  = fopen(linksFile,"rt");
	char poke[22], ant[22], url[100], cmd[200];
	int i = 0;
	fscanf(fp,"%[^\n]\n",ant);
	while(fscanf(fp,"%[^\n]\n",poke)!=EOF){
		i++;
		
		nextUrl(url,"href=\"",100,f);
		sprintf(cmd,"wget %s -O html\\%s.htm",url,poke);
		system(cmd);
	}
	fclose(fp);
	fclose(f);
	return i;
}

int downloadPNG(FILE *fin,const char *site, const char *poke){
	//url = site +file
	char file[100],url[100],cmd[200];
	nextUrl(file,"src=\"",100,fin);
	strncpy(url,site,100);
	strncat(url,file,100);
	//printf("%s\n",url);

	sprintf(cmd,"wget %s -O png\\%s.png",url,poke);
	system(cmd);
	//printf(" %s -> %s\n%s\n",poke,url,cmd);
	return 1;
}
int table2csv(FILE *fin,const char *poke,const char *ini,const  char *fim){
	char filename[30];
	sprintf(filename,"csv\\%s.csv",poke);
	FILE *fout = fopen(filename,"wt");
	printf("generating %s... ",filename);

	char quebra[QUEBRAS][10] = {"</tr>","</table>","<dt>","<table","<dd>"};
	int lenQuebra[QUEBRAS] = {5,8,4,6,4};
	int leQuebra[QUEBRAS] = {0,0,0,0,0};

	char campos[CAMPOS][10] = {"</td>","</th>"};
	int lenCampos[CAMPOS] = {strlen(campos[0]),strlen(campos[1])};
	int leCampos[CAMPOS] = {0,0};

	char separator[4] = "<br";
	int lenSep = strlen(separator);
	int leSep = 0;

	char cols[15] = "colspan=\"2\">";
	char colsbuffer[80];
	int lenCols = strlen(cols);
	int leCols = 0;
	bool colspan = false;
	int colsIndex = 0;

	char rows[15] = "rowspan=\"2\">";
	char rowsbuffer[80];
	int lenRows = strlen(rows);
	int leRows = 0;
	bool rowspan = false;

	readUntil(fin,ini);

	int len = strlen(fim);
	int leFim = 0;
	char c;
	bool output = true;
	
	while(((c = fgetc(fin))!=EOF)&&(leFim < len)){
		if (c=='<')output = false;
		if (output) {
			if(c!='\n') {
				fputc(c,fout);
				if(colspan)colsbuffer[colsIndex++] = c;
			}
		}
		if (c=='>')output = true;

		automato(fim,leFim,c);

		for(int i = 0; i < QUEBRAS; i++){
			automato(quebra[i],leQuebra[i],c);
			if(leQuebra[i]==lenQuebra[i])fputc('\n',fout);
		}

		for(int i = 0; i < CAMPOS; i++){
			automato(campos[i],leCampos[i],c);
			if(leCampos[i]==lenCampos[i]){
				fputc(';',fout);
				if (colspan) {
					colsbuffer[colsIndex] = '\0';
					fprintf(fout,"%s;",colsbuffer);
					strcpy(colsbuffer,"");
					colspan = false;
					colsIndex = 0;
				}
			}
		}

		automato(separator,leSep,c);
		if(leSep==lenSep)fputc('*',fout);

		automato(cols,leCols,c);
		if(leCols == lenCols){
			colspan = true;
			colsIndex = 0;
		}

	}
	fclose(fout);
	return 1;
}

int readHtml(const char *file, const char *iniPNG, const char *iniTable, const char *fim){
	char filename[30];
	sprintf(filename,"html\\%s.htm",file);
	FILE *fin = fopen(filename,"rt");

	if(strlen(iniPNG)){
		readUntil(fin,iniPNG);
		downloadPNG(fin,"http://wiki.pokeland.net",file);
	}

	table2csv(fin,file,iniTable,fim);

	fclose(fin);
	return !EOF;
}

int readHtmls(const char *nameFile, const char *iniPNG, const char *iniTable, const char *fim){
	FILE *fp = fopen(nameFile,"rt");

	char poke[20];

	while(fscanf(fp,"%[^\n]\n",poke)!=EOF){
		readHtml(poke,iniPNG,iniTable,fim);
	}
	fclose(fp);
	return !EOF;

}

int _tmain(int argc, _TCHAR* argv[])
{
	//	sprintf(cmd,"wget http://www.greenchu.de/sugimori/%03d.jpg -O jpg\\%03d.jpg",i,i);
	//getFiles("linkspokes.htm","pokes.txt");
	
	//system("wget http://wiki.pokeland.net/wiki/Lista_de_golpes -O golpes.htm");
	//system("wget http://wiki.pokeland.net/wiki/Habilidade_especial -O html\\habilidades.htm");
	
	//readHtml("golpes","","Gera.C3.A7.C3.A3o_RBY","printfooter");
	readHtml("habilidades","","Lista_de_habilidades","printfooter");

	//readHtml("pokes2.txt","generalbox","<a name=\"Golpes_que_aprende\">","\"Onde_encontrar\">");

//	writeBinHabil("csv\\habilidades.csv","bin\\habilidades.tvs");

	getchar();
	return 0;
}

