// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : LANDRI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~LANDRI~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 11 10 even though they appear after this state */
~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #14903 /* ~Эй, ты! Я стара и ноги мои устали. Если сбегаешь в Берегост и принесешь мне бутылку вина из моего подвала, дам тебе 75 золотых. Мой дом прямо к западу от гостиницы «Веселый жонглер». Если раздавишь там пару пауков, я увеличу награду, но мне понадобится доказательство. А также захвати старые сапоги моего мужа, пожалуйста.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27231 /* ~Имущество Ландрин
Ландрин, гномиха из гостиницы «Дружеская рука», похоже, считает меня своей личной прислугой. Ей лень спуститься по лестнице и купить всё, что нужно у бармена, и вместо этого она просит меня принести ее драгоценную бутылку вина из подвала своего дома в Берегосте... По правде говоря, 75 золотых за это, заманчивая затея. Ее дом, если я решу отправиться на его поиски, находится к западу от гостиницы «Веселый жонглер» в Берегосте. Она также сказала что-то о нашествии пауков и старых сапогах своего мужа, но мне не хотелось вдаваться в подробности.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 11 10 even though they appear after this state */
~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #14904 /* ~Эй, в моем подвале в Берегосте завелись пауки. Я направлялась во Врата Балдура за отравой, но если честно, это не так просто с моими больными ногами. Ты сразу узнаешь мой дом, когда увидишь. Он прямо к западу от гостиницы «Веселый жонглер». Принеси мне труп паука в доказательство того, что дело сделано, и получишь 100 золотых. Если сможешь, пожалуйста, захвати старые сапоги моего мужа и бутылочку вина, и тогда я накину еще несколько монет.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27232 /* ~Имущество Ландрин
Ландрин, гномиха из гостиницы «Дружеская рука», похоже, сбежала из дома после того, как не так давно в ее подвале завелись пауки. По ее словам, дом располагается к западу от гостиницы «Веселый жонглер» в Берегосте. И хотя мне не хотелось бы таскать их у себя в рюкзаке, она настаивает на том, что должна увидеть труп паука, прежде чем я получу оплату. Она намекнула, что накинет несколько монет к моему вознаграждению, если я также принесу старые сапоги ее мужа и бутылку вина.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 11 10 even though they appear after this state */
~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 2 // from:
  SAY #14906 /* ~Эй, в моем подвале в Берегосте завелись ядовитые пауки. Бентли сказал, что я могу остаться здесь, пока они не уйдут, но я не хочу навязываться. Ты сразу узнаешь мой дом, когда увидишь, он прямо к западу от гостиницы «Веселый жонглер». Вот, возьми с собой эти зелья. Это противоядия. Можешь оставить их себе, если не понадобятся, и еще я дам тебе 120 золотых, если захватишь старые сапоги моего мужа, которые он там хранит. А если принесешь с собой труп паука, а заодно еще бутылочку вина, я, пожалуй, накину еще несколько монет.~ */
  IF ~~ THEN DO ~GiveItem("POTN20",LastTalkedToBy)
GiveItem("POTN20",LastTalkedToBy)
GiveItem("POTN20",LastTalkedToBy)
GiveItem("POTN20",LastTalkedToBy)
GiveItem("POTN20",LastTalkedToBy)
GiveItem("POTN20",LastTalkedToBy)
~ UNSOLVED_JOURNAL #27233 /* ~Имущество Ландрин
Ландрин, гномиха из гостиницы «Дружеская рука», похоже, сбежала из дома после того, как не так давно в ее подвале завелись пауки. По ее словам, дом располагается к западу от гостиницы «Веселый жонглер» в Берегосте. Она хочет увидеть сапоги своего мужа, которые, судя по всему, для нее что-то значат, если я рассчитываю получить вознаграждение, и еще намекнула, что накинет несколько монет за свою бутылку вина и труп паука.~ */ EXIT
END

IF WEIGHT #8 /* Triggers after states #: 4 5 9 11 10 even though they appear after this state */
~  PartyHasItem("MISC61")
GlobalLT("HelpLandrin","GLOBAL",2)
~ THEN BEGIN 3 // from:
  SAY #14907 /* ~А, мое вино. Вот тебе 75 золотых, и заодно спасибо за избавление от пауков. Если у тебя окажутся другие из моих вещей, приходи ко мне снова.~ */
  IF ~~ THEN DO ~AddexperienceParty(300)
GivePartyGold(75)
TakePartyItem("MISC61")
IncrementGlobal("HelpLandrin","GLOBAL",1)
~ UNSOLVED_JOURNAL #27234 /* ~Вино Ландрин
75 золотых за вино Ландрин! Должно быть, вино хорошего урожая... или действительно пробирающее пойло.~ */ EXIT
END

IF WEIGHT #7 /* Triggers after states #: 5 9 11 10 even though they appear after this state */
~  PartyHasItem("MISC60")
GlobalLT("HelpLandrin","GLOBAL",2)
~ THEN BEGIN 4 // from:
  SAY #14908 /* ~А, я вижу, тебе удалось убить самого крупного из этих мерзких пауков. Уверена, раз этот мертв, остальные скоро разбегутся. С твоей стороны это было очень любезно по отношению к такой старой гномихе, как я. Большое тебе спасибо. Если у тебя окажутся другие из моих вещей, приходи ко мне снова.~ */
  IF ~~ THEN DO ~AddexperienceParty(200)
GivePartyGold(100)
TakePartyItem("MISC60")
IncrementGlobal("HelpLandrin","GLOBAL",1)
~ UNSOLVED_JOURNAL #27235 /* ~Ландрин и пауки
Ландрин заплатила хорошую цену за труп самого большого паука из ее дома. 100 золотых монет и, честно говоря, каждая из них заслужена.~ */ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 9 11 10 even though they appear after this state */
~  PartyHasItem("BOOT06")
GlobalLT("HelpLandrin","GLOBAL",2)
~ THEN BEGIN 5 // from:
  SAY #14909 /* ~А, я так рада, что могу снова вернуться домой. Бентли — очень добрый гном, но не стоит злоупотреблять его гостеприимством. Вот тебе 120 золотых за беспокойство. Я заберу у тебя только старые сапоги. Если у тебя окажутся другие из моих вещей, приходи ко мне снова.~ */
  IF ~~ THEN DO ~AddexperienceParty(300)
GivePartyGold(120)
TakePartyItem("BOOT06")
IncrementGlobal("HelpLandrin","GLOBAL",1)
~ UNSOLVED_JOURNAL #27236 /* ~Старые сапоги мужа Ландрин
120 монет твердой золотой валюты за пару старых сапог. Хорошая сделка, даже несмотря на тех существ, которые их охраняли.~ */ EXIT
END

IF WEIGHT #11 /* Triggers after states #: 7 8 9 11 10 even though they appear after this state */
~  PartyHasItem("MISC61")
Global("HelpLandrin","GLOBAL",2)
~ THEN BEGIN 6 // from:
  SAY #31832 /* ~У тебя получилось сделать всё, о чём я просила. Благодарю тебя за помощь, дорогуша, каждая твоя монета заработана честно.~ */
  IF ~~ THEN DO ~EraseJournalEntry(27235)
EraseJournalEntry(27236)
AddexperienceParty(300)
GivePartyGold(75)
TakePartyItem("MISC61")
IncrementGlobal("HelpLandrin","GLOBAL",1)
EraseJournalEntry(27231)
EraseJournalEntry(27232)
EraseJournalEntry(27233)
~ SOLVED_JOURNAL #32757 /* ~Имущество Ландрин
Все поручения Ландрин выполнены.~ */ EXIT
END

IF WEIGHT #10 /* Triggers after states #: 8 9 11 10 even though they appear after this state */
~  PartyHasItem("MISC60")
Global("HelpLandrin","GLOBAL",2)
~ THEN BEGIN 7 // from:
  SAY #31832 /* ~У тебя получилось сделать всё, о чём я просила. Благодарю тебя за помощь, дорогуша, каждая твоя монета заработана честно.~ */
  IF ~~ THEN DO ~EraseJournalEntry(27234)
EraseJournalEntry(27236)
AddexperienceParty(200)
GivePartyGold(100)
TakePartyItem("MISC60")
IncrementGlobal("HelpLandrin","GLOBAL",1)
EraseJournalEntry(27231)
EraseJournalEntry(27232)
EraseJournalEntry(27233)
~ SOLVED_JOURNAL #32757 /* ~Имущество Ландрин
Все поручения Ландрин выполнены.~ */ EXIT
END

IF WEIGHT #9 /* Triggers after states #: 9 11 10 even though they appear after this state */
~  PartyHasItem("BOOT06")
Global("HelpLandrin","GLOBAL",2)
~ THEN BEGIN 8 // from:
  SAY #31832 /* ~У тебя получилось сделать всё, о чём я просила. Благодарю тебя за помощь, дорогуша, каждая твоя монета заработана честно.~ */
  IF ~~ THEN DO ~EraseJournalEntry(27234)
EraseJournalEntry(27235)
AddexperienceParty(300)
GivePartyGold(120)
TakePartyItem("BOOT06")
IncrementGlobal("HelpLandrin","GLOBAL",1)
EraseJournalEntry(27231)
EraseJournalEntry(27232)
EraseJournalEntry(27233)
~ SOLVED_JOURNAL #32757 /* ~Имущество Ландрин
Все поручения Ландрин выполнены.~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 11 10 even though they appear after this state */
~  !NumberOfTimesTalkedTo(0)
!PartyHasItem("MISC61")
!PartyHasItem("MISC60")
!PartyHasItem("BOOT06")
!Global("HelpLandrin","GLOBAL",3)
~ THEN BEGIN 9 // from:
  SAY #14910 /* ~У тебя нет ничего из моих вещей, так что я не вижу смысла с тобой разговаривать.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 10 // from:
  SAY #14911 /* ~О, честно говоря, я не часто бываю здесь. Другие наверняка знают что-нибудь более интересное.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  False()
~ THEN BEGIN 11 // from:
  SAY #14912 /* ~Надо же, вот ведь мерзав<MALEFEMALE>, а? Предупреждаю, я дружу с Бентли, хозяином этого прекрасного заведения.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #12 ~  True()
~ THEN BEGIN 12 // from:
  SAY #14913 /* ~А, это опять ты, искател<SONDAUGHTER> приключений. Приятно видеть тебя снова.~ */
  IF ~~ THEN EXIT
END
