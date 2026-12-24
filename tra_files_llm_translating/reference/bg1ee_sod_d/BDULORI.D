// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDULORI.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDULORI~

IF ~  Global("bd_sindret_plot","bd4000",2)
PartyHasItem("bdshackl")
~ THEN BEGIN 0 // from:
  SAY #49192 /* ~Аааааргх!~ */
  IF ~~ THEN REPLY #49193 /* ~Ух... рад встрече, друг. Как тебя зовут?~ */ GOTO 2
  IF ~  !IsValidForPartyDialogue("dorn")
~ THEN REPLY #49194 /* ~Успокойтесь, мистер Тролль. Я не причиню Вам вреда.~ */ GOTO 1
  IF ~  IsValidForPartyDialogue("dorn")
~ THEN REPLY #49194 /* ~Успокойтесь, мистер Тролль. Я не причиню Вам вреда.~ */ EXTERN ~BDDORNJ~ 155
  IF ~  !IsValidForPartyDialogue("khalid")
~ THEN REPLY #49195 /* ~Тролль! Ложись и вытяни руки вперёд. Делай как я говорю!~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("khalid")
~ THEN REPLY #49195 /* ~Тролль! Ложись и вытяни руки вперёд. Делай как я говорю!~ */ EXTERN ~BDKHALIJ~ 37
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #49196 /* ~АААААРГХ! Шлюха!~ */
  IF ~~ THEN REPLY #49197 /* ~Совсем не обязательно обзываться.~ */ GOTO 2
  IF ~~ THEN REPLY #49198 /* ~Шлюха? Ты женщина?~ */ GOTO 2
  IF ~  !IsValidForPartyDialogue("khalid")
~ THEN REPLY #49199 /* ~Ложись и покажи свои руки. Повинуйся, чёрт побери!~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("khalid")
~ THEN REPLY #49199 /* ~Ложись и покажи свои руки. Повинуйся, чёрт побери!~ */ EXTERN ~BDKHALIJ~ 37
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0 1.1
  SAY #49200 /* ~Назад, тощие кусачки! Назад от Улори!~ */
  IF ~~ THEN REPLY #49201 /* ~Улори? Это ты, это твоё имя?~ */ GOTO 3
  IF ~  !IsValidForPartyDialogue("khalid")
~ THEN REPLY #49202 /* ~Сегодня больше никто не будет кусаться. А теперь ложись и успокойся.~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("khalid")
~ THEN REPLY #49202 /* ~Сегодня больше никто не будет кусаться. А теперь ложись и успокойся.~ */ EXTERN ~BDKHALIJ~ 37
  IF ~  !IsValidForPartyDialogue("khalid")
~ THEN REPLY #49203 /* ~Ложись на землю и протяни свои руки. ВЫПОЛНЯЙ!~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("khalid")
~ THEN REPLY #49203 /* ~Ложись на землю и протяни свои руки. ВЫПОЛНЯЙ!~ */ EXTERN ~BDKHALIJ~ 37
END

IF ~~ THEN BEGIN 3 // from: 0.3 1.2 2.0 2.1 2.3
  SAY #49204 /* ~ААААГХ! Время пищи! ТЫ!~ */
  IF ~  Race(Player1,ELF)
~ THEN REPLY #49205 /* ~Попробуй. Я разорву тебя на части и сожгу. Ложись и не двигайся!~ */ GOTO 4
  IF ~  !Race(Player1,ELF)
OR(3)
Class(Player1,FIGHTER_ALL)
Kit(Player1,BARBARIAN)
Kit(Player1,Blackguard)
~ THEN REPLY #49205 /* ~Попробуй. Я разорву тебя на части и сожгу. Ложись и не двигайся!~ */ GOTO 5
  IF ~  !Race(Player1,ELF)
!Class(Player1,FIGHTER_ALL)
!Kit(Player1,BARBARIAN)
!Kit(Player1,Blackguard)
~ THEN REPLY #49205 /* ~Попробуй. Я разорву тебя на части и сожгу. Ложись и не двигайся!~ */ GOTO 11
  IF ~  Race(Player1,ELF)
Class(Player1,MAGE_ALL)
~ THEN REPLY #49206 /* ~Время - всего лишь конструкция. В некотором смысле, ты уже меня съела, и поглотишь меня снова. Однако, используя более стандартную линейную хронологию, этого ещё не произошло. И не произойдёт в ближайшее время, так как ты собираешься лечь и не двигаться.~ */ GOTO 4
  IF ~  !Race(Player1,ELF)
Class(Player1,MAGE_ALL)
~ THEN REPLY #49206 /* ~Время - всего лишь конструкция. В некотором смысле, ты уже меня съела, и поглотишь меня снова. Однако, используя более стандартную линейную хронологию, этого ещё не произошло. И не произойдёт в ближайшее время, так как ты собираешься лечь и не двигаться.~ */ GOTO 6
  IF ~  Race(Player1,ELF)
Class(Player1,BARD_ALL)
~ THEN REPLY #49207 /* ~Ты явно обеспокоена, и это вполне понятно. Позволь мне спеть тебе песню, чтобы успокоить твои нервы.~ */ GOTO 4
  IF ~  !Race(Player1,ELF)
Class(Player1,BARD_ALL)
~ THEN REPLY #49207 /* ~Ты явно обеспокоена, и это вполне понятно. Позволь мне спеть тебе песню, чтобы успокоить твои нервы.~ */ GOTO 8
  IF ~~ THEN REPLY #49208 /* ~Сделай ещё один шаг в мою сторону, тролль, и ты пожалеешь об этом.~ */ GOTO 11
  IF ~~ THEN REPLY #49209 /* ~Это не обязательно заканчивать кровопролитием. Делай, как я приказываю, и я не причиню тебе вреда.~ */ GOTO 11
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.3 3.5
  SAY #49210 /* ~Вкусный эльф! Нежный снаружи, хрустящий внутри!~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #49211 /* ~Ты сильный! Я не кусать!~ */
  IF ~~ THEN REPLY #49212 /* ~Так-то лучше. Не двигайся, пока я не одену на тебя эти кандалы.~ */ GOTO 10
END

IF ~~ THEN BEGIN 6 // from: 3.4
  SAY #49213 /* ~А?~ */
  IF ~~ THEN REPLY #49214 /* ~«Стрела времени» летит вперёд. Твоя капитуляция гарантирована, так как, в самом прямом смысле, ты уже поддалась моей воле. Ты же не хочешь изменять временный поток, не так ли?~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #49215 /* ~Н-нет?~ */
  IF ~~ THEN REPLY #49216 /* ~Это верно. Хронологическое разрушение несёт в себе ужасные последствия. Так что ложись сейчас, и я одену на тебя эти кандалы.~ */ GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 3.6
  SAY #49217 /* ~Улори любить музыка.~ */
  IF ~~ THEN REPLY #49218 /* ~Тогда тебе понравится это. Я называю её, «Колыбель Троллей». Она начинается так: «Засыпай, массивный тролль, и приснится тебе ужин...»~ */ DO ~PlaySound("ACT_01")
~ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #49219 /* ~Милая... музыка... з-з-з-з.~ */
  IF ~~ THEN DO ~SetGlobal("bd_troll_wrangled","bd4000",1)
TakePartyItem("bdshackl")
DestroyItem("bdshackl")
DialogueInterrupt(FALSE)
ApplySpellRES("bdulori",Myself)
~ UNSOLVED_JOURNAL #58702 /* ~Укрощение тролля

Мне надо снова поговорить с Синдрет.

Я успешно сковал тролля Улори. Надеюсь, Синдрет оценит мой тяжкий труд.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 5.0 7.0
  SAY #49220 /* ~Ага, Улори, не двигаться.~ */
  IF ~~ THEN DO ~SetGlobal("bd_troll_wrangled","bd4000",1)
TakePartyItem("bdshackl")
DestroyItem("bdshackl")
DialogueInterrupt(FALSE)
ApplySpellRES("bdulori",Myself)
~ UNSOLVED_JOURNAL #58702 /* ~Укрощение тролля

Мне надо снова поговорить с Синдрет.

Я успешно сковал тролля Улори. Надеюсь, Синдрет оценит мой тяжкий труд.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 3.2 3.7 3.8 4.0
  SAY #49221 /* ~Разорвать твоя плоть и проглотить кости!~ */
  IF ~~ THEN DO ~TakePartyItem("bdshackl")
DestroyItem("bdshackl")
Enemy()
~ EXIT
END
