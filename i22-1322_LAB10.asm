INCLUDE Irvine32.inc
includelib Winmm.lib
include macros.inc

.data
musicpath db 'D:\HamzaSabir_22i-1322_C_A3\Irvine\Irvine\sounds\pacpac.wav',0
PlaySound PROTO,pszSound:PTR BYTE, hmod:DWORD,fdwSound:DWORD
title1 byte "			 _____        _____ __  __          _   _ ",0ah,0
title2 byte "			|  __ \ /\   / ____|  \/  |   /\   | \ | |",0ah,0
title3 byte "			| |__) /  \ | |    | \  / |  /  \  |  \| |",0ah,0
title4 byte "			|  ___/ /\ \| |    | |\/| | / /\ \ | . ` |",0ah,0
title5 byte "			| |  / ____ | |____| |  | |/ ____ \| |\  |",0ah,0
title6 byte "		        |_| /_/    \_\_____|_|  |_/_/    \_|_| \_|",0ah,0
menu1 byte "						 _ __ ___   ___ _ __  _   _ ",0ah,0
menu2 byte "						| '_ ` _ \ / _ | '_ \| | | |",0ah,0
menu3 byte "						| | | | | |  __| | | | |_| |",0ah,0
menu4 byte "						|_| |_| |_|\___|_| |_|\__,_|",0ah,0
menu5 byte "						1:START",0ah,0
menu6 byte "						2:INSTRUCTION",0ah,0
menu7 byte "						3:EXIT",0ah,0
instruction1 byte "				  _           _                   _   _             ",0ah,0
instruction2 byte "				 (_)         | |                 | | (_)            ",0ah,0
instruction3 byte "				  _ _ __  ___| |_ _ __ _   _  ___| |_ _  ___  _ __  ",0ah,0
instruction4 byte "				 | | '_ \/ __| __| '__| | | |/ __| __| |/ _ \| '_ \ ",0ah,0
instruction5 byte "				 | | | | \__ | |_| |  | |_| | (__| |_| | (_) | | | |",0ah,0
instruction6 byte "				 |_|_| |_|___/\__|_|   \__,_|\___|\__|_|\___/|_| |_|",0ah,0
instruction7 byte "USE W KEY TO MOVE UP",0ah,0
instruction8 byte "USE A KEY TO MOVE left",0ah,0
instruction9 byte "USE S KEY TO MOVE down",0ah,0
instruction10 byte "USE D KEY TO MOVE right",0ah,0
instruction11 byte "						  MOVEMENT:",0ah,0
instruction13 byte "						 GAME UNDERSTANDING:",0ah,0
instruction12 byte "IN THIS GAME YOU HAVE TO COLLECT ALL THE COINS INOREDER TO GET TO THE NEXT LEVEL",0ah,0
instruction14 byte "THE COINS ARE REPRESENTED IN GREEN COLOR.EACH COLLECTION OF COIN WILL INCREAMENT THE SCORE BY 1.",0ah,0
instruction15 byte "THE FRUIT ARE REPRESENTED IN MAGENTA COLOR.EACH COLLECTION OF FRUIT WILL INCREAMENT THE SCORE BY 5.",0ah,0
instruction16 byte "WATCH OUT! from the ghost who are represnted by RED,BROWN,GRAY they can kill you!",0ah,0
instruction17 byte "THE O SYMBOL REPRESENT PORTAL WHICH YOU CAN USE TO MOVE FROM ONE LOCATION TO ANOTHER",0ah,0
GAMEOVER1 byte "			   _____          __  __ ______ ______      ________ _____  ",0ah,0
GAMEOVER2 byte "			  / ____|   /\   |  \/  |  ____/ __ \ \    / |  ____|  __ \ ",0ah,0
GAMEOVER3 byte "			 | |  __   /  \  | \  / | |__ | |  | \ \  / /| |__  | |__) |",0ah,0
GAMEOVER4 byte "			 | | |_ | / /\ \ | |\/| |  __|| |  | |\ \/ / |  __| |  _  / ",0ah,0
GAMEOVER5 byte "			 | |__| |/ ____ \| |  | | |___| |__| | \  /  | |____| | \ \ ",0ah,0
GAMEOVER6 byte "			  \_____/_/    \_|_|  |_|______\____/   \/   |______|_|  \_\",0ah,0
message byte "OOPS!!!!!!!",0
message1 byte "YOU DIED! YOU WILL RESPAWN AFTER PRESSING OK",0
GIVENAME byte "PLEASE ENTER YOUR NAME:",0
NAME2 byte "NAME:",0
ENDL byte "                       ",0ah,0
LIVES byte "LIVES:",0
life byte 3
ground BYTE "--------------------------------------------------------------------------------",0
WALL BYTE "------------------------",0
floor byte "|",0
xwallpos byte 8 dup(?)
ywallpos byte 8 dup(?)
xfloorpos byte 25 dup(0)
yfloorpos byte 25 dup(0)
strScore BYTE "Your score is: ",0
score BYTE 0
xPos BYTE 70
yPos BYTE 28
XGPOS byte 70
yGPOS byte 21
XGPOS2 byte 30
yGPOS2 byte 5
XGPOS3 byte 50
yGPOS3 byte 28
GCOLL byte 0
GCOLL2 byte 0
GCOLL3 byte 0
move1 byte ?
xCoinPos BYTE 10 dup(?)
yCoinPos BYTE 10 dup(?)
coll byte 0
inputChar BYTE ?
xtele byte 6 dup(?)
ytele byte 6 dup(?)
tempx byte ?
tempy byte ?
level byte 1
totalscore byte 0
xFruit byte 4 dup(?)
yFruit byte 4 dup(?)
speed dw 0
speedcount dw 800
menuchar byte ?
NAME1 Byte ?

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;MAIN;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
.code
main PROC

INVOKE PLAYSOUND,offset musicpath,null,11h
mov eax,blue (black * 16)
	call SetTextColor
mov dl,0
mov dh,10
call gotoxy
mov edx,offset title1
call writestring
mov edx,offset title2
call writestring
mov edx,offset title3
call writestring
mov edx,offset title4
call writestring
mov edx,offset title5
call writestring
mov edx,offset title6
call writestring
mov dh,20
mov dl,0
call gotoxy
call waitmsg
call clrscr
MENU:
mov dl,0
mov dh,0
call gotoxy
mov edx,offset menu1
call writestring
mov edx,offset menu2
call writestring
mov edx,offset menu3
call writestring
mov edx,offset menu4
call writestring
mov dh,10
mov dl,0
call gotoxy
mov edx,offset menu5
call writestring
mov edx,offset menu6
call writestring
mov edx,offset menu7
call writestring
mov dh,20
mov dl,0
call gotoxy
option1:
call readchar
mov menuchar,al
cmp menuchar,49
jne instruct
call clrscr
mov edx,offset givename
call writestring
mov ecx,255
mov edx,offset NAME1
call readstring
call clrscr
jmp gamestart
instruct:
cmp menuchar,50
jne endgame
call instructor
jmp menu
endgame:
cmp menuchar,51
jne option1
jmp exitgame
call clrscr
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;MENU;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
GAMESTART:
mov eax,white (black * 16)
	call SetTextColor
call clrscr
mov eax,blue (blue * 16)
	call SetTextColor
	; draw ground at (20,29) and (20,4):
	mov dl,20
	mov dh,29
	call Gotoxy
	mov edx,OFFSET ground
	call WriteString
	mov dl,20
	mov dh,4
	call Gotoxy
	mov edx,OFFSET ground
	call WriteString
	call bounds
	call drawwalllvl1
	mov eax,white (black * 16)
	call SetTextColor
	call teleportation
	;;;;;;;;;;;;;;;;;GAME;;;;;;;;;;;
	call DrawPlayer
	call drawghost
	cmp level,2
	jne NOTMOREGHOST
	call drawghost2
	jmp NOTMOREGHOST
	cmp level,3
	jne NOTMOREGHOST
	call drawghost2
	call drawghost3
	NOTMOREGHOST:
	call CreateRandomCoin
	call DrawCoin
	call fruitposition
	call fruitdraw
	call Randomize

	gameLoop:
	cmp life,0
	jg notover
	call gameover
	jmp exitgame
	notover:
	inc speed
	mov coll,0
; Getting points:
call FRUITCOLLECTION
mov ecx, 10
L3:
    mov esi, offset xCoinPos
    mov edi, offset yCoinPos
    movzx ebx, byte ptr [esi + ecx - 1] ; Load xCoinPos[ecx-1] into ebx
    cmp bl, xPos
    jne NOT_COLLECTED

    movzx ebx, byte ptr [edi + ecx - 1] ; Load yCoinPos[ecx-1] into ebx
    cmp bl, yPos
    jne NOT_COLLECTED

    ; Player is intersecting with the coin
    inc score
	inc totalscore
	mov byte ptr[esi+ecx-1],-1
	mov byte ptr[edi+ecx-1],-1
    jmp NOT_COLLECTED

NOT_COLLECTED:
    loop L3
;;;;;;;;;;;;;;;;;;;;;;;;;;;;LEVEL INC:::::::::::::::::
cmp score, 10
jne notCollecting
inc level
STAGE2:
cmp level,2
jne stage3
call clrscr
mov eax,blue (blue * 16)
	call SetTextColor
call bounds
; draw ground at (20,29) and (20,4):
	mov dl,20
	mov dh,29
	call Gotoxy
	mov edx,OFFSET ground
	call WriteString
	mov dl,20
	mov dh,4
	call Gotoxy
	mov edx,OFFSET ground
	call WriteString
	mov eax,white (black * 16)
	call SetTextColor
	mov xpos,60
	mov ypos,28
	mov xgpos,65
	mov ygpos,17
	mov speedcount, 600
	mov eax,blue (blue * 16)
	call SetTextColor
call drawwalllvl2
mov eax,white (black * 16)
	call SetTextColor
call CreateRandomCoin
call DrawCoin
call FRUITPOSITION
call FRUITDRAW
mov score,0
jmp notcollecting
STAGE3:
cmp level,3
jne stage4
call clrscr
mov eax,blue (blue * 16)
	call SetTextColor
call bounds
; draw ground at (20,29) and (20,4):
	mov dl,20
	mov dh,29
	call Gotoxy
	mov edx,OFFSET ground
	call WriteString
	mov dl,20
	mov dh,4
	call Gotoxy
	mov edx,OFFSET ground
	call WriteString
	mov xpos,60
	mov ypos,28
	mov xgpos,30
	mov ygpos,6
	mov xgpos2,70
	mov ygpos2,6
	mov speedcount,500
call drawwalllvl3
mov eax,white (black * 16)
	call SetTextColor
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;LVL INC END:::::::::::::::::::::::::::::::::;;;;;;
call CreateRandomCoin
call DrawCoin
call FRUITPOSITION
call FRUITDRAW
mov score,0
notCollecting:
mov eax, white (black * 16)
call SetTextColor

		; draw score:
		mov dl,0
		mov dh,0
		call Gotoxy
		mov edx,OFFSET strScore
		call WriteString
		mov al,totalscore
		call WriteInt
		;draw lifes
		mov dl,90
		mov dh,0
		call Gotoxy
		mov edx,OFFSET lives
		call WriteString
		mov al,life
		call WriteInt
		; get user key input:
		call Readkey
		mov inputChar,al
		mov dx,speedcount
		cmp speed,dx
		jl singleghost
		mov speed,0
        call ghostmove
		cmp level,2
		jne GHOST3
		call ghostmove2
		jmp SINGLEGHOST
		GHOST3:
		cmp level,3
		jne SINGLEGHOST
		call ghostmove2
		call ghostmove3
		jmp SINGLEGHOST
		SINGLEGHOST:
		; exit game if user types 'x':
		cmp inputChar,"x"
		je exitGame
			cmp inputChar,"p"
		jne NOTPAUSE
		call PAUSE1
		NOTPAUSE:
		;;;temp xy;;;;;;;;;
		mov al,xpos
		mov bl,ypos
		mov tempx,al
		mov tempy,bl
		cmp inputChar,"w"
		jne S
		W:
		dec YPos
		call lifecheck
		call telleport
		call teleportation
		call BOUNDCOLL
		call LVL1COLL
		call lvl2coll
		cmp coll,1
		jne moveUp
		inc Ypos
		jmp gameloop
S:
		cmp inputChar,"s"
		jne A
	
		inc YPos
		call lifecheck
		call telleport
		call teleportation
		call BOUNDCOLL
		call LVL1COLL
		call lvl2coll
		cmp coll,1
		jne moveDown
		dec Ypos
		jmp gameloop
A:
		cmp inputChar,"a"
		jne D
		
		dec xPos
		call lifecheck
		call telleport
		call teleportation
		call BOUNDCOLL
		call LVL1COLL
		call lvl2coll
		cmp coll,1
		jne moveLeft
		inc xpos
		jmp gameloop
D:
		cmp inputChar,"d"
		jne gameloop
		
		inc xPos
		call lifecheck
		call telleport
		call teleportation
		call BOUNDCOLL
		call LVL1COLL
		call lvl2coll
		cmp coll,1
		jne moveRight
		dec xpos
		jmp gameloop

		moveUp:
		inc Ypos
		; allow player to jump:
		mov ecx,1
		jumpLoop:
			call UpdatePlayer
			dec yPos
			call DrawPlayer
			mov eax,70
			call Delay
		loop jumpLoop
		jmp gameLoop

		moveDown:
		dec Ypos
		call UpdatePlayer
		inc yPos
		call DrawPlayer
		jmp gameLoop

		moveLeft:
		inc xpos
		call UpdatePlayer
		dec xPos
		call DrawPlayer
		jmp gameLoop

		moveRight:
		dec xpos
		call UpdatePlayer
		inc xPos
		call DrawPlayer
		jmp gameLoop

	jmp gameLoop
	STAGE4:
	call gameover
	exitGame:
	exit
main ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;DRAW PLAYER;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
DrawPlayer PROC
mov eax,yellow (black * 16)
	call SetTextColor
	; draw player at (xPos,yPos):
	mov dl,xPos
	mov dh,yPos
	call Gotoxy
	mov al,"X"
	call WriteChar
	mov eax,white (black * 16)
	call SetTextColor
	ret
DrawPlayer ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;UPDATE PLAYER;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
UpdatePlayer PROC
	mov dl,xPos
	mov dh,yPos
	call Gotoxy
	mov al," "
	call WriteChar
	ret
UpdatePlayer ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;DRAW COIN;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
DrawCoin PROC
mov eax,green (black * 16)
	call SetTextColor
	mov esi,offset xCoinPos
    mov edi,offset yCoinPos
	mov ecx,10
	L2:
	mov dl,[esi]
	mov dh,[edi]
	call Gotoxy
	mov al,"$"
	call WriteChar
	inc esi
	inc edi
	Loop L2
	mov eax, white (black * 16)
call SetTextColor
	ret
DrawCoin ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;CREATE RANDOM COIN;;;;;;;;;;;;;;;;;;;;;;;;;;
CreateRandomCoin PROC
	mov esi,offset xCoinPos
mov edi,offset yCoinPos
	COIN1:
	mov al,24
	mov bl,5
	mov byte ptr[esi],al
	mov byte ptr[edi],bl
	inc esi
	inc edi
	COIN2:
	mov al,34
	mov bl,5
	mov byte ptr[esi],al
	mov byte ptr[edi],bl
	inc esi
	inc edi
	COIN3:
	mov al,78
	mov bl,5
	mov byte ptr[esi],al
	mov byte ptr[edi],bl
	inc esi
	inc edi
	COIN4:
	mov al,88
	mov bl,5
	mov byte ptr[esi],al
	mov byte ptr[edi],bl
	inc esi
	inc edi
	COIN5:
	mov al,24
	mov bl,28
	mov byte ptr[esi],al
	mov byte ptr[edi],bl
	inc esi
	inc edi
	COIN6:
	mov al,34
	mov bl,28
	mov byte ptr[esi],al
	mov byte ptr[edi],bl
	inc esi
	inc edi
	COIN7:
	mov al,78
	mov bl,28
	mov byte ptr[esi],al
	mov byte ptr[edi],bl
	inc esi
	inc edi
	COIN8:
	mov al,88
	mov bl,28
	mov byte ptr[esi],al
	mov byte ptr[edi],bl
	inc esi
	inc edi
	COIN9:
	mov al,34
	mov bl,17
	mov byte ptr[esi],al
	mov byte ptr[edi],bl
	inc esi
	inc edi
	COIN10:
	mov al,78
	mov bl,17
	mov byte ptr[esi],al
	mov byte ptr[edi],bl
	inc esi
	inc edi
	ret
CreateRandomCoin ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;BOUNDS;;;;;;;;;;;;;;;;;;;;;;
BOUNDS PROC
mov ecx,24
mov al,28
dewaar1:
mov dh,al
mov dl,20
call gotoxy
dec al
mov edx,offset floor
call writestring
Loop dewaar1
mov ecx,24
mov al,28
dewaar2:
mov dh,al
mov dl,99
call gotoxy
dec al
mov edx,offset floor
call writestring
Loop dewaar2
ret
BOUNDS ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;BOUNDRY COLL;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
BOUNDCOLL PROC
mov ecx,24
mov al,28
cmp xPos,20
jne condition2
COND1:
cmp al,yPos
je accident
dec al
Loop COND1
condition2:
mov ecx,24
mov al,28
cmp xPos,99
jne condition3
COND2:
cmp al,yPos
je accident
dec al
Loop COND2
condition3:
mov ecx,80
mov al,99
cmp ypos,4
jne condition4
COND3:
cmp al,xpos
je accident
dec al
Loop COND3
condition4:
mov ecx,80
mov al,99
cmp ypos,29
jne return
COND4:
cmp al,xpos
je accident
dec al
Loop COND4
accident:
mov coll,1
return:
ret
BOUNDCOLL ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;DRAW GHOST;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
DRAWGHOST PROC
mov eax,red (red * 16)
	call SetTextColor
mov dl,xGPos
	mov dh,yGPos
	call Gotoxy
	mov al,"G"
	call WriteChar
	mov eax,white (black * 16)
	call SetTextColor
	ret
DRAWGHOST ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;update ghost;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
updateghost PROC
    mov dl,xGPos
	mov dh,yGPos
	call Gotoxy
	mov al," "
	call WriteChar
	
	ret
updateghost ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;DRAW WALL;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
DRAWWALLLVL1 PROC
mov edx,offset wall
mov esi,offset xwallpos
mov edi,offset ywallpos
mov byte ptr[esi],30
mov byte ptr[edi],12
inc esi
inc edi
mov byte ptr[esi],60
mov byte ptr[edi],12
inc esi
inc edi
mov byte ptr[esi],30
mov byte ptr[edi],14
inc esi
inc edi
mov byte ptr[esi],60
mov byte ptr[edi],14
inc esi
inc edi
mov byte ptr[esi],30
mov byte ptr[edi],20
inc esi
inc edi
mov byte ptr[esi],60
mov byte ptr[edi],20
inc esi
inc edi
mov byte ptr[esi],30
mov byte ptr[edi],18
inc esi
inc edi
mov byte ptr[esi],60
mov byte ptr[edi],18
inc esi
inc edi
mov edx,offset wall
mov esi,offset xwallpos
mov edi,offset ywallpos
mov ecx,8
L1:
mov dh,[edi]
mov dl,[esi]
call gotoxy
mov edx,offset wall
call writestring
inc esi
inc edi
Loop L1
ret
DRAWWALLLVL1 ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;LVL1 wall coll;;;;;;;;;;;;;;;;;;;;;

LVL1COLL PROC
mov esi,offset xwallpos
mov edi,offset ywallpos
mov ecx,8
mov ebx,24
L1:
mov al,[esi]
mov edx,ecx
mov ecx,ebx
L2:
cmp al,xpos
je CND2
inc al
Loop L2
mov ecx,edx
inc esi 
inc edi
Loop L1
jmp return
CND2:
mov ecx,8
mov ebx,24
L3:
mov al,[edi]
cmp al,ypos
je CNDTRUE
inc esi 
inc edi
Loop L3
jmp return
CNDTRUE:
mov coll,1
return:
ret
LVL1COLL ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;DRAW Wall lvl 2;;;;;;;;;;;;;;;;;;;
DRAWWALLLVL2 PROC
mov edx,offset wall
mov esi,offset xwallpos
mov edi,offset ywallpos
mov byte ptr[esi],21
mov byte ptr[edi],10
inc esi
inc edi
mov byte ptr[esi],75
mov byte ptr[edi],10
inc esi
inc edi
mov byte ptr[esi],21
mov byte ptr[edi],15
inc esi
inc edi
mov byte ptr[esi],75
mov byte ptr[edi],15
inc esi
inc edi
mov byte ptr[esi],21
mov byte ptr[edi],20
inc esi
inc edi
mov byte ptr[esi],75
mov byte ptr[edi],20
inc esi
inc edi
mov byte ptr[esi],21
mov byte ptr[edi],25
inc esi
inc edi
mov byte ptr[esi],75
mov byte ptr[edi],25
inc esi
inc edi
mov edx,offset wall
mov esi,offset xwallpos
mov edi,offset ywallpos
mov ecx,8
L1:
mov dh,[edi]
mov dl,[esi]
call gotoxy
mov edx,offset wall
call writestring
inc esi
inc edi
Loop L1
mov esi,offset xfloorpos
mov edi,offset yfloorpos
mov ecx,21
mov bl,60
mov dl,25
L2:
mov [esi],bl
mov [edi],dl
dec dl
inc esi
inc edi
Loop L2
mov esi,offset xfloorpos
mov edi,offset yfloorpos
mov ecx,21
L3:
mov dh,[edi]
mov dl,[esi]
call gotoxy
mov edx,offset floor
call writestring
inc esi
inc edi
Loop L3
ret
DRAWWALLLVL2 ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;lvl 2 wall col;;;;;;;;;;;;;
lvl2coll PROC
mov edi,offset xfloorpos
mov esi,offset yfloorpos

mov bl,ypos
mov ecx,21
L1:
cmp [esi],bl
je CND2TRUE
inc esi
Loop L1
jmp return
CND2TRUE:
mov al,xpos
cmp al,60
jne return
mov coll,1
return:
ret
lvl2coll ENDP
;;;;;;;;;;;;;;;;;;;;;;DRAW LVl 3;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
DRAWWALLLVL3 PROC
mov edx,offset wall
mov esi,offset xwallpos
mov edi,offset ywallpos
mov byte ptr[esi],75
mov byte ptr[edi],8
inc esi
inc edi
mov byte ptr[esi],69
mov byte ptr[edi],8
inc esi
inc edi
mov byte ptr[esi],45
mov byte ptr[edi],8
inc esi
inc edi
mov byte ptr[esi],21
mov byte ptr[edi],8
inc esi
inc edi
mov byte ptr[esi],75
mov byte ptr[edi],26
inc esi
inc edi
mov byte ptr[esi],69
mov byte ptr[edi],26
inc esi
inc edi
mov byte ptr[esi],45
mov byte ptr[edi],26
inc esi
inc edi
mov byte ptr[esi],21
mov byte ptr[edi],26
inc esi
inc edi
mov edx,offset wall
mov esi,offset xwallpos
mov edi,offset ywallpos
mov ecx,8
L1:
mov dh,[edi]
mov dl,[esi]
call gotoxy
mov edx,offset wall
call writestring
inc esi
inc edi
Loop L1
mov esi,offset xfloorpos
mov edi,offset yfloorpos
mov ecx,21
mov bl,60
mov dl,25
L2:
mov [esi],bl
mov [edi],dl
dec dl
inc esi
inc edi
Loop L2
mov esi,offset xfloorpos
mov edi,offset yfloorpos
mov ecx,21
L3:
mov dh,[edi]
mov dl,[esi]
call gotoxy
mov edx,offset floor
call writestring
inc esi
inc edi
Loop L3
ret
DRAWWALLLVL3 ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;GHOST MOVEMENT;;;;;;;;;;;;;;;;;;;;;;;;;;;
GHOSTMOVE PROC
mov eax,4
call randomrange
mov move1,al
cmp move1,0
je up
cmp move1,1
je down
cmp move1,2
je left
cmp move1,3
je right
up:
call updateghost
dec ygpos
call Glvl2coll
call Glvl1coll
call GBOUNDCOLL
call lifecheck
cmp gcoll,1
jne nocoll1
inc ygpos
nocoll1:
call drawghost
jmp return
down:
call updateghost
inc ygpos
call Glvl2coll
call Glvl1coll
call GBOUNDCOLL
call lifecheck
cmp gcoll,1
jne nocoll2
dec ygpos
nocoll2:
call drawghost
jmp return
left:
call updateghost
dec xgpos
call Glvl2coll
call Glvl1coll
call GBOUNDCOLL
call lifecheck
cmp gcoll,1
jne nocoll3
inc xgpos
nocoll3:
call drawghost
jmp return
right:
call updateghost
inc xgpos
call Glvl2coll
call Glvl1coll
call GBOUNDCOLL
call lifecheck
cmp gcoll,1
jne nocoll4
dec xgpos
nocoll4:
call drawghost
jmp return
return:
mov gcoll,0
ret
GHOSTMOVE ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;GHOST COLL;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
GLVL1COLL PROC
mov esi,offset xwallpos
mov edi,offset ywallpos
mov ecx,8
mov ebx,24
L1:
mov al,[esi]
mov edx,ecx
mov ecx,ebx
L2:
cmp al,xgpos
je CND2
inc al
Loop L2
mov ecx,edx
inc esi 
inc edi
Loop L1
jmp return
CND2:
mov ecx,8
mov ebx,24
L3:
mov al,[edi]
cmp al,ygpos
je CNDTRUE
inc esi 
inc edi
Loop L3
jmp return
CNDTRUE:
mov Gcoll,1
return:
ret
GLVL1COLL ENDP
Glvl2coll PROC
mov edi,offset xfloorpos
mov esi,offset yfloorpos

mov bl,yGpos
mov ecx,21
L1:
cmp [esi],bl
je CND2TRUE
inc esi
Loop L1
jmp return
CND2TRUE:
mov al,xGpos
cmp al,60
jne return
mov Gcoll,1
return:
ret
Glvl2coll ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;GHOST boun coll;;;;;;;;;;;;;;;;;;;;
GBOUNDCOLL PROC
mov ecx,24
mov al,28
cmp xgPos,20
jne condition2
COND1:
cmp al,ygPos
je accident
dec al
Loop COND1
condition2:
mov ecx,24
mov al,28
cmp xgPos,99
jne condition3
COND2:
cmp al,ygPos
je accident
dec al
Loop COND2
condition3:
mov ecx,80
mov al,99
cmp ygpos,4
jne condition4
COND3:
cmp al,xgpos
je accident
dec al
Loop COND3
condition4:
mov ecx,80
mov al,99
cmp ygpos,29
jne return
COND4:
cmp al,xgpos
je accident
dec al
Loop COND4
accident:
mov gcoll,1
return:
ret
GBOUNDCOLL ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;Teleportation;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
Teleportation PROC
mov esi,offset xtele
mov edi,offset ytele
PORTAL1:
mov al,21
mov bl,5
mov byte ptr[esi],al
mov byte ptr[edi],bl
mov dh,[edi]
mov dl,[esi]
call gotoxy
mov al,"O"
call writechar
inc esi
inc edi
PORTAL2:
mov al,98
mov bl,5
mov byte ptr[esi],al
mov byte ptr[edi],bl
mov dh,[edi]
mov dl,[esi]
call gotoxy
mov al,"O"
call writechar
inc esi
inc edi
PORTAL3:
mov al,98
mov bl,28
mov byte ptr[esi],al
mov byte ptr[edi],bl
mov dh,[edi]
mov dl,[esi]
call gotoxy
mov al,"O"
call writechar
inc esi
inc edi
PORTAL4:
mov al,21
mov bl,28
mov byte ptr[esi],al
mov byte ptr[edi],bl
mov dh,[edi]
mov dl,[esi]
call gotoxy
mov al,"O"
call writechar
inc esi
inc edi
PORTAL5:
mov al,21
mov bl,17
mov byte ptr[esi],al
mov byte ptr[edi],bl
mov dh,[edi]
mov dl,[esi]
call gotoxy
mov al,"O"
call writechar
inc esi
inc edi
PORTAL6:
mov al,98
mov bl,17
mov byte ptr[esi],al
mov byte ptr[edi],bl
mov dh,[edi]
mov dl,[esi]
call gotoxy
mov al,"O"
call writechar
inc esi
inc edi
return:
ret
teleportation ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;tele coll;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
TELLEPORT PROC
mov esi,offset xtele
mov edi,offset ytele
mov ecx,6
mov al,xpos
mov bl,ypos
L1:
cmp al,[esi]
je L2
inc esi
Loop L1
jmp return
mov ecx,6
L2:
cmp bl,[edi]
je CONDTRUE
inc edi
Loop L2
jmp return
CONDTRUE:
cmp ecx,6
je CND1
cmp ecx,5
je CND2
cmp ecx,4
je CND3
cmp ecx,3
je CND4
cmp ecx,2
je CND5
cmp ecx,1
je CND6
CND1:
mov xpos,22
mov ypos,28
mov dh,tempy
mov dl,tempx
call gotoxy
mov al," "
call writechar
jmp return
CND2:
mov xpos,98
mov ypos,28
mov dh,tempy
mov dl,tempx
call gotoxy
mov al," "
call writechar
jmp return
CND3:
mov xpos,97
mov ypos,17
mov dh,tempy
mov dl,tempx
call gotoxy
mov al," "
call writechar
jmp return
CND4:
mov xpos,22
mov ypos,17
mov dh,tempy
mov dl,tempx
call gotoxy
mov al," "
call writechar
jmp return
CND5:
mov xpos,22
mov ypos,5
mov dh,tempy
mov dl,tempx
call gotoxy
mov al," "
call writechar
jmp return
CND6:
mov xpos,97
mov ypos,5
mov dh,tempy
mov dl,tempx
call gotoxy
mov al," "
call writechar
jmp return
return:
ret
TELLEPORT ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;GHOST2;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
DRAWGHOST2 PROC
mov eax,brown (brown * 16)
	call SetTextColor
mov dl,xGPos2
	mov dh,yGPos2
	call Gotoxy
	mov al,"G"
	call WriteChar
	mov eax,white (black * 16)
	call SetTextColor
	ret
DRAWGHOST2 ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;update ghost2;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
updateghost2 PROC
    mov dl,xGPos2
	mov dh,yGPos2
	call Gotoxy
	mov al," "
	call WriteChar
	ret
updateghost2 ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;GHOST2 MOVEMENT;;;;;;;;;;;;;;;;;;;;;;;;;;;
GHOSTMOVE2 PROC
mov eax,4
call randomrange
mov move1,al
cmp move1,0
je up
cmp move1,1
je down
cmp move1,2
je left
cmp move1,3
je right
up:
call updateghost2
dec ygpos2
call Glvl2coll2
call Glvl1coll2
call GBOUNDCOLL2
call lifecheck
cmp gcoll2,1
jne nocoll1
inc ygpos2
nocoll1:
call drawghost2
jmp return
down:
call updateghost2
inc ygpos2
call Glvl2coll2
call Glvl1coll2
call GBOUNDCOLL2
call lifecheck
cmp gcoll2,1
jne nocoll2
dec ygpos2
nocoll2:
call drawghost2
jmp return
left:
call updateghost2
dec xgpos2
call Glvl2coll2
call Glvl1coll2
call GBOUNDCOLL2
call lifecheck
cmp gcoll2,1
jne nocoll3
inc xgpos2
nocoll3:
call drawghost2
jmp return
right:
call updateghost2
inc xgpos2
call Glvl2coll2
call Glvl1coll2
call GBOUNDCOLL2
call lifecheck
cmp gcoll2,1
jne nocoll4
dec xgpos2
nocoll4:
call drawghost2
jmp return
return:
mov gcoll2,0
ret
GHOSTMOVE2 ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;GHOST 2 coll
GLVL1COLL2 PROC
mov esi,offset xwallpos
mov edi,offset ywallpos
mov ecx,8
mov ebx,24
L1:
mov al,[esi]
mov edx,ecx
mov ecx,ebx
L2:
cmp al,xgpos2
je CND2
inc al
Loop L2
mov ecx,edx
inc esi 
inc edi
Loop L1
jmp return
CND2:
mov ecx,8
mov ebx,24
L3:
mov al,[edi]
cmp al,ygpos2
je CNDTRUE
inc esi 
inc edi
Loop L3
jmp return
CNDTRUE:
mov Gcoll2,1
return:
ret
GLVL1COLL2 ENDP
Glvl2coll2 PROC
mov edi,offset xfloorpos
mov esi,offset yfloorpos

mov bl,yGpos2
mov ecx,21
L1:
cmp [esi],bl
je CND2TRUE
inc esi
Loop L1
jmp return
CND2TRUE:
mov al,xGpos2
cmp al,60
jne return
mov Gcoll2,1
return:
ret
Glvl2coll2 ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;GHOST2 boun coll;;;;;;;;;;;;;;;;;;;;
GBOUNDCOLL2 PROC
mov ecx,24
mov al,28
cmp xgPos2,20
jne condition2
COND1:
cmp al,ygPos2
je accident
dec al
Loop COND1
condition2:
mov ecx,24
mov al,28
cmp xgPos2,99
jne condition3
COND2:
cmp al,ygPos2
je accident
dec al
Loop COND2
condition3:
mov ecx,80
mov al,99
cmp ygpos2,4
jne condition4
COND3:
cmp al,xgpos2
je accident
dec al
Loop COND3
condition4:
mov ecx,80
mov al,99
cmp ygpos2,29
jne return
COND4:
cmp al,xgpos2
je accident
dec al
Loop COND4
accident:
mov gcoll2,1
return:
ret
GBOUNDCOLL2 ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;GHOST 3 DRAW;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
DRAWGHOST3 PROC
mov eax,gray (gray * 16)
	call SetTextColor
mov dl,xGPos3
	mov dh,yGPos3
	call Gotoxy
	mov al,"G"
	call WriteChar
	mov eax,white (black * 16)
	call SetTextColor
	ret
DRAWGHOST3 ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;update ghost2;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
updateghost3 PROC
    mov dl,xGPos3
	mov dh,yGPos3
	call Gotoxy
	mov al," "
	call WriteChar
	ret
updateghost3 ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;GHOST3 MOVEMENT;;;;;;;;;;;;;;;;;;;;;;;;;;;
GHOSTMOVE3 PROC
mov eax,4
call randomrange
mov move1,al
cmp move1,0
je up
cmp move1,1
je down
cmp move1,2
je left
cmp move1,3
je right
up:
call updateghost3
dec ygpos3
call Glvl2coll3
call Glvl1coll3
call GBOUNDCOLL3
call lifecheck
cmp gcoll3,1
jne nocoll1
inc ygpos3
nocoll1:
call drawghost3
jmp return
down:
call updateghost3
inc ygpos3
call Glvl2coll3
call Glvl1coll3
call GBOUNDCOLL3
call lifecheck
cmp gcoll3,1
jne nocoll2
dec ygpos3
nocoll2:
call drawghost3
jmp return
left:
call updateghost3
dec xgpos3
call Glvl2coll3
call Glvl1coll3
call GBOUNDCOLL3
call lifecheck
cmp gcoll3,1
jne nocoll3
inc xgpos3
nocoll3:
call drawghost3
jmp return
right:
call updateghost3
inc xgpos3
call Glvl2coll3
call Glvl1coll3
call GBOUNDCOLL3
call lifecheck
cmp gcoll3,1
jne nocoll4
dec xgpos3
nocoll4:
call drawghost3
jmp return
return:
mov gcoll3,0
ret
GHOSTMOVE3 ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;GHOST 3 coll
GLVL1COLL3 PROC
mov esi,offset xwallpos
mov edi,offset ywallpos
mov ecx,8
mov ebx,24
L1:
mov al,[esi]
mov edx,ecx
mov ecx,ebx
L2:
cmp al,xgpos3
je CND2
inc al
Loop L2
mov ecx,edx
inc esi 
inc edi
Loop L1
jmp return
CND2:
mov ecx,8
mov ebx,24
L3:
mov al,[edi]
cmp al,ygpos3
je CNDTRUE
inc esi 
inc edi
Loop L3
jmp return
CNDTRUE:
mov Gcoll3,1
return:
ret
GLVL1COLL3 ENDP
Glvl2coll3 PROC
mov edi,offset xfloorpos
mov esi,offset yfloorpos

mov bl,yGpos3
mov ecx,21
L1:
cmp [esi],bl
je CND2TRUE
inc esi
Loop L1
jmp return
CND2TRUE:
mov al,xGpos3
cmp al,60
jne return
mov Gcoll3,1
return:
ret
Glvl2coll3 ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;GHOST3 boun coll;;;;;;;;;;;;;;;;;;;;
GBOUNDCOLL3 PROC
mov ecx,24
mov al,28
cmp xgPos3,20
jne condition2
COND1:
cmp al,ygPos3
je accident
dec al
Loop COND1
condition2:
mov ecx,24
mov al,28
cmp xgPos3,99
jne condition3
COND2:
cmp al,ygPos3
je accident
dec al
Loop COND2
condition3:
mov ecx,80
mov al,99
cmp ygpos3,4
jne condition4
COND3:
cmp al,xgpos3
je accident
dec al
Loop COND3
condition4:
mov ecx,80
mov al,99
cmp ygpos3,29
jne return
COND4:
cmp al,xgpos3
je accident
dec al
Loop COND4
accident:
mov gcoll3,1
return:
ret
GBOUNDCOLL3 ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;GHOST PLAYER COLL;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
LIFECHECK PROC
mov al,xpos
mov bl,ypos
LVL3:
cmp level,3
jl LVL2
cmp al,xgpos3
jne LVL2
cmp bl,ygpos3
jne LVL2
dec life
call MESSAGEDISPLAY
mov xpos,60
mov ypos,27
mov dh,tempy
mov dl,tempx
mov al," "
call gotoxy
call writechar
jmp return
LVL2:
cmp level,2
jl LVL1
cmp al,xgpos2
jne LVL1
cmp bl,ygpos2
jne LVL1
dec life
call MESSAGEDISPLAY
mov xpos,60
mov ypos,27
mov al," "
mov dh,tempy
mov dl,tempx
call gotoxy
call writechar
jmp return
LVL1:
cmp level,1
jl return
cmp al,xgpos
jne return
cmp bl,ygpos
jne return
dec life
call MESSAGEDISPLAY
mov xpos,60
mov ypos,27
mov dh,tempy
mov dl,tempx
call gotoxy
mov al," "
call writechar
jmp return
return:
ret
LIFECHECK ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;FRUIT DRAW;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
FRUITDRAW PROC
mov eax,lightmagenta (black * 16)
	call SetTextColor
	mov esi,offset xFruit
    mov edi,offset yFruit
	mov ecx,4
	L2:
	mov dl,[esi]
	mov dh,[edi]
	call Gotoxy
	mov al,"F"
	call WriteChar
	inc esi
	inc edi
	Loop L2
mov eax, white (black * 16)
call SetTextColor
	ret
FRUITDRAW ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;FRUiT POSITION;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
FRUITPOSITION PROC
mov esi,offset xFruit
mov edi,offset yFruit
mov al,50
mov bl,13
mov byte ptr[esi],al
mov byte ptr[edi],bl
inc esi 
inc edi
mov al,65
mov bl,13
mov byte ptr[esi],al
mov byte ptr[edi],bl
inc esi 
inc edi
mov al,50
mov bl,19
mov byte ptr[esi],al
mov byte ptr[edi],bl
inc esi 
inc edi
mov al,65
mov bl,19
mov byte ptr[esi],al
mov byte ptr[edi],bl

return:
ret
FRUITPOSITION ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;FRUIT COLLOSION;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
FRUITCOLLECTION PROC
mov esi,offset xFruit
mov edi,offset yFruit
mov al,xpos
mov bl,ypos
mov ecx,4
L1:
cmp byte ptr[esi],al
jne nocollect
cmp byte ptr[edi],bl
jne nocollect
jmp collecting
NOCOLLECT:
inc esi
inc edi
Loop L1
jmp return
collecting:
mov al,totalscore
add al,5
mov totalscore,al
mov byte ptr[esi],-1
mov byte ptr[edi],-1
return:
ret
FRUITCOLLECTION ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;instruction;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
instructor PROC
call clrscr
mov dh,0
mov dl,0
call gotoxy
mov edx,offset instruction1
call writestring
mov edx,offset instruction2
call writestring
mov edx,offset instruction3
call writestring
mov edx,offset instruction4
call writestring
mov edx,offset instruction5
call writestring
mov edx,offset instruction6
call writestring
mov edx,offset instruction11
call writestring
mov edx,offset instruction7
call writestring
mov edx,offset instruction8
call writestring
mov edx,offset instruction9
call writestring
mov edx,offset instruction10
call writestring
mov edx,offset instruction13
call writestring
mov edx,offset instruction12
call writestring
mov edx,offset instruction14
call writestring
mov edx,offset instruction15
call writestring
mov edx,offset instruction16
call writestring
mov edx,offset instruction17
call writestring
call waitmsg
return:
call clrscr
ret
instructor ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;GAMEOVER;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
GAMEOVER PROC
call clrscr
mov eax,red (black * 16)
	call SetTextColor
mov edx,offset gameover1
call writestring
mov edx,offset gameover2
call writestring
mov edx,offset gameover3
call writestring
mov edx,offset gameover4
call writestring
mov edx,offset gameover5
call writestring
mov edx,offset gameover6
call writestring
mov edx,offset name2
call writestring
mov edx,offset name1
call writestring
mov edx,offset endl
call writestring
mov edx,offset strscore
call writestring
mov eax,0
mov al,totalscore
call writeint
mov edx,offset endl
call writestring
call waitmsg
return:
ret
GAMEOVER ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;PAUSE;;;;;;;;;;;;;;;;;;;;;;;;;;;
PAUSE1 PROC
mov dh,250
mov dl,200
call gotoxy
call readchar
return:
ret
PAUSE1 ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;MSG BOX;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
MESSAGEDISPLAY PROC
mov edx,offset message1
mov ebx,offset message
call msgbox
return:
ret
MESSAGEDISPLAY ENDP
END main
check This code