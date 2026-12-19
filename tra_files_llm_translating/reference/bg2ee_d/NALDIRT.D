// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NALDIRT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NALDIRT~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #48846 /* ~Move along now. I'm waiting for someone, and I don't need them scared off.~ */
  IF ~~ THEN REPLY #48848 /* ~Sorry to have bothered you.~ */ GOTO 2
  IF ~~ THEN REPLY #48849 /* ~And what if I don't want to leave?~ */ GOTO 1
  IF ~Global("TalkedToBarg","GLOBAL",1)
~ THEN REPLY #48850 /* ~I wanted to speak with you. We have a mutual friend.~ */ GOTO 3
  IF ~Global("TalkedToBarg","GLOBAL",1)
~ THEN REPLY #48855 /* ~Filthy slaver.~ */ GOTO 10
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #48851 /* ~Never said you had to leave the bar, just don't bother me. Plenty of room for everyone. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 3.0 6.0
  SAY #48854 /* ~No trouble. Good day to you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #48856 /* ~I doubt this is so. Whom is it that you claim you know?~ */
  IF ~!Dead("Haegan")
~ THEN REPLY #48857 /* ~Sorry, I must have confused you with someone else. ~ */ GOTO 2
  IF ~Dead("Haegan")
~ THEN REPLY #48858 /* ~Sorry, I must have confused you with someone else. ~ */ GOTO 4
  IF ~~ THEN REPLY #48859 /* ~Barg, the pirate.~ */ GOTO 6
  IF ~~ THEN REPLY #48860 /* ~Isaea Roenall. Certainly you know him.~ */ GOTO 7
END

IF ~~ THEN BEGIN 4 // from: 3.1 6.1 7.0 10.1
  SAY #48861 /* ~Wait a moment. I do know you. Oh, but you have some nerve to show your face to me!~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #48862 /* ~You killed Captain Haegan! You were clearly described to me! Come for another slaver, have you? Well, I'll not go without a fight! ~ */
  IF ~~ THEN DO ~Enemy()
~ UNSOLVED_JOURNAL #6538 /* ~Nalia abducted by Isaea Roenall

I encountered Dirth, who was obviously the slaver that Barg told me he was. The man started a fight foolishly, and I found on his body a transaction ledger that is quite incriminating. I am not sure that this alone will be enough to sink Isaea, however.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.2
  SAY #48863 /* ~Barg? Sorry, but I've no scraps to give you. Tell that soused fool to stop sending beggars my way. ~ */
  IF ~!Dead("Haegan")
~ THEN REPLY #48864 /* ~Right. Sorry. I'll be going.~ */ GOTO 2
  IF ~Dead("Haegan")
~ THEN REPLY #48865 /* ~Right. Sorry. I'll be going.~ */ GOTO 4
  IF ~~ THEN REPLY #48866 /* ~Wait, I know Isaea Roenall as well.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 3.3 6.2 10.0
  SAY #48867 /* ~Well, indeed I do know Isaea Roenall. I know him well enough that he would never tell our dealings to another person!~ */
  IF ~Dead("Haegan")
~ THEN GOTO 4
  IF ~!Dead("Haegan")
~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.1 11.0
  SAY #48868 /* ~Who are you?! Some trussed-up guard trying to trick me? Trying to con yourself a slaver?~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #48869 /* ~Probably have the place surrounded, don't you?! Well, I won't let this come to pass without a fight!~ */
  IF ~~ THEN DO ~Enemy()
~ UNSOLVED_JOURNAL #6538 /* ~Nalia abducted by Isaea Roenall

I encountered Dirth, who was obviously the slaver that Barg told me he was. The man started a fight foolishly, and I found on his body a transaction ledger that is quite incriminating. I am not sure that this alone will be enough to sink Isaea, however.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 0.3
  SAY #48870 /* ~Excuse me? What would cause you to say that, friend?~ */
  IF ~~ THEN REPLY #48871 /* ~Our mutual friend, Isaea Roenall.~ */ GOTO 7
  IF ~Dead("Haegan")
~ THEN REPLY #48872 /* ~No reason. I'll be going now.~ */ GOTO 4
  IF ~!Dead("Haegan")
~ THEN REPLY #48873 /* ~No reason. I'll be going now.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.2
  SAY #48874 /* ~Not a chance, friend! I don't know what's going on here, but I'm pretty sure you know more than you should about me!~ */
  IF ~~ THEN GOTO 8
END
