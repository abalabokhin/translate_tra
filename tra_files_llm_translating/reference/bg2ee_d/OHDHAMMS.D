// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDHAMMS.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDHAMMS~

IF ~  Global("OHD_AMBUSH","MYAREA",10)
~ THEN BEGIN 0 // from:
  SAY #75215 /* ~The half-orc is dead. Our quarrel isn't with you, <PRO_RACE>. Walk away now and live to see another day.~ */
  IF ~~ THEN REPLY #75216 /* ~I'm not sure I'd like to see another day like this one, but I'm willing to find out.~ */ DO ~SetGlobal("OHD_AMBUSH","MYAREA",12)
~ EXIT
  IF ~  CheckStatGT(Player1,13,STR)
~ THEN REPLY #75217 /* ~Tell you what: I'll stay where I am and let you walk away.~ */ GOTO 2
  IF ~  !CheckStatGT(Player1,13,STR)
~ THEN REPLY #75217 /* ~Tell you what: I'll stay where I am and let you walk away.~ */ GOTO 3
  IF ~~ THEN REPLY #75218 /* ~When I walk away from this place, it'll be over your corpses.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.3
  SAY #75219 /* ~So be it!~ */
  IF ~~ THEN DO ~SetGlobal("OHD_AMBUSH","MYAREA",11)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #75220 /* ~Pray to whatever god you worship you never cross our paths again, <PRO_RACE>.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_AMBUSH","MYAREA",12)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #75221 /* ~Die where you stand, villain!~ */
  IF ~~ THEN DO ~SetGlobal("OHD_AMBUSH","MYAREA",11)
~ EXIT
END

IF ~  Global("OHD_AMBUSH","MYAREA",20)
~ THEN BEGIN 4 // from:
  SAY #75222 /* ~This isn't over, Dorn. The Hammers are defeated, but they were but the first. Other avengers of Tyr, Torm, and even Helm will surely follow, hounding you all the days of your life. The gods have very long memories.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_AMBUSH","MYAREA",21)
AddexperienceParty(24000)
~ EXTERN ~DORNJ~ 409
END

IF ~  Global("OHD_AMBUSH","MYAREA",31)
~ THEN BEGIN 5 // from:
  SAY #100207 /* ~Foul beast. You'd do well to pick better friends in the future.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_AMBUSH","MYAREA",32)
~ EXIT
END
