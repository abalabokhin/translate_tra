// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : POGHM9.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~POGHM9~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #17936 /* ~Very well, then. I've no desire to bother you further. I shall be on my way.~ */
  IF ~~ THEN REPLY #17937 /* ~Ha! You'll find little wealth or treasure of any kind here. If it's treasure you value, however, I've a thought that might interest you... if you'd care to listen, that is.~ */ GOTO 1
  IF ~~ THEN REPLY #20347 /* ~Nnn... No! NO! Wh... what?~ */ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #20348 /* ~You must have had a nightmare. Relax, there is nothing wrong.~ */
  IF ~~ THEN REPLY #20349 /* ~You crazy wench, I thought we were under attack for a moment there!~ */ GOTO 2
  IF ~~ THEN REPLY #20350 /* ~Restless dreams. I have them myself on occasion. ~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #20351 /* ~N-no, there is something very wrong. More and more I feel Khalid's absence. I... I thought myself stronger than this.~ */
  IF ~~ THEN REPLY #20353 /* ~Do you? Yes, you have lost people close to you as well. It is awful, isn't it, to watch as people die again in your mind?~ */ GOTO 3
  IF ~~ THEN REPLY #20356 /* ~There still isn't, so shut up and let the rest of us sleep.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #20357 /* ~No, there is nothing any of us can do about the past.~ */
  IF ~~ THEN DO ~ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT_LESSER)~ JOURNAL #20367 /* ~Getting inside the asylum

The courtesan told me that the best way to move about secretly or bluff my way past the guards would be to hold a medallion that the courtesan masters wear. The only one outside of the guild right now is Chremy, one of the crueler masters who is watching a girl named Ginia.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #20358 /* ~It keeps the nights interesting. You get used to it.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.1
  SAY #20359 /* ~Awful, yes, but it reminds you of what you've lost.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.1
  SAY #20360 /* ~I will not bother you further with such talk. I see I will gather no sympathy here.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
