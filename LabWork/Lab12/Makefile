a.out: l12.l l12.y
	bison -d l12.y
	flex l12.l
	g++ -o $@ l12.tab.c lex.yy.c -lfl
