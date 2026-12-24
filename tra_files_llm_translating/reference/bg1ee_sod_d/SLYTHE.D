// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SLYTHE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SLYTHE~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 4 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #17030 /* ~Так, так, так, дорогая. Что у нас тут... пища для клинка?~ */
  IF ~~ THEN EXTERN ~KRYSTI~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #17035 /* ~О-о, у нее язык из стали и сердце из золота, у моей Кристин... И она так прекрасна, что становится невидимой, когда всякие разные начинают к ней приставать. Впрочем, если за ней не приглядывает такой крепкий парень, как я, естественно...~ */
  IF ~~ THEN EXTERN ~KRYSTI~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #17037 /* ~Тьфу, Кристин, не выдавай нас теперь-то. Это... как это там называется, болтун находка для шпиона? Ах, всё, хватит играть в кошки-мышки. Мне это надоело. Тут разберемся сейчас, а герцогов прикончим сразу после обеда, как велел Саревок.~ */
  IF ~~ THEN EXTERN ~KRYSTI~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #17321 /* ~Ох, детка, ты же меня знаешь. Знаешь своего Слита... Эй ты, нечего тут пялиться, как мы нежничаем! Это не твое дело... Что ты шепчешь, милая? Эй, теперь моя девочка Кристин говорит, что ты питаешь слабость к Великим Герцогам. Жаль, конечно, что с Энтаром Сильвершилдом так вышло, правда?~ */
  IF ~~ THEN EXTERN ~KRYSTI~ 3
END

IF WEIGHT #0 ~  Dead("Krystin")
~ THEN BEGIN 4 // from:
  SAY #17998 /* ~Ты попадешь в ад еще раньше, чем Кристин.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
