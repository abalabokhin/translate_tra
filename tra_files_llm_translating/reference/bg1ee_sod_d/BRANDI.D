// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BRANDI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BRANDI~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #7 /* Triggers after states #: 14 13 15 16 17 7 12 even though they appear after this state */
~  Global("TalkToBrandilar","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #1084 /* ~Стоять! Я Брандилар, командир местной стражи. Как ответственный за безопасность, я должен задать тебе один вопрос. Я знаю Алдета с его самых юных лет, и тебя я что-то не припоминаю. Кто ты на самом деле и что тебя с ним связывает?~ */
  IF ~~ THEN REPLY #1236 /* ~Я дружу с ним с самого детства. Ты же не думаешь, что я лгу, правда?~ */ DO ~SetGlobal("TalkToBrandilar","GLOBAL",2)
~ UNSOLVED_JOURNAL #26823 /* ~Расследование в главном здании Лиги Торговцев
Человек по имени Брандилар командует стражей Лиги Торговцев.~ */ GOTO 3
  IF ~~ THEN REPLY #1237 /* ~Если тебе так нужно знать, меня нанял Алдет, чтобы следить за его партнерами. Они, кажется, пытаются разрушить их общий бизнес.~ */ DO ~SetGlobal("TalkToBrandilar","GLOBAL",2)
~ UNSOLVED_JOURNAL #26823 /* ~Расследование в главном здании Лиги Торговцев
Человек по имени Брандилар командует стражей Лиги Торговцев.~ */ GOTO 4
END

IF WEIGHT #8 /* Triggers after states #: 14 13 15 16 17 7 12 even though they appear after this state */
~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #1085 /* ~Стоять! Я командир Брандилар, я возглавляю местную стражу. Должно быть, это тебя Алдет привел с собой, его так сказать «<GIRLBOY> из детства». Эта милая история могла бы одурачить других, но я знаю Алдета с его самых юных лет, и твое лицо не кажется мне знакомым.~ */
  IF ~~ THEN REPLY #1238 /* ~Это потому что я теперь старше.~ */ UNSOLVED_JOURNAL #26823 /* ~Расследование в главном здании Лиги Торговцев
Человек по имени Брандилар командует стражей Лиги Торговцев.~ */ GOTO 3
  IF ~~ THEN REPLY #1239 /* ~Разве ты не в курсе, что Алдет нанял меня следить за его партнерами? В последнее время они ведут себя как-то странно.~ */ UNSOLVED_JOURNAL #26823 /* ~Расследование в главном здании Лиги Торговцев
Человек по имени Брандилар командует стражей Лиги Торговцев.~ */ GOTO 4
END

IF WEIGHT #9 /* Triggers after states #: 14 13 15 16 17 7 12 even though they appear after this state */
~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 2 // from:
  SAY #1086 /* ~Эй, ты! Меня не волнует, что ты в гостях у Алдета, смотри не доставляй неприятностей, пока находишься здесь. Я командир Брандилар, начальник местной стражи. Если возникнут какие-то проблемы, не сомневайся, я о них узнаю.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26823 /* ~Расследование в главном здании Лиги Торговцев
Человек по имени Брандилар командует стражей Лиги Торговцев.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.0 1.0
  SAY #1087 /* ~Я не люблю тех, кто лжет, но я дам тебе еще один шанс. Возможно, ты не доверяешь мне, но я знаю Алдета гораздо дольше, чем ты. А теперь повторяю вопрос, кто ты и что тебя с ним связывает?~ */
  IF ~~ THEN REPLY #1240 /* ~Он мой давным-давно потерянный брат.~ */ GOTO 5
  IF ~~ THEN REPLY #1241 /* ~Ладно, ты раскусил меня, на самом деле меня нанял Алдет, чтобы следить за его деловыми партнерами и узнать о них как можно больше. Похоже, он думает, что они сошли с ума.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.1 1.1 3.1
  SAY #1088 /* ~Рад, что ты говоришь правду. Честно сказать, я отчасти подозреваю некоторых своих нанимателей. Они как будто не в себе, и мне кажется, им совершенно безразлично будущее собственного бизнеса. Я почти уверен, что Ирлентри и Зорл не те, за кого себя выдают, либо кто-то завладел их разумом, либо что-то еще хуже. К сожалению, я ничего не могу сделать, потому что работаю на них. Но я мог бы закрыть глаза, если ты решишь заняться расследованием их деятельности. Если сможешь найти неоспоримые доказательства, которые покажут, что же происходит на самом деле, тогда, я смогу что-нибудь сделать с этой неразберихой. Что скажешь?~ */
  IF ~~ THEN REPLY #1242 /* ~Конечно, мы могли бы работать вместе.~ */ UNSOLVED_JOURNAL #26824 /* ~Расследование в главном здании Лиги Торговцев
Брандилар, командир стражи Лиги Торговцев, относится с подозрением к Зорлу и Ирлентри, двум руководителям этой организации.~ */ GOTO 6
  IF ~~ THEN REPLY #1243 /* ~Я работаю только на Алдета.~ */ DO ~SetGlobal("BrandilarDenied","GLOBAL",1)
~ UNSOLVED_JOURNAL #26824 /* ~Расследование в главном здании Лиги Торговцев
Брандилар, командир стражи Лиги Торговцев, относится с подозрением к Зорлу и Ирлентри, двум руководителям этой организации.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 3.0 4.1
  SAY #1089 /* ~Если будешь и дальше так себя вести, значит, нам больше не о чем разговаривать.~ */
  IF ~~ THEN DO ~SetGlobal("LiedBrandilar","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.0
  SAY #1090 /* ~Если что-нибудь обнаружишь, сразу же возвращайся ко мне.~ */
  IF ~~ THEN DO ~SetGlobal("HelpBrandilar","GLOBAL",1)
~ UNSOLVED_JOURNAL #26825 /* ~Расследование в главном здании Лиги Торговцев
Если я обнаружу что-нибудь подозрительное, связанное с Зорлом и Ирлентри, мне следует доложить об этом Брандилару.~ */ EXIT
END

IF WEIGHT #1 /* Triggers after states #: 12 even though they appear after this state */
~  Global("HelpBrandilar","GLOBAL",1)
~ THEN BEGIN 7 // from:
  SAY #1091 /* ~Как продвигается расследование? Удалось обнаружить что-нибудь полезное?~ */
  IF ~~ THEN REPLY #1244 /* ~Увы, пока что нет.~ */ GOTO 8
  IF ~~ THEN REPLY #1245 /* ~Мне довелось увидеть и услышать немало вещей, но никаких весомых доказательств пока нет.~ */ GOTO 9
  IF ~  OR(3)
PartyHasItem("scrl2o")
PartyHasItem("scrl2p")
PartyHasItem("scrl2q")
~ THEN REPLY #1246 /* ~Мне удалось найти кое-какие документы, которые могут оказаться очень интересными.~ */ GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #1092 /* ~Очень жаль.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.1
  SAY #1093 /* ~Что ж, продолжай поиски.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.2
  SAY #1094 /* ~Покажи, что у тебя там.~ */
  IF ~~ THEN REPLY #1247 /* ~Извини, только Алдет сможет увидеть их.~ */ EXIT
  IF ~~ THEN REPLY #1248 /* ~Вот, взгляни.~ */ DO ~TakePartyItem("scrl2o")
TakePartyItem("scrl2p")
TakePartyItem("scrl2q")
~ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.1
  SAY #1095 /* ~То, что нужно. Ирлентри и Зорл — доппельгангеры, ну конечно же! Поручаю тебе выследить и убить всех этих мерзких двойников!~ */
  IF ~~ THEN DO ~SetGlobal("HelpBrandilar","GLOBAL",2)
SetGlobal("ZorlDopple","GLOBAL",1)
SetGlobal("AldethMove","GLOBAL",3)
~ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 12 // from:
  SAY #6062 /* ~Я командир стражи Лиги Торговцев. Я заметил, что мои работодатели, Ирлентри и Зорл, ведут себя как-то странно в последнее время.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26824 /* ~Расследование в главном здании Лиги Торговцев
Брандилар, командир стражи Лиги Торговцев, относится с подозрением к Зорлу и Ирлентри, двум руководителям этой организации.~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 15 16 17 even though they appear after this state */
~  Global("HelpBrandilar","GLOBAL",3)
~ THEN BEGIN 13 // from:
  SAY #6065 /* ~Рад видеть тебя снова. Я сейчас очень занят, так что давай поговорим позже.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 15 16 17 even though they appear after this state */
~  GlobalGT("LiedBrandilar","GLOBAL",0)
~ THEN BEGIN 14 // from:
  SAY #8949 /* ~После такого поступка тебе нет оправдания! Убирайся!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 16 17 even though they appear after this state */
~  Global("HelpBrandilar","GLOBAL",2)
GlobalLT("AldethDopple","GLOBAL",16)
~ THEN BEGIN 15 // from:
  SAY #935 /* ~Осталось еще несколько доппельгангеров. Мы не будем в безопасности, пока ты не убьешь их всех.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 17 even though they appear after this state */
~  GlobalGT("AldethDopple","GLOBAL",15)
Global("HelpBrandilar","GLOBAL",2)
~ THEN BEGIN 16 // from:
  SAY #951 /* ~Прекрасная работа! Я был рад сотрудничать с тобой. Алдет должен наградить тебя, если он этого еще не сделал.~ */
  IF ~~ THEN DO ~SetGlobal("HelpBrandilar","GLOBAL",3)
~ EXIT
END

IF WEIGHT #2 ~  GlobalGT("AldethDopple","GLOBAL",15)
Global("HelpBrandilar","GLOBAL",2)
OR(2)
GlobalGT("LiedBrandilar","GLOBAL",0)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 17 // from:
  SAY #32196 /* ~Удивительно, что тебе удалось так хорошо с этим справиться! Алдет должен наградить тебя, если он этого еще не сделал.~ */
  IF ~~ THEN DO ~SetGlobal("HelpBrandilar","GLOBAL",3)
~ EXIT
END
