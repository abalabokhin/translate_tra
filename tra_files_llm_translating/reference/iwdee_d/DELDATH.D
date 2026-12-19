// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DELDATH.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DELDATH~

IF ~  RandomNum(10,1)
~ THEN BEGIN 0 // from:
  SAY #1966 /* ~Greetings, friend. May Eldath's peace be upon you.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,2)
~ THEN BEGIN 1 // from:
  SAY #1967 /* ~Ah, how I wish the angry beasts above would settle down and leave each other alone.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,3)
~ THEN BEGIN 2 // from:
  SAY #1968 /* ~The path of war can only lead to suffering. Peace be with you always.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,4)
~ THEN BEGIN 3 // from:
  SAY #1969 /* ~Tranquility is the state of nature. Remember this...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,5)
~ THEN BEGIN 4 // from:
  SAY #1970 /* ~Water overcomes by gentle flowing. In striking, it only loses its form, forever losing pieces of itself.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,6)
~ THEN BEGIN 5 // from:
  SAY #1971 /* ~Our work here in the Dragon's Eye is very important. Please excuse me.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,7)
~ THEN BEGIN 6 // from:
  SAY #1972 /* ~Why did the Talonites have to come *here*? Oh, good grief!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,8)
~ THEN BEGIN 7 // from:
  SAY #1973 /* ~The gases from the volcano turn the water into acid. It's quite disconcerting for us. I'm sure you understand.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,9)
~ THEN BEGIN 8 // from:
  SAY #1974 /* ~The climate of the Spine of the World invigorates me! Too bad I can't leave without trolls trying to bite my head off.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,10)
~ THEN BEGIN 9 // from:
  SAY #1975 /* ~We hope you enjoy your stay, friends.~ */
  IF ~~ THEN EXIT
END
