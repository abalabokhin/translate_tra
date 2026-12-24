// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BUB.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BUB~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18097 /* ~Пригнись и не шуми! Чуешь запах? Огры с подветренной стороны. Двое, а то и больше.~ */
  IF ~~ THEN REPLY #18099 /* ~Похоже, ты хорошо знаешь эту область. У тебя нет разгадок железному кризису?~ */ GOTO 1
  IF ~~ THEN REPLY #18101 /* ~Без сомнения, мне пригодился бы такой талантливый охотник. Что скажешь?~ */ GOTO 2
  IF ~~ THEN REPLY #18103 /* ~Кажется, ты мастер своего дела.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18100 /* ~Меня не волнует политика и то дерьмо, что сейчас происходит. Сгреби весь этот пламенный мусор и брось его воронам. Отними всё железо, мне плевать. Для охоты мне это не нужно. Не нужно, чтобы убивать. Не нужно, чтобы чувствовать запах огров. Послушай мой совет, э-э... <GIRLBOY>, держи оружие наготове.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18102 /* ~Охота — не командное занятие, по крайней мере, не для меня. Я работаю один. Ты будешь меня только задерживать. Гуляй, <GIRLBOY>.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #18104 /* ~Можно и так сказать. Хотя, не такой уж и мастер.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
