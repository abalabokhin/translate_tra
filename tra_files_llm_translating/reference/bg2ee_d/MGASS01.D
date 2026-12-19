// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MGASS01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MGASS01~

IF ~!Global("SpawnTeosAssasin","GLOBAL",2)~ THEN BEGIN 0 // from:
  SAY #42269 /* ~You there! You are <CHARNAME>, are you not? I have a message, a message from the Cowled Wizards. ~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #42295 /* ~Return to your planar sphere at once. Teos awaits you there with urgent news. Make haste, or all is lost.~ */
  IF ~~ THEN DO ~SetGlobal("MageAmbush","GLOBAL",1)
SetGlobal("SpawnTeosAssasin","GLOBAL",1)
EscapeArea()~ UNSOLVED_JOURNAL #55635 /* ~Mage stronghold: A messenger from Teos?

A messenger approached me to say that I should return to the planar sphere at once. Teos apparently awaits there with urgent news. ~ */ EXIT
END

IF ~Global("SpawnTeosAssasin","GLOBAL",2)~ THEN BEGIN 2 // from:
  SAY #42296 /* ~There! Get them! All must die! For the glory of Argrim!~ */
  IF ~~ THEN DO ~ActionOverride("mgass02",Enemy())
ActionOverride("mgass03",Enemy())
ActionOverride("parmonk",Enemy())
ActionOverride("pardru",Enemy())
ActionOverride("parthf",Enemy())
ActionOverride("parfig16",Enemy())
SetGlobal("DoFight","AR0411",1)
Enemy()~ UNSOLVED_JOURNAL #55629 /* ~Mage stronghold: Ambush!

Teos had not summoned me to the sphere. It was an ambush to get us both. We were attacked by a strange assailant. He screamed about the "glory of Argrim."~ */ EXIT
END
