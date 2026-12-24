// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PALIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PALIN~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #21869 /* ~Приветствую тебя, незнаком<MALEFEMALE>. Извиняюсь за, э-э, внезапность, но я вынужден просить о помощи. К востоку отсюда монстры напали на небольшую группу обитателей острова. Пожалуйста, если у тебя есть сердце, идем со мной, поможешь мне в сражении.~ */
  IF ~~ THEN REPLY #21890 /* ~Веди. Я покажу этим тварям, что такое страх.~ */ GOTO 1
  IF ~~ THEN REPLY #21892 /* ~А мне-то что? Сгинь, попрошайка!~ */ GOTO 2
  IF ~~ THEN REPLY #21894 /* ~Конечно, помогу. Но я заберу все сокровища, которые найду в ходе этой небольшой вылазки.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 3.0
  SAY #21873 /* ~Сюда, сюда!~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
MoveToPoint([2010.3323])
SetGlobal("PalinMove","GLOBAL",1)
DialogueInterrupt(TRUE)
~ UNSOLVED_JOURNAL #27349 /* ~Палин и монстры
Затевается злодеяние! Я согласился помочь одному юноше разогнать каких-то «монстров», прежде чем они смогут что-нибудь натворить. Он показывает дорогу, пока я это пишу!~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #21875 /* ~Как пожелаешь. Сюда, собратья мои, устроим пир.~ */
  IF ~~ THEN DO ~CreateCreature("WOLFWE",[2336.3292],S)
CreateCreature("WOLFWE",[2352.3450],S)
CreateCreature("WOLFWE",[2255.3480],S)
CreateCreature("WOLFWEGL",[2135.3516],S)
EraseJournalEntry(27349)
Enemy()
MoveToPoint([1994.3323])
~ SOLVED_JOURNAL #27350 /* ~Палин и монстры
Засада! Эти существа очень коварные противники!~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #21878 /* ~Конечно. Как пожелаешь.~ */
  IF ~~ THEN GOTO 1
END

IF ~  Global("PalinMove","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #21881 /* ~Мы на месте.~ */
  IF ~~ THEN REPLY #21897 /* ~Не вижу никакого боя. Объясни свои намерения.~ */ DO ~SetGlobal("PalinMove","GLOBAL",2)
~ GOTO 6
  IF ~~ THEN REPLY #21896 /* ~Где же эти ужасные монстры?~ */ DO ~SetGlobal("PalinMove","GLOBAL",2)
~ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #21882 /* ~Они здесь. Собратья, выходите.~ */
  IF ~~ THEN DO ~CreateCreature("WOLFWE",[2336.3292],S)
CreateCreature("WOLFWE",[2352.3450],S)
CreateCreature("WOLFWE",[2255.3480],S)
CreateCreature("WOLFWEGL",[2135.3516],S)
EraseJournalEntry(27349)
Enemy()
~ SOLVED_JOURNAL #27350 /* ~Палин и монстры
Засада! Эти существа очень коварные противники!~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.0
  SAY #21885 /* ~Сейчас будет. Собратья, присоединяйтесь к побоищу.~ */
  IF ~~ THEN DO ~CreateCreature("WOLFWE",[2336.3292],S)
CreateCreature("WOLFWE",[2352.3450],S)
CreateCreature("WOLFWE",[2255.3480],S)
CreateCreature("WOLFWEGL",[2135.3516],S)
EraseJournalEntry(27349)
Enemy()
~ SOLVED_JOURNAL #27350 /* ~Палин и монстры
Засада! Эти существа очень коварные противники!~ */ EXIT
END
