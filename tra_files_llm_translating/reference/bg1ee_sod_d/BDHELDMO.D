// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDHELDMO.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDHELDMO~

IF ~  Global("bd_moran_plot","bd4000",0)
See([0.0.TROLL])
~ THEN BEGIN 0 // from:
  SAY #69548 /* ~Что происходит... Тролли! Тролли на свободе! Огонь из катапульты! Нет! Надо было сначала нацелить её на троллей, прежде чем палить...~ */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",415)
SetGlobal("bd_moran_plot","bd4000",2)
DestroyItem("minhp1")
ActionOverride("cutspy",DestroySelf())
~ EXIT
END

IF ~  Global("bd_moran_plot","bd4000",0)
~ THEN BEGIN 1 // from:
  SAY #38240 /* ~Что происходит? Что мне делать?~ */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",415)
SetGlobal("bd_moran_plot","bd4000",1)
DestroyItem("minhp1")
ActionOverride("cutspy",DestroySelf())
~ EXIT
  IF ~  See([PC])
~ THEN DO ~SetGlobal("bd_moran_plot","bd4000",1)
DestroyItem("minhp1")
~ GOTO 2
  IF ~  See([PC])
IsValidForPartyDialogue("corwin")
~ THEN DO ~SetGlobal("bd_moran_plot","bd4000",1)
DestroyItem("minhp1")
~ EXTERN ~BDCORWIJ~ 172
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #38264 /* ~Ты! Кто ты? Что происходит, что мне делать?~ */
  IF ~~ THEN REPLY #61322 /* ~Нацельте катапульту на ворота и стреляйте, сейчас же!~ */ GOTO 3
  IF ~  PartyHasItem("BDMISC04")
IsValidForPartyDialogue("corwin")
~ THEN REPLY #38266 /* ~Рен Локсли, полковник Ослепительно Белого батальона. Слава Сияющей Леди. Остальное ты знаешь.~ */ EXTERN ~BDCORWIJ~ 173
  IF ~  PartyHasItem("BDMISC04")
!IsValidForPartyDialogue("corwin")
~ THEN REPLY #38266 /* ~Рен Локсли, полковник Ослепительно Белого батальона. Слава Сияющей Леди. Остальное ты знаешь.~ */ GOTO 6
  IF ~  IsValidForPartyDialogue("dorn")
~ THEN REPLY #38268 /* ~Я скажу тебе что происходит: Я убиваю тебя. Или убью, если ты сейчас же не запустишь этот долбаный камень из катапульты.~ */ EXTERN ~BDDORNJ~ 54
  IF ~  !IsValidForPartyDialogue("dorn")
~ THEN REPLY #38268 /* ~Я скажу тебе что происходит: Я убиваю тебя. Или убью, если ты сейчас же не запустишь этот долбаный камень из катапульты.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0 6.0 6.2
  SAY #61323 /* ~Что? Ты уверен? А ворота...Что с воротами?~ */
  IF ~~ THEN REPLY #61324 /* ~Наши враги захватили ворота. Стреляйте сейчас, пока не ещё поздно!~ */ GOTO 4
  IF ~  IsValidForPartyDialogue("dorn")
~ THEN REPLY #61325 /* ~Я не собираюсь врать тебе, освободитель. Я хочу, чтобы ты уничтожил ворота. Иначе... Сделай себе одолжение, не спрашивай, что будет, если ты не сделаешь этого. Ответ тебе не понравится.~ */ EXTERN ~BDDORNJ~ 54
  IF ~  !IsValidForPartyDialogue("dorn")
~ THEN REPLY #61325 /* ~Я не собираюсь врать тебе, освободитель. Я хочу, чтобы ты уничтожил ворота. Иначе... Сделай себе одолжение, не спрашивай, что будет, если ты не сделаешь этого. Ответ тебе не понравится.~ */ GOTO 4
  IF ~  IsValidForPartyDialogue("dorn")
~ THEN REPLY #61326 /* ~Запускай катапульту, иначе я тебе башку оторву, ты, наглый ублюдок!~ */ EXTERN ~BDDORNJ~ 54
  IF ~  !IsValidForPartyDialogue("dorn")
~ THEN REPLY #61326 /* ~Запускай катапульту, иначе я тебе башку оторву, ты, наглый ублюдок!~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 2.4 3.0 3.2 3.4 6.1 6.4
  SAY #61327 /* ~Да, <PRO_SIRMAAM>! ПЛИ!~ */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",415)
ActionOverride("cutspy",DestroySelf())
~ EXIT
END

IF ~  Global("bd_moran_plot","bd4000",1)
~ THEN BEGIN 5 // from:
  SAY #61328 /* ~О... О, нет. Я просто... О, НЕТ.~ */
  IF ~~ THEN DO ~SetGlobal("bd_moran_plot","bd4000",2)
~ EXIT
  IF ~  IsValidForPartyDialogue("baeloth")
~ THEN DO ~SetGlobal("bd_moran_plot","bd4000",2)
~ EXTERN ~BDBAELOJ~ 36
  IF ~  IsValidForPartyDialogue("glint")
~ THEN DO ~SetGlobal("bd_moran_plot","bd4000",2)
~ EXTERN ~BDGLINTJ~ 105
END

IF ~~ THEN BEGIN 6 // from: 2.2
  SAY #61330 /* ~Ваши приказы, <PRO_SIRMAAM>?~ */
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #61331 /* ~Запустить катапульту!~ */ GOTO 3
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #61331 /* ~Запустить катапульту!~ */ GOTO 4
  IF ~~ THEN REPLY #61332 /* ~Ты управляешь катапультой. Как ты думаешь, какими будут мои приказы? ПЛИ!~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("edwin")
~ THEN REPLY #61333 /* ~Взять ворота!~ */ EXTERN ~BDEDWINJ~ 80
  IF ~  !IsValidForPartyDialogue("edwin")
~ THEN REPLY #61333 /* ~Взять ворота!~ */ GOTO 4
END
