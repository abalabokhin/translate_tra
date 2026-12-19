// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ARNFGT06.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ARNFGT06~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #35881 /* ~At last, you've arrived. These spiders were starting to make me nervous. Allow me to open these doors for you.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #35885 /* ~Fleshy! Go forth and open the doors! Now, you stupid creature! Now! <CHARNAME>, I trust you're prepared.~ */
  IF ~~ THEN DO ~SetGlobal("FleshAttack","AR0801",1)
//ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
END

IF ~  !NumDead("bodfgt01",2)
Global("GrimwarderAttack","AR0801",1)
~ THEN BEGIN 2 // from:
  SAY #50890 /* ~No! Stay back!~ */
  IF ~~ THEN DO ~Kill(Myself)
~ EXIT
END

IF ~NumDead("bodfgt01",2)
NumDead("bodfgt02",2)
~ THEN BEGIN 3 // from:
  SAY #51079 /* ~That is all I can do for you.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
