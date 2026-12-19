// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : STONEDL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~STONEDL~

IF ~Global("DurStatue","GLOBAL",1)
Global("DurStatx","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #23291 /* ~Again our words are yours to hear for the listening.~ */
  IF ~~ THEN REPLY #23293 /* ~...n-no... I will resissst the sssmell! Ssstand away, pleassse!~ */ GOTO 2
  IF ~~ THEN REPLY #23294 /* ~We... we triesss to be good... we triesss to be human...~ */ GOTO 2
  IF ~~ THEN REPLY #23295 /* ~Hello, well met, and welcome to our little place. Not much to see, eh? Never you mind, because good company will fill any room. What can little Pace do for you?~ */ GOTO 1
  IF ~~ THEN REPLY #23296 /* ~The mayor leadsss usss... he tellsss usss to be ssscivilized...~ */ GOTO 2
  IF ~~ THEN REPLY #23298 /* ~Arnolinus~ */ GOTO 2
  IF ~~ THEN REPLY #23299 /* ~Arnolinus~ */ GOTO 2
  IF ~~ THEN REPLY #23300 /* ~Mira~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #23301 /* ~Mira~ */
  IF ~~ THEN DO ~Wait(3)
SetGlobal("DurStatx","GLOBAL",1)
ActionOverride(Player1,LeaveAreaLUAPanic("AR0514","",[2404.1512],12))
ActionOverride(Player1,LeaveAreaLUA("AR0514","",[2404.1512],12))
ActionOverride(Player1,SetMasterArea("AR0500"))
ActionOverride(Player2,LeaveAreaLUA("AR0514","",[2457.1552],12))
ActionOverride(Player3,LeaveAreaLUA("AR0514","",[2502.1591],12))
ActionOverride(Player4,LeaveAreaLUA("AR0514","",[2558.1636],12))
ActionOverride(Player5,LeaveAreaLUA("AR0514","",[2607.1668],12))
ActionOverride(Player6,LeaveAreaLUA("AR0514","",[2665.1703],12))
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1 0.3 0.4 0.5
  SAY #23302 /* ~Maheer~ */
  IF ~~ THEN DO ~ReallyForceSpell([PC],WIZARD_FIREBALL)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.6 4.6 7.6
  SAY #23303 /* ~Maheer~ */
  IF ~~ THEN EXIT
END

IF ~Global("viking","GLOBAL",1)
Global("vikingx","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #23311 /* ~You seem a happy chap. Been with the Harpers long?~ */
  IF ~~ THEN REPLY #23312 /* ~Ahh, leave me be.~ */ GOTO 6
  IF ~~ THEN REPLY #23313 /* ~A bit young, aren't you? For this type of work, I mean.~ */ GOTO 5
  IF ~~ THEN REPLY #23314 /* ~There's not much else to see. The rest pales in comparison to the main room. I prefer the simpler surroundings of the old glade, but Galvarey knows best.~ */ GOTO 5
  IF ~~ THEN REPLY #23315 /* ~What about upstairs? Could I see up there?~ */ GOTO 5
  IF ~~ THEN REPLY #23316 /* ~This is not your usual kind of base? Don't you need a permanent home of some sorts to plan in?~ */ GOTO 5
  IF ~~ THEN REPLY #23317 /* ~Ahh, I see I'm not going to get anything out of you. Goodbye.~ */ GOTO 5
  IF ~~ THEN REPLY #23320 /* ~Master Harper item~ */ GOTO 3
END

IF ~~ THEN BEGIN 5 // from: 4.1 4.2 4.3 4.4 4.5
  SAY #23318 /* ~Oh, Boo, I can never return to Rashemen! I am proven unworthy! I am no man, and you are no hamster... we are lost! Oh the sorrow!~ */
  IF ~~ THEN DO ~ReallyForceSpell([PC],WIZARD_LIGHTNING_BOLT)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.0
  SAY #23319 /* ~Besides, Boo would nae speak for a week if I picked on the tiny. I am not good with words, but I will fight by your side at a hat's drop.~ */
  IF ~~ THEN DO ~Wait(3)
SetGlobal("vikingx","GLOBAL",2)
ActionOverride(Player1,LeaveAreaLUAPanic("AR0514","",[2404.1512],12))
ActionOverride(Player1,LeaveAreaLUA("AR0514","",[2404.1512],12))
ActionOverride(Player1,SetMasterArea("AR0500"))
ActionOverride(Player2,LeaveAreaLUA("AR0514","",[2457.1552],12))
ActionOverride(Player3,LeaveAreaLUA("AR0514","",[2502.1591],12))
ActionOverride(Player4,LeaveAreaLUA("AR0514","",[2558.1636],12))
ActionOverride(Player5,LeaveAreaLUA("AR0514","",[2607.1668],12))
ActionOverride(Player6,LeaveAreaLUA("AR0514","",[2665.1703],12))
~ EXIT
END

IF ~Global("Durtomb","GLOBAL",1)
Global("Durtombx","GLOBAL",0)
~ THEN BEGIN 7 // from:
  SAY #23324 /* ~You have descended to the depths of evil while I watched, and I am at fault for letting it get so far! With our ties severed, I will be free to exact the proper justice! Boo will have your eyes when next we meet.~ [MINSC89] */
  IF ~~ THEN REPLY #23327 /* ~Boo does not like goodbyes, but I know we will meet again. Until then, I will seek the small and fuzzy to console Boo. Where do you want to meet up again?~ */ GOTO 8
  IF ~~ THEN REPLY #23328 /* ~Quite some time, though I am still relatively new. I do what I can.~ */ GOTO 8
  IF ~~ THEN REPLY #23329 /* ~Well, if that is what you wish. Mind you don't step on the toes of the more experienced members. They don't tolerate such attitude for long.~ */ GOTO 9
  IF ~~ THEN REPLY #23334 /* ~...sorry, Berinvar is giving me a rather nasty look. I'd better let you get on your way.~ */ GOTO 8
  IF ~~ THEN REPLY #23335 /* ~Sure, I don't see why no... err... actually, that probably wouldn't be a good idea. It wouldn't be safe for you because... you're not recognized as a Harper.~ */ GOTO 8
  IF ~~ THEN REPLY #23336 /* ~Oh, we're quite good at thinking on our feet. Usually we set up, do the job, and move on before anyone knows it. We would have done that here, but... ehh...~ */ GOTO 8
  IF ~~ THEN REPLY #22976 /* ~Hm? Oh, yes... you're that <PRO_MANWOMAN> who did us the favor with all the creatures. You, er, wanted something? I'm rather busy at the moment.~ */ GOTO 3
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1 7.3 7.4 7.5
  SAY #23330 /* ~What type of work? The Harpers do many things. Why, some of these old guys can spin a scheme to make your head spin. It's a wonder, it is...~ */
  IF ~~ THEN DO ~ReallyForceSpell([PC],WIZARD_CLOUDKILL)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.2
  SAY #23331 /* ~I don't have much else to say. Best you move along.~ */
  IF ~~ THEN DO ~Wait(3)
SetGlobal("Durtombx","GLOBAL",1)
ActionOverride(Player1,LeaveAreaLUAPanic("AR0514","",[2404.1512],12))
ActionOverride(Player1,LeaveAreaLUA("AR0514","",[2404.1512],12))
ActionOverride(Player1,SetMasterArea("AR0500"))
ActionOverride(Player2,LeaveAreaLUA("AR0514","",[2457.1552],12))
ActionOverride(Player3,LeaveAreaLUA("AR0514","",[2502.1591],12))
ActionOverride(Player4,LeaveAreaLUA("AR0514","",[2558.1636],12))
ActionOverride(Player5,LeaveAreaLUA("AR0514","",[2607.1668],12))
ActionOverride(Player6,LeaveAreaLUA("AR0514","",[2665.1703],12))
~ EXIT
END
