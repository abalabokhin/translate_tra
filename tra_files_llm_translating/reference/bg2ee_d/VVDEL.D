// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VVDEL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VVDEL~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #41265 /* ~Pretty, pretty cattle, you cannot run. Ahh, you have found some helpers to aid in your chase. I wonder if your saviors will prove as useful as you hope.~ */
  IF ~Global("WorkingForBodhi","GLOBAL",1)
~ THEN DO ~SetGlobal("AttackSansuki","GLOBAL",1)~ GOTO 1
  IF ~Global("WorkingForBodhi","GLOBAL",0)
Global("WorkingForAran","GLOBAL",0)~ THEN DO ~SetGlobal("AttackSansuki","GLOBAL",1)~ GOTO 2
  IF ~Global("WorkingForAran","GLOBAL",1)~ THEN DO ~SetGlobal("AttackSansuki","GLOBAL",1)~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #41266 /* ~Stand aside, <CHARNAME>. You are a member of the mistress's guild and are spared our wrath, but you will not interrupt our sport or feeding.~ */
  IF ~~ THEN REPLY #41269 /* ~As you will. I'm sure this thieving scoundrel deserves his fate.~ */ GOTO 4
  IF ~~ THEN REPLY #41270 /* ~I cannot allow this to come to pass in my sight. Leave him be.~ */ GOTO 5
  IF ~~ THEN REPLY #41271 /* ~Let's have some more sport with him then. Allow me the kill.~ */ GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #41267 /* ~Ahh, I know of this one. <CHARNAME>, I believe. You are spared our wrath because of choices to come. Leave this place, and leave this creature to us. You are allied to neither of us yet.~ */
  IF ~~ THEN REPLY #41275 /* ~Then he is yours. I have no stake in your conflict.~ */ GOTO 4
  IF ~~ THEN REPLY #41276 /* ~I will not allow this killing. That I am uninvolved does not make it right.~ */ GOTO 5
  IF ~~ THEN REPLY #41277 /* ~Kill him then. I shall watch and enjoy the show.~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #41268 /* ~Ahh, <CHARNAME>, creature of shadow, or at least, Shadow Thieves. A pity you had not made a different decision when the time came to choose. A pity your taste in guilds was not different. ~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 4 // from: 1.0 2.0
  SAY #41272 /* ~Wisely decided. Leave us to do what we must.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.1 2.1
  SAY #41273 /* ~We are in no mood to be patient! If you must cower with cattle, you will die with the cattle!~ */
  IF ~~ THEN DO ~ActionOverride("vvmale1",Enemy())
ActionOverride("vvmale2",Enemy())
Enemy()~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.2
  SAY #41274 /* ~You are of a like mind, but the kill is ours to take. It is our way. Go, and tend to what guild business you can.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.2
  SAY #41278 /* ~You share a streak of cruelty with us, but we do not know you yet. Leave us to do what we must. The kill is ours.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 3.0
  SAY #41283 /* ~No matter. You will fall with your current brethren. You will die for the fate of a single little thief. We shall feast tonight!~ */
  IF ~~ THEN DO ~ActionOverride("vvmale1",Enemy())
ActionOverride("vvmale2",Enemy())
Enemy()~ EXIT
END
