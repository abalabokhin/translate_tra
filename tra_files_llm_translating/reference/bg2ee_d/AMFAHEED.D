// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMFAHEED.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMFAHEED~

IF ~NumTimesTalkedTo(0)
!Global("SaemonFaheed","GLOBAL",1)
!Global("ZakeeFaheed","GLOBAL",1)
!Dead("balth")~ THEN BEGIN 0 // from:
  SAY #71662 /* ~Greetings. My name is Faheed. I wish we had the room to offer you a place to rest... perhaps you had best try the inn.~ */
  IF ~~ THEN EXIT
END

IF ~!NumTimesTalkedTo(0)
!Global("SaemonFaheed","GLOBAL",1)
!Global("ZakeeFaheed","GLOBAL",1)
!Dead("balth")~ THEN BEGIN 1 // from:
  SAY #71663 /* ~There is nothing more I can tell you, my <LADYLORD>. I wish you well.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(0)
OR(2)
Global("ZakeeFaheed","GLOBAL",1)
Global("SaemonFaheed","GLOBAL",1)
!Dead("balth")~ THEN BEGIN 2 // from:
  SAY #71872 /* ~Greetings to you, stranger. My name is Faheed. Would that my humble home were large enough to offer you shelter in this violent time.~ */
  IF ~~ THEN REPLY #71873 /* ~What I need is the key to the casket in the graveyard, actually.~ */ GOTO 3
  IF ~~ THEN REPLY #71874 /* ~I don't need shelter. I need the key you have for the graveyard. Now.~ */ GOTO 3
  IF ~~ THEN REPLY #71875 /* ~I know this may sound strange, but I require a key that you possess, apparently.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1 2.2 11.0 11.1
  SAY #71876 /* ~Oh? And what would make you think that I might have such a key?~ */
  IF ~Global("SaemonFaheed","GLOBAL",1)~ THEN REPLY #71877 /* ~Saemon Havarian told me, that's why.~ */ GOTO 4
  IF ~~ THEN REPLY #71878 /* ~That doesn't matter. Do you have it or not?~ */ GOTO 4
  IF ~Global("ZakeeFaheed","GLOBAL",1)~ THEN REPLY #71977 /* ~Zakee Rafeha told me, actually.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1 3.2
  SAY #71879 /* ~Ah. I do have that key, yes. But I'm afraid I can't just give it to you. My wife and I purchased that key from the smugglers for a very specific reason.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #71880 /* ~We wish to kill Balthazar. He has endangered this whole village, and we can stand by and watch no longer. It will be difficult, but my wife and I are former adventurers... we have some power ourselves.~ */
  IF ~~ THEN REPLY #71881 /* ~Why are you telling me this?~ */ GOTO 6
  IF ~~ THEN REPLY #71882 /* ~Then I guess I have to take it from you the hard way.~ */ GOTO 7
  IF ~~ THEN REPLY #71883 /* ~I'm looking to kill Balthazar myself.~ */ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #71884 /* ~Because it doesn't matter. If you take this key, then we have failed. If you work for Balthazar, then we are undone. I cannot allow you to leave, obviously.~ */
  IF ~~ THEN REPLY #71885 /* ~So it's a fight you want? So be it.~ */ GOTO 7
  IF ~~ THEN REPLY #71886 /* ~But I'm looking to kill Balthazar myself.~ */ GOTO 8
  IF ~~ THEN REPLY #71887 /* ~I can always look for another way into the castle. I'll just leave you alone.~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 5.1 6.0 8.2
  SAY #71888 /* ~Violence is always the last, poorest option. But this is a violent age. I apologize, friend... whoever you are.~ */
  IF ~~ THEN DO ~ActionOverride("ammajira",Enemy())
Enemy()~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.2 6.1
  SAY #71889 /* ~You... are? Should I believe you? ...Yes. Yes, somehow I do. You have far more power than I... if that is your true goal, then you have a far better chance than I.~ */
  IF ~~ THEN REPLY #71890 /* ~Oh, that's my goal, all right. Balthazar is a dead man.~ */ GOTO 10
  IF ~~ THEN REPLY #71891 /* ~I don't want to kill him unless I have to. But I will probably have to.~ */ GOTO 10
  IF ~~ THEN REPLY #71892 /* ~Actually, I'd rather just kill you... lack of trust and all that.~ */ GOTO 7
END

IF ~~ THEN BEGIN 9 // from: 6.2
  SAY #71893 /* ~I'm sorry, but I cannot allow for the chance that you will betray us. Balthazar must die, and we cannot risk failure.~ */
  IF ~~ THEN DO ~ActionOverride("ammajira",Enemy())
Enemy()~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.0 8.1
  SAY #71894 /* ~Then take the key. Use it to enter the monastery through the graveyard cavern. We wish you the best of success.~ */
  IF ~~ THEN DO ~GiveItemCreate("plot17b",LastTalkedToBy,0,0,0)
ActionOverride("ammajira",EscapeArea())
EscapeArea()~ EXIT
END

IF ~NumTimesTalkedToGT(0)
OR(2)
Global("ZakeeFaheed","GLOBAL",1)
Global("SaemonFaheed","GLOBAL",1)
!Dead("balth")~ THEN BEGIN 11 // from:
  SAY #71895 /* ~Greetings to you once again, my <LADYLORD>. Is there something that you need?~ */
  IF ~~ THEN REPLY #71896 /* ~I need a key that I'm told you have, actually.~ */ GOTO 3
  IF ~~ THEN REPLY #71897 /* ~I need the key to the graveyard casket. Hand it over... now.~ */ GOTO 3
END

IF ~Dead("balth")~ THEN BEGIN 12 // from:
  SAY #73972 /* ~Balthazar no longer threatens our people... though I fear the village is doomed with the monastery destroyed. With luck, we shall survive. Thank you, stranger, for all you have done.~ */
  IF ~~ THEN EXIT
END
