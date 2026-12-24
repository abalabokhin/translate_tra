// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSPENSS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSPENSS~

IF ~  Global("SDD705_PANIC","GLOBAL",1)
AreaCheck("bd5100")
~ THEN BEGIN 0 // from:
  SAY #41960 /* ~Что ты делаешь?~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("BDSDD705",TRUE)
~ EXIT
  IF ~  !Dead("bdbardyl")
Range("bdbardyl",25)
~ THEN EXTERN ~BDBARDYL~ 0
  IF ~  !Dead("bdanji")
Range("bdanji",25)
~ THEN EXTERN ~BDANJI~ 0
END

IF ~  NumTimesTalkedTo(0)
Global("BD_SDD705_TURIN","GLOBAL",0)
AreaCheck("bd5100")
~ THEN BEGIN 1 // from:
  SAY #40821 /* ~Эй, наемн<PRO_MANWOMAN>. Давай, выпей с нами.~ */
  IF ~~ THEN EXTERN ~BDBARDYL~ 2
END

IF ~  NumTimesTalkedTo(0)
!Global("BD_SDD705_TURIN","GLOBAL",0)
AreaCheck("bd5100")
~ THEN BEGIN 2 // from:
  SAY #40822 /* ~Эй, наемн<PRO_MANWOMAN>. Я слышал, что старая Брасбрикер сломала твой дух. Я прошел через это... все мы прошли. Давай, выпей с нами.~ */
  IF ~~ THEN EXTERN ~BDBARDYL~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #40824 /* ~Да, рассказывал, и я до сих пор не верю в это.~ */
  IF ~~ THEN REPLY #40825 /* ~Что произошло?~ */ EXTERN ~BDANJI~ 2
  IF ~  Global("SDD705_TALK","bd5100",3)
~ THEN REPLY #40826 /* ~Это про того приятеля, который бросил зелье в котел?~ */ EXTERN ~BDBARDYL~ 3
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN REPLY #40827 /* ~Чему не веришь?~ */ EXTERN ~BDGLINTJ~ 130
  IF ~  !IsValidForPartyDialogue("GLINT")
~ THEN REPLY #40827 /* ~Чему не веришь?~ */ EXTERN ~BDANJI~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #40833 /* ~Ха! Недурно, наемн<PRO_MANWOMAN>.~ */
  IF ~~ THEN EXTERN ~BDANJI~ 4
END

IF ~~ THEN BEGIN 5 // from:
  SAY #40838 /* ~Теперь нам приходится держать все взрывоопасные зелья в запечатанных ящиках на складе и захаживать туда, когда они нам потребуются. Чертов Фэриус. Я всё еще не могу поверить, что кто-то может быть настолько глуп.~ */
  IF ~~ THEN DO ~ActionOverride("bdanji",SetNumTimesTalkedTo(1))
ActionOverride("bdbardyl",SetNumTimesTalkedTo(1))
~ EXIT
  IF ~  !Global("BD_SDD705_TURIN","GLOBAL",0)
Global("SDD705_PERMISSION","GLOBAL",0)
!Dead("bdturin")
~ THEN DO ~ActionOverride("bdanji",SetNumTimesTalkedTo(1))
ActionOverride("bdbardyl",SetNumTimesTalkedTo(1))
~ UNSOLVED_JOURNAL #40755 /* ~Проход в подземелье

Мне нужно найти зелье огненного дыхания, чтобы бросить его в костер.

Группа освободителей рассказала интересную историю. Похоже, наёмник Каэлар уронил зелье огненного дыхания в их костер, практически взорвав их всех. Если у меня получится повторить этот инцидент, то возможно следом удастся проскользнуть мимо Турин Брасбрикер.~ */ EXIT
END

IF ~  AreaCheck("bd5100")
~ THEN BEGIN 6 // from:
  SAY #40840 /* ~Здесь холодно. Выпей чего-нибудь.~ */
  IF ~~ THEN EXIT
END
