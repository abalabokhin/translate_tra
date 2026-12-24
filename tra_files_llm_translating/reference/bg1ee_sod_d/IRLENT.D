// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : IRLENT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~IRLENT~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #1289 /* ~Приветствую тебя в гостях. Полагаю, это твоему приходу так радовался Алдет. Должен представиться, я Ирлентри, один из деловых партнеров Алдета. Я пришел объявить, что компания празднует годовщину пребывания Алдета с нами. Мне бы хотелось и тебя видеть на этом празднике. Там будут интересные сюрпризы.~ */
  IF ~~ THEN REPLY #1295 /* ~Извини, я сейчас не в настроении.~ */ DO ~SetGlobal("ZorlParty","GLOBAL",1)
SetGlobal("TalkedToZorlIrenl","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #1296 /* ~Я буду там.~ */ DO ~SetGlobal("ZorlParty","GLOBAL",1)
SetGlobal("TalkedToZorlIrenl","GLOBAL",1)
~ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #1290 /* ~Нет, мне кажется, ты не понимаешь. Я настаиваю на этом. Отправляйся туда поскорее. Уверен, тебе там понравится.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #1291 /* ~Вечеринка будет на третьем этаже. Я встречу тебя вскоре после того, как ты поднимешься туда.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26827 /* ~Расследование в главном здании Лиги Торговцев
Ирлентри, один из совладельцев Лиги Торговцев, пригласил меня на юбилейный вечер Алдета на третьем этаже.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #1293 /* ~Ты уверен, Алдет? Я был убежден, что сегодня тот самый день.~ */
  IF ~~ THEN EXTERN ~ZORL~ 6
END

IF ~~ THEN BEGIN 4 // from:
  SAY #1294 /* ~Да ладно тебе, Зорл, мы не должны быть такими грубыми. Эта обезьяна всего лишь в одном шаге от того, чтобы стать кем-то более великим.~ */
  IF ~~ THEN EXTERN ~ZORL~ 7
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 5 // from:
  SAY #7030 /* ~Не беспокой меня сейчас, обезь... <GIRLBOY>, я очень занят. Если тебя что-то смущает относительно предстоящей пиру... вечеринки, не волнуйся, мы не начнем без тебя.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 6 // from:
  SAY #11811 /* ~Почему бы тебе не пойти на третий этаж, <BROTHERSISTER>? Там как раз начинается вечеринка и, э-э... некоторые мои знакомые были бы не прочь встретиться с тобой.~ */
  IF ~~ THEN EXIT
END
