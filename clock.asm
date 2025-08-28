;*****************************************************************************
;*  CLOCK.ASM - Piirtaa ruudulle kellon, josta on ilmeisesti patteri loppu!  *
;*  Author: Kimmo Fonsell                                                    *
;*  Target compiler: TASM version 5 running in MS-DOS mode                   *
;*****************************************************************************

;****************************
;*                          *
;*  ruudun tyhjennys makro  *
;*                          *
;****************************

tyhjennaruutu MACRO
	mov ah,2			;aseta kursoripaikka
	mov bh,0            ;nayton sivunro
	mov dh,0            ;rivi
	mov dl,0            ;sarake
	int 10h
	mov ah,9            ;kirjoita merkki
	mov bl,00000111b    ;merkin atribuutti
	mov al, ' '         ;kirjoita tyhjaa
	mov cx,2000         ;kirjoitetaan koko naytto
	int 10h
ENDM

;*************************
;*                       *
;*  kellon kehys makrot  *
;*                       *
;*************************

vaakaviiva MACRO
	mov ah,2            ;aseta kursoripaikka
	mov bh,0            ;nayton sivunro
	mov dl,0            ;sarake
	int 10h
	mov ah,9            ;kirjoita merkki
	mov bl,00000111b    ;merkin atribuutti
	mov al,205          ;kirjoitettavan merkin koodi
	mov cx,80           ;kirjoitettavien merkkien maara
	int 10h
ENDM

;*************************
;*                       *
;*  luetaan system time  *
;*                       *
;*************************

lueaika MACRO

	mov ah,2Ch
	int 21h
	mov al,0
	mov al,ch 	;tunnit al:��n
ENDM

pystyviiva MACRO
	local alku
	mov cx,25           ;kirjoitettavien merkkien maara
	mov dh,0            ;rivi
alku:
	push cx             ;pinoon
	mov ah,2            ;aseta kursoripaikka
	mov bh,0            ;nayton sivunro
	int 10h
	inc dh              ;rivi +1
	mov ah,10           ;kirjoita merkki kursoripaikkaan
	mov al,186          ;kirjoitettavan merkin koodi
	mov cx,1            ;kirjoita 1 merkki
	int 10h
	pop cx              ;lue pinosta
loop alku               ;toistetaan kunnes 25 merkkia kirjoitettu
ENDM

;********************
;*                  *
;*  kello 3 makrot  *
;*                  *
;********************

kello3_keski MACRO
	mov ah,2            ;aseta kursoripaikka
	mov dl,70           ;sarake
	int 10h
	mov ah,10           ;kirjoita merkki kursoripaikkaan
	mov bh,0            ;nayta sivu
	mov al,196          ;kirjoitettavan merkin koodi
	mov cx,7            ;kirjoitettavien merkkien maara
	int 10h
ENDM

kello3_reuna MACRO
	mov ah,2            ;aseta kursoripaikka
	mov dl,70           ;sarake
	int 10h
	mov ah,10           ;kirjoita merkki kursoripaikkaan
	mov bh,0            ;nayta sivu
	mov al,205          ;kirjoitettavan merkin koodi
	mov cx,7            ;kirjoitettavien merkkien maara
	int 10h
ENDM

;********************
;*                  *
;*  kello 9 makrot  *
;*                  *
;********************

kello9_keski MACRO
	mov ah,2            ;aseta kursoripaikka
	mov dl,3            ;sarake
	int 10h
	mov ah,10           ;kirjoita merkki kursoripaikkaan
	mov bh,0            ;nayta sivu
	mov al,196          ;merkin koodi
	mov cx,7            ;merkkien maara
	int 10h
ENDM

kello9_reuna MACRO
	mov ah,2            ;aseta kursori
	mov dl,3            ;sarake
	int 10h
	mov ah,10           ;kirjoita merkki kursoripaikkaan
	mov bh,0            ;nayta sivu
	mov al,205          ;merkin koodi
	mov cx,7            ;merkkien maara
	int 10h
ENDM

;********************
;*                  *
;*  kello 6 makrot  *
;*                  *
;********************

kello6_keski MACRO
		local alku
		mov cx,2    ;merkkien maara
		mov dh,22   ;rivi 22
alku:
		push cx     ;pinoon
		mov ah,2    ;aseta kursori
		mov bh,0    ;nayta sivunro
		int 10h
		inc dh      ;rivi +1
		mov ah,10   ;kirjoita merkki
		mov al,179  ;merkin koodi
		mov cx,1    ;kirjoita 1 merkki
		int 10h
		pop cx      ;lue pinosta
loop alku           ;tehdaan kunnes 2 merkkia kirjoitettu
ENDM

kello6_reuna MACRO
		local alku
		mov cx,2    ;merkkien maara
		mov dh,22   ;rivi 22
alku:
		push cx     ;pinoon
		mov ah,2    ;aseta kursori
		mov bh,0    ;nayta sivunro
		int 10h
		inc dh      ;rivi +1
		mov ah,10   ;kirjoita merkki
		mov al,186  ;merkin koodi
		mov cx,1    ;kirjoita 1 merkki
		int 10h
		pop cx      ;lue pinosta
loop alku           ;tehdaan kunnes 2 merkkia kirjoitettu
ENDM

;*********************
;*                   *
;*  kello 12 makrot  *
;*                   *
;*********************

kello12_keski MACRO
		local alku
		mov cx,2    ;kirjoitettavien merkkien maara
		mov dh,2    ;rivi 2
alku:
		push cx     ;pinoon
		mov ah,2    ;aseta kursoripaikka
		mov bh,0    ;nayton sivunro
		int 10h
		inc dh      ;rivi +1
		mov ah,10   ;merkin kirjoitus
		mov al,179  ;merkin ASCII koodi
		mov cx,1    ;kirjoita yksi
		int 10h
		pop cx      ;lue pinosta
loop alku           ;tehdaan kunnes 2 merkkia kirjoitettu
ENDM

kello12_reuna MACRO
		local alku
		mov cx,2    ;kirjoitettavien merkkien maara
		mov dh,2    ;rivi 2
alku:
		push cx     ;pinoon
		mov ah,2    ;aseta kursoripaikka
		mov bh,0    ;nayton sivunro
		int 10h
		inc dh      ;rivi +1
		mov ah,10   ;merkin kirjoitus
		mov al,186  ;merkin ASCII koodi
		mov cx,1    ;kirjoita yksi
		int 10h
		pop cx      ;lue pinosta
loop alku           ;tehdaan kunnes 2 merkkia kirjoitettu
ENDM

;********************
;*                  *
;*  viisari makrot  *
;*                  *
;********************

viisari_tunti MACRO
local alku
		mov cx,7	;kirjoitettavien merkkien maara
		mov dh,12   ;rivi paikassa 12
alku:
		push cx     ;pinoon
		mov ah,2    ;kursoripaikan asetus
		mov bh,0    ;nayton sivunro
		int 10h
		inc dh      ;siirry rivi +1
		mov ah,10   ;merkin kirjoitus
		mov al,219  ;merkin ASCII koodi
		mov cx,1    ;kirjoita yksi
		int 10h
		pop cx      ;lue pinosta
loop alku
ENDM

viisari_minuutti MACRO
	mov ah,2		;kursoripaikan asetus
	mov dl,39       ;sarake paikassa 39
	int 10h
	mov ah,10       ;merkin kirjoitus kursoripaikkaan
	mov bh,0        ;nayta sivu
	mov al,223      ;kirjoitettavan merkin ASCII koodi
	mov cx,24       ;merkkien maara
	int 10h
ENDM

.MODEL small
.STACK 100
.DATA
teksti DB "   PATTERI LOPPU, VAIHDA PATTERI!!! $"
.CODE
start:
mov ax,@data
mov ds,ax

tyhjennaruutu

;*********************************
;*                               *
;*    piirtaa kellon kehykset    *
;*                               *
;*********************************

mov ah,9		;merkkijono naytto
mov dx, OFFSET teksti   ;tulosta naytolle teksti
int 21h

mov dh,1	;kellotaulun ylareuna
vaakaviiva  	;piirto

mov dh,24   	;kellotaulun alareuna
vaakaviiva  	;piirto

mov dl,1    	;kellotaulun vasenreuna
pystyviiva  	;piirto

mov dl,78   	;kellotaulun oikeareuna
pystyviiva  	;piirto

;**************************************
;*                                    *
;*    piirtaa merkit klo 9 kohdalle   *
;*                                    *
;**************************************

mov dh,11        ;tuplaviiva
kello9_reuna

mov dh,12        ;ohutviiva
kello9_keski

mov dh,13        ;tuplaviiva
kello9_reuna

;**************************************
;*                                    *
;*    piirtaa merkit klo 3 kohdalle   *
;*                                    *
;**************************************

mov dh,11        ;tuplaviiva
kello3_reuna

mov dh,12        ;ohutviiva
kello3_keski

mov dh,13        ;tuplaviiva
kello3_reuna

;**************************************
;*                                    *
;*    piirtaa merkit klo 12 kohdalle  *
;*                                    *
;**************************************

mov dl,38        ;tuplaviiva
kello12_reuna

mov dl,39        ;ohutviiva
kello12_keski

mov dl,40        ;tuplaviiva
kello12_reuna

;**************************************
;*                                    *
;*    piirtaa merkit klo 6 kohdalle   *
;*                                    *
;**************************************

mov dl,38		;tuplaviiva
kello6_reuna

mov dl,39       ;ohutviiva
kello6_keski

mov dl,40       ;tuplaviiva
kello6_reuna

;***********************************************************
;*                                                         *
;*    piirtaa kellon viisarit, nayttaa vartin yli kuusi    *
;*                                                         *
;***********************************************************

mov dl,39		;sarakepaikka pystysuunnassa keskelle ruutua
viisari_tunti   ;piirra viisari

mov dh,12       	;rivipaikka vaakasuunnassa keskelle ruutua
viisari_minuutti    ;piirra viisari

;*********************************************************************
;*                                                                   *
;*	lopetusnappi, ettei DOS - PROMPTTI sotke kellotaulua         *
;*                                                                   *
;*********************************************************************

mov ah,1		;lue merkki nappikselta
int 21h
cmp al,' '      ;vertaa onko nappainta painettu
je loppu        ;jos on, lopettaa

loppu:
mov ah,4ch
int 21h
END start
