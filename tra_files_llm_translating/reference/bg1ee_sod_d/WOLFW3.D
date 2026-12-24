// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : WOLFW3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~WOLFW3~

IF ~  False()
~ THEN BEGIN 0 // from:
  SAY #21869 /* ~Приветствую тебя, незнаком<MALEFEMALE>. Извиняюсь за, э-э, внезапность, но я вынужден просить о помощи. К востоку отсюда монстры напали на небольшую группу обитателей острова. Пожалуйста, если у тебя есть сердце, идем со мной, поможешь мне в сражении.~ */
  IF ~~ THEN REPLY #21890 /* ~Веди. Я покажу этим тварям, что такое страх.~ */ GOTO 1
  IF ~~ THEN REPLY #21892 /* ~А мне-то что? Сгинь, попрошайка!~ */ GOTO 2
  IF ~~ THEN REPLY #21894 /* ~Конечно, помогу. Но я заберу все сокровища, которые найду в ходе этой небольшой вылазки.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 3.0
  SAY #21873 /* ~Сюда, сюда!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #21875 /* ~Как пожелаешь. Сюда, собратья мои, устроим пир.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #21878 /* ~Конечно. Как пожелаешь.~ */
  IF ~~ THEN GOTO 1
END

IF ~  False()
~ THEN BEGIN 4 // from:
  SAY #21881 /* ~Мы на месте.~ */
  IF ~~ THEN REPLY #21897 /* ~Не вижу никакого боя. Объясни свои намерения.~ */ GOTO 6
  IF ~~ THEN REPLY #21896 /* ~Где же эти ужасные монстры?~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #21882 /* ~Они здесь. Собратья, выходите.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.0
  SAY #21885 /* ~Сейчас будет. Собратья, присоединяйтесь к побоищу.~ */
  IF ~~ THEN EXIT
END
