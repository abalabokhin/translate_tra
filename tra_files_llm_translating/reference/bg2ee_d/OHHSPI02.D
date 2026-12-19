// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHSPI02.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHSPI02~

IF ~~ THEN BEGIN 0 // from:
  SAY #84262 /* ~As you say, mistress, this will not do; they cannot see.~ */
  IF ~~ THEN EXTERN ~OHHRAFFI~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #84290 /* ~A lesson it will learn, and how.~ */
  IF ~~ THEN EXTERN ~OHHRAFFI~ 7
END

IF ~~ THEN BEGIN 2 // from:
  SAY #84330 /* ~Mistress of weaving, she.~ */
  IF ~~ THEN REPLY #84332 /* ~You are Raffiyah?~ */ EXTERN ~OHHRAFFI~ 15
  IF ~~ THEN REPLY #84334 /* ~This is all yours? Your skills are without parallel. Truly.~ */ EXTERN ~OHHRAFFI~ 35
  IF ~~ THEN REPLY #84337 /* ~Mistress of death, if the stories are true.~ */ EXTERN ~OHHRAFFI~ 14
END

IF ~~ THEN BEGIN 3 // from:
  SAY #84355 /* ~Mistress, no. It cannot be allowed.~ */
  IF ~~ THEN EXTERN ~OHHRAFFI~ 16
END

IF ~~ THEN BEGIN 4 // from:
  SAY #84364 /* ~The <PRO_RACE> insults your servant, mistress.~ */
  IF ~~ THEN EXTERN ~OHHSPI01~ 4
END

IF ~~ THEN BEGIN 5 // from:
  SAY #84373 /* ~I'll ignore this pest though under duress.~ */
  IF ~~ THEN EXTERN ~OHHRAFFI~ 19
END

IF ~~ THEN BEGIN 6 // from:
  SAY #84392 /* ~Will you let it live, even after this?~ */
  IF ~  CheckStatLT(Player1,12,CHR)
~ THEN EXTERN ~OHHRAFFI~ 21
  IF ~  CheckStatGT(Player1,11,CHR)
~ THEN EXTERN ~OHHRAFFI~ 26
END

IF ~~ THEN BEGIN 7 // from:
  SAY #84454 /* ~Hurtful, harming? It cannot be.~ */
  IF ~~ THEN EXTERN ~OHHRAFFI~ 36
END
