// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FORTHE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FORTHE~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #19741 /* ~Does ye got it? Aye?~ */
  IF ~~ THEN REPLY #19742 /* ~I gots it. Yup.~ */ GOTO 2
  IF ~~ THEN REPLY #19743 /* ~Then let's begone! Come, Hugo, run!~ */ GOTO 4
  IF ~~ THEN REPLY #19744 /* ~I's rights behind ya, boss.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #19745 /* ~Historian~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #19746 /* ~Historian~ */
  IF ~~ THEN REPLY #19749 /* ~You wound me, my dear... my heart beats only for you...~ */ GOTO 6
  IF ~~ THEN REPLY #19750 /* ~Keep it up and it'll be more than my words that wound you, silly man.~ */ GOTO 5
  IF ~~ THEN REPLY #19751 /* ~G-guard! Guard! Help me, please!~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.2 4.0 5.0 6.0
  SAY #19747 /* ~That's cute, but that's the same thing you said to Priss last week.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1
  SAY #19752 /* ~Wake up, you! Wake up! Come on, we have to get outta here! ~ [IMOEN01] */
  IF ~~ THEN REPLY #19753 /* ~What... Imoen? What's going on?~ */ GOTO 3
  IF ~~ THEN REPLY #19754 /* ~Who... who are you? ~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 2.1
  SAY #19755 /* ~This large and impressive forge is probably used in the creation of magical devices.~ */
  IF ~~ THEN REPLY #19756 /* ~Keep... keep your greaves on, I'll move when I'm ready.~ */ GOTO 3
  IF ~~ THEN REPLY #19757 /* ~He messed with your head too, huh? All I know is we were near Baldur's Gate and got jumped.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 2.0 4.1 5.1
  SAY #19758 /* ~I don't think I want to remember it all. He's been... doing things... to us. <CHARNAME>, we have to get out of here!~ */
  IF ~~ THEN REPLY #19759 /* ~Who am I?! He messed with your head too, huh? I'm Imoen. We lived in the same place for years.~ */ GOTO 3
  IF ~~ THEN REPLY #19760 /* ~What's this I see?~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #19761 /* ~Much obliged, soldier.~ */
  IF ~~ THEN REPLY #19762 /* ~Right, then. Move along, citizens.~ */ GOTO 8
  IF ~~ THEN REPLY #19764 /* ~I see no wrongdoing here. As I said, move along.~ */ GOTO 9
  IF ~~ THEN REPLY #19766 /* ~You ain't seen nothin'. (A sack of coin is handed to the guard.)~ */ GOTO 10
  IF ~~ THEN REPLY #19768 /* ~Quiet! Or ye'll be squished, bug!~ */ GOTO 11
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #19763 /* ~What? Are you not going to uphold the law?!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.1
  SAY #19765 /* ~You'd better make yourself ready right quick, you goon! Don't you remember getting dragged here? ~ */
  IF ~~ THEN DO ~GivePartyGold(200)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.2
  SAY #19767 /* ~N-no! You cannot do this!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 7.3
  SAY #19769 /* ~You! You there! By Helm, please help me!~ */
  IF ~~ THEN DO ~GivePartyGold(200)
EscapeArea()
~ EXIT
END
