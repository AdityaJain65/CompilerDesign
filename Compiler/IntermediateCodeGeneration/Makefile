a.out: IR_Generator.l IR_Generator.y
	bison -d IR_Generator.y
	flex IR_Generator.l
	g++ -o $@ IR_Generator.tab.c lex.yy.c -lfl
