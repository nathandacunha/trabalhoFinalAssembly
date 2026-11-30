	const 0
	xto R0        ; a = 0
	xto M         ; M = 0 (endereco)
	store 15      ; RAM[0] = 0
	const 1
	xto R1        ; b = 1
	xto M         ; M = 1
	store 15      ; RAM[1] = 1
	const 2
	xto R3        ; proxima posicao = 2

loop:
	tox R0
	xto Y         ; Y = a
	tox R1        ; X = b
	add           ; X = a + b
	xto R2        ; c = a + b
	tox R1
	xto Y         ; Y = b
	tox R2        ; X = c
	lt            ; X = 1 se c < b (estourou 15)
	if            ; se estourou, pula a proxima linha
	goto continua ; nao estourou: continua a vida
	goto fim      ; estourou: termina por aqui

continua:
	tox R3
	xto M         ; M = posicao
	tox R2        ; X = c
	store 15      ; RAM[posicao] = c
	tox R1
	xto R0        ; a = b
	tox R2
	xto R1        ; b = c
	const 1
	xto Y
	tox R3
	add           ; posicao + 1
	xto R3
	goto loop

fim:
	goto fim      ; fica preso aqui (hora da verdade se deu verto)
