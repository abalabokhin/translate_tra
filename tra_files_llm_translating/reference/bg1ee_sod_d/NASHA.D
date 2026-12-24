// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NASHA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NASHA~

IF ~  False()
~ THEN BEGIN 0 // from:
  SAY #15087 /* ~Убирайся, или я начисто срежу нос с твоего лица!~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #15088 /* ~Килор рассказал мне, как тебе удалось помочь ему после нападения гноллов. Мы все очень благодарны тебе... Теперь, пусть каждый, кто нуждается в исцелении, поговорит со мной отдельно, ладно?~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 2 // from:
  SAY #15089 /* ~Тебе нужно исцеление, да? Что ж, друзья Килора — мои друзья. Мы, дворфы, все такие, я думаю.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 3 // from:
  SAY #15090 /* ~Я не могу лечить тебя, если у тебя нет ран. Пожалуй, мне следует поговорить с тем, кто в этом больше нуждается.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 4 // from:
  SAY #15091 /* ~Если это то, чего ты хочешь, тогда берегись!~ */
  IF ~~ THEN EXIT
END
