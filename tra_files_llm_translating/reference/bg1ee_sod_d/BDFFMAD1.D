// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFFMAD1.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFFMAD1~

IF ~  Global("BD_BREAKING_CURFEW","BD0030",0)
~ THEN BEGIN 0 // from:
  SAY #61039 /* ~На что ты смотришь? ~ */
  IF ~~ THEN REPLY #61040 /* ~Что здесь происходит? ~ */ GOTO 3
  IF ~~ THEN REPLY #61041 /* ~Судя по всему, я смотрю на банду головорезов, замешанных в серьёзном преступлении. ~ */ EXTERN ~BDROLFF~ 1
  IF ~~ THEN REPLY #61042 /* ~Ничего интересного. ~ */ EXTERN ~BDFFMAD2~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #62256 /* ~Золото НАШЕ. А тебе достанется только хорошая порка... Взять <PRO_HIMHER>!~ */
  IF ~~ THEN DO ~ChangeSpecifics("Flaming Fist X1",NORMAL)
ChangeSpecifics("Flaming Fist X2",NORMAL)
ChangeSpecifics(Myself,NORMAL)
ActionOverride("Flaming Fist X1",Enemy())
ActionOverride("Flaming Fist X2",Enemy())
Enemy()
SetGlobal("BD_BREAKING_CURFEW","BD0030",4)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #61056 /* ~Ладно. Похоже, пришло время время выразить своё недовольство городскими лордами и леди и хорошенько почистить пёрышки их титулованным птенчикам! ~ */
  IF ~~ THEN DO ~SetGlobal("BD_BREAKING_CURFEW","BD0030",5)
ActionOverride("Flaming Fist X1",DialogueInterrupt(FALSE))
ActionOverride("Flaming Fist X2",DialogueInterrupt(FALSE))
ActionOverride("BDROLFF",DialogueInterrupt(FALSE))
ActionOverride("BDKIERAN",DialogueInterrupt(FALSE))
DialogueInterrupt(FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.0
  SAY #61057 /* ~Это не твоё дело. ~ */
  IF ~~ THEN EXTERN ~BDROLFF~ 1
END

IF ~~ THEN BEGIN 4 // from:
  SAY #61068 /* ~Моя мать, командир и Латандер - вот, кому я стану подчиняться. А ты ни кем из них не являешься, что, впрочем, прискорбно для тебя. Ведь если бы ты был кем-то из них, тебе бы не пришлось прощаться со своей чёртовой жизнью. Взять его, парни!~ */
  IF ~~ THEN DO ~ChangeSpecifics("Flaming Fist X1",NORMAL)
ChangeSpecifics("Flaming Fist X2",NORMAL)
ChangeSpecifics(Myself,NORMAL)
ActionOverride("Flaming Fist X1",Enemy())
ActionOverride("Flaming Fist X2",Enemy())
Enemy()
SetGlobal("BD_BREAKING_CURFEW","BD0030",4)
~ EXIT
END
