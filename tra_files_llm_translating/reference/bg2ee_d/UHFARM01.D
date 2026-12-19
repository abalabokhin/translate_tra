// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UHFARM01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UHFARM01~

IF ~~ THEN BEGIN 0 // from:
  SAY #31975 /* ~Aye! Me an' mine need t' get back to herdin', we do... 'fore the wolves have gobbled me flock entire!~ [UHFAR101] */
  IF ~~ THEN EXTERN ~UHMAY01~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #31985 /* ~T' kill them ogres and evil kin, y'mean!~ */
  IF ~~ THEN EXTERN ~UHFEM02~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #31993 /* ~Ye best be doin' something, mayor... or we need t' be fleein' to the city for our safety!~ */
  IF ~~ THEN DO ~
~ EXTERN ~UHMAY01~ 136
END

IF ~True()
~ THEN BEGIN 3 // from:
  SAY #32726 /* ~Aye? Is there something that ye want?~ */
  IF ~~ THEN REPLY #32729 /* ~Who are you?~ */ GOTO 4
  IF ~~ THEN REPLY #32730 /* ~What can you tell me about these killings?~ */ GOTO 6
  IF ~Global("KnowValygarCabin","GLOBAL",1)
~ THEN REPLY #32754 /* ~Do you know anything about a cabin on some land owned by the Corthala family in these parts?~ */ GOTO 11
  IF ~~ THEN REPLY #32731 /* ~Not really, no.~ */ GOTO 10
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #32733 /* ~Well, me name's Dale... I do some herdin' out in the fields with the cows and such with me wife here and me kids. Came into the village... just ain't safe anymore out there.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #32735 /* ~I knows two other herders who vanished. An' the farmers ain't safe, neither. Farmer Jacob an' his wife were both slaughtered... and then their bodies disappeared. Turrible things, all.~ */
  IF ~~ THEN REPLY #32752 /* ~What can you tell me about these killings?~ */ GOTO 6
  IF ~Global("KnowValygarCabin","GLOBAL",1)
~ THEN REPLY #32753 /* ~Do you know anything about a cabin on some land owned by the Corthala family in these parts?~ */ GOTO 11
  IF ~~ THEN REPLY #32755 /* ~I'll be on my way, then.~ */ GOTO 10
END

IF ~~ THEN BEGIN 6 // from: 3.1 5.0
  SAY #32737 /* ~Well, it's 'em ogres, sure enough. Ye gets monsters in the area, ye gets killings in the area. Me wife thinks it's the wolves, but that's just foolish talk.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #32738 /* ~Wolves would go after th' cows, right? An' we've had no more killin' of the cows than we've had since the wolves showed up a couple years back.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #32749 /* ~People gets hysterical, they does. Groos there babbles on about that witch... and me daughter, Kaatje, is no better with her stories. Ye should hear her, heh.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #32750 /* ~It's the ogres... and they'll come an' finish us all off once 'ey've picked us clean to small enough numbers. We should be fleein' as soon as we can, true enough.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 3.3 5.2 9.0
  SAY #32751 /* ~You just watch yerself around here... them ogres'll be the death of us all, they will.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 3.2 5.1
  SAY #32756 /* ~Hmm. Lots of them old families own land in these parts. Goes back to the mithral rush back, oh, two hunnert years or so. Hardly none of 'em built anything on their land, though.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #32757 /* ~I think I remember someone mentionin' an old cabin in the hills not far from here, but I don't know anythin' more about it. Ask Groos, maybe... he goes that way more'n I do.~ */
  IF ~~ THEN EXIT
END
