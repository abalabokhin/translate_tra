// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : OCELLI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~OCELLI~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18876 /* ~Ты уже в курсе? Перед Советом Герцогов был поставлен вопрос об объявлении войны Амну!~ */
  IF ~~ THEN REPLY #18877 /* ~О, нет! Каким, по-твоему, будет их решение?~ */ GOTO 1
  IF ~~ THEN REPLY #18878 /* ~Я стараюсь как можно меньше вникать в политику этого города. Сообщай свои новости более заинтересованной публике.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18879 /* ~Герцоги слишком расчетливы в принятии своих решений. Это всего лишь часть их игры в кошки-мышки с Амном, чтобы заключить более выгодную сделку по торговле железом... Однако предложение начать войну до сих пор оставалось лишь предложением, и только теперь его вынесли на рассмотрение...~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18885 /* ~Ну, по крайней мере, ты не убиваешь посланников.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
