// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DREPPI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DREPPI~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  Global("TalkedToDreppin","GLOBAL",0)
OR(2)
Global("HelpPhlydia","GLOBAL",1)
NumberOfTimesTalkedTo(1)
~ THEN BEGIN 0 // from:
  SAY #16006 /* ~Прекрасно сегодня, не правда ли? Жаль, что Несса не может этим насладиться, она всё еще неважно себя чувствует. Мне нужно дать ей одно из противоядий Халла. Вчера он пьянствовал допоздна и еле дополз до своей койки, а рано утром сразу потащился охранять ворота, так что, я уверен, несколько штук у него точно завалялось где-нибудь.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToDreppin","GLOBAL",1)
AddJournalEntry(26992,QUEST)
~ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 3 6 5 even though they appear after this state */
~  !PartyHasItem("POTN20")
Global("HelpDreppin","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #16008 /* ~Ну что, удалось достать хотя бы одно из зелий Халла?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 3 6 5 even though they appear after this state */
~  PartyHasItem("POTN20")
Global("HelpDreppin","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #16009 /* ~Эй, ты просто чудо. Оставайся со мной, и мы далеко пойдем... Ну, ладно, останешься со мной, и тогда мы точно никогда не покинем стен Кендлкипа, так ведь?.. Говорят, бандиты охотятся теперь не за золотом или драгоценными камнями, а за простым обшарпанным железом. Вот такая штуковина, я бы даже сказал — парадокс, или как там еще. Там так опасно, что хочется надеть хороший прочный доспех и взять в руки топор, которому позавидовал бы сам Темпус, но вместо того, чтобы защитить тебя, эти вещи сделают тебя лакомой добычей для всех, понимаешь? При таких условиях, я уж лучше останусь здесь...~ */
  IF ~~ THEN DO ~AddexperienceParty(50)
TakePartyItemNum("POTN20",1)
EraseJournalEntry(26992)
SetGlobal("HelpDreppin","GLOBAL",1)
~ SOLVED_JOURNAL #26993 /* ~Корова Дреппина
Что ж, мне удалось найти лекарство для коровы Дреппина. Надеюсь, это то, что он думает, а не какое-нибудь зелье огненного дыхания или вроде того...~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 6 5 even though they appear after this state */
~  PartyHasItem("POTN20")
!HasItemEquiped("CHAN01",LastTalkedToBy)
!HasItemEquiped("CHAN04",LastTalkedToBy)
Global("HelpDreppin","GLOBAL",0)
~ THEN BEGIN 3 // from:
  SAY #16010 /* ~Эй, ты просто чудо. Оставайся со мной, и мы далеко пойдем... Ну, ладно, останешься со мной, и тогда мы точно никогда не покинем стен Кендлкипа, так ведь?.. Хм, хорошо, что ты не носишь никаких железных доспехов, а то, говорят, бандиты готовы убить за них, как только тебя увидят. Надеюсь, этот железный кризис скоро закончится.~ */
  IF ~~ THEN DO ~AddexperienceParty(50)
TakePartyItemNum("POTN20",1)
EraseJournalEntry(26992)
SetGlobal("HelpDreppin","GLOBAL",1)
~ SOLVED_JOURNAL #26993 /* ~Корова Дреппина
Что ж, мне удалось найти лекарство для коровы Дреппина. Надеюсь, это то, что он думает, а не какое-нибудь зелье огненного дыхания или вроде того...~ */ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 6 5 even though they appear after this state */
~  True()
~ THEN BEGIN 4 // from:
  SAY #16011 /* ~Ага, Нессе понравилось зелье Халла. Ей уже стало гораздо лучше.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  !PartyHasItem("BOOK16")
!Global("HelpPhlydia","GLOBAL",1)
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 5 // from:
  SAY #16030 /* ~Флидия снова оставила здесь одну из своих книг. Она в сене рядом с коровой. Если отнесешь ее Флидии и вернешься, у меня будет для тебя одно поручение.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  PartyHasItem("BOOK16")
!Global("HelpPhlydia","GLOBAL",1)
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 6 // from:
  SAY #16031 /* ~Флидия оставила одну из своих книг... А, она уже у тебя. Если отнесешь ее Флидии и вернешься, у меня будет для тебя одно поручение.~ */
  IF ~~ THEN EXIT
END
