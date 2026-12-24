// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : WATCH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~WATCH~

IF ~  Global("Criminal","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #15195 /* ~Остановись и сложи оружие! Ты обвиняешься в убийстве Бруноса Костака и Риелтара Анчева. Если сдашься сейчас, тебе гарантируется справедливый суд.~ */
  IF ~~ THEN REPLY #15196 /* ~Сдаваться? Ни за что! Я не сдамся без боя. Вперед!~ */ DO ~ForceSpell(Player1,SAREVOK_STRIKE)
Wait(3)
Kill(Player1)
~ EXIT
  IF ~~ THEN REPLY #15197 /* ~За мной нет никакой вины, поэтому мне нечего бояться. Веди меня в свою тюрьму.~ */ DO ~SetGlobal("Arrested","GLOBAL",1)
ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("ch6cut02",FALSE)
~ EXIT
  IF ~  Dead("RIELTAR")
~ THEN REPLY #11846 /* ~Да, мне пришлось их убить, но они напали на меня. Именно они, эти руководители Железного Трона, стояли за нехваткой железа и прочими бедствиями, которые постигли Побережье Меча! Их убийство — это благо для всех. Я пойду с тобой, суд быстро меня оправдает.~ */ DO ~SetGlobal("Arrested","GLOBAL",1)
ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("ch6cut02",FALSE)
~ EXIT
END

IF ~  RandomNum(5,1)
~ THEN BEGIN 1 // from:
  SAY #15198 /* ~Эй, дитя, не на что тут смотреть.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
~ THEN BEGIN 2 // from:
  SAY #15926 /* ~К счастью, сегодня здесь тихо, как и обычно. Хотя я слышал, что снаружи появились какие-то проблемы, что-то связанное с нехваткой железа.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
~ THEN BEGIN 3 // from:
  SAY #15927 /* ~Винтроп старается держать свои цены на таком низком уровне, на каком только может, но я думаю, это скоро изменится. Прошло несколько недель с тех пор, как сюда в последний раз заходил торговый караван.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
~ THEN BEGIN 4 // from:
  SAY #15928 /* ~Хорошо, что нас не так часто призывают защищать Кендлкип. Мой двоюродный брат из Нашкеля сообщил, что у них нехватка железа уже начинает доставлять неприятности местной страже.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,5)
~ THEN BEGIN 5 // from:
  SAY #15953 /* ~Прошлой ночью я был на шпиле самой высокой башни и видел странное зрелище. Какое-то время горизонт пылал, как будто вдалеке шла целая толпа с факелами. Обычно там проходят лишь торговцы, но только не по ночам. Возможно, это были бандиты, но чтобы так много?~ */
  IF ~~ THEN EXIT
END
