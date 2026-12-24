// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NADIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NADIN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 0 // from:
  SAY #15235 /* ~Мне отчаянно нужна чья-нибудь помощь, но... думаю, ты не совсем мне подходишь.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #15236 /* ~Эврик, мой младший сын, опять сбежал... В нём всегда жил дух странника, и он может сам о себе позаботиться, но... Ох, просто я так волнуюсь. В городе с каждым днем становится всё опаснее... Если найдешь его, не передашь ли ему вот этот талисман наудачу? Уверена, так всем нам будет спокойнее.~ */
  IF ~~ THEN DO ~GiveItem("AMUL14",LastTalkedToBy)
SetGlobal("GivenEuricQuest","GLOBAL",1)
~ UNSOLVED_JOURNAL #27301 /* ~Надин и Эврик
Надин из Врат Балдура попросила меня отнести ее сыну Еврику талисман, приносящий удачу. Он снова убежал из дома и сейчас, скорее всего, прохлаждается в одной из множества таверн Врат Балдура.~ */ EXIT
END

IF WEIGHT #2 ~  Global("HelpEuric","GLOBAL",0)
Global("GivenEuricQuest","GLOBAL",1)
~ THEN BEGIN 2 // from:
  SAY #15237 /* ~Пожалуйста, отдай этот амулет моему сыну Эврику.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  GlobalGT("HelpEuric","GLOBAL",0)
GlobalLT("HelpEuric","GLOBAL",2)
!Dead("Euric")
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 3 // from:
  SAY #15238 /* ~Помочь мне было очень любезно с твоей стороны. А Эврик вернется домой, когда будет к этому готов. Вот, позволь отдать тебе это ожерелье в знак своей благодарности. Не знаю, насколько оно ценное, но оно много лет хранилось в нашей семье.~ */
  IF ~~ THEN DO ~EraseJournalEntry(27301)
EraseJournalEntry(27051)
SetGlobal("HelpEuric","GLOBAL",2)
AddexperienceParty(300)
ReputationInc(1)
GiveItem("AMUL01",LastTalkedToBy)
EscapeArea()
~ SOLVED_JOURNAL #27302 /* ~Надин и Эврик
Отдав амулет Эврику, я вернулся к Надин и сообщил, что ее сын в безопасности. В знак благодарности она подарила мне другой амулет.~ */ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 6 5 even though they appear after this state */
~  Global("HelpEuric","GLOBAL",2)
~ THEN BEGIN 4 // from:
  SAY #15239 /* ~Привет. Надеюсь, тебе пригодилось ожерелье, что я отдала тебе. Иначе, я бы чувствовала себя как-то глупо.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  False()
~ THEN BEGIN 5 // from:
  SAY #15240 /* ~Пожалуйста, не надо!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~  GlobalGT("HelpEuric","GLOBAL",0)
GlobalLT("HelpEuric","GLOBAL",3)
!Dead("Euric")
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 6 // from:
  SAY #15241 /* ~Помочь мне было очень любезно с твоей стороны. А Эврик вернется домой, когда будет к этому готов. Вот, позволь отдать тебе это ожерелье в знак своей благодарности. В нём заключена большая сила, но с ним лучше быть осторожнее.~ */
  IF ~~ THEN DO ~EraseJournalEntry(27301)
EraseJournalEntry(27051)
SetGlobal("HelpEuric","GLOBAL",2)
AddexperienceParty(400)
ReputationInc(1)
GiveItem("AMUL01",LastTalkedToBy)
EscapeArea()
~ SOLVED_JOURNAL #27302 /* ~Надин и Эврик
Отдав амулет Эврику, я вернулся к Надин и сообщил, что ее сын в безопасности. В знак благодарности она подарила мне другой амулет.~ */ EXIT
END
