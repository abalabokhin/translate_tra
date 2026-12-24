// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FAHRIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FAHRIN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 6 5 even though they appear after this state */
~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #14914 /* ~Я не разговариваю с теми, у кого плохая карма.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #14915 /* ~Таслой украл мой свиток мудрости, странн<MANWOMAN>, и убежал на восток. Если вернешь его мне, твоя карма улучшится так, что это превзойдет все твои ожидания.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27056 /* ~Свиток Фахрингтона
У Фахрингтона, странного жреца из Леса Острых Зубов, таслой, обитающий восточнее, украл свиток мудрости. Мне стало жаль беднягу, ведь, судя по всему, этот свиток ему очень нужен.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 6 5 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 2 // from:
  SAY #14916 /* ~Таслой украл мой свиток мудрости, странн<MANWOMAN>, и убежал на восток, к логову эттеркапов. Бедняга таслой, наверное, уже мертв, но эттеркапы вряд ли поймут ценность этого свитка. Если вернешь его мне, я обещаю улучшить твою карму.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27057 /* ~Свиток Фахрингтона
У Фахрингтона, странного жреца из Леса Острых Зубов, украли свиток мудрости. Он, похоже, неплохо знает эту местность и подозревает, что свиток попал в лапы эттеркапа, обитающего восточнее.~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 4 6 5 even though they appear after this state */
~  Global("HelpFahrington","GLOBAL",0)
!PartyHasItem("SCRL12")
~ THEN BEGIN 3 // from:
  SAY #14917 /* ~Меня возмущает твое пренебрежение кармой. Найди мой свиток, тогда и поговорим, странн<MANWOMAN>.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 6 5 even though they appear after this state */
~  Global("HelpFahrington","GLOBAL",0)
PartyHasItem("SCRL12")
~ THEN BEGIN 4 // from:
  SAY #14918 /* ~А, мой свиток. Забери его себе, странн<MANWOMAN>. Он улучшит состояние твоей кармы.~ */
  IF ~~ THEN DO ~AddexperienceParty(300)
SetGlobal("HelpFahrington","GLOBAL",1)
EraseJournalEntry(27056)
EraseJournalEntry(27057)
~ SOLVED_JOURNAL #27058 /* ~Свиток Фахрингтона
Фахрингтон отдал мне тот самый свиток, который просил вернуть ему.~ */ EXIT
END

IF WEIGHT #0 ~  False()
~ THEN BEGIN 5 // from:
  SAY #14919 /* ~Это плохо отразится на твоей карме.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 6 // from:
  SAY #14920 /* ~Позволь помочь тебе обрести духовность и очистить твою карму перед богами...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 ~  True()
~ THEN BEGIN 7 // from:
  SAY #14921 /* ~Наполнилась ли мудростью твоя аура за последнее время?~ */
  IF ~~ THEN EXIT
END
