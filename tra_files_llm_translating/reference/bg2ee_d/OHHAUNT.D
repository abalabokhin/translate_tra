// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHAUNT.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHAUNT~

IF ~~ THEN BEGIN 0 // from:
  SAY #99012 /* ~You do not seem surprised to see me, little one. ~ */
  IF ~~ THEN EXTERN ~HEXXA25J~ 36
END

IF ~~ THEN BEGIN 1 // from:
  SAY #99013 /* ~Life and death are but a maze, little Hexxat. Find the right path and all manner of things are possible. ~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #99014 /* ~Your mother taught you that.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #99015 /* ~Alas, there was little else she could teach you before you drove her away.~ */
  IF ~~ THEN EXTERN ~HEXXA25J~ 37
END

IF ~~ THEN BEGIN 4 // from:
  SAY #99016 /* ~We shielded you from the truth as best we could, but you are a child no longer. Surely you suspected?~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #99017 /* ~You were a precocious child—ambitious, cold. Frightening. She did not know how to deal with you. ~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #99018 /* ~When Ubtao called her away, she was relieved. ~ */
  IF ~~ THEN EXTERN ~HEXXA25J~ 38
END

IF ~~ THEN BEGIN 7 // from:
  SAY #99019 /* ~You drove her away, little one, and she died. ~ */
  IF ~~ THEN EXTERN ~HEXXA25J~ 39
END

IF ~~ THEN BEGIN 8 // from:
  SAY #99020 /* ~You abandoned us all. Drove us away. It is no wonder you became what you are now.~ */
  IF ~~ THEN REPLY #99021 /* ~Don't listen to her, Hexxat, it isn't true!~ */ DO ~SetGlobal("OHH_wraith","GLOBAL",2)
~ EXTERN ~HGWRA01~ 25
  IF ~~ THEN REPLY #99022 /* ~Stop this cruelty, Gorion! ~ */ DO ~SetGlobal("OHH_wraith","GLOBAL",2)
~ EXTERN ~HGWRA01~ 25
  IF ~~ THEN REPLY #99023 /* ~Stop this, wraith, or I will grant you a very real death!~ */ DO ~SetGlobal("OHH_wraith","GLOBAL",2)
~ EXTERN ~HGWRA01~ 25
  IF ~~ THEN REPLY #99024 /* ~This isn't real, Hexxat! It's an illusion!~ */ DO ~SetGlobal("OHH_wraith","GLOBAL",2)
~ EXTERN ~HGWRA01~ 25
END
