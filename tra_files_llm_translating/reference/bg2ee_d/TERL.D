// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TERL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TERL~

IF ~NumTimesTalkedTo(0)
See("Anomen")
Global("AnomenDecide","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #7459 /* ~Anomen Delryn, son of Cor, I come as the bearer of dire news. Your father requests your presence at his estate.~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 21
END

IF ~~ THEN BEGIN 1 // from:
  SAY #7537 /* ~Your sister is dead. Most foully murdered, by all accounts. ~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 22
END

IF ~~ THEN BEGIN 2 // from:
  SAY #7581 /* ~I am truly sorry, m'lord. Perhaps you should return to your home as your father has requested.~ */
  IF ~~ THEN DO ~SetGlobal("SaerkPlot","GLOBAL",1)
~ EXTERN ~ANOMENJ~ 23
END

IF ~~ THEN BEGIN 3 // from:
  SAY #36051 /* ~Anomen Delryn, son of Lord Cor... I have found you at last. I have been looking for you for quite some time.~ */
  IF ~~ THEN EXTERN ~BANOMEN~ 473
END

IF ~~ THEN BEGIN 4 // from:
  SAY #36053 /* ~I have a letter for you... it is from your father, Lord Cor.~ */
  IF ~~ THEN EXTERN ~BANOMEN~ 474
END

IF ~~ THEN BEGIN 5 // from:
  SAY #36055 /* ~Aye... your father bade me to track you down wherever you might be. With good gold as well. Here is the letter... and I shall leave you then, my commission done.~ */
  IF ~~ THEN EXTERN ~BANOMEN~ 475
END

IF ~~ THEN BEGIN 6 // from:
  SAY #36340 /* ~Sir Anomen, the former son of Lord Cor... I have found you at last. I have been looking for you for quite some time.~ */
  IF ~~ THEN EXTERN ~BANOMEN~ 521
END

IF ~~ THEN BEGIN 7 // from:
  SAY #36342 /* ~Aye, I believe so. I have a letter for you here from the magistrate Bylanna Ianulin.~ */
  IF ~~ THEN EXTERN ~BANOMEN~ 522
END

IF ~~ THEN BEGIN 8 // from:
  SAY #36344 /* ~I did. The magistrate bade me to find you, wherever you were, so that her news might reach you before rumor did. I prithee, sir, take the letter and discharge me of my duty.~ */
  IF ~~ THEN EXTERN ~BANOMEN~ 523
END

IF ~!See("Anomen")~ THEN BEGIN 9 // from:
  SAY #61172 /* ~I seek Anomen Delryn, son of Lord Cor, my <LADYLORD>. Should you see him, please send him my way.~ */
  IF ~~ THEN EXIT
END
