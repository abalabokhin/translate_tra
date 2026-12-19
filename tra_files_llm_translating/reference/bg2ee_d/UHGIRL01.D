// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UHGIRL01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UHGIRL01~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #33193 /* ~Hullo, <SIRMAAM>...~ */
  IF ~~ THEN REPLY #33194 /* ~Who might you be?~ */ GOTO 1
  IF ~~ THEN REPLY #33195 /* ~Do you know anything about the killings around the village?~ */ GOTO 2
  IF ~~ THEN REPLY #33196 /* ~Goodbye.~ */ GOTO 8
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #33197 /* ~My name's Kaatje... I came here with me ma and pa to flee the bad people who are killing everybody. When I grow up, though, I'm gonna be a mighty warrior an' leave this place for good.~ */
  IF ~~ THEN REPLY #33198 /* ~What do you know about these bad people?~ */ GOTO 2
  IF ~~ THEN REPLY #33199 /* ~Goodbye.~ */ GOTO 8
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #33200 /* ~Ma and Pa says I'm just tellin' stories, but I'm not! It's true, an' I really saw it!~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #33201 /* ~I was bringing the cows home a couple o' weeks ago, but I was bringin' them through the path in the woods because it's faster... even though Ma doesn't like it when I goes through there.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #33202 /* ~But I passes by the ranger's cabin... Merella's always been real nice to me. She gives me candies that she says she makes out of tree sap, and she took me fishing once, too.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #33203 /* ~When I passed by it, though, I saw this big black shadow comin' out of her cabin. An' it was leaving a big trail of red stuff, which looked like blood.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #33204 /* ~It was so big an' scary... it looked like a wolf-monster. I was so scared for Merella, so I went an' told me ma and pa... but they didn't believe me an' told me to stop tellin' stories.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #33205 /* ~But it really is true, <SIRMAAM>... honest. If you went to the cabin, I bet you'd find something.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 0.2 1.1
  SAY #33206 /* ~O-okay... 'bye.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.0
  SAY #46069 /* ~It's just to the west of the village, out in the valley. Nobody wants to go out there now because they're all scared. But I know I saw something, <SIRMAAM>.~ */
  IF ~~ THEN EXIT
END
