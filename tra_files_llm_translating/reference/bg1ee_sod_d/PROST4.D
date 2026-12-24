// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PROST4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PROST4~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 6 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #8268 /* ~Хе... хе-хе... Ну что ж, добро пожаловать! Полагаю, ты в добром здравии сегодня? Собираешься что-нибудь предпринять по этому поводу? Мне к-к-кажется, многие из тех, что там, наверху, порой бывают слишком нравственны. Останься ненадолго, освободи немного свой разум...~ */
  IF ~~ THEN REPLY #8274 /* ~Твое предложение заманчиво, но у меня есть обязательства в другом месте.~ */ GOTO 1
  IF ~~ THEN REPLY #8275 /* ~Прочь от меня, шлюха! Нечего тут охмурять меня!~ */ GOTO 2
  IF ~  Gender(LastTalkedToBy,MALE)
~ THEN REPLY #8276 /* ~Дорогая, это что, личное приглашение?~ */ GOTO 3
  IF ~  Gender(LastTalkedToBy,FEMALE)
~ THEN REPLY #8277 /* ~Дорогая, это что, личное приглашение?~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #8269 /* ~Уверена, что так и есть. Не важно. Кто-нибудь еще будет больше мне рад...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #8270 /* ~О-о, вот это нравственность. Спорю, большинство ночей ты проводишь, полируя свой шлем, да? Что ж, уходи и не возвращайся, пока немного не ослабишь ремень. А если тебе в этом кто-нибудь из друзей поможет, будет еще веселее. Хи-хи.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #8271 /* ~Ну, не пойми меня неправильно... парниша. Не то чтобы ты был совсем уж несимпатичным, но сейчас я сама по себе. Оставайся и отдохни тут сегодня. Но не вздумай приставать ко мне.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #8272 /* ~Хи-хи... Не то, чтобы я... не люблю приезжих, ничего такого... но ты мне не по вкусу, сестренка. Приятного тебе вечера.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #8273 /* ~О-о, какие цвета.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 6 // from:
  SAY #8278 /* ~Я сейчас под кайфом, так что не смогу быть для тебя полезной, дорогуша.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #9102 /* ~Только подойди ко мне еще раз, и я подам твои потроха на блюде!~ */
  IF ~~ THEN EXIT
END
