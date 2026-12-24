// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDARSKH.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDARSKH~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #64090 /* ~(Сцена предстаёт в твоём разуме. Существо перед тобой идёт по тёмному коридору, затем оказывается в кровавом свете храма. Оно встаёт над грудой тел в триумфальной позе. Одно из тел а куче - твоё, твой разум удалён из головы.)~ */
  IF ~~ THEN REPLY #64091 /* ~Ты кто? Что тебе здесь нужно?~ */ GOTO 1
  IF ~~ THEN REPLY #64092 /* ~Тьфу. У тебя щупальца на лице.~ */ GOTO 1
  IF ~~ THEN REPLY #64093 /* ~Меня не волнуют твои планы, монстр. Ты сейчас умрешь.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #64094 /* ~(Сцена меняется на изображение пожирателя разума, кланяющегося перед огромным пульсирующим мозгом в ёмкости с жидкостью. Чувство успеха наполняет видение - этот храм теперь принадлежит огромному мозгу.)~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.0
  SAY #64095 /* ~(Видения исчезают в водовороте тьмы и угрозы.)~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
