// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMERC03.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMERC03~

IF ~  GlobalLT("bd_plot","global",400)
~ THEN BEGIN 0 // from:
  SAY #47834 /* ~Я могу чем-нибудь тебе помочь?~ */
  IF ~~ THEN REPLY #47835 /* ~Я ищу Леди Каэлар Аргент.~ */ GOTO 7
  IF ~  GlobalGT("bd_trial_plot","bd4000",0)
GlobalLT("bd_trial_plot","bd4000",5)
~ THEN REPLY #47836 /* ~Только если у тебя есть какие-либо соображения насчёт Валис или Коринта.~ */ GOTO 2
  IF ~~ THEN REPLY #47837 /* ~Ничем.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #47838 /* ~Тогда двигайся дальше. Займись делом. Но делай это в другом месте.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #47840 /* ~Пройдёт день, может, два, и это будет проблема богов. Валис пустит стрелу в спину Коринта при первой возможности. На самом деле - это позор. Он не плохой малый. Впрочем, я не хотел бы быть его партнёром. Ленивая тварь, так о нём говорят.~ */
  IF ~~ THEN REPLY #47841 /* ~Да, я слышал, как люди говорят это.~ */ GOTO 5
  IF ~~ THEN REPLY #47842 /* ~Кто это говорит?~ */ GOTO 3
  IF ~~ THEN REPLY #47843 /* ~О нём так говорят, да?~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #47844 /* ~Никто. Просто народ. Ты же знаешь.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0 5.0 6.0 7.0
  SAY #47845 /* ~Теперь иди, занимайся своими делами. Ты же не хочешь, чтобы тебя заметили, как ты тут стоишь и разговариваешь со мной. Просто кто-нибудь попросит тебя заняться тем, что ты бы не предпочитал делать. Расслабься, на сколько это возможно.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.0
  SAY #47846 /* ~Как я уже говорил, скоро всё само собой разрешиться.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 6 // from: 2.2
  SAY #47847 /* ~Они так говорят, ладно. О Коринте? Они говорят много.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 7 // from: 0.0
  SAY #47848 /* ~Она в замке, но ты не сможешь добраться до неё. Говорят, она разговаривает только со своим священником, как его там, Почтенный, какой-то Хефернаан.~ */
  IF ~~ THEN GOTO 4
END
