// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GERDE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GERDE~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #15163 /* ~Ты здесь, чтобы бороться с анкегами? Ну, так слушай, у них сейчас период размножения, и на поверхность выходят в основном женские особи, чтобы набрать побольше веса. Они голодные, агрессивные, и их очень много. Наша задача — не истребить их, а держать их популяцию в разумных пределах. Не забывай, они разрыхляют почву, тем самым увеличивая урожай почти на 15 процентов. В следующие несколько лет намечаются перебои с продуктами питания, помни об этом. Тебе следует убить не более четырех анкегов. После этого остальных просто ловить и отпускать, ясно? Большая их часть находится в пятидесяти ярдах к востоку. А теперь вперед. Я буду наблюдать отсюда.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27125 /* ~Отлов анкегов
Я помогаю следопыту Герд контролировать численность анкегов, обитающих на равнинах к югу от Врат Балдура. Стоя рядом с ней, я вижу, как они лезут на поверхность земли примерно в пятидесяти ярдах слева от нас. Однако, в соответствии с указаниями Герд, мне нельзя превысить норму в четыре убитых существа.~ */ EXIT
END

IF ~  Global("HelpGerde","GLOBAL",1)
GlobalLT("AnkhKills","GLOBAL",5)
~ THEN BEGIN 1 // from:
  SAY #15164 /* ~Хорошая работа, надеюсь, норма не была превышена. Вот 75 золотых. Найди себе комнату в городе и отдохни. Ты это заслуживаешь.~ */
  IF ~~ THEN DO ~SetGlobal("HelpGerde","GLOBAL",2)
GiveGoldForce(75)
EraseJournalEntry(27078)
EraseJournalEntry(27125)
EraseJournalEntry(27076)
EraseJournalEntry(27077)
EscapeArea()
~ SOLVED_JOURNAL #27126 /* ~Отлов анкегов
Анкегов убивать было непросто, но я охотно взял у Герд 75 золотых в качестве вознаграждения.~ */ EXIT
END

IF ~  Global("HelpGerde","GLOBAL",0)
GlobalLT("AnkhKills","GLOBAL",5)
~ THEN BEGIN 2 // from:
  SAY #15165 /* ~Не нравится процесс, да? Ничего, на твое место найдется много желающих.~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("AnkhKills","GLOBAL",5)
~ THEN BEGIN 3 // from:
  SAY #15166 /* ~Я же сказала, норма для тебя — не больше четырех! Убирайся отсюда и берегись, потому что обо всех браконьерах я докладываю Пламенному Кулаку. Тупица без мозгов!~ */
  IF ~~ THEN DO ~EraseJournalEntry(27125)
EraseJournalEntry(27076)
EraseJournalEntry(27077)
SetGlobal("HelpGerde","GLOBAL",2)
DialogueInterrupt(FALSE)
EscapeArea()
~ EXIT
END

IF ~  False()
~ THEN BEGIN 4 // from:
  SAY #15167 /* ~Хочешь разбираться с Министерством по Делам Природы? У тебя либо храбрость зашкаливает, либо глупость.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("AnkhKills","GLOBAL",5)
~ THEN BEGIN 5 // from:
  SAY #15168 /* ~Похоже, численность анкегов в этой области стабилизировалась. Но я продолжу наблюдать за ними, пока они не впадут в зимнюю спячку.~ */
  IF ~~ THEN EXIT
END
