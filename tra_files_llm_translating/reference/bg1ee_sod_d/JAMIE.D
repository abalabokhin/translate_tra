// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : JAMIE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~JAMIE~

IF ~  NumTimesTalkedToLT(1)
~ THEN BEGIN 0 // from:
  SAY #18713 /* ~Чего это ты, <GIRLBOY>, тут творишь? Отвали от моей девушки! Бандюга-извращен<MALEFEMALE>, если ты думаешь, что можешь лапать мою Саманту и после этого остаться в живых, то ты просто не представляешь, с кем имеешь дело. Я целых два года тренировался в городской страже, так что я без труда с тобой справлюсь.~ */
  IF ~  Global("SamanthaJamie","GLOBAL",1)
~ THEN DO ~ActionOverride("Samantha",EscapeArea())
Enemy()
~ EXIT
  IF ~  Global("SamanthaJamie","GLOBAL",2)
~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #31994 /* ~Хм, возможно, я слишком поторопился со словами. Твое избиение произойдет в другой раз, когда я уже не буду таким голым и безоружным.~ */
  IF ~~ THEN EXTERN ~SAMANT~ 8
END

IF ~~ THEN BEGIN 2 // from:
  SAY #31996 /* ~Хм! Саманта, милая моя, с твоим извращенным умом надо действительно что-то делать. Но сейчас нам срочно надо бежать!~ */
  IF ~~ THEN DO ~ActionOverride("Samantha",EscapeArea())
ActionOverride("Jamie",EscapeArea())
~ EXIT
END
