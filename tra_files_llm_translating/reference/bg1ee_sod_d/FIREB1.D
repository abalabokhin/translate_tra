// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FIREB1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FIREB1~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #16184 /* ~Ах, да, я снова в священных залах Кендлкипа. Из-за этого железного кризиса поездка из Берегоста оказалась куда более опасной, чем я могу передать словами... Ты приемное дитя Гориона, не так ли? Вот это да, ты уже в совсем зрелом возрасте, если позволишь ревнивому до молодежи старику так высказаться... Хм, я оставил свиток с заклинанием «Опознание» у Тетторила, он где-то во внутреннем дворе. Должно быть, он уже закончил его изучение, так что, если сможешь принести его мне, я буду очень благодарен.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToTethtoril","GLOBAL",1)
SetGlobal("HelpFirebead","GLOBAL",1)
AddJournalEntry(27080,QUEST)
~ EXIT
END

IF ~  !PartyHasItem("SCRL75")
!Global("HelpFirebead","GLOBAL",2)
~ THEN BEGIN 1 // from:
  SAY #16185 /* ~Никак не можешь найти Тетторила?~ */
  IF ~~ THEN EXIT
END

IF ~  PartyHasItem("SCRL75")
~ THEN BEGIN 2 // from:
  SAY #16186 /* ~Ах, я рад видеть, что возраст не ожесточил твое сердце по отношению к старикам вроде меня. Я заберу все твои свитки с заклинанием «Опознание», я в таких вещах нуждаюсь больше, чем ты. Так, позволь наложить на тебя одно простенькое заклинание. Оно защитит от любого зла, которое может повстречаться тебе сегодня.~ */
  IF ~~ THEN DO ~TakePartyItemAll("SCRL75")
AddexperienceParty(50)
AddJournalEntry(27081,QUEST_DONE)
EraseJournalEntry(27080)
EraseJournalEntry(32885)
GiveItemCreate("POTN08",LastTalkedToBy,1,0,0)
SetGlobal("HelpFirebead","GLOBAL",2)
ForceSpell(Player1,WIZARD_PROTECTION_FROM_EVIL)
~ EXIT
END

IF ~  False()
~ THEN BEGIN 3 // from:
  SAY #16187 /* ~Мне всегда казалось, что в тебе гораздо больше мудрости, <BROTHERSISTER>. Горион будет очень расстроен.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 4 // from:
  SAY #16188 /* ~Полагаю, Горион ждет тебя у центральной библиотеки. Тебе лучше поторопиться туда.~ */
  IF ~~ THEN EXIT
END
