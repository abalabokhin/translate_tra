// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MCOOK2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MCOOK2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8203 /* ~Эй, ты, проваливай с моей кухни! Ты мне тут всё испортишь! Когда-нибудь я буду готовить для самого герцога. Уверен, во дворце происходит меньше потасовок, чем здесь, так что, там можно будет наслаждаться всеми блюдами, от начала и до конца.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 2 even though they appear after this state */
~  True()
~ THEN BEGIN 1 // from:
  SAY #8204 /* ~Эй, выметайся! Не люблю, когда всякие тупицы шныряют по моей кухне! *вздыхает* Хотелось бы мне работать там, где пиво и кровь не являются основной приправой к блюдам.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8205 /* ~Эй, <GIRLBOY>, хочешь послушать хорошую шутку? Жили-были три парня, один родом из Кормира, второй из Сембии... Эй! Ты куда?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9186 /* ~Я ни капли не доверяю тебе!~ */
  IF ~~ THEN EXIT
END
