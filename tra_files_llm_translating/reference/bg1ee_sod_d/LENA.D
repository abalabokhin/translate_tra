// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : LENA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~LENA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 7 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #5120 /* ~Пожалуйста, <SIRMAAM>, подождите минутку! Прошу прощения за столь неподобающий внешний вид, но я уже больше недели скитаюсь по этой глуши. Вы должны мне помочь! Мой друг серьезно ранен и может умереть, если его не вылечить. Пожалуйста, помогите.~ */
  IF ~~ THEN REPLY #5121 /* ~Сожалею, леди, но у меня нет на это времени.~ */ EXIT
  IF ~~ THEN REPLY #5122 /* ~И как зовут твоего друга?~ */ GOTO 1
  IF ~~ THEN REPLY #5123 /* ~Отведи меня к своему другу. Никогда не откажу даме в помощи.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #5124 /* ~Его зовут Сам... Самуэль. Вы поможете мне, <SIRMAAM>?~ */
  IF ~~ THEN REPLY #5125 /* ~Да, помогу. Где этот Самуэль?~ */ GOTO 2
  IF ~~ THEN REPLY #5126 /* ~Извиняюсь, но мне некогда.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.0
  SAY #5127 /* ~Он здесь, рядом, прямо на земле.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #5128 /* ~Это Самуэль. Он сейчас в ужасном состоянии. *рыдает* Даже не знаю, сколько он еще продержится. Вы можете отнести его в гостиницу «Дружеская рука»? Если доставить его в Храм Мудрости к Геллане Мирроршейд, она точно поможет ему. Пожалуйста, вы сможете это сделать?~ */
  IF ~~ THEN REPLY #5129 /* ~Хорошо, хорошо! Я отнесу Самуэля в Храм Мудрости при гостинице «Дружеская рука».~ */ GOTO 5
  IF ~~ THEN REPLY #5130 /* ~Я могу доставить его в Храм Мудрости, но только за определенную плату.~ */ GOTO 4
  IF ~~ THEN REPLY #5131 /* ~Прости, девочка, у меня нет на это времени.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #4997 /* ~Всё, что у меня есть — это кольцо. Подойдет? Тогда возьми его.~ */
  IF ~~ THEN REPLY #5001 /* ~Прости, девочка, одного этого кольца будет не достаточно. Но я всё равно заберу его у тебя.~ */ DO ~GiveItem("RING13",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #5003 /* ~Конечно, кольцо подойдет.~ */ DO ~GiveItem("RING13",LastTalkedToBy)
~ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 3.0 4.1
  SAY #5132 /* ~Спасибо, спасибо вам огромное! Только поднимайте его очень осторожно. И пожалуйста, отнесите его в храм сразу же. Не знаю, сколько он еще протянет.~ */
  IF ~~ THEN DO ~ActionOverride("Samuel",DestroySelf())
SetGlobalTimer("Samuel","GLOBAL",THREE_DAYS)
GiveItemCreate("MISC13",LastTalkedToBy,0,0,0)
EscapeArea()
~ UNSOLVED_JOURNAL #27086 /* ~Самуэль и Лена
Я пообещал женщине по имени Лена доставить Самуэля в Храм Мудрости при гостинице «Дружеская рука».~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 7 even though they appear after this state */
~  True()
~ THEN BEGIN 6 // from:
  SAY #6287 /* ~Просто оставь меня в покое.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 7 // from:
  SAY #6289 /* ~Я знаю только, что мой бедный Самуэль при смерти. Пожалуйста, отнеси его в Храм Мудрости при гостинице «Дружеская рука». Сделай это для меня, прошу. Вот, возьми все мои деньги.~ */
  IF ~~ THEN DO ~GivePartyGold(1000000)
~ EXIT
END
