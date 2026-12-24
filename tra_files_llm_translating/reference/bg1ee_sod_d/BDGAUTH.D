// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDGAUTH.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDGAUTH~

IF ~  NumTimesTalkedTo(0)
!CheckSpellState(Myself,SPECTACLES_QUEST)
~ THEN BEGIN 0 // from:
  SAY #44905 /* ~Рар! Что это? Аппетитный искатель приключений с кучей сокровищ?~ */
  IF ~~ THEN REPLY #44906 /* ~Спокойно, существо. Я просто хочу поговорить.~ */ GOTO 1
  IF ~~ THEN REPLY #44907 /* ~Не уверен, что я аппетитный, но я точно уверен, что все мои сокровища принадлежат МНЕ.~ */ GOTO 1
  IF ~~ THEN REPLY #44908 /* ~Если ты хочешь драки, я с радостью тебе её предоставлю.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #44909 /* ~Трепещи передо мной, глупый <PRO_RACE>! Я разорву тебя на части и опустошу тебя до последней вкусной магической вещицы!~ */
  IF ~~ THEN REPLY #44910 /* ~Ты можешь попробовать, если хочешь, но знай, что я не побоюсь защитить себя.~ */ GOTO 2
  IF ~~ THEN REPLY #44911 /* ~Громкие слова от уродливого летающего пузыря.~ */ GOTO 2
  IF ~~ THEN REPLY #44912 /* ~Ты угрожаешь мне? Это ошибка. Ты скоро узнаешь, насколько велика эта ошибка.~ */ GOTO 2
  IF ~  Class(Player1,MAGE_ALL)
~ THEN REPLY #44913 /* ~Если тебе нужны магические предметы, то ты найдёшь их гораздо больше, чем у меня - на севере.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1 1.2
  SAY #44914 /* ~РАААР!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.3
  SAY #44915 /* ~Что? Больше сочной магии для лакомства?~ */
  IF ~~ THEN REPLY #44916 /* ~К северу отсюда есть лагерь, где много солдат с магическим оружием и магов, готовых к битве. Отменный фуршет.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #44917 /* ~Звучит АППЕТИТНО. Я немедленно отправлюсь в этот лагерь.~ */
  IF ~~ THEN DO ~AddJournalEntry(45223,QUEST)
EscapeArea()
~ EXIT
END
