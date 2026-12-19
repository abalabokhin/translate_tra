// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SHELTO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SHELTO~

IF ~~ THEN BEGIN 0 // from:
  SAY #3209 /* ~Minsc is calm. Boo is calm. You are wise in your words and bear your weapon well. Would that you could hear Boo's praise, for my own words do not suffice.~ */
  IF ~~ THEN REPLY #3210 /* ~I have been to too many cities and... and every one of them the same. The moon is better because it's always changing.~ */ GOTO 1
  IF ~~ THEN REPLY #3211 /* ~Ha ha! Well, Sigil is like no city you have ever seen, but, truth be told, I would trade it in a second for your smile.~ */ GOTO 3
  IF ~~ THEN REPLY #3212 /* ~Who wants a piece of Minsc? Who?! Evil will die here! Enemies everywhere!~ [MINSC58] */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #3213 /* ~Calm your fury, Minsc! The battle is over! Let your friends tend to you! ~ [KELDOR72] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #3214 /* ~Friends... my friends...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #3215 /* ~You don't have to trade a city for it... I want to smile and—and you make it so easy, Haer'Dalis.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8742 /* ~Now I serve the lands; is that such a change? Surely you see that my greater duty...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #8743 /* ~Still you do not see! I question not your service to the lands, but do not speak to me of duty when you are the one who abandoned his wife! ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #8967 /* ~I should say I do. I would speak with your master Deril. Do be quick about getting him, will you?~ */
  IF ~~ THEN EXIT
END
