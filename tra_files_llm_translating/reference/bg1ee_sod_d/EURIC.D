// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : EURIC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~EURIC~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 3 1 even though they appear after this state */
~  Global("HelpEuric","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #15242 /* ~Что? Я ничего не сделал... просто оставь меня в покое!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Global("GivenEuricQuest","GLOBAL",1)
PartyHasItem("AMUL14")
Global("HelpEuric","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #15243 /* ~Эй, что ты от меня хочешь? Я же ничего не сделал. Эй, а что это за амулет у тебя там?~ */
  IF ~~ THEN DO ~SetGlobal("HelpEuric","GLOBAL",1)
TakePartyItemNum("AMUL14",1)
AddexperienceParty(1100)
~ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #15244 /* ~Это тебя мама послала, да? Ладно, ладно, хоть это и глупо, я его надену. Скажи моей маме, Надин, что я по ней скучаю, но пока не вернусь. Передай, что со мной всё в порядке. А теперь прощай.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27051 /* ~Надин и Эврик
Эврик взял амулет, который передавала ему Надин, но, похоже, не слишком этому обрадовался. Он попросил меня вернуться к Надин и сказать, что он очень скучает по ней.~ */ EXIT
END

IF WEIGHT #1 ~  False()
~ THEN BEGIN 3 // from:
  SAY #15245 /* ~Я не боюсь тебя!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  True()
~ THEN BEGIN 4 // from:
  SAY #15246 /* ~Передавай маме привет от меня, ладно? У меня пока всё в порядке, но можешь сказать ей, что возможно, я скоро вернусь домой.~ */
  IF ~~ THEN EXIT
END
