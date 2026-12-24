// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFISTM1.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFISTM1~

IF ~  Global("bd_plot","global",280)
~ THEN BEGIN 0 // from:
  SAY #65078 /* ~<CHARNAME>! Капрал Дункан послал меня. Освободительный поход отступает, но они ставят бочки, подобные тем, которые уничтожили мост Прибрежного Пути и на мосту Боарескира!~ */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",281)
~ GOTO 1
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN DO ~SetGlobal("bd_plot","global",281)
~ EXTERN ~BDCORWIJ~ 126
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #65081 /* ~Если мост будет взорван, нам не добраться до Замка Драконьего Копья вовремя.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #65082 /* ~Тебе надо быстрее идти на запад. Остановить Освободительный поход, пока они не уничтожили наш единственный путь через Извилистую Реку!~ */
  IF ~~ THEN DO ~AddJournalEntry(65083,QUEST)
ActionOverride("cutspy",DestroySelf())
ActionOverride("cutspy2",DestroySelf())
ReallyForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
END
