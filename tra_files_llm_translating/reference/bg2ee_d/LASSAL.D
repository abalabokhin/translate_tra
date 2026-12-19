// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LASSAL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LASSAL~

IF ~~ THEN BEGIN 0 // from:
  SAY #5734 /* ~Mook... I've been looking for you.~ */
  IF ~~ THEN EXTERN ~MOOK~ 12
END

IF ~~ THEN BEGIN 1 // from:
  SAY #5735 /* ~It is fitting, Mook, for I have been watching you.~ */
  IF ~~ THEN EXTERN ~MOOK~ 13
END

IF ~~ THEN BEGIN 2 // from:
  SAY #5737 /* ~Truly, my beauty, it is time for you to leave this life. Guarding the spoils of another man's crime is no way for a woman to live.~ */
  IF ~~ THEN EXTERN ~MOOK~ 14
END

IF ~~ THEN BEGIN 3 // from:
  SAY #5738 /* ~Choose not the difficult path, weak one. You will come with me regardless. Expect no help from these dregs. Their death as written in the stars shall be fulfilled tonight.~ */
  IF ~~ THEN DO ~
~ EXTERN ~MOOK~ 15
END

IF ~HPLT(Myself,10)
~ THEN BEGIN 4 // from:
  SAY #34746 /* ~Damn thy soul, upstart! I've not finished with you!~ */
  IF ~~ THEN DO ~SetGlobal("LassalTalk","LOCALS",1)
ReallyForceSpell(Myself,VAMPIRE_GAS_FORM_CHANGE)~ UNSOLVED_JOURNAL #47805 /* ~Aran's tasks to receive the Shadow Thieves' aid

I found Mook at the docks, who reported to me seeing a man pass by several times, casing the place. When he appeared again, she challenged him... and he killed her. We defeated the man... or whatever he is... and he turned into mist before our eyes, cursing us as he fled.

No doubt that this would classify as an "occurrence" that Aran might wish to know about in the morning.~ */ EXIT
END

IF ~False()~ THEN BEGIN 5 // from:
  SAY #35144 /* ~Fools! The mistress knew you would come! Fight then, and know you die for nothing!~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 6 // from:
  SAY #35146 /* ~Come then, come to your doom! Dare you breach the inner sanctum? I think not!~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 7 // from:
  SAY #35148 /* ~Think yourself brave enough to stand before me? Perhaps bravery is not enough!~ */
  IF ~~ THEN REPLY #35150 /* ~Bravery, stupidity, whatever gets the job done!~ */ GOTO 8
  IF ~~ THEN REPLY #35151 /* ~It shall be enough this day to end your evil life, beast!~ */ GOTO 9
  IF ~~ THEN REPLY #35152 /* ~You are on the defensive and yet you taunt! Such gall!~ */ GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #35153 /* ~A galling response! Cattle such as you will spoil the herd! Your blood will remain stale on the stone of the floor when I am through! You are not worthy of being fed upon!~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 9 // from: 7.1
  SAY #35155 /* ~You cannot destroy me! I am your better in all things! Your blood will fill the halls of this place! You are not worthy of being fed upon!~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 7.2
  SAY #35157 /* ~The gall is yours to think I am on the defensive when I have led you as a mantis her prey! You will fall here, and you death shall be... delicious!~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 8.0 9.0 10.0
  SAY #35159 /* ~For Mistress Bodhi, I will eviscerate you! She shall have tapestries of your sinew and bone! Come! Come to your end!~ */
  IF ~~ THEN EXIT
END
