// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NEMPHR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NEMPHR~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #5 /* Triggers after states #: 5 4 3 2 1 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #15019 /* ~Я не нуждаюсь в таких, как ты.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Global("HelpNemphre","GLOBAL",0)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
Gender(LastTalkedToBy,MALE)
~ THEN BEGIN 1 // from:
  SAY #15020 /* ~Ты прекрасно подойдешь на роль пешки. Не спорь, у меня не хватит терпения на твою болтовню. Один темный маг что-то затевает в этом городе, и его нужно остановить. Его зовут Аркион, и у него есть амулет с кровавиком, который очень важен для осуществления моих планов. Принеси его мне, и я щедро вознагражу тебя.~ */
  IF ~~ THEN DO ~SetGlobal("HelpNemphre","GLOBAL",1)
~ UNSOLVED_JOURNAL #27318 /* ~Амулет Аркиона с кровавиком
Здесь, во Вратах Балдура, мне повстречалась некромантка по имени Немфр... и признаюсь, это не совсем укладывается у меня в голове. Она попросила меня достать амулет с кровавиком у одного типа по имени Аркион и вернуть этот амулет ей. Единственная проблема состоит в том, что Аркион, судя по всему, достаточно могущественный маг, и я понимаю, что он не расстанется с этим амулетом добровольно... В этом городе есть что-то пугающее. Я смогу найти Немфр в ее доме к югу от таверны «Эльфийская песня».~ */ EXIT
END

IF WEIGHT #1 ~  Global("HelpNemphre","GLOBAL",0)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
Gender(LastTalkedToBy,MALE)
~ THEN BEGIN 2 // from:
  SAY #15021 /* ~М-м, а ты милашка. Не окажешь ли Немфр одну услугу? Мой бывший любовник последовал за мной в этот город и теперь угрожает мне какой-то темной магией. Его зовут Аркион, и если сможешь принести мне его амулет, я бы тоже смогла кое-что для тебя сделать, как ты считаешь, м-м?~ */
  IF ~~ THEN DO ~SetGlobal("HelpNemphre","GLOBAL",1)
~ UNSOLVED_JOURNAL #27319 /* ~Амулет Аркиона с кровавиком
Во Вратах Балдура есть женщина, которой было даровано... броское... имя Немфр. Признаюсь, я разрываюсь между явной страстью и менее явными дурными предчувствиями. Судя по всему, у Аркиона, ее бывшего любовника, остался ее амулет, который она хочет себе вернуть. Может быть, мне стоит просто поговорить с ним... Моя встреча с Немфр состоялась в ее доме к югу от таверны «Эльфийская песня».~ */ EXIT
END

IF WEIGHT #2 ~  PartyHasItem("OHAMUL13")
Global("HelpNemphre","GLOBAL",1)
~ THEN BEGIN 3 // from:
  SAY #15022 /* ~Ты милашка, хотя и с глупцой. Вот, возьми этот свиток и уходи. Больше я в тебе не нуждаюсь.~ */
  IF ~~ THEN DO ~EraseJournalEntry(27318)
EraseJournalEntry(27319)
EraseJournalEntry(27321)
SetGlobal("HelpNemphre","GLOBAL",2)
TakePartyItem("OHAMUL13")
GiveItem("SCRL1Q",LastTalkedToBy)
AddexperienceParty(1000)
~ SOLVED_JOURNAL #27322 /* ~Амулет Аркиона с кровавиком
Раздобыв амулет Аркиона и вернув его Немфр, мне достался неплохой магический свиток.~ */ EXIT
END

IF WEIGHT #3 ~  Global("HelpNemphre","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #15023 /* ~Сколько раз я должна просить выполнить мое поручение, тупица? Найди Аркиона и принеси его амулет мне. НЕМЕДЛЕННО!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  False()
~ THEN BEGIN 5 // from:
  SAY #15024 /* ~Ты осмеливаешься нападать на великую Немфр? Ты истлеешь перед ликом моего гнева.~ */
  IF ~~ THEN EXIT
END
