// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTERREL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTERREL~

IF ~~ THEN BEGIN 0 // from:
  SAY #52237 /* ~Эй ты! Спасите<PRO_SONDAUGHTER> Врат Балдура. Этот мужчина с тобой?~ */
  IF ~~ THEN REPLY #52238 /* ~Да, он мой друг. А в чём проблема?~ */ EXTERN ~BDVOGHIJ~ 146
  IF ~~ THEN REPLY #52239 /* ~Что на ЭТОТ раз он натворил?~ */ EXTERN ~BDVOGHIJ~ 146
  IF ~~ THEN REPLY #52240 /* ~Конечно, нет.~ */ EXTERN ~BDVOGHIJ~ 146
END

IF ~~ THEN BEGIN 1 // from:
  SAY #52242 /* ~Прошлой ночью твой друг устроил переполох. Напился в хлам, преследовал женщин-офицеров, затевал драки с мужчинами.~ */
  IF ~~ THEN EXTERN ~BDALVIN~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #52246 /* ~И он опустошил две бочки эля, которые мы приберегли для празднования победы. Если это произойдет снова, он окажется в кандалах, независимо от того, КОГО он знает.~ */
  IF ~~ THEN EXTERN ~BDVOGHIJ~ 148
END
