// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GELLAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GELLAN~

IF ~  !PartyHasItem("MISC13")
~ THEN BEGIN 0 // from:
  SAY #5271 /* ~Если нужно, за небольшое денежное подношение мы можем исцелить недуг, что беспокоит тебя.~ */
  IF ~~ THEN REPLY #15583 /* ~Какие исцеляющие средства есть в наличии?~ */ DO ~StartStore("tem2304",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15584 /* ~Спасибо, но я здесь просто осматриваюсь.~ */ EXIT
END

IF ~  PartyHasItem("MISC13")
~ THEN BEGIN 1 // from:
  SAY #5277 /* ~Кажется, ты тащишь кого-то тяжело раненного. Могу ли я что-нибудь для него сделать?~ */
  IF ~~ THEN REPLY #5278 /* ~Нет, не надо.~ */ EXIT
  IF ~  !GlobalTimerExpired("Samuel","GLOBAL")
~ THEN REPLY #5279 /* ~Этого парня зовут Самуэль. Мне сказали принести его к тебе.~ */ GOTO 2
  IF ~  GlobalTimerExpired("Samuel","GLOBAL")
~ THEN REPLY #5293 /* ~Этого парня зовут Самуэль. Мне сказали принести его к тебе.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #5282 /* ~О, боги! Это же Самуэль, и он в ужасном состоянии! Я рада, что тебе удалось доставить его ко мне. Такой прекрасный молодой человек, жаль, что он поддался уговорам Лены покинуть Пламенный Кулак. Что ж, с этим ничего не поделаешь, а вот его здоровье еще можно поправить. За услугу, оказанную тобой, хочу дать тебе несколько зелий в знак своей благодарности.~ */
  IF ~  !GlobalTimerExpired("Samuel","GLOBAL")
~ THEN DO ~AddexperienceParty(500)
ReputationInc(1)
TakePartyItem("MISC13")
GiveItem("POTN09",LastTalkedToBy)
GiveItem("POTN17",LastTalkedToBy)
EraseJournalEntry(27086)
EraseJournalEntry(27085)
AddJournalEntry(27123,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.2
  SAY #5292 /* ~Похоже, для него уже слишком поздно. Он скончался от ран. Это такая большая потеря, но думаю, в этом нет твоей вины.~ */
  IF ~  GlobalTimerExpired("Samuel","GLOBAL")
~ THEN DO ~TakePartyItem("MISC13")
EraseJournalEntry(27086)
EraseJournalEntry(27085)
AddJournalEntry(27124,QUEST_DONE)
~ EXIT
END
