// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMCST03.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMCST03~

IF ~RandomNum(7,1)~ THEN BEGIN 0 // from:
  SAY #67136 /* ~Balthazar found us in Riatavin. He pays well, but I'm told we're going to be fighting in the Underdark against some drow named Sendai... I don't know if any pay's enough for that.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(7,2)~ THEN BEGIN 1 // from:
  SAY #67137 /* ~I have no idea why these monks would want to go to war. But have you seen them fight? Astounding!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(7,3)~ THEN BEGIN 2 // from:
  SAY #67138 /* ~I'm not here to answer your questions. I've been given a little time to drink, that's all.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(7,4)~ THEN BEGIN 3 // from:
  SAY #67139 /* ~This dust mote of a village hardly deserves to exist. I don't understand why this Balthazar would want to launch some crusade against evil from here, but there you are.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(7,5)~ THEN BEGIN 4 // from:
  SAY #67140 /* ~The king and queen of Tethyr are gathering their own forces in Myratma. Posted a big bounty on some <PRO_MANWOMAN> who destroyed a town in the east. There's bound to be war all over Tethyr soon, it seems.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(7,6)~ THEN BEGIN 5 // from:
  SAY #67141 /* ~I heard Athkatla was sacked within the last month by the Sythillisians. And then the great ogre himself was revealed as a Bhaalspawn and killed by some fire giant. Incredible story, I think.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(7,7)~ THEN BEGIN 6 // from:
  SAY #67142 /* ~I heard an army tore through Schamadar a month ago to reach a powerful wizard's tower. He was a Bhaalspawn, and the city was razed just to destroy him! They said you could see the battle for miles.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #73783 /* ~Quiet, you idiot! That's one of the strangers the captain mentioned! Do you want to get killed?!~ */
  IF ~~ THEN EXTERN ~AMCST02~ 4
END

IF ~~ THEN BEGIN 8 // from:
  SAY #73785 /* ~Careful, wizard. That's one of the strangers you're talking to... best not to get yourself into trouble, you take my meaning?~ */
  IF ~~ THEN EXTERN ~AMCST04~ 6
END
