// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : HULRIK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~HULRIK~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  GlobalLT("XvartsDead","GLOBAL",8)
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #14979 /* ~Мне нужна твоя помощь! Эти ксварты опять нападают на моих коров!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  Global("XvartsDead","GLOBAL",8)
!Dead("HulriksCow")
~ THEN BEGIN 1 // from:
  SAY #14981 /* ~Благодарю за спасение Арабелль. Ксварты стали нападать всё чаще и чаще с тех пор, как это кобольдское отродье заполонило шахты Нашкеля. Если бы только кто-нибудь вроде тебя выяснил, в чём тут дело, все мы, честные труженики, были бы очень признательны.~ */
  IF ~~ THEN DO ~AddJournalEntry(27152,INFO)
AddexperienceParty(350)
ReputationInc(1)
IncrementGlobal("XvartsDead","GLOBAL",1)
~ EXIT
END

IF WEIGHT #2 ~  Dead("HulriksCow")
~ THEN BEGIN 2 // from:
  SAY #14986 /* ~Проклятье! Еще одну корову убили! Но, по крайней мере, на этот раз им хоть мясо не досталось. Ну что ж, спасибо за попытку помочь.~ */
  IF ~~ THEN DO ~AddJournalEntry(27152,INFO)
~ EXIT
END

IF WEIGHT #3 ~  GlobalLT("XvartsDead","GLOBAL",8)
~ THEN BEGIN 3 // from:
  SAY #14987 /* ~Почему ты разговариваешь со мной? Они же убьют Арабелль, пока мы тут болтаем!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 5 even though they appear after this state */
~  True()
~ THEN BEGIN 4 // from:
  SAY #14988 /* ~Будь осторожнее. Эти горы намного опаснее, чем многие думают.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  False()
~ THEN BEGIN 5 // from:
  SAY #14989 /* ~Ты ничем не лучше этих проклятых ксвартов. Что ж, я не отправлюсь в могилу без боя.~ */
  IF ~~ THEN EXIT
END
