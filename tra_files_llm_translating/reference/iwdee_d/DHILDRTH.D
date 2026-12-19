// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DHILDRTH.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DHILDRTH~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #676 /* ~Well met! Why, ye seem to me like a fresh new vein of ore, all untried and untested. I be Hildreth, should ye wish to know.~ */
  IF ~~ THEN REPLY #683 /* ~A vein of ore? What do you mean?~ */ DO ~SetGlobal("Know_Hildreth","GLOBAL",1)
~ GOTO 3
  IF ~  !Race(LastTalkedToBy,DWARF)
~ THEN REPLY #684 /* ~Hildreth? Isn't that sort of a feminine name for a burly dwarf warrior?~ */ DO ~SetGlobal("Know_Hildreth","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #685 /* ~Nice meeting you, Hildreth. Now if you don't mind... we're rather busy. Farewell.~ */ DO ~SetGlobal("Know_Hildreth","GLOBAL",1)
~ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from:
  SAY #677 /* ~Hello again.~ */
  IF ~~ THEN REPLY #686 /* ~I was wondering if you'd heard any news hereabouts. Do you think you could help me out?~ */ GOTO 5
  IF ~~ THEN REPLY #687 /* ~Nice to see you again. Now if you'll excuse me... Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #678 /* ~Do ye not have yer head screwed on straight? I AM a female, friend.~ */
  IF ~~ THEN REPLY #688 /* ~But... you have a beard.~ */ GOTO 4
  IF ~~ THEN REPLY #689 /* ~Yeah, sure you are.~ */ GOTO 4
  IF ~~ THEN REPLY #690 /* ~Uh... I see. I think I'll be leaving. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.0
  SAY #679 /* ~What I'm saying is that ye look a little new at this adventuring thing. No offense intended, we all have to start somewheres. If ye be looking for tips, I even have some news that might prove interesting to ye.~ */
  IF ~~ THEN REPLY #691 /* ~Oh, I see. What news do you have?~ */ GOTO 5
  IF ~~ THEN REPLY #692 /* ~Well, I guess I understand what you're saying. I might come back later for the news. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0 2.1
  SAY #680 /* ~What, do I nae look like a wo... oh. I see what it is now. Dwarven women have beards, friend.~ */
  IF ~~ THEN REPLY #693 /* ~Ah, that makes sense. Say, have you heard any news from around here lately?~ */ GOTO 5
  IF ~~ THEN REPLY #694 /* ~So you're a dwarven woman? Oh, well that explains things. Farewell.~ */ EXIT
  IF ~~ THEN REPLY #695 /* ~That's disgusting. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.0 3.0 4.0
  SAY #681 /* ~I'm not all eyes and ears here. Mostly I've been keeping to my cups to keep the chill away. But I have heard that a local sword named Hrothgar is putting together some sort of expedition. Sounds like it might be fun. I'll be goin' along meself.~ */
  IF ~~ THEN REPLY #696 /* ~Oh? What do you know about the expedition?~ */ GOTO 6
  IF ~~ THEN REPLY #697 /* ~Interesting. Thanks for the tip. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #682 /* ~The folks 'round here say that Hrothgar be a valiant man, but not the type to go dashing off to his death. They say he be an excellent leader. We're headed up to the mountains to investigate some sort of disturbance up there. Ye'd best be talkin' to Hrothgar himself to hear the full story.~ */
  IF ~~ THEN REPLY #698 /* ~That's a good idea. I'll go find him now. Farewell.~ */ EXIT
  IF ~~ THEN REPLY #699 /* ~Well, if you're going it must be a good trip. You seem like a seasoned adventurer. Farewell for now.~ */ EXIT
END
