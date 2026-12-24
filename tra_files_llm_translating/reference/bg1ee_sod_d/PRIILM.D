// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PRIILM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PRIILM~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #15407 /* ~Ах, мучен<MANWOMAN>, как можем мы принять на себя твою боль и облегчить твое бремя?~ */
  IF ~~ THEN REPLY #15411 /* ~Спасибо тебе, брат, но я пока еще в состоянии переносить собственную боль. Вернусь, когда возникнет необходимость.~ */ EXIT
  IF ~~ THEN REPLY #15412 /* ~Мои страдания велики. И если ты позволишь разделить их с тобой, моя благодарность будет безмерна.~ */ EXIT
END
