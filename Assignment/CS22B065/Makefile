a.out: a4.l a4.y
	bison -d a4.y
	flex a4.l
	g++ -o $@ a4.tab.c lex.yy.c -lfl
