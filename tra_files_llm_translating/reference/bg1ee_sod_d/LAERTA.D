// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : LAERTA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~LAERTA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #15292 /* ~Привет! Я Лаэрта. А это моя сестра-близняшка Луиза. Мама с папой нам не верят, но каждую ночь к нам в окно заглядывает какой-то страшила. Мы очень рады, что нас двое, потому что когда ты одна, то не к кому прижаться, если испугаешься.~ */
  IF ~~ THEN DO ~CreateCreature("GERVIS",[807.497],S)
SetNumTimesTalkedTo(1)
SetGlobal("TalkedToLaerta","GLOBAL",1)
~ UNSOLVED_JOURNAL #27225 /* ~Лаэрта и Луиза
Две маленькие близняшки, Лаэрта и Луиза, утверждают, что каждую ночь какой-то «страшила» наблюдает за ними в окно. Я не верю в страшил, но в путешествиях мне довелось повидать достаточно, и я не сомневаюсь, что там действительно что-то есть и это «что-то» мне уже не нравится...~ */ EXIT
END

IF WEIGHT #1 ~  Global("HelpLaerta","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #15299 /* ~Ты веришь нам, что этот страшила есть?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  False()
~ THEN BEGIN 2 // from:
  SAY #15300 /* ~Уйди от нас, чудище!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 4 even though they appear after this state */
~  True()
~ THEN BEGIN 3 // from:
  SAY #15301 /* ~Страшилы больше нет, спасибо тебе. Теперь нам с Луизой почти не страшно.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  Global("HelpLaerta","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #15308 /* ~Страшила ведь испугался тебя, правда? Вот, мама сказала дать тебе этот свиток. Я думаю, он защитит тебя от других чудищ, которые тебе попадутся.~ */
  IF ~~ THEN DO ~EraseJournalEntry(27225)
EraseJournalEntry(27127)
EraseJournalEntry(27226)
SetGlobal("HelpLaerta","GLOBAL",2)
AddexperienceParty(1000)
GiveItem("SCRL78",LastTalkedToBy)
~ SOLVED_JOURNAL #27227 /* ~Лаэрта и Луиза
«Страшила» больше не побеспокоит этих маленьких девочек.~ */ EXIT
END
