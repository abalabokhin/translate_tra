// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RASAADP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RASAADP~

IF ~  !InParty("RASAAD")
Global("RASAAD_IN_PARTY","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #29020 /* ~Ты здесь, чтобы принять меня назад в свою компанию?~ [RSADD2] */
  IF ~~ THEN REPLY #466 /* ~Конечно.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
SetGlobal("RASAAD_IN_PARTY","GLOBAL",1)
SetDialogue("RASAADJ")
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #29021 /* ~Нет уж, спасибо.~ */ EXIT
END

IF ~  !InParty("RASAAD")
Global("RASAAD_IN_PARTY","GLOBAL",1)
HappinessGT(Myself,-290)
~ THEN BEGIN 1 // from:
  SAY #29019 /* ~Как убывает и исчезает полная луна, так и наш союз подошел к концу. Молюсь, чтобы настал тот день, когда мы снова вместе будем путешествовать по королевствам. Я вернусь в Нашкель, и если ты когда-нибудь захочешь узнать больше про Орден Солнечной Души, прошу, обращайся ко мне не стесняясь.~ [RSADD1] */
  IF ~  !AreaCheckObject("AR4800","RASAAD")
~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
SetGlobal("RASAAD_IN_PARTY","GLOBAL",0)
SetDialogue("RASAADP")
EscapeAreaMove("AR4800",1100,782,S)
~ EXIT
  IF ~  AreaCheckObject("AR4800","RASAAD")
~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
SetGlobal("RASAAD_IN_PARTY","GLOBAL",0)
SetDialogue("RASAADP")
SetGlobal("RASAADKicked","AR4800",1)
EscapeAreaMove("AR4800",1100,782,S)
~ EXIT
END

IF ~  !InParty("RASAAD")
Global("RASAAD_IN_PARTY","GLOBAL",1)
HappinessLT(Myself,-290)
~ THEN BEGIN 2 // from:
  SAY #31712 /* ~Прости, <CHARNAME>, но я вынужден тебя покинуть. По твоим действиям видно, что тебя не интересует ни просвещение себя, ни окружающих. Я лучше буду проводить свое время в обществе тех, кто стремится принести свет в этот мир. Я вернусь в Нашкель, но возможно наши пути еще пересекутся.~ [RS_31712] */
  IF ~  !AreaCheckObject("AR4800","RASAAD")
~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
SetGlobal("RASAAD_IN_PARTY","GLOBAL",0)
SetDialogue("RASAADP")
EscapeAreaMove("AR4800",1100,782,S)
~ EXIT
  IF ~  AreaCheckObject("AR4800","RASAAD")
~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
SetGlobal("RASAAD_IN_PARTY","GLOBAL",0)
SetDialogue("RASAADP")
SetGlobal("RASAADKicked","AR4800",1)
EscapeAreaMove("AR4800",1100,782,S)
~ EXIT
END
