// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FIREBE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FIREBE~

IF ~  IsGabber("IMOEN")
PartyHasItem("BOOK40")
Global("TalkedToFirebead","GLOBAL",1)
Global("FirebeadDone","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #14995 /* ~Ах, ты проявляешь такое великодушие к старику, и я хочу отплатить тебе тем же. Позволь дать тебе взамен другую книгу. Лично я считаю, что в ней больше вымысла, чем истории, но чувствую, она тебе понравится.~ */
  IF ~~ THEN DO ~AddexperienceParty(300)
ReputationInc(1)
TakePartyItem("BOOK40")
GiveItem("BOOK55",LastTalkedToBy)
GiveItem("BAG03",LastTalkedToBy)
SetGlobal("FirebeadDone","GLOBAL",1)
EraseJournalEntry(27082)
~ SOLVED_JOURNAL #27083 /* ~Книга для Фаербида
Старый Фаербид был благодарен за принесенную ему книгу и наградил меня.~ */ EXIT
END

IF ~  IsGabber(Player1)
PartyHasItem("BOOK40")
Global("TalkedToFirebead","GLOBAL",1)
Global("FirebeadDone","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #14994 /* ~Ах, ты проявляешь такое великодушие к старику, и я хочу отплатить тебе тем же. Позволь дать тебе взамен другую книгу. Она чуть мрачнее той, что я забрал у тебя, но чувствую, она тебе понравится.~ */
  IF ~~ THEN DO ~AddexperienceParty(300)
ReputationInc(1)
TakePartyItem("BOOK40")
GiveItem("BOOK36",LastTalkedToBy)
GiveItem("BAG03",LastTalkedToBy)
SetGlobal("FirebeadDone","GLOBAL",1)
EraseJournalEntry(27082)
~ SOLVED_JOURNAL #27083 /* ~Книга для Фаербида
Старый Фаербид был благодарен за принесенную ему книгу и наградил меня.~ */ EXIT
END

IF ~  False()
~ THEN BEGIN 2 // from:
  SAY #14996 /* ~Мне всегда казалось, что в тебе гораздо больше мудрости, <BROTHERSISTER>. Горион бы очень расстроился.~ */
  IF ~~ THEN EXIT
END

IF ~  OR(2)
IsGabber(Player1)
IsGabber("IMOEN")
Global("TalkedToFirebead","GLOBAL",0)
Global("FirebeadDone","GLOBAL",0)
~ THEN BEGIN 3 // from:
  SAY #14993 /* ~А, приемное чадо старого Гориона, одинокое дитя Кендлкипа! Конечно же! Я слышал о гибели Гориона, прими мои глубочайшие соболезнования. Надеюсь, покинув Кендлкип, ты продолжаешь читать... Ох, уж этот мир книг... Я слышал, в одном из магазинов поблизости за кругленькую сумму можно приобрести новое издание чудесной книги «История Монеты Судьбы». Прояви любезность, купи эту книгу для старика, а я с удовольствием возмещу твои расходы. И даже кое-что подарю, чтобы помочь тебе в путешествиях. Должно быть, тебе так тяжело без Гориона.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToFirebead","GLOBAL",1)
~ UNSOLVED_JOURNAL #27082 /* ~Книга для Фаербида
В Берегосте мне повстречался мой старый друг! Фаербид Эльфоподобный, пожилой маг, который неоднократно посещал библиотеку Кендлкипа, попросил меня пройтись по местным магазинам и приобрести для него экземпляр «Истории Монеты Судьбы», если такая книга попадется мне на глаза. Как бы ни напоминали стены Кендлкипа тюрьму, бывают дни, когда я скучаю по нему каждой косточкой, каждой клеткой своего тела. Полагаю, сегодня как раз был один из таких дней.~ */ EXIT
END

IF ~  OR(2)
PartyHasItem("BOOK36")
PartyHasItem("BOOK55")
Global("FirebeadDone","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #14991 /* ~А, я сразу узнал тебя, любите<SONDAUGHTER> книг. Возвращайся, когда у меня будет побольше времени, и мы сможем поговорить об истории и литературе.~ */
  IF ~~ THEN EXIT
END

IF ~  IsGabber("IMOEN")
Global("FirebeadDone","GLOBAL",1)
~ THEN BEGIN 5 // from:
  SAY #14997 /* ~Как у тебя дела, почитате<SONDAUGHTER> книг?~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 6 // from:
  SAY #14998 /* ~А, когда будешь в Кендлкипе в следующий раз, обязательно прочти «Историю Колокола Глубин». Это одна из моих любимых книг, уверен, тебе она понравится.~ */
  IF ~~ THEN EXIT
END
