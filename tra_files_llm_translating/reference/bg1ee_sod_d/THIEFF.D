// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : THIEFF.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~THIEFF~

IF ~  RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #14196 /* ~Мне не интересно общаться с такими, как ты, разве что ты не прочь распрощаться со своим кошельком. Тогда я буду рада поболтать, а заодно и облегчить твою тяжелую ношу.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #14392 /* ~Если не возражаешь, у меня тут есть на примете несколько дворян, которых надо обработать и облегчить им карманы.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 2 // from:
  SAY #14393 /* ~Твое лицо встретится с моим кулаком, если сегодня ты помешаешь мне заработать на улице принадлежащий мне по праву кусок хлеба!~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 3 // from:
  SAY #14394 /* ~Я сегодня заработала пару лишних монет, поохотившись на прохожих, но не думаю, что смогу рассказать тебе нечто такое, чего ты еще не знаешь.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(3,3)
~ THEN BEGIN 4 // from:
  SAY #14631 /* ~Если тебе, наконец-то, надоело привлекать ко мне внимание, я предпочла бы на некоторое время остаться в тени. Трудно смешаться с ничего не подозревающей толпой, когда такие, как ты, постоянно лезут не в свое дело.~ */
  IF ~~ THEN EXIT
END
