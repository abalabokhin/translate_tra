// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : LOVE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~LOVE~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from: 3.0
  SAY #22353 /* ~Я — безумие воина
Я заклинаю его доверием и уважением
Я замедляю клинок на лету
Отбирая его жажду крови
И предлагаю взамен более доброе чувство~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #22354 /* ~Но я жажду большего... Дай мне сладкий багровый напиток смеха и страсти.~ */
  IF ~~ THEN DO ~SetGlobal("Love","GLOBAL",1)
~ UNSOLVED_JOURNAL #27244 /* ~Четверо караульных
Мне повстречался странный фантом. Вот что он сказал:

Я — безумие воина
Я заклинаю его доверием и уважением
Я замедляю клинок на лету
Отбирая его жажду крови
И предлагаю взамен более доброе чувство
Но я жажду большего... Дай мне сладкий багровый напиток смеха и страсти.

Мне нужно миновать этих четверых караульных, чтобы спуститься на нижний уровень. Предполагаю, у одного из них должен быть охранный камень, необходимый для управления подъемником, который они стерегут. Чего же жаждет этот караульный? Какой напиток обычно ассоциируют со страстью, и где его здесь можно найти или сделать? Мне надо разгадать эту загадку, чтобы пройти дальше.~ */ EXIT
END

IF ~  PartyHasItem("misc1a")
Global("Avarice","GLOBAL",2)
Global("Pride","GLOBAL",2)
Global("Fear","GLOBAL",2)
~ THEN BEGIN 2 // from:
  SAY #22355 /* ~Тебе удалось разгадать загадку. Ты заслуживаешь того, чтобы пройти через этот проход, но ключ я буду охранять ценой собственной жизни. Я — ЛЮБОВЬ. И в этом проклятом месте меня надо убить.~ */
  IF ~~ THEN DO ~TakePartyItem("misc1a")
DestroyItem("misc1a")
AddexperienceParty(4000)
EraseJournalEntry(27073)
EraseJournalEntry(26855)
EraseJournalEntry(27245)
EraseJournalEntry(27244)
ForceSpell(Myself,LOVEM_CHANGE)
CreateCreature("PRIDEM",[1719.1217],S)
CreateCreature("AVARICEM",[1875.1079],S)
CreateCreature("FEARM",[2114.1246],S)
~ SOLVED_JOURNAL #27246 /* ~Четверо караульных
Мне удалось разгадать загадки всех четверых караульных. У последнего, под именем Любовь, был при себе охранный камень. Теперь с его помощью я смогу запустить подъемник и спуститься на нижние уровни.~ */ EXIT
END

IF ~  Global("Love","GLOBAL",1)
!PartyHasItem("misc1a")
~ THEN BEGIN 3 // from:
  SAY #22360 /* ~У тебя еще нет того, что мне нужно.~ */
  IF ~~ THEN GOTO 0
END

IF ~  PartyHasItem("misc1A")
~ THEN BEGIN 4 // from:
  SAY #23127 /* ~У тебя есть то, что мне нужно. Но сначала выполни требования моих собратьев. Тогда эта загадка будет разгадана.~ */
  IF ~~ THEN EXIT
END
