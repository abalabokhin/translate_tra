// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CHALSP01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CHALSP01~

IF ~Global("BeginChallenge1","GLOBAL",2)~ THEN BEGIN 0 // from:
  SAY #72105 /* ~You're... you're one of us. You're one of the Bhaalspawn, aren't you?~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #72106 /* ~Oh, but you... you needn't worry about me. I'm dead. I'm a nobody. I grew up in a small farming village... I didn't even know what I was until they came for me.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #72107 /* ~But I knew I was different. You can hear the screams at night, can't you? You can feel the blood of the murdered, how it flows all around you... a thousand different pains and you're nothing but a solitary echo.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #72108 /* ~But it's not terrible. It's inviting. It calls to you. And if you give into it, if you offer your entire heart up to it, everything becomes crystal clear. One murder, two, a thousand... it all becomes part of you.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #72109 /* ~I murdered three of the local girls until I was... driven out. And then I went to the city. Murder was easier there, and I felt the call every night. You can taste life, you know... and it is divine.~ */
  IF ~OR(2)
Alignment(Player1,MASK_EVIL)
ReputationLT(Player1,8)~ THEN GOTO 5
  IF ~!Alignment(Player1,MASK_EVIL)
!ReputationLT(Player1,8)~ THEN GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #72110 /* ~I can feel the same in you... I know you feel the call, and you surrender to it as I did, don't you? It's a power that we alone, the Bhaalspawn, can wield. And the only thing you need to fear...~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #72111 /* ~But... you resist it, don't you? Why would you do that? I can feel you've murdered many, and yet you resist all the good that we alone, the Bhaalspawn, can appreciate. After all... the only thing you need to fear...~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 5.0 6.0
  SAY #72112 /* ~...is retribution.~ */
  IF ~~ THEN DO ~SetGlobal("BeginChallenge1","GLOBAL",3)~ EXIT
END

IF ~Global("BeginChallenge1","GLOBAL",10)~ THEN BEGIN 8 // from:
  SAY #72718 /* ~So... you survived retribution. I didn't. But then, you know how to kill a lot better than I did.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #72719 /* ~Strange thing is, the longer you survive, the more blood you have on your hands. And there's never an end to the retribution.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #72720 /* ~Or is there?~ */
  IF ~~ THEN DO ~SetGlobal("BeginChallenge1","GLOBAL",11)~ EXIT
END
