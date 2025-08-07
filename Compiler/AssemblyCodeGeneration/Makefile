a.out: CodeGenerator.l CodeGenerator.y
	bison -d CodeGenerator.y
	flex CodeGenerator.l
	g++ -o $@ CodeGenerator.tab.c lex.yy.c -lfl
