// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRDAD.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRDAD~

IF ~~ THEN BEGIN 0 // from:
  SAY #99038 /* ~Rasaad.~ */
  IF ~~ THEN EXTERN ~RASAA25J~ 89
END

IF ~~ THEN BEGIN 1 // from:
  SAY #99039 /* ~My life ended in the Arena Efreetum—but you were the one who struck the killing blow.~ */
  IF ~~ THEN EXTERN ~RASAA25J~ 90
END

IF ~~ THEN BEGIN 2 // from:
  SAY #99040 /* ~You know the truth in your heart. You were never good enough, were you? When I needed you most, you were too weak. ~ */
  IF ~~ THEN EXTERN ~RASAA25J~ 91
END

IF ~~ THEN BEGIN 3 // from:
  SAY #99041 /* ~I needed you, Rasaad, but you hid in the streets, playing with Gamaz while I slaved trying to keep us fed. ~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #99034 /* ~I may not have died by your hand, but it was you who condemned me to the Efreetum. I had no choice.~ */
  IF ~~ THEN EXTERN ~RASAA25J~ 92
END

IF ~~ THEN BEGIN 5 // from:
  SAY #99042 /* ~And then you let Gamaz fall into shadow. Abandoned him when he needed you most. You killed him, Rasaad, as surely as you did me.~ */
  IF ~~ THEN EXTERN ~RASAA25J~ 93
END

IF ~~ THEN BEGIN 6 // from:
  SAY #99043 /* ~You killed us both. Your weakness will haunt you till the end of your days, until Shar's umbra passes over you and you surrender to her. I have foreseen it. ~ */
  IF ~~ THEN EXTERN ~RASAA25J~ 94
END

IF ~~ THEN BEGIN 7 // from:
  SAY #99044 /* ~Not enough.~ */
  IF ~~ THEN REPLY #99045 /* ~He's lying to you, Rasaad! It isn't true!~ */ DO ~SetGlobal("OHR_wraith","GLOBAL",2)
~ EXTERN ~HGWRA01~ 25
  IF ~~ THEN REPLY #99046 /* ~Stop this, Gorion! End this cruelty!~ */ DO ~SetGlobal("OHR_wraith","GLOBAL",2)
~ EXTERN ~HGWRA01~ 25
  IF ~~ THEN REPLY #99047 /* ~I'll not let you say such things to Rasaad, specter.~ */ DO ~SetGlobal("OHR_wraith","GLOBAL",2)
~ EXTERN ~HGWRA01~ 25
  IF ~~ THEN REPLY #99048 /* ~Don't listen to it, Rasaad. It's not real. It's an illusion.~ */ DO ~SetGlobal("OHR_wraith","GLOBAL",2)
~ EXTERN ~HGWRA01~ 25
END
