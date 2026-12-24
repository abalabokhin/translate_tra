// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDURE4A.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDURE4A~

IF ~  NumTimesTalkedTo(0)
Global("BD_Talk","LOCALS",0)
!HasItemEquiped("BDSHLD05",Player1)
!HasItemEquiped("BDSHLD05",Player2)
!HasItemEquiped("BDSHLD05",Player3)
!HasItemEquiped("BDSHLD05",Player4)
!HasItemEquiped("BDSHLD05",Player5)
!HasItemEquiped("BDSHLD05",Player6)
!HasItemEquiped("BDLEAT05",Player1)
!HasItemEquiped("BDLEAT05",Player2)
!HasItemEquiped("BDLEAT05",Player3)
!HasItemEquiped("BDLEAT05",Player4)
!HasItemEquiped("BDLEAT05",Player5)
!HasItemEquiped("BDLEAT05",Player6)
~ THEN BEGIN 0 // from:
  SAY #69125 /* ~Эй ты, <PRO_RACE>! Приди ко мне на помощь, и я сделаю так, чтобы оно того стоило!~ */
  IF ~  !IsValidForPartyDialogue("MKhiin")
!IsValidForPartyDialogue("Jaheira")
~ THEN DO ~SetGlobal("BD_Talk","LOCALS",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("MKhiin")
~ THEN DO ~SetGlobal("BD_Talk","LOCALS",1)
~ EXTERN ~BDMKHIIJ~ 154
  IF ~  !IsValidForPartyDialogue("MKhiin")
IsValidForPartyDialogue("Jaheira")
~ THEN DO ~SetGlobal("BD_Talk","LOCALS",1)
~ EXTERN ~BDJAHEIJ~ 107
END

IF ~  NumTimesTalkedTo(0)
Global("BD_Talk","LOCALS",0)
OR(12)
HasItemEquiped("BDSHLD05",Player1)
HasItemEquiped("BDSHLD05",Player2)
HasItemEquiped("BDSHLD05",Player3)
HasItemEquiped("BDSHLD05",Player4)
HasItemEquiped("BDSHLD05",Player5)
HasItemEquiped("BDSHLD05",Player6)
HasItemEquiped("BDLEAT05",Player1)
HasItemEquiped("BDLEAT05",Player2)
HasItemEquiped("BDLEAT05",Player3)
HasItemEquiped("BDLEAT05",Player4)
HasItemEquiped("BDLEAT05",Player5)
HasItemEquiped("BDLEAT05",Player6)
~ THEN BEGIN 1 // from:
  SAY #69575 /* ~Ты носишь кожу моего вида! Раааргх!~ */
  IF ~~ THEN DO ~SetGlobal("BD_ATTACKED","LOCALS",1)
SetGlobal("BD_Engaged","LOCALS",1)
Enemy()
~ EXIT
END

IF ~  Global("BD_Talk","LOCALS",1)
Dead("BDURE4B")
Dead("BDURE4C")
~ THEN BEGIN 2 // from:
  SAY #69129 /* ~Ты был не бесполезен, <PRO_RACE>! Очень хорошо, я сдержу свое слово.~ */
  IF ~~ THEN DO ~SetGlobal("BD_Talk","LOCALS",2)
SetGlobal("BD_Hidden_Cache","BD0064",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #69130 /* ~Несколько дней назад я заметил дварфа, прячущего что-то в камнях, сложенных на северо-западе. Что-то блестящее. Я собирался забрать это сам, но ты помог мне в трудную минуту... Да. Это твоё. Можешь взять. Но сделай это быстро, пока я не передумал.~ */
  IF ~~ THEN EXIT
END
