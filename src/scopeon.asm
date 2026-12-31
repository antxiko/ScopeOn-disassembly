; ==========================================================================
; Scope On - ROM de 16 KB
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS cabecera: "AB", sin INIT ni nada mas que la direccion del programa en
;   BASIC, 0x8012
;   0x8000..0x8010  (16 bytes)
DATA_cabecera:
	defb 041h,042h,000h,000h,000h,000h,000h,000h,012h,080h,000h,000h,000h,000h,000h,000h	; 8000  AB..............

; ----------------------------------------------------------------------
; DATOS donde_la_firma: 0xBFF0: donde esta la marca "ASCII-MSX". No lo lee
;   nadie
;   0x8010..0x8012  (2 bytes)
DATA_donde_la_firma:
	defb 0f0h,0bfh	; 8010

; ----------------------------------------------------------------------
; DATOS cero_del_basic: El cero que el BASIC exige delante del programa
;   0x8012..0x8013  (1 bytes)
DATA_cero_del_basic:
	defb 000h	; 8012

; ===== EL PROGRAMA EN BASIC: 48 lineas. En texto, src/scopeon.bas =====
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0
;
; LAS VARIABLES
;   A    para contar, y lo que devuelve USR
;   A%   lo que devuelve USR
;   A1$  la melodia del primer compas
;   AA   cuantas vueltas da cada enemigo
;   AD   donde se deja el color del titulo
;   B    para contar
;   B1$  la segunda voz del primer compas
;   C    para contar
;   ER   no es una variable: es el centro de INTERVAL, que el BASIC guarda como INT, ER y VAL
;   M1$  un bajo
;   M2$  otro bajo
;   M3$  y otro
;   MN   que compas
;   R    es FNR: un color al azar para el titulo
;   T$   el tempo y la envolvente
;   X    la columna del enemigo
;   Y    su linea
;   Z    lo que devuelve USR

programa:

; ===== EL ARRANQUE =====
; El anagrama de ASCII, y el record, que empieza en 30000: 300 en FFA7
l1:
	defw l1_fin,1		;8013   1
	defb 0cch,0ebh,03ah	;8017   KEYOFF:
	defb 097h,0ddh,01ah,0efh,00ch,080h,08ah,03ah	;801a   DEFUSR9=&H8A80:
	defb 041h,0efh,0ddh,01ah,028h,011h,029h,03ah	;8022   A=USR9(0):
	defb 082h,041h,0efh,011h,0d9h,01ch,0c4h,009h,03ah	;802a   FORA=0TO2500:
	defb 083h,03ah	;8033   NEXT:
	defb 098h,00ch,0a7h,0ffh,02ch,00fh,02ch,03ah	;8035   POKE&HFFA7,44:
	defb 098h,00ch,0a8h,0ffh,02ch,012h	;803d   POKE&HFFA8,1
	defb 000h	;8043
l1_fin:

; ===== LA PRESENTACION =====
; Sprites de 16 x 16, letras blancas y fondo negro
l100:
	defw l100_fin,100		;8044   100
	defb 092h,00fh,063h,02ch,00ch,0ffh,0e7h,03ah	;8048   CLEAR99,&HE7FF:
	defb 0c5h,012h,02ch,013h,02ch,011h,02ch,013h,03ah	;8050   SCREEN1,2,0,2:
	defb 0a0h,00fh,020h,03ah	;8059   WIDTH32:
	defb 0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah	;805d   COLOR15,1,1:
	defb 09fh	;8065   CLS
	defb 000h	;8066
l100_fin:
; Las siete rutinas en codigo maquina, y FNR, un color al azar. Copia los caracteres
l110:
	defw l110_fin,110		;8067   110
	defb 097h,0ddh,011h,0efh,00ch,000h,08bh,03ah	;806b   DEFUSR0=&H8B00:
	defb 097h,0ddh,012h,0efh,00ch,003h,08bh,03ah	;8073   DEFUSR1=&H8B03:
	defb 097h,0ddh,013h,0efh,00ch,006h,08bh,03ah	;807b   DEFUSR2=&H8B06:
	defb 097h,0ddh,014h,0efh,00ch,009h,08bh,03ah	;8083   DEFUSR3=&H8B09:
	defb 097h,0ddh,015h,0efh,00ch,00ch,08bh,03ah	;808b   DEFUSR4=&H8B0C:
	defb 097h,0ddh,016h,0efh,00ch,00fh,08bh,03ah	;8093   DEFUSR5=&H8B0F:
	defb 097h,0ddh,017h,0efh,00ch,012h,08bh,03ah	;809b   DEFUSR6=&H8B12:
	defb 097h,0deh,052h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00dh,0f1h,013h,029h,0f3h,00fh,010h,0f1h,012h,03ah	;80a3   DEFFNR=INT(RND(1)*13+2)*16+1:
	defb 041h,025h,0efh,0ddh,012h,028h,011h,029h	;80bb   A%=USR1(0)
	defb 000h	;80c3
l110_fin:
; El espacio o un boton, a jugar, en cualquier momento
l115:
	defw l115_fin,115		;80c4   115
	defb 095h,0ffh,0a3h,08dh,00eh,0f4h,001h,02ch,00eh,0f4h,001h,02ch,00eh,0f4h,001h,03ah	;80c8   ONSTRIGGOSUB500,500,500:
	defb 0ffh,0a3h,028h,011h,029h,095h,03ah	;80d8   STRIG(0)ON:
	defb 0ffh,0a3h,028h,012h,029h,095h,03ah	;80df   STRIG(1)ON:
	defb 0ffh,0a3h,028h,013h,029h,095h	;80e6   STRIG(2)ON
	defb 000h	;80ec
l115_fin:
; "Presentado por ASCII Corporation", y las estrellas
l120:
	defw l120_fin,120		;80ed   120
	defb 0d8h,00fh,00ah,02ch,00fh,00ah,03ah	;80f1   LOCATE10,10:
	defb 091h,022h,050h,052h,045h,053h,045h,04eh,054h,045h,044h,020h,042h,059h,022h,03ah	;80f8   PRINT"PRESENTED BY":
	defb 0d8h,018h,02ch,00fh,00ch,03ah	;8108   LOCATE7,12:
	defb 091h,022h,041h,053h,043h,049h,049h,020h,043h,04fh,052h,050h,04fh,052h,041h,054h,049h,04fh,04eh,022h,03ah	;810e   PRINT"ASCII CORPORATION":
	defb 082h,041h,0efh,011h,0d9h,01ch,0e8h,003h,03ah	;8123   FORA=0TO1000:
	defb 083h,03ah	;812c   NEXT:
	defb 09fh,03ah	;812e   CLS:
	defb 08dh,00dh,038h,087h	;8130   GOSUB10000
	defb 000h	;8134
l120_fin:
; El titulo: esas letras japonesas son los caracteres que lo dibujan. Los CHR$(28) mueven el cursor
l150:
	defw l150_fin,150		;8135   150
	defb 0d8h,00fh,013h,02ch,014h,03ah	;8139   LOCATE19,3:
	defb 091h,022h,095h,022h,0e3h,028h,00fh,01eh,02ch,00fh,01ch,029h,022h,0b4h,0b5h,0b6h,022h,0e3h,028h,00fh,012h,02ch,00fh,01ch	;813f   PRINT"お"STRING$(30,28)"エオカ"STRING$(18,28)"♥♣♦○●をぁぃぅぇぉゃゅょっあい"STRING$(14,28)"。「」、・ヲァィゥェォャュョッーアイ"STRING$(14,28)"チツテトナニヌネノハヒフヘホマミムメ"STRING$(14,28)"ちつてとなにぬねのはひふへほまみむめ"STRING$(18,28)"FIGHT IN SPACE"
	defb 029h,022h,081h,082h,083h,084h,085h,086h,087h,088h,089h,08ah,08bh,08ch,08dh,08eh,08fh,090h,091h,092h,022h,0e3h,028h,00fh	;8157
	defb 00eh,02ch,00fh,01ch,029h,022h,0a1h,0a2h,0a3h,0a4h,0a5h,0a6h,0a7h,0a8h,0a9h,0aah,0abh,0ach,0adh,0aeh,0afh,0b0h,0b1h,0b2h	;816f
	defb 022h,0e3h,028h,00fh,00eh,02ch,00fh,01ch,029h,022h,0c1h,0c2h,0c3h,0c4h,0c5h,0c6h,0c7h,0c8h,0c9h,0cah,0cbh,0cch,0cdh,0ceh	;8187
	defb 0cfh,0d0h,0d1h,0d2h,022h,0e3h,028h,00fh,00eh,02ch,00fh,01ch,029h,022h,0e1h,0e2h,0e3h,0e4h,0e5h,0e6h,0e7h,0e8h,0e9h,0eah	;819f
	defb 0ebh,0ech,0edh,0eeh,0efh,0f0h,0f1h,0f2h,022h,0e3h,028h,00fh,012h,02ch,00fh,01ch,029h,022h,046h,049h,047h,048h,054h,020h	;81b7
	defb 049h,04eh,020h,053h,050h,041h,043h,045h,022h	;81cf
	defb 000h	;81d8
l150_fin:
; "Version MSX"
l170:
	defw l170_fin,170		;81d9   170
	defb 082h,041h,0efh,011h,0d9h,01ch,084h,003h,03ah	;81dd   FORA=0TO900:
	defb 083h,03ah	;81e6   NEXT:
	defb 0d8h,018h,02ch,00fh,00ch,03ah	;81e8   LOCATE7,12:
	defb 091h,022h,09dh,09eh,09fh,020h,053h,059h,053h,054h,045h,04dh,020h,056h,045h,052h,053h,049h,04fh,04eh,022h,03ah	;81ee   PRINT"すせそ SYSTEM VERSION":
	defb 082h,041h,0efh,011h,0d9h,01ch,0b0h,004h,03ah	;8204   FORA=0TO1200:
	defb 083h	;820d   NEXT
	defb 000h	;820e
l170_fin:
; "Musica y mas: Hibiki Godai"
l260:
	defw l260_fin,260		;820f   260
	defb 0d8h,018h,02ch,00fh,00ch,03ah	;8213   LOCATE7,12:
	defb 091h,0dfh,00fh,012h,029h,03ah	;8219   PRINTSPC(18):
	defb 0d8h,017h,02ch,00fh,011h,03ah	;821f   LOCATE6,17:
	defb 091h,022h,04dh,055h,053h,049h,043h,02bh,061h,03ah,022h,03bh,03ah	;8225   PRINT"MUSIC+a:";:
	defb 082h,041h,0efh,011h,0d9h,00fh,0c8h,03ah	;8232   FORA=0TO200:
	defb 083h,03ah	;823a   NEXT:
	defb 091h,022h,048h,049h,042h,049h,04bh,049h,02eh,047h,04fh,044h,041h,049h,022h,03ah	;823c   PRINT"HIBIKI.GODAI":
	defb 082h,041h,0efh,011h,0d9h,01ch,0e7h,003h,03ah	;824c   FORA=0TO999:
	defb 083h	;8255   NEXT
	defb 000h	;8256
l260_fin:
; "Programa: Takeshi Miyaji"
l270:
	defw l270_fin,270		;8257   270
	defb 0d8h,01ah,02ch,00fh,00ch,03ah	;825b   LOCATE9,12:
	defb 091h,022h,02dh,020h,050h,052h,04fh,047h,052h,041h,04dh,04dh,045h,052h,020h,02dh,022h,03ah	;8261   PRINT"- PROGRAMMER -":
	defb 091h,03ah	;8273   PRINT:
	defb 082h,041h,0efh,011h,0d9h,00fh,0c8h,03ah	;8275   FORA=0TO200:
	defb 083h,03ah	;827d   NEXT:
	defb 091h,0dfh,01ah,029h,022h,054h,041h,04bh,045h,053h,048h,049h,02eh,04dh,049h,059h,041h,04ah,049h,022h,03ah	;827f   PRINTSPC(9)"TAKESHI.MIYAJI":
	defb 082h,041h,0efh,011h,0d9h,01ch,0cfh,007h,03ah	;8294   FORA=0TO1999:
	defb 083h	;829d   NEXT
	defb 000h	;829e
l270_fin:
; El copyright
l280:
	defw l280_fin,280		;829f   280
	defb 0d8h,015h,02ch,00fh,011h,03ah	;82a3   LOCATE4,17:
	defb 091h,022h,043h,04fh,050h,059h,052h,049h,047h,048h,054h,020h,031h,039h,038h,033h,020h,020h,020h,020h,020h,020h,020h,020h	;82a9   PRINT"COPYRIGHT 1983        ":
	defb 022h,03ah	;82c1
	defb 091h	;82c3   PRINT
	defb 000h	;82c4
l280_fin:
; El copyright
l281:
	defw l281_fin,281		;82c5   281
	defb 091h,0dfh,00fh,00ah,029h,022h,041h,053h,043h,049h,049h,020h,043h,04fh,052h,050h,04fh,052h,041h,054h,049h,04fh,04eh,022h	;82c9   PRINTSPC(10)"ASCII CORPORATION":
	defb 03ah	;82e1
	defb 082h,041h,0efh,011h,0d9h,01ch,0cfh,007h,03ah	;82e2   FORA=0TO1999:
	defb 083h	;82eb   NEXT
	defb 000h	;82ec
l281_fin:
; Lo borra, carga los dibujos de los enemigos y prepara donde van a dar vueltas
l290:
	defw l290_fin,290		;82ed   290
	defb 0d8h,018h,02ch,00fh,00ch,03ah	;82f1   LOCATE7,12:
	defb 091h,0dfh,00fh,012h,029h,03ah	;82f7   PRINTSPC(18):
	defb 0d8h,015h,02ch,00fh,011h,03ah	;82fd   LOCATE4,17:
	defb 091h,0dfh,00fh,017h,029h,03ah	;8303   PRINTSPC(23):
	defb 0d8h,01ah,02ch,00fh,00eh,03ah	;8309   LOCATE9,14:
	defb 091h,0dfh,00fh,014h,029h,03ah	;830f   PRINTSPC(20):
	defb 0d8h,015h,02ch,00fh,013h,03ah	;8315   LOCATE4,19:
	defb 091h,0dfh,00fh,019h,029h,03ah	;831b   PRINTSPC(25):
	defb 020h,041h,0efh,0ddh,017h,028h,011h,029h,03ah	;8321    A=USR6(0):
	defb 041h,041h,0efh,016h,03ah	;832a   AA=5:
	defb 059h,0efh,00fh,06ch,03ah	;832f   Y=108:
	defb 058h,0efh,00fh,040h,03ah	;8334   X=64:
	defb 041h,044h,0efh,00ch,080h,0eah	;8339   AD=&HEA80
	defb 000h	;833f
l290_fin:
; El record, con dos ceros mas
l291:
	defw l291_fin,291		;8340   291
	defb 0d8h,018h,02ch,00fh,013h,03ah	;8344   LOCATE7,19:
	defb 091h,0e4h,022h,040h,023h,023h,023h,023h,023h,040h,022h,03bh,022h,048h,069h,02dh,053h,043h,04fh,052h,045h,020h,03ah,022h	;834a   PRINTUSING"@#####@";"Hi-SCORE :";PEEK(&HFFA8)*256+PEEK(&HFFA7);"00"
	defb 03bh,0ffh,097h,028h,00ch,0a8h,0ffh,029h,0f3h,01ch,000h,001h,0f1h,0ffh,097h,028h,00ch,0a7h,0ffh,029h,03bh,022h,030h,030h	;8362
	defb 022h	;837a
	defb 000h	;837b
l291_fin:
; Sprizer, con el titulo cambiando de color
l292:
	defw l292_fin,292		;837c   292
	defb 0d8h,00fh,00ch,02ch,00fh,00eh,03ah	;8380   LOCATE12,14:
	defb 091h,022h,02dh,02dh,02dh,020h,053h,050h,052h,049h,05ah,045h,052h,020h,020h,020h,020h,022h,03ah	;8387   PRINT"--- SPRIZER    ":
	defb 082h,041h,0efh,011h,0d9h,041h,041h,03ah	;839a   FORA=0TOAA:
	defb 082h,042h,0efh,011h,0d9h,018h,03ah	;83a2   FORB=0TO7:
	defb 0b3h,0c7h,011h,02ch,028h,058h,02ch,059h,029h,02ch,01ah,02ch,042h,03ah	;83a9   PUTSPRITE0,(X,Y),9,B:
	defb 098h,041h,044h,02ch,0deh,052h,03ah	;83b7   POKEAD,FNR:
	defb 05ah,0efh,0ddh,016h,028h,011h,029h,03ah	;83be   Z=USR5(0):
	defb 082h,043h,0efh,011h,0d9h,00fh,014h,03ah	;83c6   FORC=0TO20:
	defb 083h,043h,02ch,042h,02ch,041h	;83ce   NEXTC,B,A
	defb 000h	;83d4
l292_fin:
; Snowper
l293:
	defw l293_fin,293		;83d5   293
	defb 0d8h,00fh,00ch,02ch,00fh,00eh,03ah	;83d9   LOCATE12,14:
	defb 091h,022h,02dh,02dh,02dh,020h,053h,04eh,04fh,057h,050h,045h,052h,020h,020h,020h,020h,022h,03ah	;83e0   PRINT"--- SNOWPER    ":
	defb 082h,041h,0efh,011h,0d9h,041h,041h,0f1h,041h,041h,03ah	;83f3   FORA=0TOAA+AA:
	defb 082h,042h,0efh,011h,0d9h,014h,03ah	;83fe   FORB=0TO3:
	defb 0b3h,0c7h,011h,02ch,028h,058h,02ch,059h,029h,02ch,018h,02ch,042h,0f1h,019h,03ah	;8405   PUTSPRITE0,(X,Y),7,B+8:
	defb 098h,041h,044h,02ch,0deh,052h,03ah	;8415   POKEAD,FNR:
	defb 05ah,0efh,0ddh,016h,028h,011h,029h,03ah	;841c   Z=USR5(0):
	defb 082h,043h,0efh,011h,0d9h,00fh,014h,03ah	;8424   FORC=0TO20:
	defb 083h,043h,02ch,042h,02ch,041h	;842c   NEXTC,B,A
	defb 000h	;8432
l293_fin:
; Bombet
l294:
	defw l294_fin,294		;8433   294
	defb 0d8h,00fh,00ch,02ch,00fh,00eh,03ah	;8437   LOCATE12,14:
	defb 091h,022h,02dh,02dh,02dh,020h,042h,04fh,04dh,042h,045h,054h,020h,020h,020h,020h,020h,022h,03ah	;843e   PRINT"--- BOMBET     ":
	defb 082h,041h,0efh,011h,0d9h,041h,041h,03ah	;8451   FORA=0TOAA:
	defb 082h,042h,0efh,011h,0d9h,018h,03ah	;8459   FORB=0TO7:
	defb 0b3h,0c7h,011h,02ch,028h,058h,02ch,059h,029h,02ch,00fh,00ah,02ch,042h,0f1h,00fh,010h,03ah	;8460   PUTSPRITE0,(X,Y),10,B+16:
	defb 098h,041h,044h,02ch,0deh,052h,03ah	;8472   POKEAD,FNR:
	defb 05ah,0efh,0ddh,016h,028h,011h,029h,03ah	;8479   Z=USR5(0):
	defb 082h,043h,0efh,011h,0d9h,00fh,014h,03ah	;8481   FORC=0TO20:
	defb 083h,043h,02ch,042h,02ch,041h	;8489   NEXTC,B,A
	defb 000h	;848f
l294_fin:
; Lemik
l295:
	defw l295_fin,295		;8490   295
	defb 0d8h,00fh,00ch,02ch,00fh,00eh,03ah	;8494   LOCATE12,14:
	defb 091h,022h,02dh,02dh,02dh,020h,04ch,045h,04dh,049h,04bh,020h,020h,020h,020h,020h,022h,03ah	;849b   PRINT"--- LEMIK     ":
	defb 082h,041h,0efh,011h,0d9h,041h,041h,03ah	;84ad   FORA=0TOAA:
	defb 082h,042h,0efh,011h,0d9h,018h,03ah	;84b5   FORB=0TO7:
	defb 0b3h,0c7h,011h,02ch,028h,058h,02ch,059h,029h,02ch,01ah,02ch,042h,0f1h,00fh,018h,03ah	;84bc   PUTSPRITE0,(X,Y),9,B+24:
	defb 098h,041h,044h,02ch,0deh,052h,03ah	;84cd   POKEAD,FNR:
	defb 05ah,0efh,0ddh,016h,028h,011h,029h,03ah	;84d4   Z=USR5(0):
	defb 082h,043h,0efh,011h,0d9h,00fh,014h,03ah	;84dc   FORC=0TO20:
	defb 083h,043h,02ch,042h,02ch,041h	;84e4   NEXTC,B,A
	defb 000h	;84ea
l295_fin:
; Wonzak
l296:
	defw l296_fin,296		;84eb   296
	defb 0d8h,00fh,00ch,02ch,00fh,00eh,03ah	;84ef   LOCATE12,14:
	defb 091h,022h,02dh,02dh,02dh,020h,057h,04fh,04eh,05ah,041h,04bh,020h,020h,020h,020h,020h,022h,03ah	;84f6   PRINT"--- WONZAK     ":
	defb 082h,041h,0efh,011h,0d9h,041h,041h,03ah	;8509   FORA=0TOAA:
	defb 082h,042h,0efh,011h,0d9h,018h,03ah	;8511   FORB=0TO7:
	defb 0b3h,0c7h,011h,02ch,028h,058h,02ch,059h,029h,02ch,00fh,00ah,02ch,042h,0f1h,00fh,020h,03ah	;8518   PUTSPRITE0,(X,Y),10,B+32:
	defb 098h,041h,044h,02ch,0deh,052h,03ah	;852a   POKEAD,FNR:
	defb 05ah,0efh,0ddh,016h,028h,011h,029h,03ah	;8531   Z=USR5(0):
	defb 082h,043h,0efh,011h,0d9h,00fh,014h,03ah	;8539   FORC=0TO20:
	defb 083h,043h,02ch,042h,02ch,041h	;8541   NEXTC,B,A
	defb 000h	;8547
l296_fin:
; Striker
l297:
	defw l297_fin,297		;8548   297
	defb 0d8h,00fh,00ch,02ch,00fh,00eh,03ah	;854c   LOCATE12,14:
	defb 091h,022h,02dh,02dh,02dh,020h,053h,054h,052h,049h,04bh,045h,052h,020h,020h,020h,022h,03ah	;8553   PRINT"--- STRIKER   ":
	defb 082h,041h,0efh,011h,0d9h,041h,041h,0f1h,00fh,00ah,03ah	;8565   FORA=0TOAA+10:
	defb 082h,042h,0efh,011h,0d9h,018h,03ah	;8570   FORB=0TO7:
	defb 0b3h,0c7h,011h,02ch,028h,058h,02ch,059h,029h,02ch,00fh,00bh,02ch,042h,0f1h,00fh,028h,03ah	;8577   PUTSPRITE0,(X,Y),11,B+40:
	defb 098h,041h,044h,02ch,0deh,052h,03ah	;8589   POKEAD,FNR:
	defb 05ah,0efh,0ddh,016h,028h,011h,029h,03ah	;8590   Z=USR5(0):
	defb 083h,042h,02ch,041h	;8598   NEXTB,A
	defb 000h	;859c
l297_fin:
; Filex, de dos colores a la vez
l298:
	defw l298_fin,298		;859d   298
	defb 0d8h,00fh,00ch,02ch,00fh,00eh,03ah	;85a1   LOCATE12,14:
	defb 091h,022h,02dh,02dh,02dh,020h,046h,049h,04ch,045h,058h,020h,020h,020h,020h,020h,022h,03ah	;85a8   PRINT"--- FILEX     ":
	defb 082h,041h,0efh,011h,0d9h,041h,041h,03ah	;85ba   FORA=0TOAA:
	defb 082h,042h,0efh,011h,0d9h,018h,03ah	;85c2   FORB=0TO7:
	defb 0b3h,0c7h,011h,02ch,028h,058h,02ch,059h,029h,02ch,017h,02ch,0ffh,085h,028h,042h,0f4h,013h,029h,0f1h,00fh,030h,03ah	;85c9   PUTSPRITE0,(X,Y),6,INT(B/2)+48:
	defb 0b3h,0c7h,012h,02ch,028h,058h,02ch,059h,029h,02ch,0ffh,088h,028h,012h,029h,0f3h,00fh,00dh,02ch,0ffh,085h,028h,042h,0f4h	;85e0   PUTSPRITE1,(X,Y),RND(1)*13,INT(B/2)+52:
	defb 013h,029h,0f1h,00fh,034h,03ah	;85f8
	defb 098h,041h,044h,02ch,0deh,052h,03ah	;85fe   POKEAD,FNR:
	defb 05ah,0efh,0ddh,016h,028h,011h,029h,03ah	;8605   Z=USR5(0):
	defb 082h,043h,0efh,011h,0d9h,00fh,00ah,03ah	;860d   FORC=0TO10:
	defb 083h,043h,02ch,042h,02ch,041h	;8615   NEXTC,B,A
	defb 000h	;861b
l298_fin:
; Para la musica
l299:
	defw l299_fin,299		;861c   299
	defb 0ffh,085h,045h,052h,0ffh,094h,090h	;8620   INTERVALSTOP
	defb 000h	;8627
l299_fin:
; La demostracion: mil vueltas de una partida que no juega nadie. Los enemigos, sobre azul
l300:
	defw l300_fin,300		;8628   300
	defb 098h,00ch,081h,0eah,02ch,013h,03ah	;862c   POKE&HEA81,2:
	defb 0c5h,013h,02ch,013h,03ah	;8633   SCREEN2,2:
	defb 0bdh,020h,00fh,00fh,02ch,015h,02ch,015h,03ah	;8638   COLOR 15,4,4:
	defb 09fh,03ah	;8641   CLS:
	defb 041h,0efh,0ddh,013h,028h,011h,029h,03ah	;8643   A=USR2(0):
	defb 0c4h,020h,018h,02ch,00fh,0beh	;864b   SOUND 7,190
	defb 000h	;8651
l300_fin:
; La demostracion: mil vueltas de una partida que no juega nadie. Los enemigos, sobre azul
l310:
	defw l310_fin,310		;8652   310
	defb 082h,041h,0efh,011h,0d9h,01ch,0e8h,003h,03ah	;8656   FORA=0TO1000:
	defb 042h,0efh,0ddh,014h,028h,011h,029h,03ah	;865f   B=USR3(0):
	defb 083h,041h,03ah	;8667   NEXTA:
	defb 041h,0efh,0ddh,015h,028h,011h,029h,03ah	;866a   A=USR4(0):
	defb 0c4h,018h,02ch,00fh,0bfh,03ah	;8672   SOUND7,191:
	defb 089h,020h,00dh,043h,080h	;8678   GOTO 100
	defb 000h	;867d
l310_fin:

; ===== EL JUEGO =====

a_jugar:
; Calla
l500:
	defw l500_fin,500		;867e   500
	defb 0ffh,085h,045h,052h,0ffh,094h,090h,03ah	;8682   INTERVALSTOP:
	defb 0ffh,0a3h,028h,011h,029h,0ebh,03ah	;868a   STRIG(0)OFF:
	defb 0ffh,0a3h,028h,012h,029h,0ebh,03ah	;8691   STRIG(1)OFF:
	defb 041h,0efh,0ddh,015h,028h,011h,029h,03ah	;8698   A=USR4(0):
	defb 0c4h,018h,02ch,00fh,0bfh	;86a0   SOUND7,191
	defb 000h	;86a5
l500_fin:
; La pantalla del juego
l600:
	defw l600_fin,600		;86a6   600
	defb 0c5h,013h,02ch,013h,03ah	;86aa   SCREEN2,2:
	defb 0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah	;86af   COLOR15,1,1:
	defb 09fh	;86b7   CLS
	defb 000h	;86b8
l600_fin:
; El codigo maquina, hasta quedarse sin naves
l610:
	defw l610_fin,610		;86b9   610
	defb 041h,0efh,0ddh,011h,028h,011h,029h,03ah	;86bd   A=USR0(0):
	defb 082h,041h,0efh,011h,0d9h,01ch,0e8h,003h,03ah	;86c5   FORA=0TO1000:
	defb 083h,03ah	;86ce   NEXT:
	defb 0ffh,0a3h,028h,011h,029h,095h,03ah	;86d0   STRIG(0)ON:
	defb 0ffh,0a3h,028h,012h,029h,095h	;86d7   STRIG(1)ON
	defb 000h	;86dd
l610_fin:
; El record
l620:
	defw l620_fin,620		;86de   620
	defb 082h,041h,0efh,011h,0d9h,01ch,0dch,005h,03ah	;86e2   FORA=0TO1500:
	defb 083h,03ah	;86eb   NEXT:
	defb 08bh,0ffh,097h,028h,00ch,016h,0eah,029h,0f3h,01ch,000h,001h,0f1h,0ffh,097h,028h,00ch,015h,0eah,029h,0eeh,0ffh,097h,028h	;86ed   IFPEEK(&HEA16)*256+PEEK(&HEA15)>PEEK(&HFFA8)*256+PEEK(&HFFA7)THEN
	defb 00ch,0a8h,0ffh,029h,0f3h,01ch,000h,001h,0f1h,0ffh,097h,028h,00ch,0a7h,0ffh,029h,0dah	;8705
	defb 098h,00ch,0a8h,0ffh,02ch,0ffh,097h,028h,00ch,016h,0eah,029h,03ah	;8716   POKE&HFFA8,PEEK(&HEA16):
	defb 098h,00ch,0a7h,0ffh,02ch,0ffh,097h,028h,00ch,015h,0eah,029h	;8723   POKE&HFFA7,PEEK(&HEA15)
	defb 000h	;872f
l620_fin:
; A la presentacion
l630:
	defw l630_fin,630		;8730   630
	defb 089h,00dh,043h,080h	;8734   GOTO100
	defb 000h	;8738
l630_fin:

; ===== LA MUSICA DE LA PRESENTACION =====

prepara_musica:
; Un caracter que es un punto azul, y cien estrellas al azar
l10000:
	defw l10000_fin,10000		;8739   10000
	defb 091h,0ffh,096h,028h,018h,029h,03bh,03ah	;873d   PRINTCHR$(7);:
	defb 082h,041h,0efh,01ch,0f0h,007h,0d9h,01ch,0f7h,007h,03ah	;8745   FORA=2032TO2039:
	defb 0c6h,041h,02ch,011h,03ah	;8750   VPOKEA,0:
	defb 0c6h,041h,0f1h,00ch,000h,020h,02ch,00ch,040h,000h,03ah	;8755   VPOKEA+&H2000,&H40:
	defb 083h,03ah	;8760   NEXT:
	defb 0c6h,01ch,0f4h,007h,02ch,019h,03ah	;8762   VPOKE2036,8:
	defb 082h,041h,0efh,011h,0d9h,00fh,064h,03ah	;8769   FORA=0TO100:
	defb 0d8h,0ffh,088h,028h,012h,029h,0f3h,00fh,020h,02ch,0ffh,088h,028h,012h,029h,0f3h,00fh,017h,03ah	;8771   LOCATERND(1)*32,RND(1)*23:
	defb 091h,0ffh,096h,028h,00fh,0feh,029h,03ah	;8784   PRINTCHR$(254):
	defb 083h	;878c   NEXT
	defb 000h	;878d
l10000_fin:
; El reloj pide un compas cada 96 interrupciones
l10010:
	defw l10010_fin,10010		;878e   10010
	defb 095h,0ffh,085h,045h,052h,0ffh,094h,0efh,00fh,060h,020h,08dh,00eh,0c4h,027h,03ah	;8792   ONINTERVAL=96 GOSUB10180:
	defb 0ffh,085h,045h,052h,0ffh,094h,095h	;87a2   INTERVALON
	defb 000h	;87a9
l10010_fin:
; Tres bajos
l10020:
	defw l10020_fin,10020		;87aa   10020
	defb 04dh,031h,024h,0efh,022h,06fh,032h,063h,06fh,033h,063h,06fh,032h,063h,06fh,033h,063h,06fh,032h,063h,06fh,033h,063h,06fh	;87ae   M1$="o2co3co2co3co2co3co2co3c"
	defb 032h,063h,06fh,033h,063h,022h	;87c6
	defb 000h	;87cc
l10020_fin:
; Tres bajos
l10030:
	defw l10030_fin,10030		;87cd   10030
	defb 04dh,032h,024h,0efh,022h,06fh,032h,064h,06fh,033h,064h,06fh,032h,064h,06fh,033h,064h,06fh,032h,064h,06fh,033h,064h,06fh	;87d1   M2$="o2do3do2do3do2do3do2do3d"
	defb 032h,064h,06fh,033h,064h,022h	;87e9
	defb 000h	;87ef
l10030_fin:
; Tres bajos
l10040:
	defw l10040_fin,10040		;87f0   10040
	defb 04dh,033h,024h,0efh,022h,06fh,032h,067h,06fh,033h,067h,06fh,032h,067h,06fh,033h,067h,06fh,032h,067h,06fh,033h,067h,06fh	;87f4   M3$="o2go3go2go3go2go3go2go3g"
	defb 032h,067h,06fh,033h,067h,022h	;880c
	defb 000h	;8812
l10040_fin:
; El tempo y la envolvente
l10050:
	defw l10050_fin,10050		;8813   10050
	defb 054h,024h,0efh,022h,074h,031h,035h,030h,073h,039h,06dh,035h,030h,030h,030h,06ch,038h,022h,03ah	;8817   T$="t150s9m5000l8":
	defb 0c1h,054h,024h,02ch,054h,024h,02ch,054h,024h,0f1h,022h,076h,031h,034h	;882a   PLAYT$,T$,T$+"v14
	defb 000h	;8838
l10050_fin:
; Listo
l10060:
	defw l10060_fin,10060		;8839   10060
	defb 08eh	;883d   RETURN
	defb 000h	;883e
l10060_fin:
; Primer compas
l10070:
	defw l10070_fin,10070		;883f   10070
	defb 041h,031h,024h,0efh,022h,06fh,034h,06ch,038h,067h,067h,06fh,035h,063h,065h,034h,067h,034h,067h,022h,03ah	;8843   A1$="o4l8ggo5ce4g4g":
	defb 042h,031h,024h,0efh,022h,06fh,034h,06ch,038h,065h,065h,067h,06fh,035h,063h,034h,065h,034h,065h,022h,03ah	;8858   B1$="o4l8eego5c4e4e":
	defb 0c1h,041h,031h,024h,02ch,042h,031h,024h,02ch,04dh,031h,024h,03ah	;886d   PLAYA1$,B1$,M1$:
	defb 08eh	;887a   RETURN
	defb 000h	;887b
l10070_fin:
; Segundo
l10080:
	defw l10080_fin,10080		;887c   10080
	defb 0c1h,022h,06fh,035h,066h,02bh,064h,034h,06fh,034h,061h,032h,072h,038h,022h,02ch,022h,06fh,035h,064h,06fh,034h,061h,034h	;8880   PLAY"o5f+d4o4a2r8","o5do4a4f+2r8",M2$:
	defb 066h,02bh,032h,072h,038h,022h,02ch,04dh,032h,024h,03ah	;8898
	defb 08eh	;88a3   RETURN
	defb 000h	;88a4
l10080_fin:
; Tercero, como el primero
l10090:
	defw l10090_fin,10090		;88a5   10090
	defb 0c1h,041h,031h,024h,02ch,042h,031h,024h,02ch,04dh,031h,024h,03ah	;88a9   PLAYA1$,B1$,M1$:
	defb 08eh	;88b6   RETURN
	defb 000h	;88b7
l10090_fin:
; Cuarto
l10100:
	defw l10100_fin,10100		;88b8   10100
	defb 0c1h,022h,06fh,035h,067h,02bh,065h,034h,06fh,034h,062h,032h,072h,038h,022h,02ch,022h,06fh,035h,065h,06fh,034h,062h,034h	;88bc   PLAY"o5g+e4o4b2r8","o5eo4b4g+2r8","o2eo3eo2eo3eo2eo3eo2eo3e":
	defb 067h,02bh,032h,072h,038h,022h,02ch,022h,06fh,032h,065h,06fh,033h,065h,06fh,032h,065h,06fh,033h,065h,06fh,032h,065h,06fh	;88d4
	defb 033h,065h,06fh,032h,065h,06fh,033h,065h,022h,03ah	;88ec
	defb 08eh	;88f6   RETURN
	defb 000h	;88f7
l10100_fin:
; Quinto
l10110:
	defw l10110_fin,10110		;88f8   10110
	defb 0c1h,022h,06fh,035h,063h,063h,066h,061h,034h,06fh,036h,063h,034h,063h,022h,02ch,022h,06fh,034h,061h,061h,06fh,035h,063h	;88fc   PLAY"o5ccfa4o6c4c","o4aao5cf4a4a","o2fo3fo2fo3fo2fo3fo2fo3f":
	defb 066h,034h,061h,034h,061h,022h,02ch,022h,06fh,032h,066h,06fh,033h,066h,06fh,032h,066h,06fh,033h,066h,06fh,032h,066h,06fh	;8914
	defb 033h,066h,06fh,032h,066h,06fh,033h,066h,022h,03ah	;892c
	defb 08eh	;8936   RETURN
	defb 000h	;8937
l10110_fin:
; Sexto
l10120:
	defw l10120_fin,10120		;8938   10120
	defb 0c1h,022h,06fh,035h,061h,02bh,067h,034h,064h,02bh,032h,064h,02bh,022h,02ch,022h,067h,064h,02bh,034h,06fh,034h,061h,02bh	;893c   PLAY"o5a+g4d+2d+","gd+4o4a+4a+","o2d+o3d+o2d+o3d+o2d+o3d+o2d+o3d+":
	defb 034h,061h,02bh,022h,02ch,022h,06fh,032h,064h,02bh,06fh,033h,064h,02bh,06fh,032h,064h,02bh,06fh,033h,064h,02bh,06fh,032h	;8954
	defb 064h,02bh,06fh,033h,064h,02bh,06fh,032h,064h,02bh,06fh,033h,064h,02bh,022h,03ah	;896c
	defb 08eh	;897c   RETURN
	defb 000h	;897d
l10120_fin:
; Septimo
l10130:
	defw l10130_fin,10130		;897e   10130
	defb 0c1h,022h,063h,02bh,034h,02eh,066h,034h,02eh,067h,02bh,034h,022h,02ch,022h,06fh,034h,067h,02bh,034h,02eh,06fh,035h,063h	;8982   PLAY"c+4.f4.g+4","o4g+4.o5c+4.f4","o2c+o3c+o2c+o3c+o2c+o3c+o2c+o3c+":
	defb 02bh,034h,02eh,066h,034h,022h,02ch,022h,06fh,032h,063h,02bh,06fh,033h,063h,02bh,06fh,032h,063h,02bh,06fh,033h,063h,02bh	;899a
	defb 06fh,032h,063h,02bh,06fh,033h,063h,02bh,06fh,032h,063h,02bh,06fh,033h,063h,02bh,022h,03ah	;89b2
	defb 08eh	;89c4   RETURN
	defb 000h	;89c5
l10130_fin:
; Octavo
l10140:
	defw l10140_fin,10140		;89c6   10140
	defb 0c1h,022h,067h,031h,022h,02ch,022h,063h,031h,022h,02ch,04dh,031h,024h,03ah	;89ca   PLAY"g1","c1",M1$:
	defb 08eh	;89d9   RETURN
	defb 000h	;89da
l10140_fin:
; Noveno
l10150:
	defw l10150_fin,10150		;89db   10150
	defb 0c1h,022h,067h,066h,065h,066h,065h,064h,065h,064h,022h,02ch,022h,063h,063h,063h,06fh,034h,062h,062h,062h,061h,061h,022h	;89df   PLAY"gfefeded","ccco4bbbaa",M3$:
	defb 02ch,04dh,033h,024h,03ah	;89f7
	defb 08eh	;89fc   RETURN
	defb 000h	;89fd
l10150_fin:
; Decimo
l10160:
	defw l10160_fin,10160		;89fe   10160
	defb 0c1h,022h,063h,064h,063h,06fh,034h,062h,067h,061h,062h,034h,022h,02ch,022h,061h,067h,067h,067h,064h,064h,067h,034h,022h	;8a02   PLAY"cdco4bgab4","agggddg4",M3$:
	defb 02ch,04dh,033h,024h,03ah	;8a1a
	defb 08eh	;8a1f   RETURN
	defb 000h	;8a20
l10160_fin:
; No llega nadie
l10170:
	defw l10170_fin,10170		;8a21   10170
	defb 089h,00dh,07bh,088h	;8a25   GOTO10080
	defb 000h	;8a29
l10170_fin:

compas:
; El que toca, en rueda
l10180:
	defw l10180_fin,10180		;8a2a   10180
	defb 04dh,04eh,0efh,028h,04dh,04eh,020h,0fbh,00fh,00ah,029h,0f1h,012h	;8a2e   MN=(MN MOD10)+1
	defb 000h	;8a3b
l10180_fin:
; Y lo pone
l10190:
	defw l10190_fin,10190		;8a3c   10190
	defb 095h,04dh,04eh,089h,00dh,03eh,088h,02ch,00dh,07bh,088h,02ch,00dh,0a4h,088h,02ch,00dh,0b7h,088h,02ch,00dh,0f7h,088h,02ch	;8a40   ONMNGOTO10070,10080,10090,10100,10110,10120,10130,10140,10150,10160
	defb 00dh,037h,089h,02ch,00dh,07dh,089h,02ch,00dh,0c5h,089h,02ch,00dh,0dah,089h,02ch,00dh,0fdh,089h	;8a58
	defb 000h	;8a6b
l10190_fin:

; No hay mas lineas
	defw 00000h		;8a6c

; ----------------------------------------------------------------------
; DATOS variables_de_la_ultima_vez: Una variable, A, y ceros: lo que habia
;   detras del programa al grabarlo
;   0x8a6e..0x8a80  (18 bytes)
DATA_variables_de_la_ultima_vez:
	defb 000h,0c1h,008h,042h,052h,000h,000h,000h,000h,000h,000h,000h,000h,02ch,00eh,00fh	; 8a6e  ...BR........,..
	defb 088h,003h	; 8a7e

; ======================================================================
; CODIGO 0x8a80..0x8acd  (77 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL ANAGRAMA DEL PRINCIPIO =====
; ----------------------------------------------------------------------
anagrama:		; USR9. Llena de tinta todos los caracteres, linea a linea, y luego los vacia. Es el mismo que el de Pairs
	ld bc,002ffh		;8a80
de_abajo_arriba:
	ld de,00007h		;8a83   ; la linea de cada caracter
una_linea:
	ld hl,00000h		;8a86
en_todos_los_caracteres:
	push hl			;8a89
	add hl,de			;8a8a
	ld a,c			;8a8b   ; tinta o vacio
	call 0004dh		;8a8c   ; BIOS WRTVRM - Writes data in VRAM
	pop hl			;8a8f
	push de			;8a90
	ld de,00008h		;8a91
	add hl,de			;8a94
	pop de			;8a95
	bit 3,h		;8a96   ; los 256
	jr z,en_todos_los_caracteres		;8a98
	dec e			;8a9a
	bit 7,e		;8a9b
	jr z,una_linea		;8a9d
	dec b			;8a9f
	ret z			;8aa0
	inc c			;8aa1
	ld hl,00101h		;8aa2   ; negro
	ld (0f3eah),hl		;8aa5   ; los colores del fondo y del borde
	exx			;8aa8
	call 00062h		;8aa9   ; BIOS CHGCLR - Changes the screen colors
	ld bc,0e101h		;8aac
	call 00047h		;8aaf   ; BIOS WRTVDP - Writes data in the VDP-register
	ld hl,08ad5h		;8ab2   ; dibujo del arranque
	ld de,03800h		;8ab5   ; en los dibujos de los sprites
	ld bc,00010h		;8ab8
	call 0005ch		;8abb   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,08acdh		;8abe   ; sprites del arranque
	ld de,01b00h		;8ac1   ; sprite 0
	ld bc,00008h		;8ac4
	call 0005ch		;8ac7   ; BIOS LDIRVM - Block transfers to VRAM from memory
	exx			;8aca
	jr de_abajo_arriba		;8acb

; ----------------------------------------------------------------------
; DATOS sprites_del_arranque: Los dos sprites del anagrama del principio
;   0x8acd..0x8ad5  (8 bytes)
DATA_sprites_del_arranque:
	defb 050h,070h,000h,00fh,050h,080h,001h,00fh	; 8acd  Pp..P...

; ----------------------------------------------------------------------
; DATOS dibujo_del_arranque: Su dibujo
;   0x8ad5..0x8ae5  (16 bytes)
DATA_dibujo_del_arranque:
	defb 0ffh,080h,080h,0ffh,08eh,099h,0aeh,0c9h,0dbh,02ah,02ah,0cah,0eah,04ah,04ah,05bh	; 8ad5  .........**..JJ[

; ----------------------------------------------------------------------
; DATOS resto_1: Restos
;   0x8ae5..0x8aea  (5 bytes)
DATA_resto_1:
	defb 000h,012h,08bh,0eah,01fh	; 8ae5

; ----------------------------------------------------------------------
; DATOS resto_de_ordenes: "editor,scedt,assem,d": los programas que el autor
;   tenia a mano. No lo lee nadie
;   0x8aea..0x8b00  (22 bytes)
DATA_resto_de_ordenes:
	defb 084h,020h,065h,064h,069h,074h,06fh,072h,02ch,073h,063h,065h,064h,074h,02ch,061h	; 8aea  . editor,scedt,a
	defb 073h,073h,065h,06dh,02ch,064h	; 8afa

; ======================================================================
; CODIGO 0x8b00..0x8b35  (53 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LAS SIETE ENTRADAS =====
; ----------------------------------------------------------------------
entrada_juega:		; USR0, linea 610
	jp juega		;8b00
entrada_caracteres:		; USR1, linea 110
	jp copia_caracteres		;8b03   ; copia los caracteres
entrada_prepara_demo:		; USR2, linea 300
	jp prepara_demo		;8b06
entrada_demo:		; USR3, linea 310
	jp una_vuelta_de_demo		;8b09
entrada_calla:		; USR4
	jp calla_musica		;8b0c   ; calla la musica
entrada_color:		; USR5, lineas 292 a 298
	jp color_del_titulo		;8b0f
entrada_dibujos:		; USR6, linea 290
	jp copia_dibujos		;8b12
juega:
	call valores_del_principio		;8b15   ; los valores del principio
	xor a			;8b18   ; no es la demostracion
	ld (0ea81h),a		;8b19   ; si es la demostracion: 0, no
	ld hl,02000h		;8b1c   ; en los colores de los caracteres
	ld bc,01800h		;8b1f
	ld a,0f1h		;8b22   ; blanco sobre negro
	call 00056h		;8b24   ; BIOS FILVRM - Fills VRAM with value
	call una_nave_nueva		;8b27
	ld hl,00c58h		;8b2a
	ld ix,08b43h		;8b2d   ; texto game over
	call letrero		;8b31   ; un letrero
	ret			;8b34

; ----------------------------------------------------------------------
; DATOS texto_score: "SCORE 0000000"
;   0x8b35..0x8b43  (14 bytes)
DATA_texto_score:
	defb 053h,043h,04fh,052h,045h,020h,030h,030h,030h,030h,030h,030h,030h,000h	; 8b35  SCORE 0000000.

; ----------------------------------------------------------------------
; DATOS texto_game_over: "GAME  OVER"
;   0x8b43..0x8b4e  (11 bytes)
DATA_texto_game_over:
	defb 047h,041h,04dh,045h,020h,020h,04fh,056h,045h,052h,000h	; 8b43  GAME  OVER.

; ----------------------------------------------------------------------
; DATOS oleadas: Las treinta y cinco primeras oleadas, de once bytes: ver la
;   web
;   0x8b4e..0x8ccf  (385 bytes)
DATA_oleadas:
	defb 000h,000h,002h,002h,002h,002h,003h,003h,0ffh,064h,000h,000h,000h,003h,003h,003h	; 8b4e  .........d......
	defb 003h,004h,004h,0fdh,032h,000h,000h,000h,004h,004h,003h,003h,003h,002h,0fdh,064h	; 8b5e  ....2..........d
	defb 000h,000h,000h,003h,003h,004h,003h,003h,004h,0fdh,064h,000h,000h,000h,003h,003h	; 8b6e  ..........d.....
	defb 003h,003h,005h,005h,0fdh,032h,000h,001h,000h,003h,004h,003h,003h,000h,006h,0fdh	; 8b7e  .....2..........
	defb 032h,000h,001h,001h,002h,002h,003h,003h,000h,000h,0fdh,050h,000h,000h,000h,003h	; 8b8e  2..........P....
	defb 004h,003h,002h,005h,003h,0fbh,064h,002h,000h,000h,004h,004h,004h,004h,002h,002h	; 8b9e  ......d.........
	defb 0fbh,050h,002h,000h,000h,004h,004h,003h,003h,004h,000h,0fbh,064h,002h,000h,000h	; 8bae  .P..........d...
	defb 004h,004h,003h,004h,002h,000h,0fbh,096h,002h,000h,000h,004h,004h,004h,004h,001h	; 8bbe  ................
	defb 001h,0ffh,064h,002h,001h,000h,004h,005h,003h,003h,000h,006h,0fbh,050h,002h,001h	; 8bce  ..d..........P..
	defb 001h,004h,004h,004h,004h,000h,000h,0e6h,050h,002h,000h,000h,004h,004h,004h,004h	; 8bde  ........P.......
	defb 005h,000h,0f7h,096h,004h,000h,000h,004h,004h,003h,004h,003h,004h,0f7h,064h,004h	; 8bee  ..............d.
	defb 000h,000h,004h,004h,004h,004h,000h,001h,0f7h,096h,004h,000h,000h,004h,004h,003h	; 8bfe  ................
	defb 003h,002h,004h,0f7h,064h,004h,000h,000h,004h,004h,004h,003h,001h,001h,0fah,064h	; 8c0e  ....d..........d
	defb 004h,001h,000h,004h,006h,004h,006h,000h,006h,0f5h,064h,004h,001h,001h,004h,004h	; 8c1e  ..........d.....
	defb 004h,003h,000h,000h,0f5h,050h,004h,000h,000h,004h,004h,004h,004h,002h,003h,0f0h	; 8c2e  .....P..........
	defb 064h,006h,000h,000h,004h,004h,006h,005h,004h,004h,0f0h,064h,006h,000h,000h,004h	; 8c3e  d..........d....
	defb 004h,004h,005h,001h,001h,0f0h,064h,006h,000h,000h,004h,004h,004h,006h,000h,000h	; 8c4e  ......d.........
	defb 0f0h,064h,006h,000h,000h,004h,004h,004h,004h,005h,000h,0f0h,064h,006h,001h,000h	; 8c5e  .d..........d...
	defb 004h,006h,004h,004h,000h,006h,0f0h,064h,006h,000h,000h,004h,004h,005h,004h,000h	; 8c6e  .......d........
	defb 000h,0f0h,050h,006h,000h,000h,004h,004h,005h,005h,004h,003h,0ebh,064h,008h,000h	; 8c7e  ..P..........d..
	defb 000h,004h,004h,005h,006h,005h,005h,0ebh,064h,008h,000h,000h,004h,004h,006h,004h	; 8c8e  ........d.......
	defb 001h,005h,0ebh,064h,008h,000h,000h,004h,004h,007h,007h,002h,002h,0ebh,064h,008h	; 8c9e  ...d..........d.
	defb 000h,000h,004h,004h,006h,005h,000h,001h,0ebh,064h,008h,000h,000h,002h,006h,007h	; 8cae  .........d......
	defb 008h,000h,006h,0ebh,064h,008h,001h,001h,004h,004h,008h,008h,000h,000h,0ebh,050h	; 8cbe  ....d..........P
	defb 008h	; 8cce

; ----------------------------------------------------------------------
; DATOS oleadas_que_se_repiten: Las catorce ultimas: al acabarlas se vuelve
;   aqui
;   0x8ccf..0x8d69  (154 bytes)
DATA_oleadas_que_se_repiten:
	defb 000h,000h,004h,004h,008h,008h,003h,004h,0e6h,064h,009h,000h,000h,004h,004h,00ah	; 8ccf  .........d......
	defb 008h,000h,001h,0e6h,064h,009h,000h,000h,004h,004h,00bh,008h,005h,001h,0e6h,064h	; 8cdf  ....d..........d
	defb 009h,000h,000h,004h,004h,00ah,00ch,000h,000h,0e6h,064h,009h,000h,000h,004h,004h	; 8cef  ..........d.....
	defb 00ah,009h,004h,004h,0e6h,064h,009h,000h,000h,003h,006h,00bh,00ch,000h,006h,0e6h	; 8cff  .....d..........
	defb 064h,009h,001h,001h,004h,004h,00ch,00ch,000h,000h,0e6h,050h,009h,000h,000h,004h	; 8d0f  d..........P....
	defb 004h,008h,008h,001h,000h,0dch,064h,009h,000h,000h,004h,004h,00ah,00ah,001h,001h	; 8d1f  ......d.........
	defb 0dch,064h,009h,000h,000h,004h,004h,006h,006h,004h,004h,0dch,064h,009h,000h,000h	; 8d2f  .d..........d...
	defb 004h,004h,008h,008h,000h,005h,0dch,064h,009h,000h,000h,004h,004h,00bh,00bh,004h	; 8d3f  .......d........
	defb 001h,0dch,064h,009h,000h,000h,004h,004h,00ch,00ch,005h,002h,0dch,064h,009h,000h	; 8d4f  ..d..........d..
	defb 000h,004h,004h,00ah,00ah,000h,001h,0dch,064h,009h	; 8d5f  ........d.

; ----------------------------------------------------------------------
; DATOS fin_de_las_oleadas: 78h, el final, y restos
;   0x8d69..0x8d73  (10 bytes)
DATA_fin_de_las_oleadas:
	defb 078h,004h,004h,00ah,00ah,000h,000h,0dch,064h,009h	; 8d69  x.......d.

; ======================================================================
; CODIGO 0x8d73..0x9315  (1442 bytes)
; ======================================================================


una_nave_nueva:
	ld hl,0e800h		;8d73   ; los enemigos: los cuatro del primer grupo
	ld de,0e801h		;8d76   ; los enemigos
	ld bc,0017eh		;8d79   ; vacia todos los enemigos y tiros
	ld (hl),000h		;8d7c   ; los enemigos: los cuatro del primer grupo
	ldir		;8d7e
otra_nave:
	xor a			;8d80
	ld (0ea47h),a		;8d81   ; cuantas vueltas ha dado la musica
	ld (0ea17h),a		;8d84   ; cuantas bombas hay
	ld (0ea18h),a		;8d87   ; una vez si y otra no
	ld (0ea24h),a		;8d8a   ; no lo lee nadie
	ld (0ea14h),a		;8d8d   ; si te han dado
	ld (0ea13h),a		;8d90   ; si el boton estaba apretado
	ld (0ea2ah),a		;8d93   ; si te estan destruyendo
	ld a,0c0h		;8d96   ; por debajo de la pantalla
	ld (0ea0eh),a		;8d98   ; la nave: linea
	ld a,06fh		;8d9b   ; en el centro
	ld (0ea0dh),a		;8d9d   ; la nave: columna
	call naves_de_repuesto		;8da0   ; las naves de repuesto
	ld a,007h		;8da3   ; que voces suenan
	ld e,0beh		;8da5
	call 00093h		;8da7   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,008h		;8daa   ; volumen de la voz A
	ld e,00fh		;8dac
	call 00093h		;8dae   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,005h		;8db1   ; la musica de despegar
	call empieza_musica		;8db3   ; empieza la musica

; ----------------------------------------------------------------------
; ===== CADA VUELTA =====
; ----------------------------------------------------------------------
despega:		; La nave sube desde abajo, y no se puede mover
	call frena		;8db6   ; frena
	call pinta_nave		;8db9   ; pinta la nave, y dispara
	call mueve_y_pinta_tiros		;8dbc   ; mueve y pinta los tiros
	ld b,046h		;8dbf
pausa_1:
	djnz pausa_1		;8dc1
	call frena		;8dc3   ; frena
	call pinta_nave		;8dc6   ; pinta la nave, y dispara
	call mueve_y_pinta_tiros		;8dc9   ; mueve y pinta los tiros
	call mueve_estrellas		;8dcc   ; mueve las estrellas
	ld b,032h		;8dcf
pausa_2:
	djnz pausa_2		;8dd1
	ex af,af'			;8dd3
	inc a			;8dd4
	and 007h		;8dd5   ; un punto cada ocho vueltas
	jr nz,aun_no_toca_subir		;8dd7
	ex af,af'			;8dd9
	ld a,(0ea0eh)		;8dda   ; la nave: linea
	dec a			;8ddd
	ld (0ea0eh),a		;8dde   ; la nave: linea
	cp 0a8h		;8de1   ; hasta su sitio
	jp z,espera_a_la_musica		;8de3
	jp despega		;8de6
aun_no_toca_subir:
	ex af,af'			;8de9
	jp despega		;8dea
espera_a_la_musica:		; Ya se puede mover, pero no sale nadie hasta que acabe la musica
	call frena		;8ded   ; frena
	call mueve_nave		;8df0   ; mueve la nave
	call mueve_y_pinta_tiros		;8df3   ; mueve y pinta los tiros
	ld b,046h		;8df6
pausa_3:
	djnz pausa_3		;8df8
	call frena		;8dfa   ; frena
	call mueve_nave		;8dfd   ; mueve la nave
	call mueve_y_pinta_tiros		;8e00   ; mueve y pinta los tiros
	call mueve_estrellas		;8e03   ; mueve las estrellas
	ld b,032h		;8e06
pausa_4:
	djnz pausa_4		;8e08
	ld a,(0ea47h)		;8e0a   ; cuantas vueltas ha dado la musica
	or a			;8e0d
	jr z,espera_a_la_musica		;8e0e
	call calla_musica		;8e10   ; calla la musica
	jp empieza_oleada		;8e13
oleada:
	call frena		;8e16   ; frena
	call mueve_nave		;8e19   ; mueve la nave
	ld a,(0ea14h)		;8e1c   ; si te han dado
	or a			;8e1f
	jp nz,te_han_dado		;8e20   ; te han dado
	call mueve_y_pinta_tiros		;8e23   ; mueve y pinta los tiros
	call mueve_enemigos		;8e26   ; mueve los enemigos
	call frena		;8e29   ; frena
	call mueve_nave		;8e2c   ; mueve la nave
	ld a,(0ea14h)		;8e2f   ; si te han dado
	or a			;8e32
	jp nz,te_han_dado		;8e33
	call mueve_y_pinta_tiros		;8e36   ; mueve y pinta los tiros
	call mueve_estrellas		;8e39   ; mueve las estrellas
	ld a,(0ea22h)		;8e3c   ; la cuenta de la oleada
	inc a			;8e3f
	and 003h		;8e40   ; cada cuatro vueltas
	ld (0ea22h),a		;8e42   ; la cuenta de la oleada
	jp nz,oleada		;8e45
	ld a,(0ea23h)		;8e48   ; lo que le queda a la oleada
	dec a			;8e4b
	ld (0ea23h),a		;8e4c   ; lo que le queda a la oleada
	jp nz,oleada		;8e4f   ; aun dura
	ld a,001h		;8e52   ; se acabo: que no salgan mas
	ld (0ea0ah),a		;8e54   ; si ya no salen mas del primero
	ld (0ea0bh),a		;8e57   ; si ya no salen mas del segundo
espera_a_que_se_vayan:
	call frena		;8e5a   ; frena
	call mueve_nave		;8e5d   ; mueve la nave
	ld a,(0ea14h)		;8e60   ; si te han dado
	or a			;8e63
	jp nz,te_han_dado		;8e64
	call mueve_y_pinta_tiros		;8e67   ; mueve y pinta los tiros
	call mueve_enemigos		;8e6a   ; mueve los enemigos
	call frena		;8e6d   ; frena
	call mueve_nave		;8e70   ; mueve la nave
	ld a,(0ea14h)		;8e73   ; si te han dado
	or a			;8e76
	jp nz,te_han_dado		;8e77
	call mueve_y_pinta_tiros		;8e7a   ; mueve y pinta los tiros
	call mueve_estrellas		;8e7d   ; mueve las estrellas
	ld hl,0e800h		;8e80   ; los enemigos: los cuatro del primer grupo
	ld a,(hl)			;8e83   ; los enemigos: los cuatro del primer grupo
	or a			;8e84
	jp nz,espera_a_que_se_vayan		;8e85   ; los catorce tienen que haberse ido
	inc l			;8e88
	ld a,(hl)			;8e89
	or a			;8e8a
	jp nz,espera_a_que_se_vayan		;8e8b
	inc l			;8e8e
	ld a,(hl)			;8e8f
	or a			;8e90
	jp nz,espera_a_que_se_vayan		;8e91
	inc l			;8e94
	ld a,(hl)			;8e95
	or a			;8e96
	jp nz,espera_a_que_se_vayan		;8e97
	inc l			;8e9a
	ld a,(hl)			;8e9b
	or a			;8e9c
	jp nz,espera_a_que_se_vayan		;8e9d
	inc l			;8ea0
	ld a,(hl)			;8ea1
	or a			;8ea2
	jp nz,espera_a_que_se_vayan		;8ea3
	inc l			;8ea6
	ld a,(hl)			;8ea7
	or a			;8ea8
	jp nz,espera_a_que_se_vayan		;8ea9
	inc l			;8eac
	ld a,(hl)			;8ead
	or a			;8eae
	jp nz,espera_a_que_se_vayan		;8eaf
	ld hl,0e900h		;8eb2   ; los seis meteoros
	ld a,(hl)			;8eb5   ; los seis meteoros
	or a			;8eb6
	jp nz,espera_a_que_se_vayan		;8eb7
	inc l			;8eba
	ld a,(hl)			;8ebb
	or a			;8ebc
	jp nz,espera_a_que_se_vayan		;8ebd
	inc l			;8ec0
	ld a,(hl)			;8ec1
	or a			;8ec2
	jp nz,espera_a_que_se_vayan		;8ec3
	inc l			;8ec6
	ld a,(hl)			;8ec7
	or a			;8ec8
	jp nz,espera_a_que_se_vayan		;8ec9
	inc l			;8ecc
	ld a,(hl)			;8ecd
	or a			;8ece
	jp nz,espera_a_que_se_vayan		;8ecf
	inc l			;8ed2
	ld a,(hl)			;8ed3
	or a			;8ed4
	jp nz,espera_a_que_se_vayan		;8ed5
	ld hl,(0ea20h)		;8ed8   ; por que oleada va
	ld de,0000bh		;8edb   ; once bytes por oleada
	add hl,de			;8ede
	ld (0ea20h),hl		;8edf   ; por que oleada va
	ld a,(0ea48h)		;8ee2   ; que musica toca
	inc a			;8ee5
	ld (0ea48h),a		;8ee6   ; que musica toca
	cp 003h		;8ee9   ; 0, 1 y 2: suenan la primera, la primera y la segunda
	jr c,empieza_oleada		;8eeb
	xor a			;8eed
	ld (0ea48h),a		;8eee   ; que musica toca
empieza_oleada:
	call calla_ruidos		;8ef1   ; calla los ruidos
	call calla_musica		;8ef4   ; calla la musica
	ld ix,(0ea20h)		;8ef7   ; por que oleada va
	ld a,(ix+007h)		;8efb   ; y el segundo
	cp 006h		;8efe   ; ¿es de meteoros?
	jr nz,lee_la_oleada		;8f00
	ld a,004h		;8f02   ; tienen su musica
	call empieza_musica		;8f04   ; empieza la musica
	ld a,082h		;8f07
	ld (0ea22h),a		;8f09   ; la cuenta de la oleada
un_respiro:
	call frena		;8f0c   ; frena
	call mueve_nave		;8f0f   ; mueve la nave
	ld a,(0ea14h)		;8f12   ; si te han dado
	or a			;8f15
	jp nz,te_han_dado		;8f16
	call mueve_y_pinta_tiros		;8f19   ; mueve y pinta los tiros
	call mueve_enemigos		;8f1c   ; mueve los enemigos
	call frena		;8f1f   ; frena
	call mueve_nave		;8f22   ; mueve la nave
	ld a,(0ea14h)		;8f25   ; si te han dado
	or a			;8f28
	jp nz,te_han_dado		;8f29
	call mueve_y_pinta_tiros		;8f2c   ; mueve y pinta los tiros
	call mueve_estrellas		;8f2f   ; mueve las estrellas
	ld a,(0ea22h)		;8f32   ; la cuenta de la oleada
	dec a			;8f35
	ld (0ea22h),a		;8f36   ; la cuenta de la oleada
	jr nz,un_respiro		;8f39
lee_la_oleada:
	xor a			;8f3b
	ld ix,(0ea20h)		;8f3c   ; por que oleada va
	ld (0ea1ch),a		;8f40   ; lo que vale cada uno del primer grupo
	ld (0ea1eh),a		;8f43   ; lo que vale cada uno del segundo
	ld (0ea2ah),a		;8f46   ; si te estan destruyendo
	ld hl,01b00h		;8f49   ; sprite 0
	ld a,0c0h		;8f4c   ; linea 192: fuera de la pantalla
	ld bc,00080h		;8f4e   ; quita todos los sprites
	call 00056h		;8f51   ; BIOS FILVRM - Fills VRAM with value
	ld a,(ix+008h)		;8f54   ; lo poco que disparan
	ld (0ea1fh),a		;8f57   ; lo poco que disparan: cuanto mas bajo, mas
	ld a,(ix+000h)		;8f5a   ; la oleada: si el primer grupo no sale
	cp 078h		;8f5d   ; no hay mas
	jp z,vuelve_a_la_treinta_y_seis		;8f5f
	ld (0ea0ah),a		;8f62   ; si ya no salen mas del primero
	ld a,(ix+001h)		;8f65   ; si el segundo no sale
	ld (0ea0bh),a		;8f68   ; si ya no salen mas del segundo
	ld a,(ix+002h)		;8f6b   ; cuantos del primero
	ld (0ea06h),a		;8f6e   ; cuantos enemigos del primer grupo
	ld a,(ix+003h)		;8f71   ; cuantos del segundo
	ld (0ea07h),a		;8f74   ; cuantos del segundo
	ld a,(ix+004h)		;8f77   ; lo que vale cada uno del primero
	ld (0ea1bh),a		;8f7a   ; lo que vale cada uno del primer grupo
	ld a,(ix+005h)		;8f7d   ; y del segundo
	ld (0ea1dh),a		;8f80   ; lo que vale cada uno del segundo
	ld a,(ix+006h)		;8f83   ; de que clase es el primero
	call clase_de_enemigo		;8f86   ; los dibujos y la rutina de esa clase
	ld (0ea00h),hl		;8f89   ; la rutina del primer grupo
	ex de,hl			;8f8c
	ld de,03800h		;8f8d   ; en los dibujos de los sprites
	ld bc,00100h		;8f90   ; los ocho dibujos de su clase
	call 0005ch		;8f93   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld a,(ix+007h)		;8f96   ; y el segundo
	call clase_de_enemigo		;8f99   ; los dibujos y la rutina de esa clase
	ld (0ea02h),hl		;8f9c   ; la del segundo
	ex de,hl			;8f9f
	ld de,03900h		;8fa0   ; en los dibujos de los sprites
	ld bc,00100h		;8fa3
	call 0005ch		;8fa6   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld a,(ix+009h)		;8fa9   ; lo que dura
	ld (0ea23h),a		;8fac   ; lo que le queda a la oleada
	xor a			;8faf
	ld (0ea08h),a		;8fb0   ; lo que falta para que salga otro del primero
	ld (0ea09h),a		;8fb3   ; lo que falta para que salga otro del segundo
	ld (0ea14h),a		;8fb6   ; si te han dado
	ld (0ea13h),a		;8fb9   ; si el boton estaba apretado
	ld a,(ix+00ah)		;8fbc   ; lo que se hacen invisibles
	ld (0ea0ch),a		;8fbf   ; lo que se hacen invisibles
	ld a,(ix+007h)		;8fc2   ; y el segundo
	cp 006h		;8fc5
	jp z,oleada		;8fc7
	ld a,(0ea48h)		;8fca   ; que musica toca
	call empieza_musica		;8fcd   ; empieza la musica
	jp oleada		;8fd0
clase_de_enemigo:		; Devuelve en HL su rutina, y en DE sus dibujos
	cp 001h		;8fd3
	jr c,es_sprizer		;8fd5   ; 0
	jr z,es_snowper		;8fd7   ; 1
	cp 003h		;8fd9
	jr c,es_bombet		;8fdb   ; 2
	jr z,es_lemik		;8fdd   ; 3
	cp 005h		;8fdf
	jr c,es_wonzak		;8fe1   ; 4
	jr z,es_striker		;8fe3   ; 5
	jp es_filex		;8fe5   ; 6
es_sprizer:
	ld hl,0955bh		;8fe8
	ld de,0b800h		;8feb   ; dibujos sprizer
	ret			;8fee
es_snowper:
	ld hl,0973dh		;8fef
	ld de,0b900h		;8ff2   ; dibujos snowper
	ret			;8ff5
es_bombet:
	ld hl,09911h		;8ff6
	ld de,0ba00h		;8ff9   ; dibujos bombet
	ret			;8ffc
es_lemik:
	ld hl,099deh		;8ffd
	ld de,0bb00h		;9000   ; dibujos lemik
	ret			;9003
es_wonzak:
	ld hl,09b0eh		;9004
	ld de,0bc00h		;9007   ; dibujos wonzak
	ret			;900a
es_striker:
	ld hl,09c4bh		;900b
	ld de,0bd00h		;900e   ; dibujos striker
	ret			;9011
es_filex:
	ld hl,09db8h		;9012
	ld de,0be00h		;9015   ; dibujos filex
	ret			;9018
vuelve_a_la_treinta_y_seis:
	ld hl,08ccfh		;9019   ; oleadas que se repiten
	ld (0ea20h),hl		;901c   ; por que oleada va
	jp empieza_oleada		;901f
te_han_dado:
	ld a,001h		;9022   ; que no salga nadie mas
	ld (0ea0ah),a		;9024   ; si ya no salen mas del primero
	ld (0ea0bh),a		;9027   ; si ya no salen mas del segundo
	ld (0ea2ah),a		;902a   ; si te estan destruyendo
	call calla_musica		;902d   ; calla la musica
	ld a,030h		;9030   ; cuarenta y ocho pasos
un_paso_del_desastre:
	ex af,af'			;9032
	call frena		;9033   ; frena
	call mueve_nave		;9036   ; mueve la nave
	call mueve_y_pinta_tiros		;9039   ; mueve y pinta los tiros
	call mueve_enemigos		;903c   ; mueve los enemigos
	call frena		;903f   ; frena
	call mueve_nave		;9042   ; mueve la nave
	call mueve_estrellas		;9045   ; mueve las estrellas
	ex af,af'			;9048
	ld c,a			;9049
	and 00dh		;904a   ; el ruido va cambiando
	add a,012h		;904c
	ld e,a			;904e
	ld a,006h		;904f   ; periodo del ruido
	call 00093h		;9051   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,089h		;9054
	ld a,007h		;9056   ; que voces suenan, y cual lleva ruido
	call 00093h		;9058   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00ah		;905b   ; volumen de la voz C
	ld e,00fh		;905d
	call 00093h		;905f   ; BIOS WRTPSG - Writes data to PSG-register
	xor a			;9062
	ld (0ea28h),a		;9063   ; que ruido suena: 1, disparo; 2, explosion
	ld a,004h		;9066   ; tono de la voz C, parte fina
	ld e,a			;9068
	call 00093h		;9069   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,002h		;906c   ; tono de la voz B, parte fina
	ld e,000h		;906e
	call 00093h		;9070   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,c			;9073
	and 007h		;9074
	ld e,a			;9076
	ld a,005h		;9077
	call 00093h		;9079   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,c			;907c
	and 004h		;907d
	ld e,a			;907f
	ld a,003h		;9080   ; tono de la voz B, parte gruesa
	call 00093h		;9082   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,c			;9085
	and 00fh		;9086
	or 003h		;9088
	ld e,a			;908a
	ld a,009h		;908b   ; volumen de la voz B
	call 00093h		;908d   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,c			;9090
	dec a			;9091
	jr nz,un_paso_del_desastre		;9092
	ld a,00ah		;9094   ; volumen de la voz C
	ld e,000h		;9096
	call 00093h		;9098   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,009h		;909b   ; volumen de la voz B
	ld e,000h		;909d
	call 00093h		;909f   ; BIOS WRTPSG - Writes data to PSG-register
	ld hl,01b00h		;90a2   ; sprite 0
	ld a,0c0h		;90a5   ; linea 192: fuera de la pantalla
	call 0004dh		;90a7   ; BIOS WRTVRM - Writes data in VRAM
	ld l,004h		;90aa
	ld a,0c0h		;90ac   ; linea 192: fuera de la pantalla
	call 0004dh		;90ae   ; BIOS WRTVRM - Writes data in VRAM
espera_a_que_no_quede_nadie:
	call mueve_y_pinta_tiros		;90b1   ; mueve y pinta los tiros
	call mueve_enemigos		;90b4   ; mueve los enemigos
	call frena		;90b7   ; frena
	call mueve_y_pinta_tiros		;90ba   ; mueve y pinta los tiros
	call mueve_estrellas		;90bd   ; mueve las estrellas
	ld hl,0e800h		;90c0   ; los enemigos: los cuatro del primer grupo
	ld a,(hl)			;90c3   ; los enemigos: los cuatro del primer grupo
	or a			;90c4
	jp nz,espera_a_que_no_quede_nadie		;90c5
	inc l			;90c8
	ld a,(hl)			;90c9
	or a			;90ca
	jp nz,espera_a_que_no_quede_nadie		;90cb
	inc l			;90ce
	ld a,(hl)			;90cf
	or a			;90d0
	jp nz,espera_a_que_no_quede_nadie		;90d1
	inc l			;90d4
	ld a,(hl)			;90d5
	or a			;90d6
	jp nz,espera_a_que_no_quede_nadie		;90d7
	inc l			;90da
	ld a,(hl)			;90db
	or a			;90dc
	jp nz,espera_a_que_no_quede_nadie		;90dd
	inc l			;90e0
	ld a,(hl)			;90e1
	or a			;90e2
	jp nz,espera_a_que_no_quede_nadie		;90e3
	inc l			;90e6
	ld a,(hl)			;90e7
	or a			;90e8
	jp nz,espera_a_que_no_quede_nadie		;90e9
	inc l			;90ec
	ld a,(hl)			;90ed
	or a			;90ee
	jp nz,espera_a_que_no_quede_nadie		;90ef
	ld hl,0e900h		;90f2   ; los seis meteoros
	ld a,(hl)			;90f5   ; los seis meteoros
	or a			;90f6
	jp nz,espera_a_que_no_quede_nadie		;90f7
	inc l			;90fa
	ld a,(hl)			;90fb
	or a			;90fc
	jp nz,espera_a_que_no_quede_nadie		;90fd
	inc l			;9100
	ld a,(hl)			;9101
	or a			;9102
	jp nz,espera_a_que_no_quede_nadie		;9103
	inc l			;9106
	ld a,(hl)			;9107
	or a			;9108
	jp nz,espera_a_que_no_quede_nadie		;9109
	inc l			;910c
	ld a,(hl)			;910d
	or a			;910e
	jp nz,espera_a_que_no_quede_nadie		;910f
	inc l			;9112
	ld a,(hl)			;9113
	or a			;9114
	jp nz,espera_a_que_no_quede_nadie		;9115
	ld hl,0e882h		;9118   ; las ocho bombas
	ld a,(hl)			;911b   ; las ocho bombas
	or a			;911c
	jp nz,espera_a_que_no_quede_nadie		;911d
	inc l			;9120
	ld a,(hl)			;9121
	or a			;9122
	jp nz,espera_a_que_no_quede_nadie		;9123
	inc l			;9126
	ld a,(hl)			;9127
	or a			;9128
	jp nz,espera_a_que_no_quede_nadie		;9129
	inc l			;912c
	ld a,(hl)			;912d
	or a			;912e
	jp nz,espera_a_que_no_quede_nadie		;912f
	inc l			;9132
	ld a,(hl)			;9133
	or a			;9134
	jp nz,espera_a_que_no_quede_nadie		;9135
	inc l			;9138
	ld a,(hl)			;9139
	or a			;913a
	jp nz,espera_a_que_no_quede_nadie		;913b
	inc l			;913e
	ld a,(hl)			;913f
	or a			;9140
	jp nz,espera_a_que_no_quede_nadie		;9141
	inc l			;9144
	ld a,(hl)			;9145
	or a			;9146
	jp nz,espera_a_que_no_quede_nadie		;9147
	ld a,014h		;914a
un_respiro_mas:
	ex af,af'			;914c
	call frena		;914d   ; frena
	call mueve_y_pinta_tiros		;9150   ; mueve y pinta los tiros
	call mueve_enemigos		;9153   ; mueve los enemigos
	call mueve_y_pinta_tiros		;9156   ; mueve y pinta los tiros
	call mueve_estrellas		;9159   ; mueve las estrellas
	ex af,af'			;915c
	dec a			;915d
	jr nz,un_respiro_mas		;915e
	ld a,007h		;9160   ; que voces suenan, y cual lleva ruido
	ld e,0bfh		;9162
	call 00093h		;9164   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,(0ea19h)		;9167   ; las naves de repuesto
	or a			;916a
	ret z			;916b   ; era la ultima: al BASIC
	dec a			;916c
	ld (0ea19h),a		;916d   ; las naves de repuesto
	jp otra_nave		;9170
valores_del_principio:
	call a_cero		;9173   ; a cero
	call coloca_estrellas		;9176   ; coloca las estrellas
	xor a			;9179
	ld (0ea1ah),a		;917a   ; una vez si y otra no, para las estrellas
	ld hl,0acdfh		;917d   ; dibujos de la nave
	ld de,03a00h		;9180   ; en los dibujos de los sprites
	ld bc,003a0h		;9183   ; veintinueve sprites: los ultimos son basura
	call 0005ch		;9186   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,00048h		;9189
	ld ix,08b35h		;918c   ; texto score
	call letrero		;9190   ; un letrero
	ld a,004h		;9193   ; cuatro naves de repuesto
	ld (0ea19h),a		;9195   ; las naves de repuesto
	ld hl,00000h		;9198
	ld (0ea15h),hl		;919b   ; los puntos, de cien en cien
	ld hl,08b4eh		;919e   ; oleadas
	ld (0ea20h),hl		;91a1   ; por que oleada va
	xor a			;91a4
	ld (0ea24h),a		;91a5   ; no lo lee nadie
	ret			;91a8
prepara_demo:
	call valores_del_principio		;91a9   ; los valores del principio
	ld hl,02000h		;91ac   ; en los colores de los caracteres
	ld bc,01800h		;91af
	ld a,0f4h		;91b2   ; blanco sobre azul
	call 00056h		;91b4   ; BIOS FILVRM - Fills VRAM with value
	ld hl,0e800h		;91b7   ; los enemigos: los cuatro del primer grupo
	ld de,0e801h		;91ba   ; los enemigos
	ld bc,0017eh		;91bd
	ld (hl),000h		;91c0   ; los enemigos: los cuatro del primer grupo
	ldir		;91c2
	ld a,0a8h		;91c4
	ld (0ea0eh),a		;91c6   ; la nave: linea
	ld a,06fh		;91c9
	ld (0ea0dh),a		;91cb   ; la nave: columna
	ld a,0e6h		;91ce
	ld (0ea1fh),a		;91d0   ; lo poco que disparan: cuanto mas bajo, mas
	xor a			;91d3
	ld (0ea0ah),a		;91d4   ; si ya no salen mas del primero
	ld (0ea0bh),a		;91d7   ; si ya no salen mas del segundo
	ld a,004h		;91da
	ld (0ea06h),a		;91dc   ; cuantos enemigos del primer grupo
	xor a			;91df
	call clase_de_enemigo		;91e0   ; los dibujos y la rutina de esa clase
	ld (0ea00h),hl		;91e3   ; la rutina del primer grupo
	ex de,hl			;91e6
	ld de,03800h		;91e7   ; en los dibujos de los sprites
	ld bc,00100h		;91ea
	call 0005ch		;91ed   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld a,005h		;91f0
	call clase_de_enemigo		;91f2   ; los dibujos y la rutina de esa clase
	ld (0ea02h),hl		;91f5   ; la del segundo
	ex de,hl			;91f8
	ld de,03900h		;91f9   ; en los dibujos de los sprites
	ld bc,00100h		;91fc
	call 0005ch		;91ff   ; BIOS LDIRVM - Block transfers to VRAM from memory
	xor a			;9202
	call empieza_musica		;9203   ; empieza la musica
	ret			;9206
una_vuelta_de_demo:
	ld (0ea14h),a		;9207   ; si te han dado
	call pinta_nave		;920a   ; pinta la nave, y dispara
	call mueve_y_pinta_tiros		;920d   ; mueve y pinta los tiros
	call mueve_enemigos		;9210   ; mueve los enemigos
	call frena		;9213   ; frena
	call frena		;9216   ; frena
	ld (0ea14h),a		;9219   ; si te han dado
	call pinta_nave		;921c   ; pinta la nave, y dispara
	call mueve_y_pinta_tiros		;921f   ; mueve y pinta los tiros
	call mueve_enemigos		;9222   ; mueve los enemigos
	call mueve_estrellas		;9225   ; mueve las estrellas
	ret			;9228

; ----------------------------------------------------------------------
; ===== LA NAVE =====
; ----------------------------------------------------------------------
mueve_nave:
	ld a,(0ea2ah)		;9229   ; si te estan destruyendo
	or a			;922c
	jp nz,nave_deshecha		;922d   ; se esta deshaciendo
	call 000d5h		;9230   ; BIOS GTSTCK - Returns the joystick status
	or a			;9233
	jr nz,segun_la_palanca		;9234
	inc a			;9236   ; el joystick, si no se tocan los cursores
	call 000d5h		;9237   ; BIOS GTSTCK - Returns the joystick status
segun_la_palanca:
	add a,a			;923a   ; dos bytes por direccion
	ld hl,09315h		;923b   ; pasos de la nave
	ld e,a			;923e
	ld d,000h		;923f
	add hl,de			;9241
	ld bc,0ea0dh		;9242   ; la nave: columna
	ld a,(bc)			;9245
	add a,(hl)			;9246
	cp 0e1h		;9247   ; los bordes
	jr nc,mueve_de_alto		;9249
	cp 018h		;924b
	jr c,mueve_de_alto		;924d
	ld (bc),a			;924f
mueve_de_alto:
	ld a,(0ea0eh)		;9250   ; la nave: linea
	inc hl			;9253
	add a,(hl)			;9254
	cp 0a9h		;9255   ; solo por la parte de abajo
	jr nc,pinta_nave		;9257
	cp 06eh		;9259
	jr c,pinta_nave		;925b
	ld (0ea0eh),a		;925d   ; la nave: linea
pinta_nave:
	ld bc,0ea0dh		;9260   ; la nave: columna
	ld hl,01b00h		;9263   ; sprite 0
	ld a,(0ea0eh)		;9266   ; la nave: linea
	call 0004dh		;9269   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;926c
	ld a,(bc)			;926d
	call 0004dh		;926e   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9271
	ld a,040h		;9272   ; el casco
	call 0004dh		;9274   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9277
	ld a,00fh		;9278
	call 0004dh		;927a   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;927d
	ld a,(0ea0eh)		;927e   ; la nave: linea
	call 0004dh		;9281   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9284
	ld a,(bc)			;9285
	call 0004dh		;9286   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9289
	ld a,044h		;928a   ; las alas
	call 0004dh		;928c   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;928f
	ld a,006h		;9290
	call 0004dh		;9292   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9295
	ld a,(0ea0eh)		;9296   ; la nave: linea
	add a,010h		;9299   ; y debajo, la llama
	call 0004dh		;929b   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;929e
	ld a,(0ea0dh)		;929f   ; la nave: columna
	call 0004dh		;92a2   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;92a5
	ld a,r		;92a6   ; el registro R cambia con cada instruccion
	and 003h		;92a8   ; un dibujo al azar de cuatro
	add a,012h		;92aa
	add a,a			;92ac
	add a,a			;92ad
	call 0004dh		;92ae   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;92b1
	ld a,009h		;92b2
	call 0004dh		;92b4   ; BIOS WRTVRM - Writes data in VRAM
	call mira_si_te_dan		;92b7   ; mira si te dan
	ld a,(0ea81h)		;92ba   ; si es la demostracion: 0, no
	or a			;92bd
	ret nz			;92be   ; en la demostracion no se dispara
	ld a,(0ea26h)		;92bf   ; la cuenta del disparo seguido
	inc a			;92c2
	and 00fh		;92c3
	ld (0ea26h),a		;92c5   ; la cuenta del disparo seguido
	xor a			;92c8
	call 000d8h		;92c9   ; BIOS GTTRIG - Returns current trigger status
	or a			;92cc
	jr nz,boton		;92cd
	inc a			;92cf
	call 000d8h		;92d0   ; BIOS GTTRIG - Returns current trigger status
	or a			;92d3
	jr nz,boton		;92d4
	ld (0ea13h),a		;92d6   ; si el boton estaba apretado
	ret			;92d9
boton:
	ld a,(0ea13h)		;92da   ; si el boton estaba apretado
	or a			;92dd
	jp nz,disparo_seguido		;92de   ; lo sigue apretando
dispara:
	ld ix,0e880h		;92e1   ; los dos tiros tuyos
	ld b,002h		;92e5   ; solo caben dos tiros
busca_tiro:
	ld a,(ix+000h)		;92e7   ; el tiro: si esta
	or a			;92ea
	jr z,sale_el_tiro		;92eb
	inc ix		;92ed
	djnz busca_tiro		;92ef
	ret			;92f1
sale_el_tiro:
	ld (ix+000h),002h		;92f2   ; el tiro: si esta
	ld a,(0ea0dh)		;92f6   ; la nave: columna
	add a,007h		;92f9
	ld (ix+010h),a		;92fb   ; su columna
	ld a,(0ea0eh)		;92fe   ; la nave: linea
	and 0f8h		;9301   ; de ocho en ocho lineas
	ld (ix+020h),a		;9303   ; su linea
	ld (0ea13h),a		;9306   ; si el boton estaba apretado
	call ruido_disparo		;9309   ; el ruido del disparo
	ret			;930c
disparo_seguido:
	ld a,(0ea26h)		;930d   ; la cuenta del disparo seguido
	or a			;9310
	ret nz			;9311   ; uno de cada dieciseis
	jp dispara		;9312

; ----------------------------------------------------------------------
; DATOS pasos_de_la_nave: Lo que se mueve segun la palanca: de lado y de alto
;   0x9315..0x9327  (18 bytes)
DATA_pasos_de_la_nave:
	defb 000h,000h,000h,0feh,002h,0feh,002h,000h,002h,002h,000h,002h,0feh,002h,0feh,000h	; 9315  ................
	defb 0feh,0feh	; 9325

; ======================================================================
; CODIGO 0x9327..0x93ef  (200 bytes)
; ======================================================================


nave_deshecha:		; Dos sprites que tiemblan, de cualquier color
	ld hl,01b00h		;9327   ; sprite 0
	ld a,(0ea0eh)		;932a   ; la nave: linea
	call 0004dh		;932d   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9330
	ld a,(0ea0dh)		;9331   ; la nave: columna
	dec a			;9334
	call 0004dh		;9335   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9338
	ex af,af'			;9339
	ld c,a			;933a
	ex af,af'			;933b
	ld a,c			;933c
	add a,054h		;933d
	ld c,a			;933f
	call 0004dh		;9340   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9343
	ld a,r		;9344   ; el registro R cambia con cada instruccion
	and 00fh		;9346
	call 0004dh		;9348   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;934b
	ld a,(0ea0eh)		;934c   ; la nave: linea
	call 0004dh		;934f   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9352
	ld a,(0ea0dh)		;9353   ; la nave: columna
	inc a			;9356
	call 0004dh		;9357   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;935a
	ld a,c			;935b
	call 0004dh		;935c   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;935f
	ld a,r		;9360   ; el registro R cambia con cada instruccion
	and 00fh		;9362
	call 0004dh		;9364   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9367
	ld a,0c0h		;9368   ; linea 192: fuera de la pantalla
	call 0004dh		;936a   ; BIOS WRTVRM - Writes data in VRAM
	ret			;936d

; ----------------------------------------------------------------------
; ===== LOS TIROS Y LAS BOMBAS =====
; ----------------------------------------------------------------------
borra_tiros:
	ld ix,0e880h		;936e   ; los dos tiros tuyos
	ld c,00ah		;9372   ; los dos tuyos y las ocho bombas
borra_uno:
	ld a,(ix+000h)		;9374   ; el tiro: si esta
	or a			;9377
	jp nz,borra_su_caracter		;9378
el_siguiente_tiro:
	inc ix		;937b
	dec c			;937d
	jp nz,borra_uno		;937e
	ret			;9381
borra_su_caracter:
	ld b,006h		;9382
	ld l,(ix+030h)		;9384   ; donde se pinto, parte baja
	ld h,(ix+040h)		;9387   ; donde se pinto, parte alta
borra_una_linea:
	xor a			;938a
	call 0004dh		;938b   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;938e
	djnz borra_una_linea		;938f
	jp el_siguiente_tiro		;9391
pinta_tiros:
	ld ix,0e880h		;9394   ; los dos tiros tuyos
	ld b,00ah		;9398
pinta_uno:
	exx			;939a
	ld a,(ix+000h)		;939b   ; el tiro: si esta
	or a			;939e
	jp nz,donde_cae		;939f
	ld c,050h		;93a2   ; para tardar lo mismo que si lo hubiera
frena_un_poco:
	dec c			;93a4
	jr nz,frena_un_poco		;93a5
pinta_el_siguiente:
	inc ix		;93a7
	exx			;93a9
	djnz pinta_uno		;93aa
	ei			;93ac
	ret			;93ad
donde_cae:
	ld a,(ix+010h)		;93ae   ; su columna
	and 007h		;93b1   ; el punto dentro del caracter
	ld e,a			;93b3
	ld d,000h		;93b4
	ld hl,093efh		;93b6   ; dibujo del tiro
	add hl,de			;93b9
	ld c,(hl)			;93ba
	ld a,(ix+010h)		;93bb   ; su columna
	and 0f8h		;93be
	ld l,a			;93c0
	ld a,(ix+020h)		;93c1   ; su linea
	and 007h		;93c4
	add a,l			;93c6
	ld l,a			;93c7
	ld h,(ix+020h)		;93c8   ; su linea
	srl h		;93cb   ; entre ocho, la fila
	srl h		;93cd
	srl h		;93cf
	ld (ix+030h),l		;93d1   ; donde se pinto, parte baja
	ld (ix+040h),h		;93d4   ; donde se pinto, parte alta
	exx			;93d7
	ld a,b			;93d8
	exx			;93d9
	ld b,004h		;93da   ; las bombas, cuatro lineas
	cp 009h		;93dc
	jr c,pinta_una_linea		;93de
	ld b,006h		;93e0   ; los tuyos, seis
pinta_una_linea:
	call 0004ah		;93e2   ; BIOS RDVRM - Reads the content of VRAM
	or c			;93e5   ; sin borrar las estrellas
	call 0004dh		;93e6   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;93e9
	djnz pinta_una_linea		;93ea
	jp pinta_el_siguiente		;93ec

; ----------------------------------------------------------------------
; DATOS dibujo_del_tiro: Los dos puntos del tiro, segun donde caiga dentro del
;   caracter
;   0x93ef..0x93f7  (8 bytes)
DATA_dibujo_del_tiro:
	defb 0c0h,0c0h,030h,030h,00ch,00ch,003h,003h	; 93ef  ..00....

; ======================================================================
; CODIGO 0x93f7..0x9554  (349 bytes)
; ======================================================================


mueve_y_pinta_tiros:
	call sigue_el_ruido		;93f7   ; sigue el ruido
	call borra_tiros		;93fa   ; borra los tiros
	call mueve_bombas		;93fd   ; mueve las bombas
	jp mueve_los_tuyos		;9400
mueve_bombas:		; Una vuelta si y otra no
	ld a,(0ea18h)		;9403   ; una vez si y otra no
	inc a			;9406
	and 001h		;9407
	ld (0ea18h),a		;9409   ; una vez si y otra no
	ret z			;940c
	ld ix,0e882h		;940d   ; las ocho bombas
	ld b,008h		;9411
una_bomba:
	ld a,(ix+000h)		;9413   ; el tiro: si esta
	or a			;9416
	jp nz,baja_la_bomba		;9417
otra_bomba:
	inc ix		;941a
	djnz una_bomba		;941c
	ret			;941e
baja_la_bomba:
	ld a,(ix+020h)		;941f   ; su linea
	add a,004h		;9422   ; cuatro puntos cada vez
	cp 0bdh		;9424
	ld (ix+020h),a		;9426   ; su linea
	jr nc,bomba_fuera		;9429
	ld a,(ix+010h)		;942b   ; su columna
	add a,(ix+050h)		;942e   ; hacia que lado va
	cp 004h		;9431
	jr c,bomba_fuera		;9433
	ld (ix+010h),a		;9435   ; su columna
	jp otra_bomba		;9438
bomba_fuera:
	ld hl,0ea17h		;943b   ; cuantas bombas hay
	dec (hl)			;943e   ; cuantas bombas hay
	ld (ix+000h),000h		;943f   ; el tiro: si esta
	jp otra_bomba		;9443
mueve_los_tuyos:
	ld b,002h		;9446
	ld ix,0e880h		;9448   ; los dos tiros tuyos
uno_tuyo:
	ld a,(ix+000h)		;944c   ; el tiro: si esta
	or a			;944f
	jp nz,sube_el_tiro		;9450
el_otro_tuyo:
	inc ix		;9453
	djnz uno_tuyo		;9455
	jp pinta_tiros		;9457
sube_el_tiro:
	ld a,(ix+020h)		;945a   ; su linea
	sub 008h		;945d
	ld (ix+020h),a		;945f   ; su linea
	cp 008h		;9462
	jr c,tiro_fuera		;9464
	ld iy,0e800h		;9466   ; los enemigos: los cuatro del primer grupo
	ld c,008h		;946a
mira_un_enemigo:
	ld a,(iy+000h)		;946c   ; el enemigo: 0, no esta; 1, estalla; FFh, vuela
	cp 004h		;946f   ; 0 no hay, 1 a 3 ya estalla
	jr nc,le_ha_dado		;9471
mira_otro_enemigo:
	inc iy		;9473
	dec c			;9475
	jp nz,mira_un_enemigo		;9476
	jp el_otro_tuyo		;9479
tiro_fuera:
	ld (ix+000h),000h		;947c   ; el tiro: si esta
	jp el_otro_tuyo		;9480
le_ha_dado:		; Un cuadro de dieciseis por dieciseis
	ld a,(ix+020h)		;9483   ; su linea
	cp (iy+010h)		;9486   ; su linea
	jp c,mira_otro_enemigo		;9489
	sub 010h		;948c
	jp c,mira_otro_enemigo		;948e
	cp (iy+010h)		;9491   ; su linea
	jp nc,mira_otro_enemigo		;9494
	ld a,(ix+010h)		;9497   ; su columna
	cp (iy+008h)		;949a   ; su columna
	jp c,mira_otro_enemigo		;949d
	sub 010h		;94a0
	jp c,mira_otro_enemigo		;94a2
	cp (iy+008h)		;94a5   ; su columna
	jp nc,mira_otro_enemigo		;94a8
	ld a,c			;94ab
	cp 005h		;94ac   ; los cuatro primeros son de un grupo
	jr c,del_segundo_grupo		;94ae
	ld de,(0ea1bh)		;94b0   ; lo que vale cada uno del primer grupo
suma_puntos:
	ld hl,(0ea15h)		;94b4   ; los puntos, de cien en cien
	add hl,de			;94b7
	ld (0ea15h),hl		;94b8   ; los puntos, de cien en cien
	ld (iy+000h),001h		;94bb   ; empieza a estallar
	ld (iy+018h),00dh		;94bf   ; trece pasos
	ld (ix+000h),000h		;94c3   ; el tiro: si esta
	push ix		;94c7
	call escribe_los_puntos		;94c9   ; los puntos en la pantalla
	pop ix		;94cc
	call ruido_explosion		;94ce   ; el ruido de la explosion
	jp mira_otro_enemigo		;94d1
del_segundo_grupo:
	ld de,(0ea1dh)		;94d4   ; lo que vale cada uno del segundo
	jp suma_puntos		;94d8

; ----------------------------------------------------------------------
; ===== LOS ENEMIGOS =====
; ----------------------------------------------------------------------
mueve_enemigos:
	xor a			;94db
	ld (0ea29h),a		;94dc   ; si alguno esta estallando
	call primer_grupo		;94df   ; los dos grupos
	ld a,(0ea29h)		;94e2   ; si alguno esta estallando
	or a			;94e5
	ret nz			;94e6   ; aun suena alguna explosion
	ld a,(0ea28h)		;94e7   ; que ruido suena: 1, disparo; 2, explosion
	cp 001h		;94ea
	ret z			;94ec
	call calla_ruidos		;94ed   ; calla los ruidos
	ret			;94f0
primer_grupo:		; Empuja 951F y salta a la rutina de su clase
	ld hl,(0ea00h)		;94f1   ; la rutina del primer grupo
	ld ix,0e800h		;94f4   ; los enemigos: los cuatro del primer grupo
	xor a			;94f8
	ld (0ea04h),a		;94f9   ; desde que dibujo van los de este grupo
	ld a,002h		;94fc   ; sprites 3 a 6
	ld (0ea05h),a		;94fe   ; desde que sprite
	ld de,segundo_grupo		;9501
	ld a,(0ea08h)		;9504   ; lo que falta para que salga otro del primero
	or a			;9507
	jr z,salta_a_su_rutina		;9508
	dec a			;950a
	ld (0ea08h),a		;950b   ; lo que falta para que salga otro del primero
salta_a_su_rutina:
	push de			;950e
	ld (0ea10h),a		;950f   ; lo que falta para que salga otro de este grupo
	ld a,(0ea06h)		;9512   ; cuantos enemigos del primer grupo
	ld (0ea12h),a		;9515   ; cuantos de este
	ld a,(0ea0ah)		;9518   ; si ya no salen mas del primero
	ld (0ea11h),a		;951b   ; si ya no salen mas de este
	jp (hl)			;951e
segundo_grupo:
	ld hl,(0ea02h)		;951f   ; la del segundo
	ld a,(0ea10h)		;9522   ; lo que falta para que salga otro de este grupo
	ld (0ea08h),a		;9525   ; lo que falta para que salga otro del primero
	ld a,(0ea09h)		;9528   ; lo que falta para que salga otro del segundo
	or a			;952b
	jr z,salta_a_la_otra_rutina		;952c
	dec a			;952e
	ld (0ea09h),a		;952f   ; lo que falta para que salga otro del segundo
salta_a_la_otra_rutina:
	ld (0ea10h),a		;9532   ; lo que falta para que salga otro de este grupo
	ld a,020h		;9535
	ld (0ea04h),a		;9537   ; desde que dibujo van los de este grupo
	ld a,006h		;953a   ; sprites 7 a 10
	ld (0ea05h),a		;953c   ; desde que sprite
	ld ix,0e804h		;953f   ; los cuatro del segundo grupo
	ld de,09554h		;9543   ; resto 2
	ld a,(0ea07h)		;9546   ; cuantos del segundo
	ld (0ea12h),a		;9549   ; cuantos de este
	ld a,(0ea0bh)		;954c   ; si ya no salen mas del segundo
	ld (0ea11h),a		;954f   ; si ya no salen mas de este
	push de			;9552
	jp (hl)			;9553

; ----------------------------------------------------------------------
; DATOS resto_2: Codigo al que no llega nadie
;   0x9554..0x955b  (7 bytes)
DATA_resto_2:
	defb 03ah,010h,0eah,032h,009h,0eah,0c9h	; 9554

; ======================================================================
; CODIGO 0x955b..0x9abe  (1379 bytes)
; ======================================================================


sprizer:		; Baja haciendo curvas y, al ponerse en tu columna, suelta dos bombas y se lanza
	ld a,(0ea12h)		;955b   ; cuantos de este
	ld b,a			;955e
un_sprizer:
	ld a,(ix+000h)		;955f   ; el enemigo: 0, no esta; 1, estalla; FFh, vuela
	cp 001h		;9562
	jr c,sale_un_sprizer		;9564
	jp nz,vuela_un_sprizer		;9566
	call estalla		;9569   ; un paso de la explosion
otro_sprizer:
	inc ix		;956c
	djnz un_sprizer		;956e
	ret			;9570
sale_un_sprizer:
	ld a,(0ea11h)		;9571   ; si ya no salen mas de este
	or a			;9574
	jr nz,otro_sprizer		;9575
	ld a,(0ea10h)		;9577   ; lo que falta para que salga otro de este grupo
	or a			;957a
	jr nz,otro_sprizer		;957b
	ld a,r		;957d   ; el registro R cambia con cada instruccion
	ld c,a			;957f
	ld a,(0ea0fh)		;9580   ; el numero al azar
	add a,c			;9583
	ld (0ea0fh),a		;9584   ; el numero al azar
	and 007h		;9587   ; una de cada ocho veces
	jr nz,otro_sprizer		;9589
	ld a,014h		;958b   ; y hasta dentro de veinte vueltas, no sale otro
	ld (0ea10h),a		;958d   ; lo que falta para que salga otro de este grupo
	ld (ix+010h),0f1h		;9590   ; su linea
	ld (ix+000h),0ffh		;9594   ; el enemigo: 0, no esta; 1, estalla; FFh, vuela
	ld (ix+028h),000h		;9598   ; por que paso
	ld (ix+020h),000h		;959c   ; en que fase va
	ld (ix+030h),000h		;95a0   ; su dibujo
	ld hl,0ea0fh		;95a4   ; el numero al azar
columna_al_azar:
	ld a,r		;95a7   ; el registro R cambia con cada instruccion
	add a,(hl)			;95a9   ; el numero al azar
	ld (hl),a			;95aa   ; el numero al azar
	cp 0f1h		;95ab   ; ¿se sale por un lado?
	jr nc,columna_al_azar		;95ad
	ld (ix+008h),a		;95af   ; su columna
	ld c,a			;95b2
	ld a,(0ea0dh)		;95b3   ; la nave: columna
	cp c			;95b6
	jr nc,hacia_la_derecha		;95b7
	ld a,r		;95b9   ; el registro R cambia con cada instruccion
	add a,(hl)			;95bb
	ld (hl),a			;95bc
	and 00fh		;95bd   ; una de las curvas
	add a,010h		;95bf   ; hacia la izquierda
	ld (ix+018h),a		;95c1   ; hacia donde va, o lo que le queda de explosion
	jp otro_sprizer		;95c4
hacia_la_derecha:
	ld a,r		;95c7   ; el registro R cambia con cada instruccion
	add a,(hl)			;95c9
	ld (hl),a			;95ca
	and 00fh		;95cb
	ld (ix+018h),a		;95cd   ; hacia donde va, o lo que le queda de explosion
	jp otro_sprizer		;95d0
vuela_un_sprizer:
	ld a,(ix+020h)		;95d3   ; en que fase va
	or a			;95d6
	jp nz,sprizer_en_picado		;95d7   ; ya se ha lanzado
	ld a,(ix+010h)		;95da   ; su linea
	add a,003h		;95dd
	ld (ix+010h),a		;95df   ; su linea
	cp 0f1h		;95e2   ; ¿se sale por un lado?
	jr nc,su_curva		;95e4
	cp 0c0h		;95e6   ; ¿por abajo?
	jp nc,sprizer_fuera		;95e8
	cp 06ch		;95eb   ; si llega a media altura, se lanza igual
	jr c,su_curva		;95ed
	ld (ix+020h),001h		;95ef   ; en que fase va
	ld (ix+028h),0ffh		;95f3   ; por que paso
	ld d,001h		;95f7
	call suelta_bomba_hacia		;95f9   ; suelta una bomba hacia ese lado
	ld d,0ffh		;95fc
	call suelta_bomba_hacia		;95fe   ; suelta una bomba hacia ese lado
su_curva:
	ld a,(ix+018h)		;9601   ; hacia donde va, o lo que le queda de explosion
	bit 4,a		;9604
	jr nz,su_curva_del_otro_lado		;9606
	add a,a			;9608   ; por dieciseis
	add a,a			;9609
	add a,a			;960a
	add a,a			;960b
	ld e,a			;960c
	ld a,(ix+028h)		;960d   ; por que paso
	inc a			;9610
	and 00fh		;9611
	ld (ix+028h),a		;9613   ; por que paso
	add a,e			;9616
	ld e,a			;9617
	ld d,000h		;9618
	ld hl,0a9f8h		;961a   ; bajada
	add hl,de			;961d
	ld a,(hl)			;961e
	add a,(ix+008h)		;961f   ; su columna
	ld (ix+008h),a		;9622   ; su columna
	cp 0f1h		;9625   ; ¿se sale por un lado?
	jp nc,sprizer_fuera		;9627
	ld c,a			;962a
	ld a,(0ea0dh)		;962b   ; la nave: columna
	cp c			;962e   ; ¿ha llegado a tu columna?
	jr nc,pinta_sprizer		;962f
	ld d,001h		;9631
	call suelta_bomba_hacia		;9633   ; suelta una bomba hacia ese lado
	ld d,002h		;9636
	call suelta_bomba_hacia		;9638   ; suelta una bomba hacia ese lado
	ld (ix+020h),001h		;963b   ; en que fase va
	ld (ix+028h),0ffh		;963f   ; por que paso
	jp pinta_sprizer		;9643
su_curva_del_otro_lado:
	and 00fh		;9646
	add a,a			;9648
	add a,a			;9649
	add a,a			;964a
	add a,a			;964b
	ld e,a			;964c
	ld a,(ix+028h)		;964d   ; por que paso
	inc a			;9650
	and 00fh		;9651
	ld (ix+028h),a		;9653   ; por que paso
	add a,e			;9656
	ld e,a			;9657
	ld d,000h		;9658
	ld hl,0a9f8h		;965a   ; bajada
	add hl,de			;965d
	ld a,(ix+008h)		;965e   ; su columna
	sub (hl)			;9661
	ld (ix+008h),a		;9662   ; su columna
	cp 0f1h		;9665   ; ¿se sale por un lado?
	jr nc,sprizer_fuera		;9667
	ld c,a			;9669
	ld a,(0ea0dh)		;966a   ; la nave: columna
	cp c			;966d
	jp c,pinta_sprizer		;966e
	ld d,0ffh		;9671
	call suelta_bomba_hacia		;9673   ; suelta una bomba hacia ese lado
	ld d,0feh		;9676
	call suelta_bomba_hacia		;9678   ; suelta una bomba hacia ese lado
	ld (ix+020h),001h		;967b   ; en que fase va
	ld (ix+028h),0ffh		;967f   ; por que paso
pinta_sprizer:
	ld a,(0ea05h)		;9683   ; desde que sprite
	add a,b			;9686
	add a,a			;9687   ; cuatro bytes por sprite
	add a,a			;9688
	ld l,a			;9689
	ld h,01bh		;968a   ; la tabla de los sprites
	ld a,(ix+010h)		;968c   ; su linea
	call 0004dh		;968f   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9692
	ld a,(ix+008h)		;9693   ; su columna
	call 0004dh		;9696   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(0ea04h)		;9699   ; desde que dibujo van los de este grupo
	inc l			;969c
	call 0004dh		;969d   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;96a0
	ld a,009h		;96a1   ; rojo claro
	call 0004dh		;96a3   ; BIOS WRTVRM - Writes data in VRAM
	call suelta_bomba_si_toca		;96a6   ; suelta una bomba, si le toca
	jp otro_sprizer		;96a9
sprizer_fuera:
	ld (ix+000h),000h		;96ac   ; el enemigo: 0, no esta; 1, estalla; FFh, vuela
	ld a,(0ea05h)		;96b0   ; desde que sprite
	add a,b			;96b3
	add a,a			;96b4
	add a,a			;96b5
	ld l,a			;96b6
	ld h,01bh		;96b7   ; la tabla de los sprites
	ld a,0c0h		;96b9   ; linea 192: fuera de la pantalla
	call 0004dh		;96bb   ; BIOS WRTVRM - Writes data in VRAM
	jp otro_sprizer		;96be
sprizer_en_picado:
	ld a,(ix+028h)		;96c1   ; por que paso
	inc a			;96c4
	ld (ix+028h),a		;96c5   ; por que paso
	ld c,a			;96c8
	ld e,a			;96c9
	ld d,000h		;96ca
	ld hl,0a5b8h		;96cc   ; picado de alto
	add hl,de			;96cf
	ld a,(ix+010h)		;96d0   ; su linea
	add a,(hl)			;96d3
	ld (ix+010h),a		;96d4   ; su linea
	cp 0f1h		;96d7   ; ¿se sale por un lado?
	jr nc,tuerce_en_picado		;96d9
	cp 0c0h		;96db   ; ¿por abajo?
	jr nc,sprizer_fuera		;96dd
tuerce_en_picado:
	ld a,(ix+018h)		;96df   ; hacia donde va, o lo que le queda de explosion
	and 00fh		;96e2
	add a,a			;96e4   ; por sesenta y cuatro
	add a,a			;96e5
	add a,a			;96e6
	add a,a			;96e7
	ld l,a			;96e8
	ld h,000h		;96e9
	add hl,hl			;96eb
	add hl,hl			;96ec
	ld de,0a5f8h		;96ed   ; picado de lado
	add hl,de			;96f0
	ld e,c			;96f1
	ld d,000h		;96f2
	add hl,de			;96f4
	ld a,(ix+018h)		;96f5   ; hacia donde va, o lo que le queda de explosion
	and 010h		;96f8
	jr nz,picado_al_otro_lado		;96fa
	ld a,(ix+008h)		;96fc   ; su columna
	add a,(hl)			;96ff
	ld (ix+008h),a		;9700   ; su columna
pinta_en_picado:
	cp 0f1h		;9703   ; ¿se sale por un lado?
	jr nc,sprizer_fuera		;9705
	ld a,(0ea05h)		;9707   ; desde que sprite
	add a,b			;970a
	add a,a			;970b
	add a,a			;970c
	ld l,a			;970d
	ld h,01bh		;970e   ; la tabla de los sprites
	ld a,(ix+010h)		;9710   ; su linea
	call 0004dh		;9713   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9716
	ld a,(ix+008h)		;9717   ; su columna
	call 0004dh		;971a   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;971d
	ld a,(ix+030h)		;971e   ; su dibujo
	inc a			;9721
	ld (ix+030h),a		;9722   ; su dibujo
	ld c,a			;9725
	ld a,(0ea04h)		;9726   ; desde que dibujo van los de este grupo
	add a,c			;9729
	call 0004dh		;972a   ; BIOS WRTVRM - Writes data in VRAM
	call suelta_bomba_si_toca		;972d   ; suelta una bomba, si le toca
	jp otro_sprizer		;9730
picado_al_otro_lado:
	ld a,(ix+008h)		;9733   ; su columna
	sub (hl)			;9736
	ld (ix+008h),a		;9737   ; su columna
	jp pinta_en_picado		;973a
snowper:		; Como el Sprizer, pero mas deprisa
	ld a,(0ea12h)		;973d   ; cuantos de este
	ld b,a			;9740
un_snowper:
	ld a,(ix+000h)		;9741   ; el enemigo: 0, no esta; 1, estalla; FFh, vuela
	cp 001h		;9744
	jr c,sale_un_snowper		;9746
	jp nz,vuela_un_snowper		;9748
	call estalla		;974b   ; un paso de la explosion
otro_snowper:
	inc ix		;974e
	djnz un_snowper		;9750
	ret			;9752
sale_un_snowper:
	ld a,(0ea11h)		;9753   ; si ya no salen mas de este
	or a			;9756
	jr nz,otro_snowper		;9757
	ld a,(0ea10h)		;9759   ; lo que falta para que salga otro de este grupo
	or a			;975c
	jr nz,otro_snowper		;975d
	ld a,r		;975f   ; el registro R cambia con cada instruccion
	ld c,a			;9761
	ld a,(0ea0fh)		;9762   ; el numero al azar
	add a,c			;9765
	ld (0ea0fh),a		;9766   ; el numero al azar
	and 00fh		;9769   ; una de cada dieciseis
	jr nz,otro_snowper		;976b
	ld a,00fh		;976d
	ld (0ea10h),a		;976f   ; lo que falta para que salga otro de este grupo
	ld (ix+010h),0f1h		;9772   ; su linea
	ld (ix+000h),0ffh		;9776   ; el enemigo: 0, no esta; 1, estalla; FFh, vuela
	ld (ix+028h),000h		;977a   ; por que paso
	ld (ix+020h),000h		;977e   ; en que fase va
	ld (ix+030h),000h		;9782   ; su dibujo
	ld hl,0ea0fh		;9786   ; el numero al azar
columna_al_azar_2:
	ld a,r		;9789   ; el registro R cambia con cada instruccion
	add a,(hl)			;978b   ; el numero al azar
	ld (hl),a			;978c   ; el numero al azar
	cp 0f1h		;978d   ; ¿se sale por un lado?
	jr nc,columna_al_azar_2		;978f
	ld (ix+008h),a		;9791   ; su columna
	ld c,a			;9794
	ld a,(0ea0dh)		;9795   ; la nave: columna
	cp c			;9798
	jr nc,hacia_la_derecha_2		;9799
	ld a,r		;979b   ; el registro R cambia con cada instruccion
	add a,(hl)			;979d
	ld (hl),a			;979e
	and 006h		;979f
	add a,011h		;97a1
	ld (ix+018h),a		;97a3   ; hacia donde va, o lo que le queda de explosion
	jp otro_snowper		;97a6
hacia_la_derecha_2:
	ld a,r		;97a9   ; el registro R cambia con cada instruccion
	add a,(hl)			;97ab
	ld (hl),a			;97ac
	and 006h		;97ad
	inc a			;97af
	ld (ix+018h),a		;97b0   ; hacia donde va, o lo que le queda de explosion
	jp otro_snowper		;97b3
vuela_un_snowper:
	ld a,(ix+020h)		;97b6   ; en que fase va
	or a			;97b9
	jp nz,snowper_en_picado		;97ba
	ld a,(ix+010h)		;97bd   ; su linea
	add a,005h		;97c0
	ld (ix+010h),a		;97c2   ; su linea
	cp 0f1h		;97c5   ; ¿se sale por un lado?
	jr nc,su_curva_2		;97c7
	cp 0c0h		;97c9   ; ¿por abajo?
	jp nc,snowper_fuera		;97cb
su_curva_2:
	ld a,(ix+018h)		;97ce   ; hacia donde va, o lo que le queda de explosion
	bit 4,a		;97d1
	jr nz,su_curva_del_otro_lado_2		;97d3
	add a,a			;97d5
	add a,a			;97d6
	add a,a			;97d7
	add a,a			;97d8
	ld e,a			;97d9
	ld a,(ix+028h)		;97da   ; por que paso
	inc a			;97dd
	and 00fh		;97de
	ld (ix+028h),a		;97e0   ; por que paso
	add a,e			;97e3
	ld e,a			;97e4
	ld d,000h		;97e5
	ld hl,0a9f8h		;97e7   ; bajada
	add hl,de			;97ea
	ld a,(hl)			;97eb
	add a,(ix+008h)		;97ec   ; su columna
	ld (ix+008h),a		;97ef   ; su columna
	cp 0f1h		;97f2   ; ¿se sale por un lado?
	jp nc,snowper_fuera		;97f4
	ld c,a			;97f7
	ld a,(0ea0dh)		;97f8   ; la nave: columna
	cp c			;97fb
	jr nc,pinta_snowper		;97fc
	ld d,001h		;97fe
	call suelta_bomba_hacia		;9800   ; suelta una bomba hacia ese lado
	ld d,000h		;9803
	call suelta_bomba_hacia		;9805   ; suelta una bomba hacia ese lado
	ld (ix+020h),001h		;9808   ; en que fase va
	ld (ix+028h),0ffh		;980c   ; por que paso
	jp pinta_snowper		;9810
su_curva_del_otro_lado_2:
	and 00fh		;9813
	add a,a			;9815
	add a,a			;9816
	add a,a			;9817
	add a,a			;9818
	ld e,a			;9819
	ld a,(ix+028h)		;981a   ; por que paso
	inc a			;981d
	and 00fh		;981e
	ld (ix+028h),a		;9820   ; por que paso
	add a,e			;9823
	ld e,a			;9824
	ld d,000h		;9825
	ld hl,0a9f8h		;9827   ; bajada
	add hl,de			;982a
	ld a,(ix+008h)		;982b   ; su columna
	sub (hl)			;982e
	ld (ix+008h),a		;982f   ; su columna
	cp 0f1h		;9832   ; ¿se sale por un lado?
	jp nc,snowper_fuera		;9834
	ld c,a			;9837
	ld a,(0ea0dh)		;9838   ; la nave: columna
	cp c			;983b
	jp c,pinta_snowper		;983c
	ld d,0ffh		;983f
	call suelta_bomba_hacia		;9841   ; suelta una bomba hacia ese lado
	ld d,000h		;9844
	call suelta_bomba_hacia		;9846   ; suelta una bomba hacia ese lado
	ld (ix+020h),001h		;9849   ; en que fase va
	ld (ix+028h),0ffh		;984d   ; por que paso
pinta_snowper:
	ld a,(0ea05h)		;9851   ; desde que sprite
	add a,b			;9854
	add a,a			;9855
	add a,a			;9856
	ld l,a			;9857
	ld h,01bh		;9858   ; la tabla de los sprites
	ld a,(ix+010h)		;985a   ; su linea
	call 0004dh		;985d   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9860
	ld a,(ix+008h)		;9861   ; su columna
	call 0004dh		;9864   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(ix+030h)		;9867   ; su dibujo
	inc a			;986a
	and 00fh		;986b
	ld (ix+030h),a		;986d   ; su dibujo
	ld c,a			;9870
	ld a,(0ea04h)		;9871   ; desde que dibujo van los de este grupo
	add a,c			;9874
	inc l			;9875
	call 0004dh		;9876   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9879
	ld a,007h		;987a   ; azul claro
	call 0004dh		;987c   ; BIOS WRTVRM - Writes data in VRAM
	call suelta_bomba_si_toca		;987f   ; suelta una bomba, si le toca
	jp otro_snowper		;9882
snowper_fuera:
	ld (ix+000h),000h		;9885   ; el enemigo: 0, no esta; 1, estalla; FFh, vuela
	ld a,(0ea05h)		;9889   ; desde que sprite
	add a,b			;988c
	add a,a			;988d
	add a,a			;988e
	ld l,a			;988f
	ld h,01bh		;9890   ; la tabla de los sprites
	ld a,0c0h		;9892   ; linea 192: fuera de la pantalla
	call 0004dh		;9894   ; BIOS WRTVRM - Writes data in VRAM
	jp otro_snowper		;9897
snowper_en_picado:
	ld a,(ix+028h)		;989a   ; por que paso
	inc a			;989d
	ld (ix+028h),a		;989e   ; por que paso
	ld c,a			;98a1
	ld a,(ix+010h)		;98a2   ; su linea
	add a,005h		;98a5
	ld (ix+010h),a		;98a7   ; su linea
	cp 0f1h		;98aa   ; ¿se sale por un lado?
	jr nc,picado_de_lado_2		;98ac
	cp 0c0h		;98ae   ; ¿por abajo?
	jr nc,snowper_fuera		;98b0
picado_de_lado_2:
	ld a,(ix+018h)		;98b2   ; hacia donde va, o lo que le queda de explosion
	and 00fh		;98b5
	add a,a			;98b7
	add a,a			;98b8
	add a,a			;98b9
	add a,a			;98ba
	ld l,a			;98bb
	ld h,000h		;98bc
	add hl,hl			;98be
	add hl,hl			;98bf
	ld de,0a5f8h		;98c0   ; picado de lado
	add hl,de			;98c3
	ld e,c			;98c4
	ld d,000h		;98c5
	add hl,de			;98c7
	ld a,(ix+018h)		;98c8   ; hacia donde va, o lo que le queda de explosion
	and 010h		;98cb
	jr nz,picado_al_otro_lado_2		;98cd
	ld a,(ix+008h)		;98cf   ; su columna
	add a,(hl)			;98d2
	ld (ix+008h),a		;98d3   ; su columna
pinta_en_picado_2:
	cp 0f1h		;98d6   ; ¿se sale por un lado?
	jr nc,snowper_fuera		;98d8
	ld a,(0ea05h)		;98da   ; desde que sprite
	add a,b			;98dd
	add a,a			;98de
	add a,a			;98df
	ld l,a			;98e0
	ld h,01bh		;98e1   ; la tabla de los sprites
	ld a,(ix+010h)		;98e3   ; su linea
	call 0004dh		;98e6   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;98e9
	ld a,(ix+008h)		;98ea   ; su columna
	call 0004dh		;98ed   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;98f0
	ld a,(ix+030h)		;98f1   ; su dibujo
	inc a			;98f4
	and 00fh		;98f5
	ld (ix+030h),a		;98f7   ; su dibujo
	ld c,a			;98fa
	ld a,(0ea04h)		;98fb   ; desde que dibujo van los de este grupo
	add a,c			;98fe
	add a,010h		;98ff
	call 0004dh		;9901   ; BIOS WRTVRM - Writes data in VRAM
	jp otro_snowper		;9904
picado_al_otro_lado_2:
	ld a,(ix+008h)		;9907   ; su columna
	sub (hl)			;990a
	ld (ix+008h),a		;990b   ; su columna
	jp pinta_en_picado_2		;990e
bombet:		; De uno en uno: entra por un lado, sube, da un rizo y se va
	ld a,(ix+000h)		;9911   ; el enemigo: 0, no esta; 1, estalla; FFh, vuela
	ld b,001h		;9914
	cp 001h		;9916
	jr c,sale_un_bombet		;9918
	jp nz,vuela_un_bombet		;991a
	call estalla		;991d   ; un paso de la explosion
	ret			;9920
sale_un_bombet:
	ld a,(0ea11h)		;9921   ; si ya no salen mas de este
	or a			;9924
	ret nz			;9925
	ld a,r		;9926   ; el registro R cambia con cada instruccion
	ld c,a			;9928
	ld hl,0ea0fh		;9929   ; el numero al azar
	ld a,(hl)			;992c   ; el numero al azar
	add a,c			;992d
	ld (hl),a			;992e   ; el numero al azar
	and 01fh		;992f
	ret nz			;9931
	ld (ix+010h),0aah		;9932   ; por abajo
	ld (ix+000h),0ffh		;9936   ; el enemigo: 0, no esta; 1, estalla; FFh, vuela
	ld (ix+020h),0ffh		;993a   ; en que fase va
	ld (ix+028h),000h		;993e   ; por que paso
	ld a,(0ea0dh)		;9942   ; la nave: columna
	cp 040h		;9945   ; siempre por el lado que este lejos de ti
	jr c,por_la_derecha		;9947
	cp 0b1h		;9949
	jr nc,por_la_izquierda		;994b
	ld a,r		;994d   ; el registro R cambia con cada instruccion
	and 001h		;994f
	jr z,por_la_derecha		;9951
por_la_izquierda:
	ld (ix+008h),000h		;9953   ; su columna
	ld (ix+018h),000h		;9957   ; hacia donde va, o lo que le queda de explosion
	ret			;995b
por_la_derecha:
	ld (ix+008h),0f0h		;995c   ; su columna
	ld (ix+018h),001h		;9960   ; hacia donde va, o lo que le queda de explosion
	ret			;9964
vuela_un_bombet:
	ld a,(ix+020h)		;9965   ; en que fase va
	inc a			;9968
	ld (ix+020h),a		;9969   ; en que fase va
	ld e,a			;996c
	ld d,000h		;996d
	ld hl,0ac10h		;996f   ; rizo de alto
	add hl,de			;9972
	ld a,(ix+010h)		;9973   ; su linea
	add a,(hl)			;9976
	ld (ix+010h),a		;9977   ; su linea
	ld hl,0ab41h		;997a   ; rizo de lado
	add hl,de			;997d
	ld a,(ix+018h)		;997e   ; hacia donde va, o lo que le queda de explosion
	or a			;9981
	jr nz,al_reves		;9982
	ld a,(ix+008h)		;9984   ; su columna
	add a,(hl)			;9987
	ld (ix+008h),a		;9988   ; su columna
pinta_bombet:
	cp 0f1h		;998b   ; ¿se sale por un lado?
	jr nc,bombet_fuera		;998d
	call suelta_bomba_si_toca		;998f   ; suelta una bomba, si le toca
	ld a,(0ea05h)		;9992   ; desde que sprite
	inc a			;9995
	add a,a			;9996
	add a,a			;9997
	ld l,a			;9998
	ld h,01bh		;9999   ; la tabla de los sprites
	ld a,(ix+010h)		;999b   ; su linea
	call 0004dh		;999e   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;99a1
	ld a,(ix+008h)		;99a2   ; su columna
	call 0004dh		;99a5   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;99a8
	ld a,(ix+028h)		;99a9   ; por que paso
	inc a			;99ac
	and 01fh		;99ad
	ld (ix+028h),a		;99af   ; por que paso
	ld c,a			;99b2
	ld a,(0ea04h)		;99b3   ; desde que dibujo van los de este grupo
	add a,c			;99b6
	call 0004dh		;99b7   ; BIOS WRTVRM - Writes data in VRAM
	ld a,00ah		;99ba   ; amarillo
	inc l			;99bc
	call 0004dh		;99bd   ; BIOS WRTVRM - Writes data in VRAM
	ret			;99c0
al_reves:
	ld a,(ix+008h)		;99c1   ; su columna
	sub (hl)			;99c4
	ld (ix+008h),a		;99c5   ; su columna
	jp pinta_bombet		;99c8
bombet_fuera:
	ld (ix+000h),000h		;99cb   ; el enemigo: 0, no esta; 1, estalla; FFh, vuela
	ld a,(0ea05h)		;99cf   ; desde que sprite
	inc a			;99d2
	add a,a			;99d3
	add a,a			;99d4
	ld l,a			;99d5
	ld h,01bh		;99d6   ; la tabla de los sprites
	ld a,0c0h		;99d8   ; linea 192: fuera de la pantalla
	call 0004dh		;99da   ; BIOS WRTVRM - Writes data in VRAM
	ret			;99dd
lemik:		; Baja en zigzag, y al llegar abajo vuelve a subir
	ld a,(0ea12h)		;99de   ; cuantos de este
	ld b,a			;99e1
un_lemik:
	ld a,(ix+000h)		;99e2   ; el enemigo: 0, no esta; 1, estalla; FFh, vuela
	cp 001h		;99e5
	jr c,sale_un_lemik		;99e7
	jp nz,vuela_un_lemik		;99e9
	call estalla		;99ec   ; un paso de la explosion
otro_lemik:
	inc ix		;99ef
	djnz un_lemik		;99f1
	ret			;99f3
sale_un_lemik:
	ld a,(0ea11h)		;99f4   ; si ya no salen mas de este
	or a			;99f7
	jr nz,otro_lemik		;99f8
	ld a,(0ea10h)		;99fa   ; lo que falta para que salga otro de este grupo
	or a			;99fd
	jr nz,otro_lemik		;99fe
	ld a,r		;9a00   ; el registro R cambia con cada instruccion
	ld c,a			;9a02
	ld a,(0ea0fh)		;9a03   ; el numero al azar
	add a,c			;9a06
	ld (0ea0fh),a		;9a07   ; el numero al azar
	and 00fh		;9a0a
	jr nz,otro_lemik		;9a0c
	ld a,00fh		;9a0e
	ld (0ea10h),a		;9a10   ; lo que falta para que salga otro de este grupo
	ld (ix+010h),0f1h		;9a13   ; su linea
	ld (ix+000h),0ffh		;9a17   ; el enemigo: 0, no esta; 1, estalla; FFh, vuela
	ld (ix+020h),000h		;9a1b   ; en que fase va
	ld (ix+030h),000h		;9a1f   ; su dibujo
	ld hl,0ea0fh		;9a23   ; el numero al azar
columna_al_azar_3:
	ld a,r		;9a26   ; el registro R cambia con cada instruccion
	add a,(hl)			;9a28   ; el numero al azar
	ld (hl),a			;9a29   ; el numero al azar
	cp 0f1h		;9a2a   ; ¿se sale por un lado?
	jr nc,columna_al_azar_3		;9a2c
	ld (ix+008h),a		;9a2e   ; su columna
	ld a,r		;9a31   ; el registro R cambia con cada instruccion
	and 001h		;9a33
	jp nz,hacia_la_izquierda		;9a35
	ld (ix+018h),000h		;9a38   ; hacia donde va, o lo que le queda de explosion
cuanto_hasta_girar:
	ld a,r		;9a3c   ; el registro R cambia con cada instruccion
	add a,(hl)			;9a3e
	ld (hl),a			;9a3f
	and 00fh		;9a40
	add a,010h		;9a42
	ld (ix+028h),a		;9a44   ; por que paso
	jp otro_lemik		;9a47
hacia_la_izquierda:
	ld (ix+018h),0ffh		;9a4a   ; hacia donde va, o lo que le queda de explosion
	jp cuanto_hasta_girar		;9a4e
vuela_un_lemik:
	ld a,(ix+020h)		;9a51   ; en que fase va
	or a			;9a54
	jp nz,lemik_sube		;9a55
	ld a,(ix+010h)		;9a58   ; su linea
	add a,002h		;9a5b
	ld (ix+010h),a		;9a5d   ; su linea
	cp 0f1h		;9a60   ; ¿se sale por un lado?
	jr nc,lemik_de_lado		;9a62
	cp 0b0h		;9a64
	jp nc,lemik_abajo		;9a66
lemik_de_lado:
	dec (ix+028h)		;9a69   ; por que paso
	jr z,$+106		;9a6c
	ld a,(ix+018h)		;9a6e   ; hacia donde va, o lo que le queda de explosion
	or a			;9a71
	jr nz,lemik_a_la_izquierda		;9a72
	ld a,(ix+008h)		;9a74   ; su columna
	add a,003h		;9a77
	cp 0f1h		;9a79   ; ¿se sale por un lado?
	jr nc,$+91		;9a7b
	ld (ix+008h),a		;9a7d   ; su columna
	jp pinta_lemik		;9a80
lemik_a_la_izquierda:
	ld a,(ix+008h)		;9a83   ; su columna
	sub 003h		;9a86
	jr c,$+78		;9a88
	ld (ix+008h),a		;9a8a   ; su columna
pinta_lemik:
	ld a,(0ea05h)		;9a8d   ; desde que sprite
	add a,b			;9a90
	add a,a			;9a91
	add a,a			;9a92
	ld l,a			;9a93
	ld h,01bh		;9a94   ; la tabla de los sprites
	ld a,(ix+010h)		;9a96   ; su linea
	call 0004dh		;9a99   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9a9c
	ld a,(ix+008h)		;9a9d   ; su columna
	call 0004dh		;9aa0   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(ix+030h)		;9aa3   ; su dibujo
	inc a			;9aa6
	and 01fh		;9aa7
	ld (ix+030h),a		;9aa9   ; su dibujo
	ld c,a			;9aac
	ld a,(0ea04h)		;9aad   ; desde que dibujo van los de este grupo
	add a,c			;9ab0
	inc l			;9ab1
	call 0004dh		;9ab2   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9ab5
	ld a,009h		;9ab6
	call 0004dh		;9ab8   ; BIOS WRTVRM - Writes data in VRAM
	jp otro_lemik		;9abb

; ----------------------------------------------------------------------
; DATOS resto_3: Codigo al que no llega nadie
;   0x9abe..0x9ad6  (24 bytes)
DATA_resto_3:
	defb 0ddh,036h,000h,000h,03ah,005h,0eah,080h,087h,087h,06fh,026h,01bh,03eh,0c0h,0cdh	; 9abe  .6..:.....o&.>..
	defb 04dh,000h,0cdh,0e5h,09fh,0c3h,0efh,099h	; 9ace  M.......

; ======================================================================
; CODIGO 0x9ad6..0x9c09  (307 bytes)
; ======================================================================


lemik_gira:
	ld hl,0ea0fh		;9ad6   ; el numero al azar
	ld a,r		;9ad9   ; el registro R cambia con cada instruccion
	add a,(hl)			;9adb   ; el numero al azar
	ld (hl),a			;9adc   ; el numero al azar
	and 01fh		;9add
	add a,010h		;9adf
	ld (ix+028h),a		;9ae1   ; por que paso
	ld a,(ix+018h)		;9ae4   ; hacia donde va, o lo que le queda de explosion
	cpl			;9ae7
	ld (ix+018h),a		;9ae8   ; hacia donde va, o lo que le queda de explosion
	jp lemik_de_lado		;9aeb
lemik_abajo:
	ld (ix+020h),001h		;9aee   ; en que fase va
	jp lemik_de_lado		;9af2
lemik_sube:
	ld a,(ix+010h)		;9af5   ; su linea
	sub 003h		;9af8
	ld (ix+010h),a		;9afa   ; su linea
	cp 0ebh		;9afd
	jp nc,lemik_de_lado		;9aff
	cp 0c0h		;9b02   ; ¿por abajo?
	jp c,lemik_de_lado		;9b04
	ld (ix+000h),000h		;9b07   ; el enemigo: 0, no esta; 1, estalla; FFh, vuela
	jp otro_lemik		;9b0b
wonzak:		; Zigzag, y desde la decima oleada se hace invisible a ratos
	ld a,(0ea12h)		;9b0e   ; cuantos de este
	ld b,a			;9b11
un_wonzak:
	ld a,(ix+000h)		;9b12   ; el enemigo: 0, no esta; 1, estalla; FFh, vuela
	cp 001h		;9b15
	jr c,sale_un_wonzak		;9b17
	jp nz,vuela_un_wonzak		;9b19
	call estalla		;9b1c   ; un paso de la explosion
otro_wonzak:
	inc ix		;9b1f
	djnz un_wonzak		;9b21
	ret			;9b23
sale_un_wonzak:
	ld a,(0ea11h)		;9b24   ; si ya no salen mas de este
	or a			;9b27
	jr nz,otro_wonzak		;9b28
	ld a,(0ea10h)		;9b2a   ; lo que falta para que salga otro de este grupo
	or a			;9b2d
	jr nz,otro_wonzak		;9b2e
	ld a,r		;9b30   ; el registro R cambia con cada instruccion
	ld c,a			;9b32
	ld a,(0ea0fh)		;9b33   ; el numero al azar
	add a,c			;9b36
	ld (0ea0fh),a		;9b37   ; el numero al azar
	and 00fh		;9b3a
	jp nz,otro_wonzak		;9b3c
	ld a,01eh		;9b3f
	ld (0ea10h),a		;9b41   ; lo que falta para que salga otro de este grupo
	ld (ix+020h),0f1h		;9b44   ; en que fase va
	ld (ix+000h),0ffh		;9b48   ; el enemigo: 0, no esta; 1, estalla; FFh, vuela
	ld (ix+030h),000h		;9b4c   ; su dibujo
	ld (ix+038h),000h		;9b50   ; su dibujo
	ld hl,0ea0fh		;9b54   ; el numero al azar
columna_al_azar_4:
	ld a,r		;9b57   ; el registro R cambia con cada instruccion
	add a,(hl)			;9b59   ; el numero al azar
	ld (hl),a			;9b5a   ; el numero al azar
	cp 0f1h		;9b5b   ; ¿se sale por un lado?
	jr nc,columna_al_azar_4		;9b5d
	ld (ix+008h),a		;9b5f   ; su columna
	ld a,r		;9b62   ; el registro R cambia con cada instruccion
	and 001h		;9b64
	jp nz,hacia_la_izquierda_2		;9b66
	ld (ix+018h),000h		;9b69   ; hacia donde va, o lo que le queda de explosion
cuanto_hasta_girar_2:
	ld a,r		;9b6d   ; el registro R cambia con cada instruccion
	add a,(hl)			;9b6f
	ld (hl),a			;9b70
	and 00fh		;9b71
	add a,010h		;9b73
	ld (ix+028h),a		;9b75   ; por que paso
	jp otro_wonzak		;9b78
hacia_la_izquierda_2:
	ld (ix+018h),0ffh		;9b7b   ; hacia donde va, o lo que le queda de explosion
	jp cuanto_hasta_girar_2		;9b7f
vuela_un_wonzak:
	ld a,(ix+020h)		;9b82   ; en que fase va
	inc a			;9b85   ; de punto en punto
	ld (ix+020h),a		;9b86   ; en que fase va
	cp 0f1h		;9b89   ; ¿se sale por un lado?
	jr nc,wonzak_de_lado		;9b8b
	cp 0c0h		;9b8d   ; ¿por abajo?
	jp nc,wonzak_fuera		;9b8f
wonzak_de_lado:
	dec (ix+028h)		;9b92   ; por que paso
	jp z,wonzak_gira		;9b95
	ld a,(ix+018h)		;9b98   ; hacia donde va, o lo que le queda de explosion
	or a			;9b9b
	jr nz,wonzak_a_la_izquierda		;9b9c
	ld a,(ix+008h)		;9b9e   ; su columna
	add a,003h		;9ba1
	cp 0f1h		;9ba3   ; ¿se sale por un lado?
	jr nc,$+121		;9ba5
	ld (ix+008h),a		;9ba7   ; su columna
	jp se_ve_o_no		;9baa
wonzak_a_la_izquierda:
	ld a,(ix+008h)		;9bad   ; su columna
	sub 003h		;9bb0
	jr c,$+108		;9bb2
	ld (ix+008h),a		;9bb4   ; su columna
se_ve_o_no:
	ld a,(0ea0ch)		;9bb7   ; lo que se hacen invisibles
	ld c,a			;9bba
	ld a,(ix+030h)		;9bbb   ; su dibujo
	inc a			;9bbe
	and 00fh		;9bbf   ; de cada dieciseis vueltas, unas cuantas
	ld (ix+030h),a		;9bc1   ; su dibujo
	cp c			;9bc4
	jr c,invisible		;9bc5
	ld a,(ix+020h)		;9bc7   ; en que fase va
	ld (ix+010h),a		;9bca   ; su linea
	ld c,a			;9bcd
pinta_wonzak:
	ld a,(0ea05h)		;9bce   ; desde que sprite
	add a,b			;9bd1
	add a,a			;9bd2
	add a,a			;9bd3
	ld l,a			;9bd4
	ld h,01bh		;9bd5   ; la tabla de los sprites
	ld a,c			;9bd7
	call 0004dh		;9bd8   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9bdb
	ld a,(ix+008h)		;9bdc   ; su columna
	call 0004dh		;9bdf   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(ix+038h)		;9be2   ; su dibujo
	inc a			;9be5
	and 01fh		;9be6
	ld (ix+038h),a		;9be8   ; su dibujo
	ld c,a			;9beb
	ld a,(0ea04h)		;9bec   ; desde que dibujo van los de este grupo
	add a,c			;9bef
	inc l			;9bf0
	call 0004dh		;9bf1   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9bf4
	ld a,00ah		;9bf5
	call 0004dh		;9bf7   ; BIOS WRTVRM - Writes data in VRAM
	call suelta_bomba_si_toca		;9bfa   ; suelta una bomba, si le toca
	jp otro_wonzak		;9bfd
invisible:		; La linea 192 no se ve, y los tiros tampoco le dan
	ld c,0c0h		;9c00
	ld (ix+010h),0c0h		;9c02   ; su linea
	jp pinta_wonzak		;9c06

; ----------------------------------------------------------------------
; DATOS resto_4: Codigo al que no llega nadie
;   0x9c09..0x9c1e  (21 bytes)
DATA_resto_4:
	defb 0ddh,036h,000h,000h,03ah,005h,0eah,080h,087h,087h,06fh,026h,01bh,03eh,0c0h,0cdh	; 9c09  .6..:.....o&.>..
	defb 04dh,000h,0c3h,01fh,09bh	; 9c19

; ======================================================================
; CODIGO 0x9c1e..0x9f9b  (893 bytes)
; ======================================================================


wonzak_gira:
	ld hl,0ea0fh		;9c1e   ; el numero al azar
	ld a,r		;9c21   ; el registro R cambia con cada instruccion
	add a,(hl)			;9c23   ; el numero al azar
	ld (hl),a			;9c24   ; el numero al azar
	and 01fh		;9c25
	add a,018h		;9c27
	ld (ix+028h),a		;9c29   ; por que paso
	ld a,(ix+018h)		;9c2c   ; hacia donde va, o lo que le queda de explosion
	cpl			;9c2f
	ld (ix+018h),a		;9c30   ; hacia donde va, o lo que le queda de explosion
	jp wonzak_de_lado		;9c33
wonzak_fuera:
	ld (ix+000h),000h		;9c36   ; el enemigo: 0, no esta; 1, estalla; FFh, vuela
	ld a,(0ea05h)		;9c3a   ; desde que sprite
	add a,b			;9c3d
	add a,a			;9c3e
	add a,a			;9c3f
	ld l,a			;9c40
	ld h,01bh		;9c41   ; la tabla de los sprites
	ld a,0c0h		;9c43   ; linea 192: fuera de la pantalla
	call 0004dh		;9c45   ; BIOS WRTVRM - Writes data in VRAM
	jp otro_wonzak		;9c48
striker:		; De tres en tres, uno detras de otro; a media altura tuercen hacia ti
	ld b,003h		;9c4b
un_striker:
	ld a,(ix+000h)		;9c4d   ; el enemigo: 0, no esta; 1, estalla; FFh, vuela
	cp 001h		;9c50
	jr c,sale_un_striker		;9c52
	jp nz,vuela_un_striker		;9c54
	call estalla		;9c57   ; un paso de la explosion
otro_striker:
	inc ix		;9c5a
	djnz un_striker		;9c5c
	ret			;9c5e
sale_un_striker:		; Los tres a la vez, si no queda ninguno
	ld a,(0ea11h)		;9c5f   ; si ya no salen mas de este
	or a			;9c62
	jr nz,otro_striker		;9c63
	ld a,b			;9c65
	cp 003h		;9c66
	jr nz,otro_striker		;9c68
	ld a,(0ea10h)		;9c6a   ; lo que falta para que salga otro de este grupo
	or a			;9c6d
	jr nz,otro_striker		;9c6e
	ld a,(ix+001h)		;9c70   ; el segundo de la fila
	or a			;9c73
	jr nz,otro_striker		;9c74
	ld a,(ix+002h)		;9c76   ; el tercero de la fila
	or a			;9c79
	jr nz,otro_striker		;9c7a
	ld a,r		;9c7c   ; el registro R cambia con cada instruccion
	ld c,a			;9c7e
	ld a,(0ea0fh)		;9c7f   ; el numero al azar
	add a,c			;9c82
	ld (0ea0fh),a		;9c83   ; el numero al azar
	and 007h		;9c86
	jr nz,otro_striker		;9c88
	ld a,028h		;9c8a
	ld (0ea10h),a		;9c8c   ; lo que falta para que salga otro de este grupo
	ld (ix+010h),0f1h		;9c8f   ; su linea
	ld (ix+011h),0f1h		;9c93   ; linea del segundo
	ld (ix+012h),0f1h		;9c97   ; linea del tercero
	ld (ix+000h),0ffh		;9c9b   ; el enemigo: 0, no esta; 1, estalla; FFh, vuela
	ld (ix+001h),0ffh		;9c9f   ; el segundo de la fila
	ld (ix+002h),0ffh		;9ca3   ; el tercero de la fila
	ld (ix+020h),000h		;9ca7   ; en que fase va
	ld (ix+021h),000h		;9cab   ; fase del segundo
	ld (ix+022h),000h		;9caf   ; fase del tercero
	ld (ix+028h),000h		;9cb3   ; por que paso
	ld (ix+029h),00ch		;9cb7   ; lo que espera el segundo
	ld (ix+02ah),017h		;9cbb   ; lo que espera el tercero
	ld hl,0ea0fh		;9cbf   ; el numero al azar
columna_al_azar_5:
	ld a,r		;9cc2   ; el registro R cambia con cada instruccion
	add a,(hl)			;9cc4   ; el numero al azar
	ld (hl),a			;9cc5   ; el numero al azar
	cp 0f1h		;9cc6   ; ¿se sale por un lado?
	jr nc,columna_al_azar_5		;9cc8
	ld (ix+008h),a		;9cca   ; su columna
	ld (ix+009h),a		;9ccd   ; columna del segundo
	ld (ix+00ah),a		;9cd0   ; columna del tercero
	jp otro_striker		;9cd3
vuela_un_striker:
	ld a,(ix+020h)		;9cd6   ; en que fase va
	or a			;9cd9
	jp nz,striker_tuerce		;9cda
	ld a,(ix+028h)		;9cdd   ; por que paso
	or a			;9ce0
	jp nz,espera_su_turno		;9ce1
	ld a,(ix+010h)		;9ce4   ; su linea
	add a,003h		;9ce7
	ld (ix+010h),a		;9ce9   ; su linea
	cp 0f1h		;9cec   ; ¿se sale por un lado?
	jr nc,pinta_striker		;9cee
	cp 078h		;9cf0
	jr c,pinta_striker		;9cf2
	ld (ix+020h),001h		;9cf4   ; en que fase va
	ld (ix+028h),0ffh		;9cf8   ; por que paso
	ld a,(0ea0dh)		;9cfc   ; la nave: columna
	cp (ix+008h)		;9cff   ; ¿a que lado estas?
	jr nc,a_la_derecha		;9d02
	ld (ix+018h),010h		;9d04   ; hacia donde va, o lo que le queda de explosion
	jp pinta_striker		;9d08
a_la_derecha:
	ld (ix+018h),000h		;9d0b   ; hacia donde va, o lo que le queda de explosion
pinta_striker:
	ld a,(0ea05h)		;9d0f   ; desde que sprite
	add a,b			;9d12
	add a,a			;9d13
	add a,a			;9d14
	ld l,a			;9d15
	ld h,01bh		;9d16   ; la tabla de los sprites
	ld a,(ix+010h)		;9d18   ; su linea
	call 0004dh		;9d1b   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9d1e
	ld a,(ix+008h)		;9d1f   ; su columna
	call 0004dh		;9d22   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(ix+038h)		;9d25   ; su dibujo
	add a,004h		;9d28
	and 01fh		;9d2a
	ld (ix+038h),a		;9d2c   ; su dibujo
	ld c,a			;9d2f
	ld a,(0ea04h)		;9d30   ; desde que dibujo van los de este grupo
	add a,c			;9d33
	inc l			;9d34
	call 0004dh		;9d35   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9d38
	ld a,00bh		;9d39
	call 0004dh		;9d3b   ; BIOS WRTVRM - Writes data in VRAM
	call suelta_bomba_si_toca		;9d3e   ; suelta una bomba, si le toca
	jp otro_striker		;9d41
espera_su_turno:
	dec a			;9d44
	ld (ix+028h),a		;9d45   ; por que paso
	jp otro_striker		;9d48
striker_fuera:
	ld (ix+000h),000h		;9d4b   ; el enemigo: 0, no esta; 1, estalla; FFh, vuela
	ld a,(0ea05h)		;9d4f   ; desde que sprite
	add a,b			;9d52
	add a,a			;9d53
	add a,a			;9d54
	ld l,a			;9d55
	ld h,01bh		;9d56   ; la tabla de los sprites
	ld a,0c0h		;9d58   ; linea 192: fuera de la pantalla
	call 0004dh		;9d5a   ; BIOS WRTVRM - Writes data in VRAM
	jp otro_striker		;9d5d
striker_tuerce:
	ld a,(ix+010h)		;9d60   ; su linea
	add a,003h		;9d63
	ld (ix+010h),a		;9d65   ; su linea
	cp 0f1h		;9d68   ; ¿se sale por un lado?
	jr nc,L_9D70		;9d6a
	cp 0c0h		;9d6c   ; ¿por abajo?
	jr nc,striker_fuera		;9d6e
L_9D70:
	ld a,(ix+018h)		;9d70   ; hacia donde va, o lo que le queda de explosion
	or a			;9d73
	jr nz,striker_a_la_izquierda		;9d74
	ld a,(ix+008h)		;9d76   ; su columna
	add a,005h		;9d79
	ld (ix+008h),a		;9d7b   ; su columna
pinta_striker_2:
	cp 0f1h		;9d7e   ; ¿se sale por un lado?
	jr nc,striker_fuera		;9d80
	ld c,a			;9d82
	ld a,(0ea05h)		;9d83   ; desde que sprite
	add a,b			;9d86
	add a,a			;9d87
	add a,a			;9d88
	ld l,a			;9d89
	ld h,01bh		;9d8a   ; la tabla de los sprites
	ld a,(ix+010h)		;9d8c   ; su linea
	call 0004dh		;9d8f   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9d92
	ld a,c			;9d93
	call 0004dh		;9d94   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9d97
	ld a,(ix+038h)		;9d98   ; su dibujo
	add a,004h		;9d9b
	and 01fh		;9d9d
	ld (ix+038h),a		;9d9f   ; su dibujo
	ld c,a			;9da2
	ld a,(0ea04h)		;9da3   ; desde que dibujo van los de este grupo
	add a,c			;9da6
	call 0004dh		;9da7   ; BIOS WRTVRM - Writes data in VRAM
	jp otro_striker		;9daa
striker_a_la_izquierda:
	ld a,(ix+008h)		;9dad   ; su columna
	sub 005h		;9db0
	ld (ix+008h),a		;9db2   ; su columna
	jp pinta_striker_2		;9db5
filex:		; Meteoros: no se pueden destruir
	ld a,(0ea12h)		;9db8   ; cuantos de este
	ld b,a			;9dbb
	ld ix,0e900h		;9dbc   ; los seis meteoros
un_filex:
	ld a,(ix+000h)		;9dc0   ; el meteoro: si esta
	cp 001h		;9dc3
	jp c,sale_un_filex		;9dc5
	ld a,(ix+018h)		;9dc8   ; su linea
	add a,009h		;9dcb   ; nueve puntos por vuelta
	ld (ix+018h),a		;9dcd   ; su linea
	cp 0f0h		;9dd0
	jr nc,pinta_filex		;9dd2
	cp 0c0h		;9dd4   ; ¿por abajo?
	jr nc,filex_fuera		;9dd6
pinta_filex:		; Dos sprites, uno rojo y otro de cualquier color
	ld c,a			;9dd8
	ld a,005h		;9dd9
	add a,b			;9ddb
	add a,b			;9ddc
	add a,a			;9ddd
	add a,a			;9dde
	ld l,a			;9ddf
	ld h,01bh		;9de0   ; la tabla de los sprites
	ld a,c			;9de2
	call 0004dh		;9de3   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9de6
	ld a,(ix+00ch)		;9de7   ; su columna
	ld d,a			;9dea
	call 0004dh		;9deb   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(ix+024h)		;9dee   ; su dibujo
	add a,004h		;9df1
	and 00fh		;9df3
	ld (ix+024h),a		;9df5   ; su dibujo
	add a,020h		;9df8
	ld e,a			;9dfa
	inc l			;9dfb
	call 0004dh		;9dfc   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9dff
	ld a,006h		;9e00
	call 0004dh		;9e02   ; BIOS WRTVRM - Writes data in VRAM
	ld a,c			;9e05
	inc l			;9e06
	call 0004dh		;9e07   ; BIOS WRTVRM - Writes data in VRAM
	ld a,d			;9e0a
	inc l			;9e0b
	call 0004dh		;9e0c   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9e0f
	ld a,010h		;9e10
	add a,e			;9e12
	call 0004dh		;9e13   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9e16
color_al_azar:
	ld a,r		;9e17   ; el registro R cambia con cada instruccion
	ld c,a			;9e19
	ld a,(0ea0fh)		;9e1a   ; el numero al azar
	add a,c			;9e1d
	ld (0ea0fh),a		;9e1e   ; el numero al azar
	and 00fh		;9e21
	cp 002h		;9e23
	jr c,color_al_azar		;9e25
	call 0004dh		;9e27   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(ix+024h)		;9e2a   ; su dibujo
	add a,002h		;9e2d
	ld (ix+024h),a		;9e2f   ; su dibujo
otro_filex:
	inc ix		;9e32
	djnz un_filex		;9e34
	ret			;9e36
filex_fuera:
	ld a,005h		;9e37
	add a,b			;9e39
	add a,b			;9e3a
	add a,a			;9e3b
	add a,a			;9e3c
	ld l,a			;9e3d
	ld h,01bh		;9e3e   ; la tabla de los sprites
	ld a,0c0h		;9e40   ; linea 192: fuera de la pantalla
	call 0004dh		;9e42   ; BIOS WRTVRM - Writes data in VRAM
	ld a,004h		;9e45
	add a,l			;9e47
	ld l,a			;9e48
	ld a,0c0h		;9e49   ; linea 192: fuera de la pantalla
	call 0004dh		;9e4b   ; BIOS WRTVRM - Writes data in VRAM
	ld (ix+000h),000h		;9e4e   ; el meteoro: si esta
	jp otro_filex		;9e52
sale_un_filex:
	ld a,(0ea11h)		;9e55   ; si ya no salen mas de este
	or a			;9e58
	jr nz,otro_filex		;9e59
	ld a,(0ea10h)		;9e5b   ; lo que falta para que salga otro de este grupo
	or a			;9e5e
	jr nz,otro_filex		;9e5f
	ld hl,0ea0fh		;9e61   ; el numero al azar
	ld a,r		;9e64   ; el registro R cambia con cada instruccion
	add a,(hl)			;9e66   ; el numero al azar
	ld (hl),a			;9e67   ; el numero al azar
	and 007h		;9e68
	jp nz,otro_filex		;9e6a
	ld a,002h		;9e6d
	ld (0ea10h),a		;9e6f   ; lo que falta para que salga otro de este grupo
	ld (ix+018h),0f0h		;9e72   ; su linea
	ld (ix+000h),0ffh		;9e76   ; el meteoro: si esta
	ld (ix+024h),000h		;9e7a   ; su dibujo
columna_al_azar_6:
	ld a,r		;9e7e   ; el registro R cambia con cada instruccion
	add a,(hl)			;9e80
	ld (hl),a			;9e81
	cp 0f1h		;9e82   ; ¿se sale por un lado?
	jr nc,columna_al_azar_6		;9e84
	ld (ix+00ch),a		;9e86   ; su columna
	jp otro_filex		;9e89
estalla:
	ld a,(ix+018h)		;9e8c   ; hacia donde va, o lo que le queda de explosion
	dec a			;9e8f
	ld (ix+018h),a		;9e90   ; hacia donde va, o lo que le queda de explosion
	jr z,ya_ha_estallado		;9e93
	ld c,a			;9e95
	ld a,001h		;9e96
	ld (0ea29h),a		;9e98   ; si alguno esta estallando
	ld a,(0ea05h)		;9e9b   ; desde que sprite
	add a,b			;9e9e
	add a,a			;9e9f
	add a,a			;9ea0
	ld l,a			;9ea1
	ld h,01bh		;9ea2   ; la tabla de los sprites
	ld a,(ix+010h)		;9ea4   ; su linea
	call 0004dh		;9ea7   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9eaa
	ld a,(ix+008h)		;9eab   ; su columna
	call 0004dh		;9eae   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9eb1
	ld a,015h		;9eb2
	add a,c			;9eb4
	add a,a			;9eb5
	add a,a			;9eb6
	call 0004dh		;9eb7   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9eba
	ld a,008h		;9ebb   ; rojo
	call 0004dh		;9ebd   ; BIOS WRTVRM - Writes data in VRAM
	ret			;9ec0
ya_ha_estallado:
	ld a,(0ea05h)		;9ec1   ; desde que sprite
	add a,b			;9ec4
	add a,a			;9ec5
	add a,a			;9ec6
	ld l,a			;9ec7
	ld h,01bh		;9ec8   ; la tabla de los sprites
	ld a,0c0h		;9eca   ; linea 192: fuera de la pantalla
	call 0004dh		;9ecc   ; BIOS WRTVRM - Writes data in VRAM
	ld (ix+000h),000h		;9ecf   ; el enemigo: 0, no esta; 1, estalla; FFh, vuela
	ret			;9ed3
frena:
	ld a,(0ea25h)		;9ed4   ; lo que se frena
	ld b,a			;9ed7
vueltas_vacias:
	add ix,de		;9ed8   ; diez sumas que no sirven para nada mas que tardar
	add ix,de		;9eda
	add ix,de		;9edc
	add ix,de		;9ede
	add ix,de		;9ee0
	djnz vueltas_vacias		;9ee2
	ret			;9ee4
letrero:		; HL, donde; IX, el texto, hasta un cero
	ld a,(ix+000h)		;9ee5
	or a			;9ee8
	ret z			;9ee9
	inc ix		;9eea
	ex de,hl			;9eec
	add a,a			;9eed   ; por ocho
	ld l,a			;9eee
	ld h,000h		;9eef
	add hl,hl			;9ef1
	add hl,hl			;9ef2
	ld bc,0b400h		;9ef3   ; caracteres
	add hl,bc			;9ef6
	ex de,hl			;9ef7
	ld b,008h		;9ef8
una_linea_de_letra:
	ld a,(de)			;9efa
	inc de			;9efb
	call 0004dh		;9efc   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;9eff
	djnz una_linea_de_letra		;9f00
	jp letrero		;9f02   ; un letrero
escribe_los_puntos:
	ld hl,(0ea15h)		;9f05   ; los puntos, de cien en cien
	exx			;9f08
	ld hl,00078h		;9f09
	exx			;9f0c
	ld de,02710h		;9f0d   ; de diez mil en diez mil
	call una_cifra		;9f10   ; una cifra
	ld de,003e8h		;9f13
	call una_cifra		;9f16   ; una cifra
	ld de,00064h		;9f19
	call una_cifra		;9f1c   ; una cifra
	ld de,0000ah		;9f1f
	call una_cifra		;9f22   ; una cifra
	ld a,l			;9f25
	jp pinta_la_cifra		;9f26
una_cifra:
	xor a			;9f29
resta_una_vez:
	inc a			;9f2a
	sbc hl,de		;9f2b
	jp nc,resta_una_vez		;9f2d
	add hl,de			;9f30
	dec a			;9f31
pinta_la_cifra:
	add a,a			;9f32
	add a,a			;9f33
	add a,a			;9f34
	exx			;9f35
	ld e,a			;9f36
	ld d,000h		;9f37
	ld ix,0b580h		;9f39
	add ix,de		;9f3d
	ld a,(ix+000h)		;9f3f
	call 0004dh		;9f42   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9f45
	ld a,(ix+001h)		;9f46
	call 0004dh		;9f49   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9f4c
	ld a,(ix+002h)		;9f4d
	call 0004dh		;9f50   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9f53
	ld a,(ix+003h)		;9f54
	call 0004dh		;9f57   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9f5a
	ld a,(ix+004h)		;9f5b
	call 0004dh		;9f5e   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9f61
	ld a,(ix+005h)		;9f62
	call 0004dh		;9f65   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9f68
	ld a,(ix+006h)		;9f69
	call 0004dh		;9f6c   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9f6f
	inc l			;9f70
	exx			;9f71
	ret			;9f72
naves_de_repuesto:
	ld hl,000c0h		;9f73
	ld bc,00020h		;9f76   ; 32 bytes
	xor a			;9f79
	call 00056h		;9f7a   ; BIOS FILVRM - Fills VRAM with value
	ld a,(0ea19h)		;9f7d   ; las naves de repuesto
	or a			;9f80
	ret z			;9f81
	ld c,a			;9f82
	ld hl,000c0h		;9f83
una_navecita:
	ld ix,09f9bh		;9f86   ; dibujo nave de repuesto
	ld b,008h		;9f8a
una_linea_de_nave:
	ld a,(ix+000h)		;9f8c
	call 0004dh		;9f8f   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;9f92
	inc ix		;9f93
	djnz una_linea_de_nave		;9f95
	dec c			;9f97
	jr nz,una_navecita		;9f98
	ret			;9f9a

; ----------------------------------------------------------------------
; DATOS dibujo_nave_de_repuesto: La navecita del marcador
;   0x9f9b..0x9fa3  (8 bytes)
DATA_dibujo_nave_de_repuesto:
	defb 010h,010h,038h,0bah,0feh,0bah,0feh,0bah	; 9f9b  ..8.....

; ======================================================================
; CODIGO 0x9fa3..0xa315  (882 bytes)
; ======================================================================


suelta_bomba_hacia:		; D, hacia que lado
	ld a,(0ea17h)		;9fa3   ; cuantas bombas hay
	cp 006h		;9fa6   ; como mucho, seis a la vez
	ret nc			;9fa8
	ld a,(ix+010h)		;9fa9   ; su linea
	cp 008h		;9fac
	ret c			;9fae   ; muy arriba no
	cp 0b0h		;9faf
	ret nc			;9fb1   ; ni muy abajo
	ld iy,0e882h		;9fb2   ; las ocho bombas
	ld c,008h		;9fb6
busca_bomba:
	ld a,(iy+000h)		;9fb8   ; el tiro: si esta
	or a			;9fbb
	jr z,esta_bomba		;9fbc
	inc iy		;9fbe
	dec c			;9fc0
	jr nz,busca_bomba		;9fc1
	ret			;9fc3
esta_bomba:
	ld (iy+000h),002h		;9fc4   ; el tiro: si esta
	ld a,(ix+008h)		;9fc8   ; su columna
	add a,007h		;9fcb
	ld (iy+010h),a		;9fcd   ; su columna
	ld a,(ix+010h)		;9fd0   ; su linea
	add a,007h		;9fd3
	and 0fch		;9fd5
	ld (iy+020h),a		;9fd7   ; su linea
	ld (iy+050h),d		;9fda   ; hacia que lado va
	ld a,(0ea17h)		;9fdd   ; cuantas bombas hay
	inc a			;9fe0
	ld (0ea17h),a		;9fe1   ; cuantas bombas hay
	ret			;9fe4
suelta_bomba_si_toca:
	ld a,(0ea17h)		;9fe5   ; cuantas bombas hay
	cp 006h		;9fe8
	ret nc			;9fea
	ld a,(ix+010h)		;9feb   ; su linea
	cp 008h		;9fee
	ret c			;9ff0
	cp 05ah		;9ff1   ; solo desde la mitad de arriba
	ret nc			;9ff3
	ld a,r		;9ff4   ; el registro R cambia con cada instruccion
	ld c,a			;9ff6
	ld a,(0ea0fh)		;9ff7   ; el numero al azar
	add a,c			;9ffa
	ld c,a			;9ffb
	ld a,r		;9ffc   ; el registro R cambia con cada instruccion
	add a,c			;9ffe
	ld (0ea0fh),a		;9fff   ; el numero al azar
	ld c,a			;a002
	ld a,(0ea1fh)		;a003   ; lo poco que disparan: cuanto mas bajo, mas
	cp c			;a006
	ret nc			;a007   ; no toca
	ld iy,0e882h		;a008   ; las ocho bombas
	ld c,008h		;a00c
busca_bomba_2:
	ld a,(iy+000h)		;a00e   ; el tiro: si esta
	or a			;a011
	jr z,esta_bomba_2		;a012
	inc iy		;a014
	dec c			;a016
	jr nz,busca_bomba_2		;a017
	ret			;a019
esta_bomba_2:
	ld (iy+000h),002h		;a01a   ; el tiro: si esta
	ld a,(ix+008h)		;a01e   ; su columna
	add a,007h		;a021
	ld (iy+010h),a		;a023   ; su columna
	ld a,(ix+010h)		;a026   ; su linea
	add a,007h		;a029
	and 0fch		;a02b
	ld (iy+020h),a		;a02d   ; su linea
	ld a,(0ea0dh)		;a030   ; la nave: columna
	cp (ix+008h)		;a033   ; su columna
	jr nc,hacia_la_derecha_3		;a036
	ld a,r		;a038   ; el registro R cambia con cada instruccion
	and 003h		;a03a
	cp 001h		;a03c
	jr c,muy_de_lado		;a03e
	jr z,recta		;a040
	ld (iy+050h),0ffh		;a042   ; hacia que lado va
una_bomba_mas:
	ld a,(0ea17h)		;a046   ; cuantas bombas hay
	inc a			;a049
	ld (0ea17h),a		;a04a   ; cuantas bombas hay
	ret			;a04d
muy_de_lado:
	ld (iy+050h),0feh		;a04e   ; hacia que lado va
	jp una_bomba_mas		;a052
recta:
	ld (iy+050h),000h		;a055   ; hacia que lado va
	jp una_bomba_mas		;a059
hacia_la_derecha_3:
	ld a,r		;a05c   ; el registro R cambia con cada instruccion
	and 003h		;a05e
	cp 001h		;a060
	jr c,muy_de_lado_2		;a062
	jr z,recta_2		;a064
	ld (iy+050h),001h		;a066   ; hacia que lado va
una_bomba_mas_2:
	ld a,(0ea17h)		;a06a   ; cuantas bombas hay
	inc a			;a06d
	ld (0ea17h),a		;a06e   ; cuantas bombas hay
	ret			;a071
muy_de_lado_2:
	ld (iy+050h),002h		;a072   ; hacia que lado va
	jp una_bomba_mas_2		;a076
recta_2:
	ld (iy+050h),000h		;a079   ; hacia que lado va
	jp una_bomba_mas_2		;a07d

; ----------------------------------------------------------------------
; ===== TE DAN =====
; ----------------------------------------------------------------------
mira_si_te_dan:
	ld b,008h		;a080
	ld ix,0e800h		;a082   ; los enemigos: los cuatro del primer grupo
un_enemigo:
	ld a,(ix+000h)		;a086   ; el enemigo: 0, no esta; 1, estalla; FFh, vuela
	or a			;a089
	jp m,choca_con_enemigo		;a08a   ; FFh: vuela
otro_enemigo:
	inc ix		;a08d
	djnz un_enemigo		;a08f
	ld b,006h		;a091
	ld ix,0e900h		;a093   ; los seis meteoros
un_meteoro:
	ld a,(ix+000h)		;a097   ; el meteoro: si esta
	or a			;a09a
	jp nz,choca_con_meteoro		;a09b
otro_meteoro:
	inc ix		;a09e
	djnz un_meteoro		;a0a0
	jp mira_las_bombas		;a0a2
choca_con_enemigo:
	ld a,(0ea0eh)		;a0a5   ; la nave: linea
	add a,00fh		;a0a8
	ld c,a			;a0aa
	ld a,(ix+010h)		;a0ab   ; su linea
	cp c			;a0ae
	jr nc,otro_enemigo		;a0af
	ld a,(0ea0eh)		;a0b1   ; la nave: linea
	sub 004h		;a0b4
	ld c,a			;a0b6
	ld a,(ix+010h)		;a0b7   ; su linea
	cp c			;a0ba
	jr c,otro_enemigo		;a0bb
	ld a,(0ea0dh)		;a0bd   ; la nave: columna
	ld c,(ix+008h)		;a0c0   ; su columna
	sub 00eh		;a0c3
	cp c			;a0c5
	jr nc,otro_enemigo		;a0c6
	ld a,(0ea0dh)		;a0c8   ; la nave: columna
	add a,00dh		;a0cb
	cp c			;a0cd
	jr c,otro_enemigo		;a0ce
	ld a,001h		;a0d0
	ld (0ea14h),a		;a0d2   ; si te han dado
	ret			;a0d5
choca_con_meteoro:
	ld a,(0ea0eh)		;a0d6   ; la nave: linea
	add a,00fh		;a0d9
	ld c,a			;a0db
	ld a,(ix+018h)		;a0dc   ; su linea
	cp c			;a0df
	jr nc,otro_meteoro		;a0e0
	ld a,(0ea0eh)		;a0e2   ; la nave: linea
	sub 004h		;a0e5
	ld c,a			;a0e7
	ld a,(ix+018h)		;a0e8   ; su linea
	cp c			;a0eb
	jr c,otro_meteoro		;a0ec
	ld a,(0ea0dh)		;a0ee   ; la nave: columna
	ld c,(ix+00ch)		;a0f1   ; su columna
	sub 00eh		;a0f4
	cp c			;a0f6
	jr nc,otro_meteoro		;a0f7
	ld a,(0ea0dh)		;a0f9   ; la nave: columna
	add a,00dh		;a0fc
	cp c			;a0fe
	jr c,otro_meteoro		;a0ff
	ld a,001h		;a101
	ld (0ea14h),a		;a103   ; si te han dado
	ret			;a106
mira_las_bombas:
	ld ix,0e882h		;a107   ; las ocho bombas
	ld b,008h		;a10b
una_bomba_te_da:
	ld a,(ix+000h)		;a10d   ; el tiro: si esta
	or a			;a110
	jp nz,choca_con_bomba		;a111
otra_bomba_te_da:
	inc ix		;a114
	djnz una_bomba_te_da		;a116
	ret			;a118
choca_con_bomba:
	ld a,(0ea0eh)		;a119   ; la nave: linea
	add a,010h		;a11c
	ld c,a			;a11e
	ld a,(ix+020h)		;a11f   ; su linea
	cp c			;a122
	jr nc,otra_bomba_te_da		;a123
	ld a,(0ea0eh)		;a125   ; la nave: linea
	add a,004h		;a128
	ld c,a			;a12a
	ld a,(ix+020h)		;a12b   ; su linea
	cp c			;a12e
	jr c,otra_bomba_te_da		;a12f
	ld a,(0ea0dh)		;a131   ; la nave: columna
	ld c,a			;a134
	ld a,(ix+010h)		;a135   ; su columna
	inc c			;a138
	cp c			;a139
	jp c,otra_bomba_te_da		;a13a
	ld d,a			;a13d
	ld a,c			;a13e
	add a,00eh		;a13f
	ld c,a			;a141
	ld a,d			;a142
	cp c			;a143
	jp nc,otra_bomba_te_da		;a144
	ld a,001h		;a147
	ld (0ea14h),a		;a149   ; si te han dado
	ret			;a14c

; ----------------------------------------------------------------------
; ===== EL SONIDO =====
; ----------------------------------------------------------------------
ruido_disparo:
	ld a,(0ea28h)		;a14d   ; que ruido suena: 1, disparo; 2, explosion
	cp 002h		;a150
	ret nc			;a152   ; suena una explosion
	ld a,002h		;a153   ; tono de la voz B, parte fina
	ld e,000h		;a155
	call 00093h		;a157   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,005h		;a15a
	ld e,001h		;a15c
	call 00093h		;a15e   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00ah		;a161   ; volumen de la voz C
	ld e,00eh		;a163
	call 00093h		;a165   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,009h		;a168   ; volumen de la voz B
	ld e,00dh		;a16a
	call 00093h		;a16c   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,0b8h		;a16f
	ld a,007h		;a171   ; que voces suenan, y cual lleva ruido
	call 00093h		;a173   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,001h		;a176
	ld (0ea28h),a		;a178   ; que ruido suena: 1, disparo; 2, explosion
	ld a,015h		;a17b
	ld (0ea27h),a		;a17d   ; lo que le queda al ruido
	ret			;a180
sigue_el_ruido:
	ld a,(0ea28h)		;a181   ; que ruido suena: 1, disparo; 2, explosion
	cp 002h		;a184
	jr z,sigue_la_explosion		;a186
	cp 001h		;a188
	ret c			;a18a   ; ninguno
	ld a,(0ea27h)		;a18b   ; lo que le queda al ruido
	ld e,a			;a18e
	ld a,003h		;a18f   ; tono de la voz B, parte gruesa
	call 00093h		;a191   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,(0ea27h)		;a194   ; lo que le queda al ruido
	ld e,a			;a197
	ld a,004h		;a198   ; tono de la voz C, parte fina
	call 00093h		;a19a   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,(0ea27h)		;a19d   ; lo que le queda al ruido
	dec a			;a1a0
	ld (0ea27h),a		;a1a1   ; lo que le queda al ruido
	ret nz			;a1a4
	xor a			;a1a5
	ld (0ea28h),a		;a1a6   ; que ruido suena: 1, disparo; 2, explosion
	ld a,009h		;a1a9   ; volumen de la voz B
	ld e,000h		;a1ab
	call 00093h		;a1ad   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00ah		;a1b0   ; volumen de la voz C
	ld e,000h		;a1b2
	call 00093h		;a1b4   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;a1b7
sigue_la_explosion:
	ld a,(0ea27h)		;a1b8   ; lo que le queda al ruido
	ld c,a			;a1bb
	add a,a			;a1bc   ; por tres
	add a,c			;a1bd
	ld e,a			;a1be
	ld a,006h		;a1bf   ; periodo del ruido
	call 00093h		;a1c1   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,c			;a1c4
	and 003h		;a1c5
	ld e,a			;a1c7
	ld a,003h		;a1c8   ; tono de la voz B, parte gruesa
	call 00093h		;a1ca   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,c			;a1cd
	and 003h		;a1ce
	ld e,a			;a1d0
	ld a,005h		;a1d1
	call 00093h		;a1d3   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,c			;a1d6
	dec a			;a1d7
	ld (0ea27h),a		;a1d8   ; lo que le queda al ruido
	ret			;a1db
ruido_explosion:
	ld e,088h		;a1dc
	ld a,007h		;a1de   ; que voces suenan, y cual lleva ruido
	call 00093h		;a1e0   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00ah		;a1e3   ; volumen de la voz C
	ld e,00fh		;a1e5
	call 00093h		;a1e7   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,009h		;a1ea   ; volumen de la voz B
	ld e,00ch		;a1ec
	call 00093h		;a1ee   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,004h		;a1f1   ; tono de la voz C, parte fina
	ld e,000h		;a1f3
	call 00093h		;a1f5   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,002h		;a1f8   ; tono de la voz B, parte fina
	ld e,000h		;a1fa
	call 00093h		;a1fc   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,002h		;a1ff
	ld (0ea28h),a		;a201   ; que ruido suena: 1, disparo; 2, explosion
	ld a,00ch		;a204
	ld (0ea27h),a		;a206   ; lo que le queda al ruido
	ret			;a209
calla_ruidos:
	ld a,00ah		;a20a   ; volumen de la voz C
	ld e,000h		;a20c
	call 00093h		;a20e   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,009h		;a211   ; volumen de la voz B
	ld e,000h		;a213
	call 00093h		;a215   ; BIOS WRTPSG - Writes data to PSG-register
	xor a			;a218
	ld (0ea28h),a		;a219   ; que ruido suena: 1, disparo; 2, explosion
	ret			;a21c
coloca_estrellas:
	ld de,0e980h		;a21d   ; donde esta cada estrella
	ld hl,0af1fh		;a220   ; estrellas
	ld bc,00080h		;a223
	ldir		;a226
	ret			;a228
copia_caracteres:
	ld de,00000h		;a229
	ld hl,0b400h		;a22c   ; caracteres
	ld bc,00400h		;a22f
	call 0005ch		;a232   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld de,00400h		;a235
	ld hl,0b000h		;a238   ; dibujos del titulo
	ld bc,00400h		;a23b
	call 0005ch		;a23e   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ret			;a241
a_cero:
	ld hl,0ea00h		;a242   ; la rutina del primer grupo
	ld de,0ea01h		;a245   ; la rutina del primer grupo
	ld bc,00078h		;a248
	ld (hl),000h		;a24b   ; la rutina del primer grupo
	ldir		;a24d
	ld a,001h		;a24f
	ld (0ea2bh),a		;a251   ; lo deprisa que va la musica
	ld (0ea2ch),a		;a254   ; cada cuantas interrupciones toca
	ld a,005h		;a257
	ld (0ea25h),a		;a259   ; lo que se frena
	ld a,00dh		;a25c
	ld (0ea36h),a		;a25e   ; la forma de la envolvente
	ld a,00bh		;a261
	ld (0ea45h),a		;a263   ; no lo lee nadie
	ret			;a266
color_del_titulo:
	ld a,(0ea80h)		;a267   ; el color de los caracteres del titulo
	ld hl,02010h		;a26a   ; los caracteres 80h en adelante
	ld bc,00010h		;a26d
	call 00056h		;a270   ; BIOS FILVRM - Fills VRAM with value
	ret			;a273
copia_dibujos:
	ld de,03800h		;a274   ; en los dibujos de los sprites
	ld hl,0b800h		;a277   ; dibujos sprizer
	ld bc,007ffh		;a27a
	call 0005ch		;a27d   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ret			;a280
mueve_estrellas:		; Son puntos sueltos en la pantalla: los borra y los pinta mas abajo
	ld a,(0ea1ah)		;a281   ; una vez si y otra no, para las estrellas
	inc a			;a284
	and 001h		;a285
	ld (0ea1ah),a		;a287   ; una vez si y otra no, para las estrellas
	ret z			;a28a   ; una vuelta si y otra no
	ld b,014h		;a28b   ; veinte grandes
	ld ix,0e980h		;a28d   ; donde esta cada estrella
una_estrella_grande:
	ld l,(ix+000h)		;a291
	ld h,(ix+001h)		;a294
	call 0004ah		;a297   ; BIOS RDVRM - Reads the content of VRAM
	and 0cfh		;a29a
	call 0004dh		;a29c   ; BIOS WRTVRM - Writes data in VRAM
	inc l			;a29f
	call 0004ah		;a2a0   ; BIOS RDVRM - Reads the content of VRAM
	and 0cfh		;a2a3
	call 0004dh		;a2a5   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;a2a8
	ld a,l			;a2a9
	and 007h		;a2aa
	jp nz,pinta_la_grande		;a2ac
	ld de,000f8h		;a2af   ; a la fila de abajo
	add hl,de			;a2b2
	ld a,h			;a2b3
	cp 018h		;a2b4
	jr z,grande_arriba_otra_vez		;a2b6
pinta_la_grande:
	call 0004ah		;a2b8   ; BIOS RDVRM - Reads the content of VRAM
	or 030h		;a2bb
	call 0004dh		;a2bd   ; BIOS WRTVRM - Writes data in VRAM
	ld (ix+000h),l		;a2c0
	ld (ix+001h),h		;a2c3
	inc l			;a2c6
	call 0004ah		;a2c7   ; BIOS RDVRM - Reads the content of VRAM
	or 030h		;a2ca
	call 0004dh		;a2cc   ; BIOS WRTVRM - Writes data in VRAM
	inc ix		;a2cf
	inc ix		;a2d1
	djnz una_estrella_grande		;a2d3
	ld b,00eh		;a2d5   ; y catorce pequeñas
una_estrella_pequena:
	ld l,(ix+000h)		;a2d7
	ld h,(ix+001h)		;a2da
	call 0004ah		;a2dd   ; BIOS RDVRM - Reads the content of VRAM
	and 0fdh		;a2e0
	call 0004dh		;a2e2   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;a2e5
	ld a,l			;a2e6
	and 007h		;a2e7
	jp nz,pinta_la_pequena		;a2e9
	ld de,000f8h		;a2ec
	add hl,de			;a2ef
	ld a,h			;a2f0
	cp 018h		;a2f1
	jp z,pequena_arriba_otra_vez		;a2f3
pinta_la_pequena:
	call 0004ah		;a2f6   ; BIOS RDVRM - Reads the content of VRAM
	or 002h		;a2f9
	call 0004dh		;a2fb   ; BIOS WRTVRM - Writes data in VRAM
	ld (ix+000h),l		;a2fe
	ld (ix+001h),h		;a301
	inc ix		;a304
	inc ix		;a306
	djnz una_estrella_pequena		;a308
	ret			;a30a
grande_arriba_otra_vez:
	ld h,001h		;a30b
	jp pinta_la_grande		;a30d
pequena_arriba_otra_vez:
	ld h,001h		;a310
	jp pinta_la_pequena		;a312

; ----------------------------------------------------------------------
; DATOS resto_5: Codigo al que no llega nadie
;   0xa315..0xa31a  (5 bytes)
DATA_resto_5:
	defb 03ah,02bh,0eah,018h,008h	; a315

; ======================================================================
; CODIGO 0xa31a..0xa478  (350 bytes)
; ======================================================================


calla_musica:
	di			;a31a
	ld a,0c9h		;a31b   ; un RET en el gancho
	ld (0fd9ah),a		;a31d   ; el gancho de la interrupcion
	ei			;a320
	ret			;a321
empieza_musica:
	di			;a322
	push af			;a323
	ld a,0c3h		;a324
	ld (0fd9ah),a		;a326   ; el gancho de la interrupcion
	ld hl,interrupcion		;a329
	ld (0fd9bh),hl		;a32c   ; a donde salta
	pop af			;a32f
	ei			;a330
	call elige_musica		;a331   ; elige la musica
	xor a			;a334
	ld (0ea46h),a		;a335   ; si ya esta dentro
	ld (0ea47h),a		;a338   ; cuantas vueltas ha dado la musica
	ret			;a33b
toca_una_nota:
	ld a,(0ea31h)		;a33c   ; lo que le queda a la nota
	dec a			;a33f
	ld (0ea31h),a		;a340   ; lo que le queda a la nota
	cp 000h		;a343
	ret nz			;a345   ; la de antes sigue
	ld a,002h		;a346
	ld (0ea31h),a		;a348   ; lo que le queda a la nota
	ld hl,(0ea2fh)		;a34b   ; por donde va
siguiente_byte:
	ld a,(hl)			;a34e
	or a			;a34f
	jr nz,mira_el_byte		;a350
	ld hl,(0ea2dh)		;a352   ; un cero: desde el principio
	ld a,(hl)			;a355
	push hl			;a356
	ld hl,0ea47h		;a357   ; cuantas vueltas ha dado la musica
	inc (hl)			;a35a   ; cuantas vueltas ha dado la musica
	pop hl			;a35b
mira_el_byte:
	and 0f0h		;a35c
	cp 0e0h		;a35e
	jr nz,nota		;a360
	ld a,(hl)			;a362
	and 00fh		;a363
	rla			;a365
	rla			;a366
	ld e,a			;a367
	ld a,00ch		;a368
	call al_chip		;a36a   ; un registro del sonido
	inc hl			;a36d
	ld (0ea2fh),hl		;a36e   ; por donde va
	jr siguiente_byte		;a371
nota:
	ld a,(hl)			;a373
	inc hl			;a374
	ld (0ea2fh),hl		;a375   ; por donde va
	bit 7,a		;a378   ; una duracion
	jr nz,duracion		;a37a
	ld hl,0a478h		;a37c   ; tonos
	ld c,a			;a37f
	ld b,000h		;a380
	sla c		;a382
	rl b		;a384
	add hl,bc			;a386
	ld a,(hl)			;a387
	inc hl			;a388
	add a,(hl)			;a389
	jr c,pone_el_tono		;a38a
	cp 000h		;a38c
	jr nz,con_su_volumen		;a38e
	ld e,000h		;a390   ; un silencio
	ld a,008h		;a392
	call al_chip		;a394   ; un registro del sonido
	jr pone_el_tono		;a397
con_su_volumen:
	ld a,(0ea35h)		;a399   ; el volumen
	ld e,a			;a39c
	ld a,008h		;a39d
	call al_chip		;a39f   ; un registro del sonido
pone_el_tono:
	ld a,000h		;a3a2
	dec hl			;a3a4
	ld e,(hl)			;a3a5
	call al_chip		;a3a6   ; un registro del sonido
	inc hl			;a3a9
	inc a			;a3aa
	ld e,(hl)			;a3ab
	call al_chip		;a3ac   ; un registro del sonido
	ld a,(0ea36h)		;a3af   ; la forma de la envolvente
	ld e,a			;a3b2
	ld a,00dh		;a3b3
	call al_chip		;a3b5   ; un registro del sonido
	ret			;a3b8
duracion:
	and 00fh		;a3b9
	rla			;a3bb
	ld (0ea31h),a		;a3bc   ; lo que le queda a la nota
	ret			;a3bf
elige_musica:
	di			;a3c0
	push af			;a3c1
	ld a,008h		;a3c2
	ld e,01fh		;a3c4   ; el volumen lo lleva la envolvente
	call al_chip		;a3c6   ; un registro del sonido
	pop af			;a3c9
	cp 001h		;a3ca
	jr z,musica_uno		;a3cc   ; cualquier otra, la 1
	cp 002h		;a3ce
	jr z,musica_dos		;a3d0
	cp 003h		;a3d2
	jr z,musica_tres		;a3d4
	cp 004h		;a3d6
	jr z,musica_cuatro		;a3d8
	cp 005h		;a3da
	jr z,musica_cinco		;a3dc
musica_uno:
	ld hl,0a530h		;a3de   ; musica 1
	ld a,00ch		;a3e1
	ld (0ea35h),a		;a3e3   ; el volumen
	ld a,(0a5b3h)		;a3e6
	jr desde_el_principio		;a3e9
musica_dos:
	ld hl,0a552h		;a3eb   ; musica 2
	ld a,00ch		;a3ee
	ld (0ea35h),a		;a3f0   ; el volumen
	ld a,(0a5b4h)		;a3f3
	jr desde_el_principio		;a3f6
musica_tres:
	ld hl,0a564h		;a3f8   ; musica 3
	ld a,00ch		;a3fb
	ld (0ea35h),a		;a3fd   ; el volumen
	ld a,(0a5b5h)		;a400
	jr desde_el_principio		;a403
musica_cuatro:
	ld hl,0a56eh		;a405   ; musica 4
	ld a,00ch		;a408
	ld (0ea35h),a		;a40a   ; el volumen
	ld a,(0a5b6h)		;a40d
	jr desde_el_principio		;a410
musica_cinco:
	ld hl,0a580h		;a412   ; musica 5
	ld a,00ch		;a415
	ld (0ea35h),a		;a417   ; el volumen
	ld a,(0a5b7h)		;a41a
	jr desde_el_principio		;a41d
desde_el_principio:
	ld (0ea2ch),a		;a41f   ; cada cuantas interrupciones toca
	ld (0ea2dh),hl		;a422   ; donde vuelve a empezar la musica
	ld (0ea2fh),hl		;a425   ; por donde va
	ld a,001h		;a428
	ld (0ea33h),a		;a42a   ; interrupciones que faltan
	ld (0ea31h),a		;a42d   ; lo que le queda a la nota
	ld a,(0ea3dh)		;a430   ; lo que tarda en apagarse
	ld e,a			;a433
	ld a,00ch		;a434
	call al_chip		;a436   ; un registro del sonido
	ld a,(0ea36h)		;a439   ; la forma de la envolvente
	ld e,a			;a43c
	ld a,00dh		;a43d
	call al_chip		;a43f   ; un registro del sonido
	ei			;a442
	ret			;a443
interrupcion:		; Cuelga de FD9A
	push af			;a444
	ld a,(0ea33h)		;a445   ; interrupciones que faltan
	dec a			;a448
	jr z,toca		;a449
	ld (0ea33h),a		;a44b   ; interrupciones que faltan
	pop af			;a44e
	di			;a44f
	ret			;a450
toca:
	push bc			;a451
	push de			;a452
	push hl			;a453
	ld a,(0ea46h)		;a454   ; si ya esta dentro
	cp 000h		;a457
	jr nz,sale		;a459   ; ya estaba dentro
	dec a			;a45b
	ld (0ea46h),a		;a45c   ; si ya esta dentro
	call toca_una_nota		;a45f   ; una nota
	ld a,(0ea2ch)		;a462   ; cada cuantas interrupciones toca
	ld (0ea33h),a		;a465   ; interrupciones que faltan
	ld a,000h		;a468
	ld (0ea46h),a		;a46a   ; si ya esta dentro
sale:
	pop hl			;a46d
	pop de			;a46e
	pop bc			;a46f
	pop af			;a470
	di			;a471   ; el trabajo de la BIOS sigue sin interrupciones
	ret			;a472
al_chip:
	call 00093h		;a473   ; BIOS WRTPSG - Writes data to PSG-register
	di			;a476
	ret			;a477

; ----------------------------------------------------------------------
; DATOS tonos: Los tonos de las notas, dos bytes cada uno
;   0xa478..0xa530  (184 bytes)
DATA_tonos:
	defb 000h,000h,0f5h,002h,0d3h,002h,07ch,002h,035h,002h,0fch,001h,0dah,001h,0aah,001h	; a478  ......|.5.......
	defb 07dh,001h,067h,001h,03ch,001h,01ch,001h,000h,001h,0efh,000h,0d5h,000h,0beh,000h	; a488  }.g.<...........
	defb 0b2h,000h,0a0h,000h,08fh,000h,07eh,000h,078h,000h,02dh,001h,015h,002h,00dh,001h	; a498  ......~.x.-.....
	defb 055h,001h,0c7h,000h,0e1h,000h,091h,001h,0c2h,001h,017h,002h,059h,002h,0a3h,002h	; a4a8  U...........Y...
	defb 0a9h,000h,096h,000h,086h,000h,06ah,000h,05fh,000h,059h,000h,050h,000h,047h,000h	; a4b8  ......j._.Y.P.G.
	defb 03fh,000h,03ch,000h,071h,000h,064h,000h,055h,000h,04bh,000h,043h,000h,096h,005h	; a4c8  ?.<.q.d.U.K.C...
	defb 084h,003h,022h,003h,0fah,004h,06fh,004h,0f5h,003h,0bah,003h,052h,003h,001h,000h	; a4d8  .."...o.....R...
	defb 000h,000h,074h,007h,0a4h,006h,0eah,005h,095h,005h,009h,007h,044h,006h,045h,005h	; a4e8  ..t.........D.E.
	defb 0b2h,004h,02fh,004h,000h,000h,0e8h,00eh,012h,00eh,048h,00dh,089h,00ch,0d5h,00bh	; a4f8  ../.......H.....
	defb 02bh,00bh,08ah,00ah,0f3h,009h,064h,009h,0ddh,008h,05eh,008h,0e5h,007h,038h,000h	; a508  +.....d...^...8.
	defb 035h,000h,032h,000h,02fh,000h,02dh,000h,02ah,000h,028h,000h,026h,000h,023h,000h	; a518  5.2./.-.*.(.&.#.
	defb 021h,000h,020h,000h,000h,000h,000h,000h	; a528  !. .....

; ----------------------------------------------------------------------
; DATOS musica_1: La de dos de cada tres oleadas
;   0xa530..0xa552  (34 bytes)
DATA_musica_1:
	defb 059h,054h,051h,029h,059h,054h,051h,029h,058h,054h,051h,029h,058h,054h,051h,029h	; a530  YTQ)YTQ)XTQ)XTQ)
	defb 057h,054h,04fh,029h,057h,054h,04fh,029h,058h,054h,04fh,029h,058h,054h,04fh,029h	; a540  WTO)WTO)XTO)XTO)
	defb 000h,000h	; a550

; ----------------------------------------------------------------------
; DATOS musica_2: La de la otra
;   0xa552..0xa564  (18 bytes)
DATA_musica_2:
	defb 029h,051h,054h,055h,029h,051h,054h,055h,029h,051h,055h,056h,029h,051h,055h,056h	; a552  )QTU)QTU)QUV)QUV
	defb 000h,000h	; a562

; ----------------------------------------------------------------------
; DATOS musica_3: La tercera, que no pide nadie: la cuenta de las oleadas va
;   de 0 a 2
;   0xa564..0xa56e  (10 bytes)
DATA_musica_3:
	defb 050h,057h,053h,058h,04fh,057h,052h,057h,000h,000h	; a564  PWSXOWRW..

; ----------------------------------------------------------------------
; DATOS musica_4: La de los meteoros
;   0xa56e..0xa580  (18 bytes)
DATA_musica_4:
	defb 057h,056h,055h,054h,053h,052h,051h,050h,056h,055h,054h,053h,052h,051h,050h,04fh	; a56e  WVUTSRQPVUTSRQPO
	defb 000h,000h	; a57e

; ----------------------------------------------------------------------
; DATOS musica_5: La de despegar
;   0xa580..0xa5b3  (51 bytes)
DATA_musica_5:
	defb 014h,025h,014h,025h,014h,025h,014h,025h,023h,026h,023h,026h,023h,026h,023h,026h	; a580  .%.%.%.%#&#&#&#&
	defb 02bh,02dh,02bh,02dh,02bh,02dh,02bh,02dh,024h,027h,024h,027h,024h,027h,024h,027h	; a590  +-+-+-+-$'$'$'$'
	defb 02eh,025h,022h,02eh,025h,022h,02eh,025h,022h,02eh,025h,022h,02eh,025h,022h,02eh	; a5a0  .%".%".%".%".%".
	defb 0ffh,000h,000h	; a5b0

; ----------------------------------------------------------------------
; DATOS velocidad_de_cada_musica: Cada cuantas interrupciones toca
;   0xa5b3..0xa5b8  (5 bytes)
DATA_velocidad_de_cada_musica:
	defb 002h,002h,002h,002h,002h	; a5b3

; ----------------------------------------------------------------------
; DATOS picado_de_alto: Lo que baja y sube al lanzarse
;   0xa5b8..0xa5f8  (64 bytes)
DATA_picado_de_alto:
	defb 004h,003h,003h,002h,002h,002h,001h,001h,000h,000h,0ffh,0ffh,0feh,0feh,0feh,0fdh	; a5b8  ................
	defb 0fdh,0fch,0fch,0fch,0fbh,0fbh,0fah,0fah,0fah,0f9h,0f9h,0f8h,0f8h,0f8h,0f7h,0f7h	; a5c8  ................
	defb 0f6h,0f6h,0f6h,0f5h,0f5h,0f4h,0f4h,0f4h,0f3h,0f3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5e8  ................

; ----------------------------------------------------------------------
; DATOS picado_de_lado: Dieciseis curvas de 64 pasos: lo que se mueve de lado
;   0xa5f8..0xa9f8  (1024 bytes)
DATA_picado_de_lado:
	defb 001h,001h,002h,002h,002h,003h,003h,003h,003h,004h,004h,004h,005h,005h,005h,006h	; a5f8  ................
	defb 006h,006h,007h,007h,007h,007h,008h,008h,008h,009h,009h,009h,00ah,00ah,00ah,00ah	; a608  ................
	defb 00bh,00bh,00bh,00ch,00ch,00ch,00dh,00dh,00dh,00dh,00eh,001h,001h,001h,001h,001h	; a618  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; a628  ................
	defb 001h,001h,001h,000h,000h,000h,0ffh,0ffh,0ffh,0feh,0feh,0feh,0feh,0fdh,0fdh,0fdh	; a638  ................
	defb 0fch,0fch,0fch,0fbh,0fbh,0fbh,0fah,0fah,0fah,0fah,0f9h,0f9h,0f9h,0f8h,0f8h,0f8h	; a648  ................
	defb 0f7h,0f7h,0f7h,0f7h,0f6h,0f6h,0f6h,0f5h,0f5h,0f5h,0f4h,0f4h,0f4h,0f4h,0f3h,0f3h	; a658  ................
	defb 0f3h,0f2h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a668  ................
	defb 001h,001h,002h,002h,002h,002h,003h,003h,003h,004h,004h,004h,005h,005h,005h,005h	; a678  ................
	defb 006h,006h,006h,007h,007h,007h,008h,008h,008h,008h,009h,009h,009h,00ah,00ah,00ah	; a688  ................
	defb 00bh,00bh,00bh,00bh,00ch,00ch,00ch,00dh,00dh,00dh,00eh,001h,001h,001h,001h,001h	; a698  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; a6a8  ................
	defb 001h,001h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0feh,0fdh,0fdh,0fdh,0fch	; a6b8  ................
	defb 0fch,0fch,0fch,0fbh,0fbh,0fbh,0fah,0fah,0fah,0f9h,0f9h,0f9h,0f8h,0f8h,0f8h,0f8h	; a6c8  ................
	defb 0f7h,0f7h,0f7h,0f6h,0f6h,0f6h,0f5h,0f5h,0f5h,0f5h,0f4h,0f4h,0f4h,0f3h,0f3h,0f3h	; a6d8  ................
	defb 0f2h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6e8  ................
	defb 001h,001h,001h,002h,002h,002h,003h,003h,003h,003h,004h,004h,004h,005h,005h,005h	; a6f8  ................
	defb 006h,006h,006h,006h,007h,007h,007h,008h,008h,008h,009h,009h,009h,009h,00ah,00ah	; a708  ................
	defb 00ah,00bh,00bh,00bh,00ch,00ch,00ch,00ch,00dh,00dh,00dh,00eh,00eh,00eh,001h,001h	; a718  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; a728  ................
	defb 001h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0feh,0feh,0feh,0fdh,0fdh,0fdh,0fdh,0fch	; a738  ................
	defb 0fch,0fch,0fbh,0fbh,0fbh,0fah,0fah,0fah,0f9h,0f9h,0f9h,0f9h,0f8h,0f8h,0f8h,0f7h	; a748  ................
	defb 0f7h,0f7h,0f6h,0f6h,0f6h,0f6h,0f5h,0f5h,0f5h,0f4h,0f4h,0f4h,0f3h,0f3h,0f3h,0f3h	; a758  ................
	defb 0f2h,0f2h,0f2h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a768  ................
	defb 001h,001h,001h,001h,002h,002h,002h,003h,003h,003h,004h,004h,004h,004h,005h,005h	; a778  ................
	defb 005h,006h,006h,006h,007h,007h,007h,007h,008h,008h,009h,009h,009h,00ah,00ah,00ah	; a788  ................
	defb 00ah,00bh,00bh,00bh,00ch,00ch,00ch,00dh,00dh,00dh,00dh,00eh,00eh,00eh,001h,001h	; a798  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; a7a8  ................
	defb 001h,000h,000h,000h,0ffh,0ffh,0ffh,0feh,0feh,0feh,0fdh,0fdh,0fdh,0fdh,0fch,0fch	; a7b8  ................
	defb 0fch,0fbh,0fbh,0fbh,0fah,0fah,0fah,0fah,0f9h,0f9h,0f9h,0f8h,0f8h,0f8h,0f7h,0f7h	; a7c8  ................
	defb 0f7h,0f7h,0f6h,0f6h,0f6h,0f5h,0f5h,0f5h,0f4h,0f4h,0f4h,0f4h,0f3h,0f3h,0f3h,0f2h	; a7d8  ................
	defb 0f2h,0f2h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7e8  ................
	defb 000h,001h,001h,001h,002h,002h,002h,002h,003h,003h,003h,004h,004h,004h,005h,005h	; a7f8  ................
	defb 005h,005h,006h,006h,006h,007h,007h,007h,008h,008h,008h,008h,009h,009h,009h,00ah	; a808  ................
	defb 00ah,00ah,00bh,00bh,00bh,00bh,00ch,00ch,00ch,00dh,00dh,00dh,00eh,00eh,00eh,00eh	; a818  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; a828  ................
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0feh,0feh,0feh,0feh,0fdh,0fdh,0fdh,0fch,0fch,0fch	; a838  ................
	defb 0fch,0fbh,0fbh,0fbh,0fah,0fah,0fah,0f9h,0f9h,0f9h,0f8h,0f8h,0f8h,0f8h,0f7h,0f7h	; a848  ................
	defb 0f7h,0f6h,0f6h,0f6h,0f5h,0f5h,0f5h,0f5h,0f4h,0f4h,0f4h,0f4h,0f3h,0f3h,0f3h,0f2h	; a858  ................
	defb 0f2h,0f2h,0f2h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a868  ................
	defb 000h,000h,001h,001h,001h,002h,002h,002h,003h,003h,003h,003h,004h,004h,004h,005h	; a878  ................
	defb 005h,005h,006h,006h,006h,006h,007h,007h,007h,008h,008h,008h,009h,009h,009h,009h	; a888  ................
	defb 00ah,00ah,00ah,00bh,00bh,00bh,00ch,00ch,00ch,00ch,00dh,00dh,00dh,00eh,00eh,00eh	; a898  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; a8a8  ................
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0feh,0feh,0feh,0fdh,0fdh,0fdh,0fdh,0fch,0fch,0fch	; a8b8  ................
	defb 0fbh,0fbh,0fbh,0fah,0fah,0fah,0f9h,0f9h,0f9h,0f9h,0f8h,0f8h,0f8h,0f7h,0f7h,0f7h	; a8c8  ................
	defb 0f6h,0f6h,0f6h,0f6h,0f5h,0f5h,0f5h,0f4h,0f4h,0f4h,0f3h,0f3h,0f3h,0f3h,0f2h,0f2h	; a8d8  ................
	defb 0f2h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8e8  ................
	defb 000h,000h,001h,001h,001h,001h,002h,002h,002h,003h,003h,003h,004h,004h,004h,005h	; a8f8  ................
	defb 005h,005h,006h,006h,006h,007h,007h,007h,007h,008h,008h,008h,009h,009h,009h,00ah	; a908  ................
	defb 00ah,00ah,00ah,00bh,00bh,00bh,00ch,00ch,00ch,00dh,00dh,00dh,00dh,00eh,00eh,00eh	; a918  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; a928  ................
	defb 000h,000h,0ffh,0ffh,0ffh,0feh,0feh,0feh,0fdh,0fdh,0fdh,0fdh,0fch,0fch,0fch,0fbh	; a938  ................
	defb 0fbh,0fbh,0fah,0fah,0fah,0fah,0f9h,0f9h,0f9h,0f8h,0f8h,0f8h,0f7h,0f7h,0f7h,0f7h	; a948  ................
	defb 0f6h,0f6h,0f6h,0f5h,0f5h,0f5h,0f4h,0f4h,0f4h,0f4h,0f3h,0f3h,0f3h,0f2h,0f2h,0f2h	; a958  ................
	defb 0f1h,0f1h,0f1h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a968  ................
	defb 000h,000h,000h,001h,001h,001h,002h,002h,002h,002h,003h,003h,003h,004h,004h,004h	; a978  ................
	defb 005h,005h,005h,005h,006h,006h,006h,007h,007h,007h,008h,008h,008h,008h,009h,009h	; a988  ................
	defb 009h,00ah,00ah,00ah,00bh,00bh,00bh,00bh,00ch,00ch,00ch,00dh,00dh,00dh,00eh,00eh	; a998  ................
	defb 00eh,00eh,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; a9a8  ................
	defb 000h,0ffh,0ffh,0ffh,0feh,0feh,0feh,0feh,0fdh,0fdh,0fdh,0fch,0fch,0fch,0fch,0fbh	; a9b8  ................
	defb 0fbh,0fbh,0fah,0fah,0fah,0f9h,0f9h,0f9h,0f8h,0f8h,0f8h,0f8h,0f7h,0f7h,0f7h,0f6h	; a9c8  ................
	defb 0f6h,0f6h,0f5h,0f5h,0f5h,0f5h,0f4h,0f4h,0f4h,0f3h,0f3h,0f3h,0f2h,0f2h,0f2h,0f2h	; a9d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9e8  ................

; ----------------------------------------------------------------------
; DATOS bajada: Las curvas con que bajan, de dieciseis pasos
;   0xa9f8..0xab41  (329 bytes)
DATA_bajada:
	defb 001h,002h,001h,002h,002h,001h,002h,001h,002h,002h,001h,002h,001h,002h,002h,001h	; a9f8  ................
	defb 001h,002h,001h,002h,002h,001h,002h,001h,002h,002h,001h,002h,001h,002h,002h,001h	; aa08  ................
	defb 001h,001h,002h,001h,002h,001h,001h,002h,001h,001h,002h,001h,002h,001h,001h,002h	; aa18  ................
	defb 001h,001h,002h,001h,002h,001h,001h,002h,001h,001h,002h,001h,002h,001h,001h,002h	; aa28  ................
	defb 001h,001h,001h,001h,002h,001h,001h,001h,001h,002h,001h,001h,001h,001h,002h,001h	; aa38  ................
	defb 001h,001h,001h,001h,002h,001h,001h,001h,001h,002h,001h,001h,001h,001h,002h,001h	; aa48  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; aa58  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; aa68  ................
	defb 000h,001h,001h,001h,001h,000h,001h,001h,001h,001h,000h,001h,001h,001h,001h,001h	; aa78  ................
	defb 000h,001h,001h,001h,001h,000h,001h,001h,001h,001h,000h,001h,001h,001h,001h,001h	; aa88  ................
	defb 000h,001h,000h,001h,001h,000h,001h,000h,001h,001h,000h,001h,000h,001h,001h,001h	; aa98  ................
	defb 000h,001h,000h,001h,001h,000h,001h,000h,001h,001h,000h,001h,000h,001h,001h,001h	; aaa8  ................
	defb 000h,000h,001h,000h,001h,000h,000h,001h,000h,001h,000h,000h,001h,000h,001h,000h	; aab8  ................
	defb 000h,000h,001h,000h,001h,000h,000h,001h,000h,001h,000h,000h,001h,000h,001h,000h	; aac8  ................
	defb 000h,000h,000h,000h,001h,000h,000h,000h,000h,001h,000h,000h,000h,000h,001h,000h	; aad8  ................
	defb 000h,000h,000h,000h,001h,000h,000h,000h,000h,001h,000h,000h,000h,000h,001h,000h	; aae8  ................
	defb 000h,000h,000h,000h,001h,001h,001h,001h,002h,002h,002h,002h,002h,003h,003h,003h	; aaf8  ................
	defb 003h,003h,004h,004h,004h,004h,004h,004h,005h,005h,005h,005h,005h,006h,006h,006h	; ab08  ................
	defb 006h,006h,007h,007h,007h,007h,007h,008h,008h,008h,008h,008h,009h,009h,009h,009h	; ab18  ................
	defb 009h,00ah,00ah,00ah,00ah,00ah,00bh,00bh,00bh,00bh,00ch,00ch,00ch,00ch,00ch,00dh	; ab28  ................
	defb 00dh,00dh,00dh,00dh,00eh,00eh,00eh,00eh,00eh	; ab38  .........

; ----------------------------------------------------------------------
; DATOS rizo_de_lado: El rizo del Bombet, de lado
;   0xab41..0xac10  (207 bytes)
DATA_rizo_de_lado:
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; ab41  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; ab51  ................
	defb 004h,004h,005h,004h,004h,004h,004h,004h,004h,003h,004h,003h,004h,003h,003h,003h	; ab61  ................
	defb 003h,002h,003h,002h,002h,001h,002h,001h,001h,001h,001h,000h,000h,000h,000h,000h	; ab71  ................
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0feh,0feh,0feh,0feh,0fdh,0feh,0fdh,0fdh,0fch,0fdh,0fch	; ab81  ................
	defb 0fdh,0fch,0fch,0fch,0fch,0fch,0fbh,0fch,0fch,0fbh,0fch,0fbh,0fch,0fbh,0fch,0fbh	; ab91  ................
	defb 0fch,0fch,0fbh,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fdh,0fdh,0fch,0feh,0feh,0fdh	; aba1  ................
	defb 0fdh,0feh,0feh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,001h	; abb1  ................
	defb 001h,001h,002h,001h,002h,002h,002h,003h,002h,003h,003h,003h,003h,004h,003h,004h	; abc1  ................
	defb 004h,004h,004h,004h,004h,004h,005h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; abd1  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; abe1  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; abf1  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; ac01  ...............

; ----------------------------------------------------------------------
; DATOS rizo_de_alto: Y de alto
;   0xac10..0xacdf  (207 bytes)
DATA_rizo_de_alto:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0feh,0feh,0feh,0feh,0fdh,0feh,0fdh	; ac30  ................
	defb 0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fch,0fdh,0fch,0fdh,0fch,0fdh,0fch,0fdh,0fch	; ac40  ................
	defb 0fdh,0fdh,0fch,0fdh,0fdh,0fch,0fdh,0fdh,0fdh,0fdh,0feh,0fdh,0fdh,0feh,0feh,0fdh	; ac50  ................
	defb 0feh,0ffh,0feh,0feh,0ffh,0ffh,0feh,000h,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; ac60  ................
	defb 001h,001h,001h,001h,001h,002h,001h,002h,002h,002h,002h,003h,002h,003h,002h,003h	; ac70  ................
	defb 003h,003h,003h,003h,004h,003h,003h,004h,003h,004h,003h,004h,003h,004h,003h,004h	; ac80  ................
	defb 003h,003h,004h,003h,003h,003h,003h,003h,003h,003h,003h,002h,003h,002h,002h,002h	; ac90  ................
	defb 002h,001h,002h,001h,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; aca0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; acb0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; acc0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; acd0  ...............

; ----------------------------------------------------------------------
; DATOS dibujos_de_la_nave: La nave, sus llamas y la explosion: 18 sprites
;   0xacdf..0xaf1f  (576 bytes)
DATA_dibujos_de_la_nave:
	defb 001h,001h,001h,001h,001h,003h,002h,002h,002h,002h,042h,0d6h,0d6h,0d6h,0d6h,0c6h	; acdf  ..........B.....
	defb 080h,080h,080h,080h,080h,0c0h,040h,040h,040h,040h,042h,06bh,06bh,06bh,06bh,063h	; acef  ......@@@@Bkkkkc
	defb 000h,000h,000h,000h,002h,000h,021h,021h,024h,024h,02dh,029h,029h,029h,009h,008h	; acff  ......!!$$-)))..
	defb 000h,000h,000h,000h,040h,000h,084h,084h,024h,024h,0b4h,094h,094h,094h,090h,010h	; ad0f  ....@...$$......
	defb 000h,00bh,007h,00dh,007h,006h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad1f  ................
	defb 000h,0a0h,0c0h,060h,040h,080h,040h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; ad2f  ...`@.@.........
	defb 000h,003h,00eh,005h,003h,005h,002h,001h,000h,000h,000h,000h,000h,000h,000h,000h	; ad3f  ................
	defb 000h,0a0h,0c0h,060h,040h,080h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad4f  ...`@.@.........
	defb 000h,002h,006h,005h,00bh,005h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad5f  ................
	defb 000h,080h,0c0h,000h,040h,080h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad6f  ....@.@.........
	defb 000h,002h,007h,007h,00fh,005h,006h,004h,000h,000h,000h,000h,000h,000h,000h,000h	; ad7f  ................
	defb 000h,080h,0c0h,0e0h,040h,0a0h,040h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; ad8f  ....@.@.........
	defb 000h,000h,000h,000h,008h,006h,007h,003h,003h,007h,006h,008h,000h,000h,000h,000h	; ad9f  ................
	defb 000h,000h,000h,000h,010h,060h,0e0h,0c0h,0c0h,0e0h,060h,010h,000h,000h,000h,000h	; adaf  .....`....`.....
	defb 000h,000h,000h,000h,000h,000h,000h,002h,010h,020h,000h,000h,000h,000h,000h,000h	; adbf  ......... ......
	defb 000h,000h,000h,000h,000h,000h,080h,000h,080h,000h,000h,000h,000h,000h,000h,000h	; adcf  ................
	defb 000h,000h,000h,000h,000h,000h,003h,000h,005h,002h,000h,000h,000h,000h,000h,000h	; addf  ................
	defb 000h,000h,000h,000h,000h,080h,020h,080h,000h,040h,000h,000h,000h,000h,000h,000h	; adef  ...... ..@......
	defb 000h,000h,000h,000h,000h,002h,004h,001h,00ah,000h,002h,000h,000h,000h,000h,000h	; adff  ................
	defb 000h,000h,000h,000h,080h,010h,040h,080h,000h,080h,040h,000h,000h,000h,000h,000h	; ae0f  ......@...@.....
	defb 000h,000h,000h,008h,000h,001h,00ah,001h,012h,001h,000h,002h,000h,000h,000h,000h	; ae1f  ................
	defb 000h,000h,000h,080h,008h,020h,040h,080h,0a8h,040h,080h,020h,000h,000h,000h,000h	; ae2f  ..... @..@. ....
	defb 000h,000h,010h,002h,004h,001h,015h,003h,02bh,000h,002h,000h,000h,008h,000h,000h	; ae3f  ........+.......
	defb 000h,080h,004h,000h,0a0h,040h,090h,0c0h,052h,0c0h,020h,080h,000h,001h,000h,000h	; ae4f  .....@..R. .....
	defb 000h,000h,022h,008h,000h,009h,022h,00bh,041h,013h,000h,005h,010h,000h,008h,000h	; ae5f  .."...".A.......
	defb 080h,000h,014h,080h,010h,044h,080h,0e8h,0c1h,014h,040h,028h,000h,080h,008h,000h	; ae6f  .....D....@(....
	defb 001h,040h,000h,008h,000h,021h,084h,011h,083h,008h,022h,001h,011h,000h,040h,000h	; ae7f  .@...!...."...@.
	defb 001h,008h,000h,080h,014h,041h,080h,04ah,020h,090h,0a1h,000h,012h,000h,000h,000h	; ae8f  .....A.J .......
	defb 000h,000h,008h,040h,001h,000h,014h,040h,008h,000h,092h,000h,005h,000h,010h,001h	; ae9f  ...@...@........
	defb 000h,040h,000h,010h,044h,000h,0a0h,00ah,020h,000h,0a4h,000h,040h,001h,010h,000h	; aeaf  .@..D... ...@...
	defb 000h,000h,002h,000h,001h,028h,002h,000h,010h,000h,024h,000h,000h,008h,010h,000h	; aebf  .....(....$.....
	defb 000h,000h,040h,008h,002h,020h,010h,002h,000h,010h,000h,084h,010h,000h,040h,000h	; aecf  ..@.. ........@.
	defb 000h,004h,001h,000h,082h,010h,000h,000h,040h,000h,000h,008h,040h,000h,000h,008h	; aedf  ........@...@...
	defb 040h,000h,004h,000h,010h,000h,004h,000h,000h,000h,004h,001h,000h,088h,000h,000h	; aeef  @...............
	defb 000h,000h,000h,020h,004h,000h,000h,000h,000h,010h,000h,000h,000h,010h,000h,000h	; aeff  ... ............
	defb 000h,000h,000h,010h,001h,000h,000h,000h,000h,000h,001h,000h,000h,000h,004h,040h	; af0f  ...............@

; ----------------------------------------------------------------------
; DATOS estrellas: Donde empiezan las 34 estrellas
;   0xaf1f..0xaf63  (68 bytes)
DATA_estrellas:
	defb 026h,002h,020h,00eh,054h,011h,0feh,00bh,0e4h,006h,060h,008h,0b8h,013h,00ch,009h	; af1f  &. .T.....`.....
	defb 00eh,002h,058h,010h,0b2h,004h,04ch,005h,0a8h,017h,080h,00eh,038h,00dh,0c0h,00ch	; af2f  ..X...L.....8...
	defb 044h,013h,0f4h,002h,03ch,001h,060h,014h,097h,001h,088h,011h,05dh,005h,0edh,009h	; af3f  D...<.`.....]...
	defb 044h,009h,0f2h,00fh,06ch,013h,02ch,004h,0d3h,00bh,010h,001h,043h,005h,0fbh,015h	; af4f  D...l.,.....C...
	defb 0a2h,017h,038h,009h	; af5f

; ----------------------------------------------------------------------
; DATOS trozo_de_codigo_fuente: Un trozo del programa del autor, en
;   ensamblador: LD A,0F4H, CALL FILVRM... No lo lee nadie
;   0xaf63..0xb000  (157 bytes)
DATA_trozo_de_codigo_fuente:
	defb 009h,04ch,044h,020h,041h,02ch,030h,046h,034h,048h,00dh,009h,043h,041h,04ch,04ch	; af63  .LD A,0F4H..CALL
	defb 020h,046h,049h,04ch,056h,052h,04dh,00dh,00dh,009h,04ch,044h,020h,048h,04ch,02ch	; af73   FILVRM...LD HL,
	defb 030h,045h,038h,030h,030h,048h,00dh,009h,04ch,044h,020h,044h,045h,02ch,030h,045h	; af83  0E800H..LD DE,0E
	defb 038h,030h,031h,048h,00dh,009h,04ch,044h,020h,042h,043h,02ch,030h,031h,037h,045h	; af93  801H..LD BC,017E
	defb 048h,00dh,009h,04ch,044h,020h,028h,048h,04ch,029h,02ch,030h,00dh,009h,04ch,044h	; afa3  H..LD (HL),0..LD
	defb 049h,052h,00dh,009h,04ch,044h,020h,041h,02ch,031h,036h,038h,00dh,009h,04ch,044h	; afb3  IR..LD A,168..LD
	defb 020h,028h,053h,048h,049h,050h,059h,029h,02ch,041h,00dh,009h,04ch,044h,020h,041h	; afc3   (SHIPY),A..LD A
	defb 02ch,031h,031h,031h,00dh,009h,04ch,044h,020h,028h,053h,048h,049h,050h,058h,029h	; afd3  ,111..LD (SHIPX)
	defb 02ch,041h,00dh,009h,04ch,044h,020h,041h,02ch,032h,033h,030h,00dh,009h,04ch,044h	; afe3  ,A..LD A,230..LD
	defb 020h,028h,054h,04dh,048h,049h,04eh,044h,029h,02ch,041h,00dh,000h	; aff3   (TMHIND),A..

; ----------------------------------------------------------------------
; DATOS dibujos_del_titulo: Los 128 caracteres del titulo
;   0xb000..0xb400  (1024 bytes)
DATA_dibujos_del_titulo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,00fh,01fh,03fh,07fh,0ffh,0feh,0fch	; b000  ...........?....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,0c0h,0c0h,0c1h,0c3h,0c7h,00fh,00fh,00fh	; b010  ................
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0f0h,0e0h,0c0h,0f9h,0f9h,0f9h,0f9h,0f9h,001h,001h,001h	; b020  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,0f0h,0e0h,0fch,0feh,0ffh,0ffh,0ffh,00fh,00fh,00fh	; b030  ................
	defb 00fh,00fh,00fh,08fh,0cfh,0cfh,0cfh,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,080h,080h	; b040  ................
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,079h,079h,079h,00fh,01fh,03fh,07fh,0ffh,0fch,0f8h,0f0h	; b050  .....yyy..?.....
	defb 0feh,0feh,0feh,0feh,0feh,000h,000h,000h,011h,001h,001h,001h,011h,011h,001h,001h	; b060  ................
	defb 0ffh,0ffh,0ffh,0ffh,0fch,0f8h,0f0h,0e0h,0fch,0feh,0ffh,0ffh,01fh,01fh,01fh,01fh	; b070  ................
	defb 001h,003h,007h,08fh,09fh,09fh,09fh,09fh,000h,000h,080h,080h,0c0h,0c0h,0e0h,0e0h	; b080  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,000h,000h,000h,000h,000h,000h,000h,000h	; b090  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,010h,000h,000h,000h	; b0a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b0b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b0c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b0d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0e4h,0e4h,0e4h,0cah,0cah,0cah,0ffh	; b0e0  ................
	defb 0ffh,0c0h,0bfh,083h,041h,079h,002h,0ffh,0ffh,073h,027h,08fh,08fh,027h,073h,0ffh	; b0f0  ....Ay...s'..'s.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0fch,0fch,0feh,0ffh,0ffh,0ffh,0ffh,0ffh	; b100  ................
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,00fh,00fh,00fh,00fh,0cfh,0cfh,0cfh,0cfh	; b110  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,001h,001h,001h,001h,001h,001h,001h,001h	; b120  ................
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; b130  ................
	defb 0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,080h,080h,080h,080h,080h,080h,081h,083h	; b140  ................
	defb 079h,079h,079h,079h,079h,0f9h,0f1h,0e1h,0f0h,0f0h,0f0h,0f0h,0f0h,0ffh,0ffh,0ffh	; b150  yyyyy...........
	defb 000h,000h,000h,000h,000h,0e0h,0e0h,0e0h,001h,001h,001h,001h,001h,001h,001h,001h	; b160  ................
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; b170  ................
	defb 09fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh,0f0h,0f0h,0f8h,0f8h,0fch,0fch,0feh,01eh	; b180  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,000h,000h,000h,000h,000h,000h,000h,000h	; b190  ................
	defb 000h,000h,000h,000h,0bfh,000h,000h,000h,010h,010h,010h,038h,0ffh,038h,010h,010h	; b1a0  ...........8.8..
	defb 000h,000h,000h,000h,0fbh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h	; b200  ................
	defb 0ffh,07fh,03fh,00fh,00fh,00fh,00fh,03fh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh	; b210  ..?....?........
	defb 080h,080h,080h,080h,080h,080h,080h,080h,001h,001h,001h,001h,001h,001h,001h,001h	; b220  ................
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; b230  ................
	defb 0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0ffh,0ffh,0ffh,0c0h,0c0h,0c0h,0c0h,0c0h	; b240  ................
	defb 0c1h,081h,001h,001h,001h,001h,001h,001h,0ffh,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; b250  ................
	defb 0e0h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; b260  ................
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; b270  ................
	defb 09fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh,01fh,00fh,007h,007h,003h,001h,001h,000h	; b280  ................
	defb 00fh,00fh,08fh,08fh,0cfh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; b290  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h	; b300  ................
	defb 07fh,0ffh,0ffh,0ffh,0feh,0fch,000h,000h,0cfh,0cfh,08fh,00fh,00fh,00fh,000h,000h	; b310  ................
	defb 080h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,001h,0f8h,0f8h,0f8h,0f8h,0f8h,000h,000h	; b320  ................
	defb 0f0h,0f8h,07fh,03fh,01fh,00fh,000h,000h,00fh,00fh,0ffh,0ffh,0feh,0fch,000h,000h	; b330  ...?............
	defb 0cfh,0cfh,08fh,00fh,00fh,00fh,000h,000h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,000h,000h	; b340  ................
	defb 001h,001h,001h,001h,001h,001h,000h,000h,0f0h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h	; b350  ................
	defb 000h,0feh,0feh,0feh,0feh,0feh,000h,000h,001h,001h,000h,000h,000h,000h,000h,000h	; b360  ................
	defb 0e0h,0f0h,0f8h,0ffh,07fh,03fh,000h,000h,01fh,01fh,01fh,0ffh,0feh,0fch,000h,000h	; b370  .....?..........
	defb 09fh,09fh,09fh,01fh,01fh,01fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b380  ................
	defb 07fh,07fh,03fh,03fh,01fh,01fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b390  ..??............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3f0  ................

; ----------------------------------------------------------------------
; DATOS caracteres: Las letras y las cifras
;   0xb400..0xb800  (1024 bytes)
DATA_caracteres:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b400  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b410  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b420  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b430  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b440  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b450  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b460  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b470  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b480  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b490  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,018h,018h,018h,018h,018h,000h,018h,000h	; b500  ................
	defb 036h,012h,024h,000h,000h,000h,000h,000h,034h,07eh,07eh,034h,034h,07eh,034h,000h	; b510  6.$.....4~~44~4.
	defb 03ch,05ah,058h,03ch,01ah,05ah,03ch,000h,000h,064h,068h,010h,02ch,04ch,000h,000h	; b520  <ZX<.Z<..dh.,L..
	defb 038h,064h,030h,060h,06ch,064h,03ah,000h,018h,008h,010h,000h,000h,000h,000h,000h	; b530  8d0`ld:.........
	defb 018h,018h,030h,030h,030h,018h,018h,000h,018h,018h,00ch,00ch,00ch,018h,018h,000h	; b540  ..000...........
	defb 018h,05ah,03ch,07eh,03ch,05ah,018h,000h,000h,018h,018h,07eh,07eh,018h,018h,000h	; b550  .Z<~<Z.....~~...
	defb 000h,000h,000h,000h,000h,018h,008h,010h,000h,000h,000h,07eh,07eh,000h,000h,000h	; b560  ...........~~...
	defb 000h,000h,000h,000h,000h,000h,030h,030h,000h,002h,004h,008h,010h,020h,040h,000h	; b570  ......00..... @.
	defb 03ch,072h,072h,072h,072h,072h,03ch,000h,01ch,03ch,01ch,01ch,01ch,01ch,01ch,000h	; b580  <rrrrr<..<......
	defb 038h,05ch,01ch,01ch,018h,030h,07ch,000h,03ch,04eh,00eh,01ch,00eh,04eh,038h,000h	; b590  8\...0|.<N...N8.
	defb 01ch,03ch,05ch,05ch,07eh,01ch,01ch,000h,07eh,07eh,040h,07ch,00eh,04eh,03ch,000h	; b5a0  .<\\~...~~@|.N<.
	defb 03ch,072h,070h,07ch,072h,072h,03ch,000h,07eh,01ch,01ch,038h,038h,070h,070h,000h	; b5b0  <rp|rr<.~..88pp.
	defb 03ch,072h,072h,03ch,072h,072h,03ch,000h,03ch,04eh,04eh,03eh,00eh,04eh,03ch,000h	; b5c0  <rr<rr<.<NN>.N<.
	defb 000h,018h,018h,000h,018h,018h,000h,000h,000h,018h,018h,000h,018h,008h,010h,000h	; b5d0  ................
	defb 00eh,01ch,038h,070h,038h,01ch,00eh,000h,000h,07eh,07eh,000h,07eh,07eh,000h,000h	; b5e0  ..8p8....~~.~~..
	defb 070h,038h,01ch,00eh,01ch,038h,070h,000h,03ch,04eh,00eh,01ch,01ch,000h,01ch,000h	; b5f0  p8...8p.<N......
	defb 00ch,00dh,00dh,00dh,00dh,00eh,00eh,00eh,03ch,04eh,04eh,07eh,04eh,04eh,04eh,000h	; b600  ........<NN~NNN.
	defb 07ch,072h,072h,07ch,072h,072h,07ch,000h,03ch,072h,070h,070h,070h,072h,03ch,000h	; b610  |rr|rr|.<rpppr<.
	defb 07ch,072h,072h,072h,072h,072h,07ch,000h,03eh,070h,070h,07eh,070h,070h,03eh,000h	; b620  |rrrrr|.>pp~pp>.
	defb 03eh,070h,070h,07eh,070h,070h,070h,000h,03ch,072h,070h,070h,076h,072h,03ch,000h	; b630  >pp~ppp.<rppvr<.
	defb 072h,072h,072h,07eh,072h,072h,072h,000h,038h,038h,038h,038h,038h,038h,038h,000h	; b640  rrr~rrr.8888888.
	defb 01ch,01ch,01ch,01ch,01ch,05ch,038h,000h,072h,072h,072h,07ch,072h,072h,072h,000h	; b650  .....\8.rrr|rrr.
	defb 070h,070h,070h,070h,070h,070h,07eh,000h,034h,06ah,06ah,06ah,06ah,06ah,06ah,000h	; b660  pppppp~.4jjjjjj.
	defb 03ch,072h,072h,072h,072h,072h,072h,000h,03ch,072h,072h,072h,072h,072h,03ch,000h	; b670  <rrrrrr.<rrrrr<.
	defb 07ch,072h,072h,07ch,070h,070h,070h,000h,03ch,072h,072h,072h,072h,07ah,03ch,002h	; b680  |rr|ppp.<rrrrz<.
	defb 07ch,072h,072h,07ch,072h,072h,072h,000h,03ch,076h,070h,03ch,006h,076h,03ch,000h	; b690  |rr|rrr.<vp<.v<.
	defb 07ch,038h,038h,038h,038h,038h,038h,000h,072h,072h,072h,072h,072h,072h,03ch,000h	; b6a0  |888888.rrrrrr<.
	defb 072h,072h,072h,03ch,03ch,03ch,018h,000h,056h,056h,056h,056h,056h,07eh,02ch,000h	; b6b0  rrr<<<..VVVVV~,.
	defb 072h,072h,072h,03ch,072h,072h,072h,000h,072h,072h,072h,03eh,018h,018h,018h,000h	; b6c0  rrr<rrr.rrr>....
	defb 07eh,00eh,00eh,01ch,038h,070h,07eh,000h,01eh,038h,038h,038h,038h,038h,01eh,000h	; b6d0  ~...8p~..88888..
	defb 000h,040h,020h,010h,008h,004h,002h,000h,078h,01ch,01ch,01ch,01ch,01ch,078h,000h	; b6e0  .@ .....x.....x.
	defb 000h,018h,034h,062h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07eh	; b6f0  ..4b...........~
	defb 018h,010h,008h,000h,000h,000h,000h,000h,000h,000h,03ch,04eh,04eh,04eh,036h,000h	; b700  ..........<NNN6.
	defb 000h,000h,070h,07ch,072h,072h,03ch,000h,000h,000h,03ch,072h,070h,072h,03ch,000h	; b710  ..p|rr<...<rpr<.
	defb 000h,000h,00eh,03eh,04eh,04eh,03ch,000h,000h,000h,03ch,072h,07eh,070h,03eh,000h	; b720  ...>NN<...<r~p>.
	defb 000h,03ch,072h,070h,07eh,070h,070h,000h,000h,000h,03ch,04eh,04eh,03eh,00eh,07ch	; b730  .<rp~pp...<NN>.|
	defb 000h,000h,070h,070h,07ch,072h,072h,000h,000h,038h,000h,038h,038h,038h,038h,000h	; b740  ..pp|rr..8.8888.
	defb 000h,01ch,000h,01ch,01ch,05ch,038h,000h,000h,070h,072h,07ch,072h,072h,072h,000h	; b750  .....\8..pr|rrr.
	defb 000h,038h,038h,038h,038h,038h,038h,000h,000h,000h,034h,07eh,06ah,06ah,06ah,000h	; b760  .888888...4~jjj.
	defb 000h,000h,03ch,072h,072h,072h,072h,000h,000h,000h,03ch,072h,072h,072h,03ch,000h	; b770  ..<rrrr...<rrr<.
	defb 000h,000h,03ch,072h,072h,072h,07ch,070h,000h,000h,03ch,04eh,04eh,04eh,03eh,00eh	; b780  ..<rrr|p..<NNN>.
	defb 000h,000h,01ch,03ah,038h,038h,038h,000h,000h,000h,03ch,062h,03ch,046h,03ch,000h	; b790  ...:888...<b<F<.
	defb 000h,038h,07ch,038h,038h,03ah,01ch,000h,000h,000h,072h,072h,072h,072h,03ch,000h	; b7a0  .8|88:....rrrr<.
	defb 000h,000h,072h,072h,034h,034h,018h,000h,000h,000h,056h,056h,056h,056h,02ch,000h	; b7b0  ..rr44....VVVV,.
	defb 000h,000h,072h,072h,03ch,072h,072h,000h,000h,000h,04eh,04eh,04eh,03eh,00eh,07ch	; b7c0  ..rr<rr...NNN>.|
	defb 000h,000h,07eh,01ch,038h,070h,07eh,000h,00ch,01ch,018h,038h,018h,01ch,00ch,000h	; b7d0  ..~.8p~....8....
	defb 010h,010h,010h,010h,010h,010h,010h,000h,030h,038h,018h,01ch,018h,038h,030h,000h	; b7e0  ........08...80.
	defb 000h,000h,000h,032h,04ch,000h,000h,000h,000h,018h,030h,07eh,07eh,030h,018h,000h	; b7f0  ...2L.....0~~0..

; ----------------------------------------------------------------------
; DATOS dibujos_sprizer: Ocho pasos
;   0xb800..0xb900  (256 bytes)
DATA_dibujos_sprizer:
	defb 080h,0c0h,063h,076h,03ch,03eh,01bh,019h,028h,06ch,064h,03eh,002h,003h,001h,001h	; b800  ..cv<>..(ld>....
	defb 002h,006h,08ch,0dch,078h,0f8h,0b0h,030h,028h,06ch,04ch,0f8h,080h,080h,000h,000h	; b810  ....x..0(lL.....
	defb 000h,000h,000h,0c0h,071h,03ah,01eh,01bh,035h,03eh,002h,002h,001h,000h,000h,000h	; b820  ....q:..5>......
	defb 000h,000h,000h,006h,01ch,0b8h,0f0h,0b0h,058h,0f8h,080h,080h,000h,000h,000h,000h	; b830  ........X.......
	defb 000h,000h,000h,000h,000h,080h,073h,01eh,00fh,00fh,001h,000h,000h,000h,000h,000h	; b840  ......s.........
	defb 000h,000h,000h,000h,000h,002h,09ch,0f0h,0e0h,0e0h,000h,000h,000h,000h,000h,000h	; b850  ................
	defb 000h,000h,000h,000h,000h,0c3h,03fh,00fh,000h,000h,000h,000h,000h,000h,000h,000h	; b860  ......?.........
	defb 000h,000h,000h,000h,000h,086h,0f8h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; b870  ................
	defb 000h,000h,000h,000h,000h,00fh,03fh,0c3h,000h,000h,000h,000h,000h,000h,000h,000h	; b880  ......?.........
	defb 000h,000h,000h,000h,000h,0e0h,0f8h,086h,000h,000h,000h,000h,000h,000h,000h,000h	; b890  ................
	defb 000h,000h,000h,001h,00fh,00fh,01eh,073h,080h,000h,000h,000h,000h,000h,000h,000h	; b8a0  .......s........
	defb 000h,000h,000h,000h,0e0h,0e0h,0f0h,09ch,002h,000h,000h,000h,000h,000h,000h,000h	; b8b0  ................
	defb 000h,000h,000h,001h,003h,002h,03eh,035h,01bh,01eh,03ah,071h,0c0h,000h,000h,000h	; b8c0  ......>5..:q....
	defb 000h,000h,000h,000h,080h,080h,0f8h,058h,0b0h,0f0h,0b8h,01ch,006h,000h,000h,000h	; b8d0  .......X........
	defb 001h,001h,003h,002h,03eh,064h,06ch,028h,019h,01bh,03eh,03ch,076h,063h,0c0h,080h	; b8e0  ....>dl(..><vc..
	defb 000h,000h,080h,080h,0f8h,04ch,06ch,028h,030h,0b0h,0f8h,078h,0dch,08ch,006h,002h	; b8f0  .....Ll(0..x....

; ----------------------------------------------------------------------
; DATOS dibujos_snowper: Ocho pasos
;   0xb900..0xba00  (256 bytes)
DATA_dibujos_snowper:
	defb 001h,00bh,01bh,01bh,01ah,011h,045h,07bh,04ah,045h,057h,056h,012h,013h,003h,001h	; b900  ......E{JEWV....
	defb 080h,0d0h,0d8h,0d8h,058h,088h,0a2h,0deh,052h,0a2h,0eah,06ah,048h,0c8h,0c0h,080h	; b910  ....X...R..jH...
	defb 001h,00bh,01bh,01bh,01ah,011h,015h,01bh,01ah,015h,017h,016h,012h,013h,003h,001h	; b920  ................
	defb 080h,0d0h,0d8h,0d8h,058h,088h,0a8h,0d8h,058h,0a8h,0e8h,068h,048h,0c8h,0c0h,080h	; b930  ....X...X..hH...
	defb 001h,00bh,01bh,01bh,01ah,011h,005h,00fh,00eh,005h,017h,016h,012h,013h,003h,001h	; b940  ................
	defb 080h,0d0h,0d8h,0d8h,058h,088h,0a0h,0f0h,070h,0a0h,0e8h,068h,048h,0c8h,0c0h,080h	; b950  ....X...p..hH...
	defb 001h,00bh,01bh,01bh,01ah,011h,00dh,00bh,00ah,00dh,01fh,01eh,012h,013h,003h,001h	; b960  ................
	defb 080h,0d0h,0d8h,0d8h,058h,088h,0b0h,0d0h,050h,0b0h,0f8h,078h,048h,0c8h,0c0h,080h	; b970  ....X...P..xH...
	defb 001h,00bh,01bh,01bh,01ah,011h,045h,07bh,04ah,045h,047h,046h,002h,003h,003h,001h	; b980  ......E{JEGF....
	defb 080h,0d0h,0d8h,0d8h,058h,088h,0a2h,0deh,052h,0a2h,0e2h,062h,040h,0c0h,0c0h,080h	; b990  ....X...R..b@...
	defb 001h,00bh,01bh,01bh,01ah,011h,015h,01bh,01ah,015h,017h,016h,002h,003h,003h,001h	; b9a0  ................
	defb 080h,0d0h,0d8h,0d8h,058h,088h,0a8h,0d8h,058h,0a8h,0e8h,068h,040h,0c0h,0c0h,080h	; b9b0  ....X...X..h@...
	defb 001h,00bh,01bh,01bh,01ah,011h,007h,00fh,00eh,007h,007h,006h,002h,003h,003h,001h	; b9c0  ................
	defb 080h,0d0h,0d8h,0d8h,058h,088h,0e0h,0f0h,070h,0e0h,0e0h,060h,040h,0c0h,0c0h,080h	; b9d0  ....X...p..`@...
	defb 001h,00bh,01bh,01bh,01ah,011h,00dh,00bh,00ah,00dh,00fh,00eh,002h,003h,003h,001h	; b9e0  ................
	defb 080h,0d0h,0d8h,0d8h,058h,088h,0b0h,0d0h,050h,0b0h,0f0h,070h,040h,0c0h,0c0h,080h	; b9f0  ....X...P..p@...

; ----------------------------------------------------------------------
; DATOS dibujos_bombet: Ocho pasos
;   0xba00..0xbb00  (256 bytes)
DATA_dibujos_bombet:
	defb 038h,040h,0a0h,091h,08bh,005h,009h,01fh,01fh,009h,085h,08bh,091h,0a0h,040h,038h	; ba00  8@............@8
	defb 01ch,002h,005h,089h,0d1h,0a0h,090h,0f8h,0f8h,090h,0a0h,0d1h,089h,005h,002h,01ch	; ba10  ................
	defb 000h,01ch,020h,051h,04bh,045h,009h,01fh,01fh,009h,045h,04bh,051h,020h,01ch,000h	; ba20  .. QKE....EKQ ..
	defb 000h,038h,004h,08ah,0d2h,0a2h,090h,0f8h,0f8h,090h,0a2h,0d2h,08ah,004h,038h,000h	; ba30  .8............8.
	defb 000h,000h,00eh,011h,02bh,025h,029h,01fh,01fh,029h,025h,02bh,011h,00eh,000h,000h	; ba40  ....+%)..)%+....
	defb 000h,000h,070h,088h,0d4h,0a4h,094h,0f8h,0f8h,094h,0a4h,0d4h,088h,070h,000h,000h	; ba50  ..p..........p..
	defb 000h,000h,000h,007h,00bh,015h,019h,01fh,01fh,019h,015h,00bh,007h,000h,000h,000h	; ba60  ................
	defb 000h,000h,000h,0e0h,0d0h,0a8h,098h,0f8h,0f8h,098h,0a8h,0d0h,0e0h,000h,000h,000h	; ba70  ................
	defb 007h,001h,001h,001h,003h,085h,089h,0ffh,0ffh,089h,085h,003h,001h,001h,001h,007h	; ba80  ................
	defb 0e0h,080h,080h,080h,0c0h,0a1h,091h,0ffh,0ffh,091h,0a1h,0c0h,080h,080h,080h,0e0h	; ba90  ................
	defb 000h,007h,001h,001h,003h,045h,049h,07fh,07fh,049h,045h,003h,001h,001h,007h,000h	; baa0  .....EI..IE.....
	defb 000h,0e0h,080h,080h,0c0h,0a2h,092h,0feh,0feh,092h,0a2h,0c0h,080h,080h,0e0h,000h	; bab0  ................
	defb 000h,000h,007h,001h,003h,025h,029h,03fh,03fh,029h,025h,003h,001h,007h,000h,000h	; bac0  .....%)??)%.....
	defb 000h,000h,0e0h,080h,0c0h,0a4h,094h,0fch,0fch,094h,0a4h,0c0h,080h,0e0h,000h,000h	; bad0  ................
	defb 000h,000h,000h,007h,003h,015h,019h,01fh,01fh,019h,015h,003h,007h,000h,000h,000h	; bae0  ................
	defb 000h,000h,000h,0e0h,0c0h,0a8h,098h,0f8h,0f8h,098h,0a8h,0c0h,0e0h,000h,000h,000h	; baf0  ................

; ----------------------------------------------------------------------
; DATOS dibujos_lemik: Ocho pasos
;   0xbb00..0xbc00  (256 bytes)
DATA_dibujos_lemik:
	defb 001h,009h,005h,0f3h,0e7h,0e7h,0e7h,0ffh,0efh,005h,00ah,00fh,003h,000h,000h,000h	; bb00  ................
	defb 080h,090h,0a0h,0cfh,0e7h,0e7h,0e7h,0ffh,0f7h,050h,0a0h,0f0h,0c0h,000h,000h,000h	; bb10  .........P......
	defb 001h,009h,005h,003h,007h,0f7h,0e7h,0ffh,00fh,005h,00ah,00fh,003h,000h,000h,000h	; bb20  ................
	defb 080h,090h,0a0h,0c0h,0e0h,0efh,0e7h,0ffh,0f0h,050h,0a0h,0f0h,0c0h,000h,000h,000h	; bb30  .........P......
	defb 001h,005h,005h,003h,007h,007h,0f7h,0ffh,00fh,00ah,005h,00fh,003h,000h,000h,000h	; bb40  ................
	defb 080h,0a0h,0a0h,0c0h,0e0h,0e0h,0efh,0ffh,0f0h,0a0h,050h,0f0h,0c0h,000h,000h,000h	; bb50  ..........P.....
	defb 001h,005h,005h,003h,007h,007h,007h,0ffh,0efh,0fah,005h,00fh,003h,000h,000h,000h	; bb60  ................
	defb 080h,0a0h,0a0h,0c0h,0e0h,0e0h,0e0h,0ffh,0f7h,0afh,050h,0f0h,0c0h,000h,000h,000h	; bb70  ..........P.....
	defb 001h,003h,005h,003h,007h,007h,007h,0ffh,0ffh,0e5h,0eah,0ffh,003h,000h,000h,000h	; bb80  ................
	defb 080h,0c0h,0a0h,0c0h,0e0h,0e0h,0e0h,0ffh,0f7h,057h,0a7h,0ffh,0c0h,000h,000h,000h	; bb90  .........W......
	defb 001h,003h,005h,003h,007h,007h,007h,0ffh,0efh,0f5h,00ah,00fh,003h,000h,000h,000h	; bba0  ................
	defb 080h,0c0h,0a0h,0c0h,0e0h,0e0h,0e0h,0ffh,0f7h,05fh,0a0h,0f0h,0c0h,000h,000h,000h	; bbb0  ........._......
	defb 001h,005h,005h,003h,007h,007h,007h,0ffh,0ffh,00ah,005h,00fh,003h,000h,000h,000h	; bbc0  ................
	defb 080h,0a0h,0a0h,0c0h,0e0h,0e0h,0e0h,0ffh,0ffh,0a0h,050h,0f0h,0c0h,000h,000h,000h	; bbd0  ..........P.....
	defb 001h,005h,005h,003h,007h,0f7h,0e7h,0ffh,00fh,00ah,005h,00fh,003h,000h,000h,000h	; bbe0  ................
	defb 080h,0a0h,0a0h,0c0h,0e0h,0efh,0e7h,0ffh,0f0h,0a0h,050h,0f0h,0c0h,000h,000h,000h	; bbf0  ..........P.....

; ----------------------------------------------------------------------
; DATOS dibujos_wonzak: Ocho pasos
;   0xbc00..0xbd00  (256 bytes)
DATA_dibujos_wonzak:
	defb 003h,017h,037h,034h,021h,00eh,006h,0edh,0edh,006h,00eh,021h,034h,037h,017h,003h	; bc00  ..74!......!47..
	defb 080h,0d0h,0d8h,058h,008h,0e0h,0c0h,06eh,06eh,0c0h,0e0h,008h,058h,0d8h,0d0h,080h	; bc10  ...X...nn...X...
	defb 003h,017h,037h,034h,021h,00eh,006h,00dh,00dh,006h,00eh,021h,034h,037h,017h,003h	; bc20  ..74!......!47..
	defb 080h,0d0h,0d8h,058h,008h,0e0h,0c0h,060h,060h,0c0h,0e0h,008h,058h,0d8h,0d0h,080h	; bc30  ...X...``...X...
	defb 000h,003h,017h,037h,035h,02eh,006h,0edh,0edh,006h,02eh,035h,037h,017h,003h,000h	; bc40  ...75......57...
	defb 000h,080h,0d0h,0d8h,058h,0e8h,0c0h,06eh,06eh,0c0h,0e8h,058h,0d8h,0d0h,080h,000h	; bc50  ....X..nn..X....
	defb 000h,003h,017h,037h,035h,02eh,006h,00dh,00dh,006h,02eh,035h,037h,017h,003h,000h	; bc60  ...75......57...
	defb 000h,080h,0d0h,0d8h,058h,0e8h,0c0h,060h,060h,0c0h,0e8h,058h,0d8h,0d0h,080h,000h	; bc70  ....X..``..X....
	defb 000h,000h,003h,017h,037h,03eh,026h,0edh,0edh,026h,03eh,037h,017h,003h,000h,000h	; bc80  ....7>&..&>7....
	defb 000h,000h,080h,0d0h,0d8h,0f8h,0c8h,06eh,06eh,0c8h,0f8h,0d8h,0d0h,080h,000h,000h	; bc90  .......nn.......
	defb 000h,000h,003h,017h,037h,03eh,026h,02dh,02dh,026h,03eh,037h,017h,003h,000h,000h	; bca0  ....7>&--&>7....
	defb 000h,000h,080h,0d0h,0d8h,0f8h,0c8h,068h,068h,0c8h,0f8h,0d8h,0d0h,080h,000h,000h	; bcb0  .......hh.......
	defb 000h,003h,017h,037h,035h,02eh,006h,0edh,0edh,006h,02eh,035h,037h,017h,003h,000h	; bcc0  ...75......57...
	defb 000h,080h,0d0h,0d8h,058h,0e8h,0c0h,06eh,06eh,0c0h,0e8h,058h,0d8h,0d0h,080h,000h	; bcd0  ....X..nn..X....
	defb 000h,003h,017h,037h,035h,02eh,006h,00dh,00dh,006h,02eh,035h,037h,017h,003h,000h	; bce0  ...75......57...
	defb 000h,080h,0d0h,0d8h,058h,0e8h,0c0h,060h,060h,0c0h,0e8h,058h,0d8h,0d0h,080h,000h	; bcf0  ....X..``..X....

; ----------------------------------------------------------------------
; DATOS dibujos_striker: Ocho pasos
;   0xbd00..0xbe00  (256 bytes)
DATA_dibujos_striker:
	defb 000h,030h,078h,078h,030h,005h,003h,007h,007h,003h,005h,030h,078h,078h,030h,000h	; bd00  .0xx0......0xx0.
	defb 000h,00ch,01eh,01eh,00ch,0a0h,0c0h,0e0h,0e0h,0c0h,0a0h,00ch,01eh,01eh,00ch,000h	; bd10  ................
	defb 000h,000h,060h,0f0h,0f0h,065h,003h,007h,007h,003h,005h,000h,018h,03ch,03ch,018h	; bd20  ..`..e.......<<.
	defb 018h,03ch,03ch,018h,000h,0a0h,0c0h,0e0h,0e0h,0c0h,0a6h,00fh,00fh,006h,000h,000h	; bd30  .<<.............
	defb 000h,000h,000h,060h,0f0h,0f5h,063h,007h,007h,003h,005h,000h,00ch,01eh,01eh,00ch	; bd40  ...`..c.........
	defb 030h,078h,078h,030h,000h,0a0h,0c0h,0e0h,0e0h,0c6h,0afh,00fh,006h,000h,000h,000h	; bd50  0xx0............
	defb 000h,001h,001h,000h,000h,065h,0f3h,0f7h,067h,003h,005h,000h,003h,007h,007h,003h	; bd60  .....e..g.......
	defb 0c0h,0e0h,0e0h,0c0h,000h,0a0h,0c0h,0e6h,0efh,0cfh,0a6h,000h,000h,080h,080h,000h	; bd70  ................
	defb 003h,007h,007h,003h,000h,005h,003h,067h,0f7h,0f3h,065h,000h,000h,001h,001h,000h	; bd80  .......g..e.....
	defb 000h,080h,080h,000h,000h,0a6h,0cfh,0efh,0e6h,0c0h,0a0h,000h,0c0h,0e0h,0e0h,0c0h	; bd90  ................
	defb 006h,00fh,00fh,006h,000h,005h,003h,007h,067h,0f3h,0f5h,060h,000h,000h,000h,000h	; bda0  ........g..`....
	defb 000h,000h,000h,000h,006h,0afh,0cfh,0e6h,0e0h,0c0h,0a0h,000h,060h,0f0h,0f0h,060h	; bdb0  ............`..`
	defb 00ch,01eh,01eh,00ch,000h,005h,003h,007h,007h,063h,0f5h,0f0h,060h,000h,000h,000h	; bdc0  .........c..`...
	defb 000h,000h,000h,006h,00fh,0afh,0c6h,0e0h,0e0h,0c0h,0a0h,000h,030h,078h,078h,030h	; bdd0  ............0xx0
	defb 018h,03ch,03ch,018h,000h,005h,003h,007h,007h,003h,065h,0f0h,0f0h,060h,000h,000h	; bde0  .<<.......e..`..
	defb 000h,000h,006h,00fh,00fh,0a6h,0c0h,0e0h,0e0h,0c0h,0a0h,000h,018h,03ch,03ch,018h	; bdf0  .............<<.

; ----------------------------------------------------------------------
; DATOS dibujos_filex: Cuatro pasos, en dos colores
;   0xbe00..0xbf00  (256 bytes)
DATA_dibujos_filex:
	defb 006h,01fh,00fh,00ch,018h,0f8h,0fch,0ffh,09fh,0cfh,0ffh,07fh,079h,030h,019h,007h	; be00  ............y0..
	defb 000h,030h,0f0h,070h,038h,03fh,07fh,0ffh,0c7h,083h,083h,0c6h,0feh,0fch,0c8h,080h	; be10  .0.p8?..........
	defb 003h,016h,03fh,07fh,04fh,08ch,098h,0f8h,0fch,0ffh,09fh,04fh,07fh,039h,010h,001h	; be20  ..?.O......O.9..
	defb 020h,018h,03ch,0feh,0f9h,070h,038h,03fh,07fh,0ffh,0c7h,082h,082h,0c4h,0f8h,0e0h	; be30   .<..p8?........
	defb 007h,01bh,033h,076h,07fh,0cfh,08fh,08ch,0f8h,0f8h,09ch,04fh,07fh,03fh,011h,001h	; be40  ..3v.......O.?..
	defb 080h,0c8h,038h,018h,03fh,0ffh,0f8h,070h,038h,03fh,07fh,0feh,0e6h,080h,080h,0e0h	; be50  ..8.?..p8?......
	defb 000h,011h,01fh,01bh,073h,0f6h,0ffh,0cfh,08fh,08ch,0f8h,078h,01ch,00fh,01fh,001h	; be60  ....s......x....
	defb 0e0h,098h,0cch,0f8h,039h,01fh,03fh,0f8h,0f0h,078h,03fh,03eh,07eh,0e0h,0c0h,0e0h	; be70  ....9.?..x?>~...
	defb 001h,000h,030h,073h,067h,007h,003h,000h,060h,030h,000h,000h,006h,00fh,006h,000h	; be80  ..0sg...`0......
	defb 0e0h,0c8h,00ch,08eh,0c6h,0c0h,080h,000h,038h,07ch,07ch,038h,000h,000h,030h,060h	; be90  ........8||8..0`
	defb 004h,009h,000h,000h,030h,073h,067h,007h,003h,000h,060h,030h,000h,006h,00fh,006h	; bea0  ....0sg...`0....
	defb 0c0h,0e0h,0c0h,000h,006h,08fh,0c7h,0c0h,080h,000h,038h,07ch,07ch,038h,000h,000h	; beb0  ..........8||8..
	defb 000h,004h,00ch,009h,000h,030h,070h,073h,007h,007h,063h,030h,000h,000h,00eh,006h	; bec0  .....0ps..c0....
	defb 060h,030h,0c4h,0e6h,0c0h,000h,007h,08fh,0c7h,0c0h,080h,000h,018h,07ch,078h,000h	; bed0  `0...........|x.
	defb 007h,00eh,020h,064h,00ch,009h,000h,030h,070h,073h,007h,007h,063h,030h,000h,006h	; bee0  .. d...0ps..c0..
	defb 000h,060h,030h,006h,0c6h,0e0h,0c0h,007h,00fh,087h,0c0h,0c0h,080h,01ch,038h,000h	; bef0  .`0...........8.

; ----------------------------------------------------------------------
; DATOS relleno: Sin uso
;   0xbf00..0xbff0  (240 bytes)
DATA_relleno:
	defb 000h,0ddh,036h,011h,0f1h,0ddh,036h,012h,0f1h,0ddh,036h,000h,0ffh,0ddh,036h,001h	; bf00  ..6...6...6...6.
	defb 0ffh,0ddh,036h,002h,0ffh,0ddh,036h,020h,000h,0ddh,036h,021h,000h,0ddh,036h,022h	; bf10  ..6...6 ..6!..6"
	defb 000h,0ddh,036h,028h,000h,0ddh,036h,029h,00ch,0ddh,036h,02ah,017h,021h,00eh,0b0h	; bf20  ..6(..6)..6*.!..
	defb 0edh,05fh,086h,077h,0feh,0f1h,030h,0f8h,0ddh,077h,008h,0ddh,077h,009h,0ddh,077h	; bf30  ._.w..0..w..w..w
	defb 00ah,0c3h,0d6h,0beh,0ddh,07eh,020h,0b7h,0c2h,0c9h,0bfh,0ddh,07eh,028h,0b7h,0c2h	; bf40  .....~ .....~(..
	defb 0adh,0bfh,0ddh,07eh,010h,0c6h,003h,0ddh,077h,010h,0feh,0f1h,030h,029h,0feh,078h	; bf50  ...~....w...0).x
	defb 038h,025h,0ddh,036h,020h,001h,0ddh,036h,028h,0ffh,03ah,00dh,0b0h,0ddh,0beh,008h	; bf60  8%.6 ..6(.:.....
	defb 030h,00ch,0ddh,036h,018h,010h,016h,0ffh,0cdh,016h,0c0h,0c3h,087h,0bfh,0ddh,036h	; bf70  0..6...........6
	defb 018h,000h,016h,001h,0cdh,016h,0c0h,03ah,006h,0b0h,080h,087h,087h,06fh,026h,01bh	; bf80  .......:.....o&.
	defb 0ddh,07eh,010h,0cdh,04dh,000h,02ch,0ddh,07eh,008h,0cdh,04dh,000h,03ah,005h,0b0h	; bf90  .~..M.,.~..M.:..
	defb 02ch,0cdh,04dh,000h,02ch,03eh,006h,0cdh,04dh,000h,0c3h,0d6h,0beh,03dh,0ddh,077h	; bfa0  ,.M.,>..M....=.w
	defb 028h,0c3h,0d6h,0beh,0ddh,036h,000h,000h,03ah,006h,0b0h,080h,087h,087h,06fh,026h	; bfb0  (....6..:.....o&
	defb 01bh,03eh,0c0h,0cdh,04dh,000h,0c3h,0d6h,0beh,0ddh,07eh,010h,0c6h,003h,0ddh,077h	; bfc0  .>..M.....~....w
	defb 010h,0feh,0f1h,030h,004h,0feh,0c0h,030h,0dbh,0ddh,07eh,018h,0b7h,020h,02ch,0ddh	; bfd0  ...0...0..~.. ,.
	defb 07eh,008h,0c6h,005h,0ddh,077h,008h,0feh,0f1h,030h,0c9h,03ah,006h,0b0h,080h,087h	; bfe0  ~....w...0.:....

; ----------------------------------------------------------------------
; DATOS firma: "ASCII-MSX" y siete bytes mas. No la lee nadie
;   0xbff0..0xc000  (16 bytes)
DATA_firma:
	defb 041h,053h,043h,049h,049h,02dh,04dh,053h,058h,011h,04dh,000h,000h,015h,000h,031h	; bff0  ASCII-MSX.M....1
