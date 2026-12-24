// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDXHOST.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDXHOST~

IF ~  Global("BD_XHOST_TALK","LOCALS",1)
Allegiance(Myself,NEUTRAL)
NumTimesTalkedTo(0)
!CheckSpellState(Myself,SPECTACLES_QUEST)
~ THEN BEGIN 0 // from:
  SAY #45163 /* ~Постой! Не торопись нападать и я поступлю так же.~ [BD45163] */
  IF ~~ THEN REPLY #45164 /* ~Надеюсь, что это не подвох.~ */ GOTO 1
  IF ~~ THEN REPLY #45165 /* ~Ты действительно думаешь, что я куплюсь на ЭТО, да?~ */ GOTO 1
  IF ~~ THEN REPLY #45166 /* ~Никакой пощады. Умри, демон!~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #45167 /* ~Я подумал, что ты злоумышленник в моём доме, но это... это не Бездна. Это Авернус!~ [BD45167] */
  IF ~~ THEN REPLY #45168 /* ~И это имеет значение, да?~ */ GOTO 2
  IF ~~ THEN REPLY #45169 /* ~Какой догадливый демон. Лишь после удара по голове начинает замечать, где он находится.~ */ GOTO 2
  IF ~~ THEN REPLY #45170 /* ~Выскажи своё мнение, если оно у тебя есть.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1 1.2
  SAY #45171 /* ~Ха-ха-ха! Я и сам бы не смог спланировать лучше! Благодарю тебя, смертный, за то, что предоставил мне доступ во внутреннее владение ненавистного соперника.~ [BD45171] */
  IF ~~ THEN REPLY #45173 /* ~Всегда хотел получить благодарность изверга.~ */ GOTO 3
  IF ~~ THEN REPLY #45174 /* ~Я не делаю одолжений демонам.~ */ GOTO 3
  IF ~~ THEN REPLY #45172 /* ~Не спеши благодарить меня. Я не позволю тебе уйти. Ты демон и, следовательно, должен умереть. ~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1
  SAY #45175 /* ~Я думаю попрощаться с тобой. Есть ещё много планов, которые мне нужно разрушить, много приготовлений сорвать. Возьми этот клинок в качестве подарка. Хорошо с ним обращайся. Благодеяние от таких как я редкость.~ [BD45175] */
  IF ~~ THEN DO ~SetGlobal("BD_XHOST_SWORD","GLOBAL",1)
GiveItemCreate("BDSW1H05",LastTalkedToBy,5,0,0)
AddJournalEntry(45261,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2 2.2
  SAY #45176 /* ~Умри, если это твоё желание. Я буду наслаждаться пожирая твою душу.~ [BD45176] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
