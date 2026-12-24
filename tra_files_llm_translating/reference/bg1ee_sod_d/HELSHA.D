// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : HELSHA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~HELSHA~

IF ~~ THEN BEGIN 0 // from:
  SAY #3016 /* ~Эта проклятая неделя никогда не закончится! Сил нет изображать тут хранительницу. Меня ждет множество магических исследований, а я трачу время впустую, охраняя этот кусок камня.~ */
  IF ~~ THEN EXTERN ~ITHMEE~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #3017 /* ~Кусок, фрагмент, какая разница, главное, что я сижу здесь, охраняю этот булыжник, а жизнь проходит мимо меня. Не знаю, как вы с ней терпите это.~ */
  IF ~~ THEN EXTERN ~ITHMEE~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #3018 /* ~Итмира, ты должна знать, что отец уже давно в нескольких искрах от огненного шара, он безумен. Хоть летучий корабль, хоть простое корыто, если это его творение, я ни за что не поверю, что оно сможет подняться воздух, не говоря уже о том, чтобы летать.~ */
  IF ~~ THEN EXTERN ~ITHMEE~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #3019 /* ~Знаешь, сестра, по-моему, нас одурачили. Я, кажется, никогда раньше не видела <HISHER> среди наших слуг. Бейте тревогу! Как и предупреждал отец, среди нас воры!~ */
  IF ~~ THEN REPLY #3020 /* ~Отдайте компоненты, которые охраняете, не то я заберу их с ваших трупов!~ */ GOTO 5
  IF ~~ THEN REPLY #3021 /* ~Я просто слуга, меня недавно взяли на работу. Мне не хотелось вам мешать. Прошу прощения за беспокойство. Я уже ухожу.~ */ GOTO 4
  IF ~~ THEN REPLY #3022 /* ~Я не собираюсь ничего воровать! Я заплачу за вещи, которые вы охраняете. Назовите цену!~ */ EXTERN ~ITHMEE~ 5
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #3023 /* ~Ты не слуга! Ты либо ворюга, либо убийца! Впрочем, не важно, ты всё равно умрешь.~ */
  IF ~~ THEN DO ~ActionOverride("ITHMEERA",Enemy())
ActionOverride("DELORNA",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0
  SAY #3024 /* ~Тебе придется долго добираться до моего трупа, тупица!~ */
  IF ~~ THEN DO ~ActionOverride("ITHMEERA",Enemy())
ActionOverride("DELORNA",Enemy())
Enemy()
~ EXTERN ~ITHMEE~ 4
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 6 // from:
  SAY #7094 /* ~Я Хельшара, дочь великого мага Шандалара. Отец поручил мне продать кое-какие компоненты Великим Герцогам Врат Балдура. Они жизненно необходимы для постройки летучего корабля Халруаа. Хотя, ты, скорее всего, сможешь это сделать и за меня. Возьми мой компонент, если желаешь, он находится в столе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #9117 /* ~Ты поступаешь плохо! Ты за это поплатишься!~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
!Dead("Ithmeera")
~ THEN BEGIN 8 // from:
  SAY #2805 /* ~Не далеко ли ты заходишь, слуга? Хотя ладно. Приветствуются все, кто может разогнать скуку, даже если это кто-то из низшего сословия.~ */
  IF ~~ THEN DO ~ActionOverride("Ithmeera",SetNumTimesTalkedTo(1))
~ EXTERN ~ITHMEE~ 0
END
