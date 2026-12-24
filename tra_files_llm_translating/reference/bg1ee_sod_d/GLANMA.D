// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GLANMA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GLANMA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 14 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #2847 /* ~Да? Чем могу быть полезна?~ */
  IF ~  HasWeaponEquiped(LastTalkedToBy)
~ THEN REPLY #2864 /* ~Прошу прощения, я здесь по поводу свободного места для слуги.~ */ GOTO 3
  IF ~~ THEN REPLY #2865 /* ~Простите за беспокойство. Похоже, я не по адресу.~ */ GOTO 16
  IF ~  !HasWeaponEquiped(LastTalkedToBy)
~ THEN REPLY #2869 /* ~Прошу прощения, я здесь по поводу свободного места для слуги.~ */ GOTO 5
END

IF WEIGHT #2 /* Triggers after states #: 14 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #2848 /* ~Я пока немного занята. Тебе что-нибудь нужно?~ */
  IF ~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #2866 /* ~Прошу прощения, я здесь по поводу свободного места для слуги.~ */ GOTO 5
  IF ~~ THEN REPLY #2867 /* ~Простите за беспокойство. Похоже, я не по адресу.~ */ GOTO 16
  IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #2868 /* ~Прошу прощения, я здесь по поводу свободного места для слуги.~ */ GOTO 3
END

IF WEIGHT #3 /* Triggers after states #: 14 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 2 // from:
  SAY #2849 /* ~Лучше бы у тебя было действительно что-то важное. У меня сегодня нет времени на всякую ерунду, особенно сейчас.~ */
  IF ~  !HasWeaponEquiped(LastTalkedToBy)
~ THEN REPLY #2870 /* ~Прошу прощения, я здесь по поводу свободного места для слуги.~ */ GOTO 5
  IF ~  HasWeaponEquiped(LastTalkedToBy)
~ THEN REPLY #2871 /* ~Прошу прощения, я здесь по поводу свободного места для слуги.~ */ GOTO 3
  IF ~~ THEN REPLY #2872 /* ~Простите за беспокойство. Похоже, я не по адресу.~ */ GOTO 16
END

IF ~~ THEN BEGIN 3 // from: 0.0 1.2 2.1
  SAY #2850 /* ~Мне очень жаль, но мы не привыкли, что наши слуги... так хорошо вооружены. Ты нам не подходишь.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 14 even though they appear after this state */
~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN BEGIN 4 // from:
  SAY #2851 /* ~С момента твоего последнего визита ничего не изменилось. Пожалуйста, перестань отвлекать меня от работы.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.2 1.0 2.0
  SAY #2852 /* ~Места? Ах да, нам действительно требуется слуга для уборки.Это очень большое поместье, и оно приходит в беспорядок без должного внимания. У тебя есть опыт в уборке таких просторных помещений?~ */
  IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #2873 /* ~Нет, но я прошу всего лишь дать мне шанс проявить себя.~ */ GOTO 12
  IF ~~ THEN REPLY #2874 /* ~Да уж, дом моей бабки стоил изрядных денег, но этим хоромам он и в подметки не годится.~ */ GOTO 6
  IF ~~ THEN REPLY #2875 /* ~Конечно же! Последний год мне приходилось прислуживать, э-э... во дворце. Да, именно во дворце.~ */ GOTO 7
  IF ~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #2876 /* ~Нет, но я прошу всего лишь дать мне шанс проявить себя.~ */ GOTO 13
END

IF ~~ THEN BEGIN 6 // from: 5.1
  SAY #2853 /* ~У меня нет на это времени. Прошу прощения за грубость, но, до свидания.~ */
  IF ~~ THEN DO ~Wait(10)
CreateCreature("FLAMEN",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.2
  SAY #2854 /* ~О? И что же это был за дворец?~ */
  IF ~~ THEN REPLY #2877 /* ~Мне приходилось прислуживать в поместье Оберана, и лучшего господина нельзя себе пожелать.~ */ GOTO 8
  IF ~~ THEN REPLY #2878 /* ~Это был Дворец Герцогов! О, его сиятельство был самым лучшим господином, на которого мне приходилось работать.~ */ GOTO 9
  IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #2879 /* ~Это был Замок Вотердипа, и лучше хозяев, чем Паладинстары, мне больше не выпадало удовольствия встречать.~ */ GOTO 10
  IF ~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #2880 /* ~Это был Замок Вотердипа, и лучше хозяев, чем Паладинстары, мне больше не выпадало удовольствия встречать.~ */ GOTO 11
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #2855 /* ~Ну, так ЭТО и есть поместье Оберана, его единственное жилище, и тебя раньше тут никогда не было. И ложь, разумеется, не поможет тебе получить здесь работу. Уходи прочь!~ */
  IF ~~ THEN DO ~Wait(10)
CreateCreature("FLAMEN",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.1
  SAY #2856 /* ~Вот как? Дело в том, что Великая Герцогиня Лийя как раз гостит сейчас у нас, и она ясно сказала, что никогда не выгоняла слуг без веской на то причины. Если она выгнала тебя, значит и здесь, места ты не получишь.~ */
  IF ~~ THEN DO ~Wait(10)
CreateCreature("FLAMEN",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.2
  SAY #2857 /* ~Ох, какая досада. Оберану никогда не нравился Пиергейрон Паладинстар, и уж, разумеется, он не возьмет к себе в прислугу никого из тех, кому не удалось угодить даже Пиергейрону. Придется тебе отказать.~ */
  IF ~~ THEN DO ~Wait(10)
CreateCreature("FLAMEN",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 7.3
  SAY #2858 /* ~О, боги! Никогда не упоминай об этом при господине Оберане. Ему никогда не нравился Пиергейрон Паладинстар, и уж, разумеется, он не возьмет к себе в прислугу никого из тех, кому не удалось угодить даже Пиергейрону. Я не должна этого делать, но мне сейчас позарез нужны лишние руки, поэтому, считай, что тебя наняли. Сейчас у нас важные гости, так что пока не высовывайся. Прибери комнаты в восточном крыле, а западным я займусь сама.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 5.0
  SAY #2859 /* ~О, нет, нет, нет. Мне нужен кто-нибудь с хорошими рекомендациями. На этой неделе у нас очень важные гости, и я не могу рисковать их комфортом. Прошу меня извинить, но я не могу взять тебя на работу.~ */
  IF ~~ THEN DO ~Wait(10)
CreateCreature("FLAMEN",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 5.3
  SAY #2860 /* ~Что ж, мне, конечно, хотелось бы взять кого-нибудь с хорошими рекомендациями, но я уже больше не могу работать так на износ без посторонней помощи. Считай, что тебя наняли, но следи за каждым своим шагом. Сейчас у нас важные гости, так что пока не высовывайся. Прибери комнаты в восточном крыле, а западным я займусь сама.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 14 // from:
  SAY #9119 /* ~Ты прекрасно подойдешь для того, что мы задумали. Чувствуй себя в этом поместье как дома. Но сведи свои прогулки к минимуму, у нас тут важные гости.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #9120 /* ~Не понимаю, зачем мы тебя вообще наняли! Скройся с глаз моих!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from: 0.1 1.1 2.2
  SAY #14380 /* ~Понимаю. В таком случае, всего хорошего.~ */
  IF ~~ THEN DO ~Wait(10)
CreateCreature("FLAMEN",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
CreateCreature("FLAMEN2",[633.480],NWW)
~ EXIT
END
