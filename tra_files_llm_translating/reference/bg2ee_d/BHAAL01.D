// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BHAAL01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BHAAL01~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #67580 /* ~To my most trusted Deathstalker did I entrust the secrets of my resurrection.~ [BHAAL07] */
  IF ~~ THEN EXTERN ~MELISS01~ 5
END

IF ~~ THEN BEGIN 1 // from:
  SAY #67583 /* ~And so you have betrayed me, Amelyssan the Blackhearted. The time draws nigh, and yet you perform no rites!~ [BHAAL08] */
  IF ~~ THEN EXTERN ~MELISS01~ 7
END
