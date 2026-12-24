// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TRAVE2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TRAVE2~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8206 /* ~Здесь полно других комнат, если пожелаешь. Свою я уже оплатил сполна и не хочу, чтобы ко мне еще кого-то подселяли.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8207 /* ~С твоей стороны не очень-то по-дружески, претендовать на что-то еще, помимо соседства со мной. Когда я платил за эту комнату, предполагалось, что она будет отдельная. Думаю, стоит рассказать о тебе управляющему.~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8208 /* ~Могу лишь посоветовать тебе, избегать Прибрежного Пути любой ценой. Бандиты наглеют с каждой неделей. Если собираешься путешествовать, никому не доверяй!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9040 /* ~Не сочти за грубость, но тебе лучше убраться немедленно.~ */
  IF ~~ THEN EXIT
END
