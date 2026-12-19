// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UHFARM02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UHFARM02~

IF ~~ THEN BEGIN 0 // from:
  SAY #31977 /* ~And what is that?!~ */
  IF ~~ THEN EXTERN ~UHMAN02~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #31988 /* ~It's not wolves, you fool! It's Umar herself, returned to haunt us and steal our children!~ */
  IF ~~ THEN EXTERN ~UHMAN01~ 0
END

IF ~True()
~ THEN BEGIN 2 // from:
  SAY #32770 /* ~Err... hullo. Don't meet a lot o' strangers around here. 'Specially as o' late.~ */
  IF ~~ THEN REPLY #32771 /* ~Who are you?~ */ GOTO 3
  IF ~~ THEN REPLY #32772 /* ~What do you know about the killings around here?~ */ GOTO 5
  IF ~Global("KnowValygarCabin","GLOBAL",1)
~ THEN REPLY #32773 /* ~Do you know anything about a cabin on some land owned by the Corthala family in these parts?~ */ GOTO 6
  IF ~~ THEN REPLY #32774 /* ~I'll be going.~ */ GOTO 11
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #32318 /* ~Name's Groos. Came into the village with some of the other herders after some of us started being slaughtered... or just plain disappeared. Herders, farmers... anyone in the outlying lands.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #32787 /* ~The mayor sent some people out to find out what's happenin'... but I know what's goin' on. It's Umar... the witch is come back, and there ain't no one who goes into the hills going t' come back now.~ */
  IF ~~ THEN REPLY #32788 /* ~Umar?~ */ GOTO 12
  IF ~Global("KnowValygarCabin","GLOBAL",1)
~ THEN REPLY #32794 /* ~Do you know anything about a cabin on some land owned by the Corthala family in these parts?~ */ GOTO 6
  IF ~~ THEN REPLY #32795 /* ~Well, I should be going.~ */ GOTO 11
END

IF ~~ THEN BEGIN 5 // from: 2.1
  SAY #32796 /* ~I knows plenty more than I wants to, believe me. The murders... skin missin', bodies disappearin'... it's the very things that happened when Umar ruled these lands, y'see. She's come back.~ */
  IF ~~ THEN REPLY #32797 /* ~Umar?~ */ GOTO 12
END

IF ~~ THEN BEGIN 6 // from: 2.2 4.1
  SAY #32798 /* ~There's lots of land owned by them old families. They all thought there was mithral here, long time ago. Half right, I suppose... there was a little, and it ran out right quick.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #32799 /* ~Little mines and temples went an' got swallowed up by the trees... all the families went an' left it all behind. Some kept a little piece o' land here an' there... like the cabin ye're talkin' about.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #32800 /* ~It's in the hills, it is... not far, but inaccessible. There's a ranger fella that goes out there warned me not to get too close to the cabin. Set out lots of traps, he says.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #32801 /* ~I gets the sense that the fella's hidin' scared there. Shame... seems nice enough. Can't be rich, though... probably just usin' the cabin that was already there.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #32802 /* ~I'd show ya exactly where, but there ain't no way I'm going back into the hills until Umar has had her fill. Which may be never... so there it is.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 2.3 4.2
  SAY #32803 /* ~Okay. Don't go into the hills, though... just a friendly warnin'.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 4.0 5.0
  SAY #32804 /* ~She's a powerful old witch... ruled these hills over five hundred years ago. Disappeared... no one knows where to, but she's come back, that's for sure.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #32805 /* ~People 'round here... they don't believe me, I know. But they don't go deep into the hills where I go. Late at night... ye hears things not o' this world, and it makes ye believe anythin' is possible.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #32806 /* ~If ye don't believe me, go an' ask Vincenzo at the inn. He knows more about Umar'n anybody.~ */
  IF ~~ THEN EXIT
END
