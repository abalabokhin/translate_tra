// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNREDW8.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNREDW8~

IF ~  RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #90825 /* ~It's too bad he's dead. The results he was producing were quite interesting.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #90826 /* ~Did you hear? Vicross is coming west soon.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #90827 /* ~I should be pursuing my research, not chaperoning these insipid mercenaries... ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #93155 /* ~You call me a ninny? You dare?!~ */
  IF ~~ THEN EXTERN ~OHNFADEL~ 32
END
