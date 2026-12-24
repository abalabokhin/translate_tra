// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MOLKAR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MOLKAR~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18199 /* ~Итак... мы, наконец, встретились. Бедняжка <CHARNAME>, думаю, ты даже не догадываешься, почему тебе суждено умереть. Я уверен, тебе уже приходилось иметь дело с никуда не годными охотниками за головами. Что ж, те дни прошли, и сегодня... ты умрешь.~ */
  IF ~~ THEN REPLY #18200 /* ~Постой! Кто хочет моей смерти? Прежде, чем я умру, мне хотелось бы знать, чье имя стало моим смертным проклятием.~ */ GOTO 1
  IF ~~ THEN REPLY #18201 /* ~Наверняка от тебя проблем будет не больше, чем от всего того сброда, что мне уже пришлось убить.~ */ GOTO 2
  IF ~~ THEN REPLY #18202 /* ~Пожалуйста! Оставь меня в покое. Я ведь не собираюсь делать ничего плохого ни тебе, ни тем, кому ты служишь.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18203 /* ~Не думай, что я настолько глуп, чтобы выдать тебе имя своего господина. Знай лишь, что я — Молкар, и я — твоя смерть. А теперь, УМРИ!~ */
  IF ~~ THEN DO ~ActionOverride("DRAKAR",Enemy())
ActionOverride("MORVIN",Enemy())
ActionOverride("HALACAN",Enemy())
Enemy()
~ JOURNAL #11872 /* ~Сегодня меня пытался убить некто по имени Молкар. Он не сказал, кто послал его, но ему было известно мое имя.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18204 /* ~Твоя смерть неизбежна, дитя. Когда будешь умирать, знай, что тебя убил Молкар.~ */
  IF ~~ THEN DO ~ActionOverride("DRAKAR",Enemy())
ActionOverride("MORVIN",Enemy())
ActionOverride("HALACAN",Enemy())
Enemy()
~ JOURNAL #11872 /* ~Сегодня меня пытался убить некто по имени Молкар. Он не сказал, кто послал его, но ему было известно мое имя.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #18205 /* ~Какое ничтожество. Мне никогда не понять, почему мой господин так опасался тебя. Позволь Молкару отправить тебя в глубины ада!~ */
  IF ~~ THEN DO ~ActionOverride("DRAKAR",Enemy())
ActionOverride("MORVIN",Enemy())
ActionOverride("HALACAN",Enemy())
Enemy()
~ JOURNAL #11872 /* ~Сегодня меня пытался убить некто по имени Молкар. Он не сказал, кто послал его, но ему было известно мое имя.~ */ EXIT
END
