// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SUELF3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SUELF3~

IF ~NumTimesTalkedTo(0)
Global("ElvenAvatar","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #54446 /* ~Who...? Strangers, here? I suppose if the Exile can return, then almost anything is possible. Please... excuse me as I mourn for my fallen brethren.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #54447 /* ~The... the monsters that the Exile commands came through here not long ago. They ripped apart my... my friends... as if they were nothing but cattle for the slaughter.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #54448 /* ~My... my wife...~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #54449 /* ~...she pushed me behind her, to protect me, and I fell. And... and then she distracted the creature and ran away. It... it chased her... and when it caught her... it... I...~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #54450 /* ~I saw... I saw it e-eating her flesh... *sob* She s-saved me, but...~ */
  IF ~~ THEN REPLY #54451 /* ~That's horrible! I'm sorry for your loss.~ */ GOTO 5
  IF ~~ THEN REPLY #54452 /* ~A valiant woman. Her memory should be honored.~ */ GOTO 5
  IF ~~ THEN REPLY #54453 /* ~Save your tears. The day is not done yet. Go to the gates... Elhan is evacuating everyone there.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1
  SAY #54454 /* ~Y-yes. Th-thank you. There are many more who are dying yet... these creatures are everywhere. Can you... can you do something about them?~ */
  IF ~~ THEN REPLY #54455 /* ~I will make the attempt, if I can. You should go to the gates... Elhan is evacuating the city from there.~ */ GOTO 6
  IF ~~ THEN REPLY #54456 /* ~I am here to deal with Irenicus... your Exile, I suppose... and nothing more. Go to the gates... Elhan is there.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 4.2 5.0 5.1
  SAY #54457 /* ~I... yes, of course.~ */
  IF ~~ THEN GOTO 10
END

IF ~NumTimesTalkedTo(0)
Global("ElvenAvatar","GLOBAL",1)~ THEN BEGIN 7 // from:
  SAY #54458 /* ~Who...? Strangers, here? I suppose if the Exile can return, then almost anything is possible. Now that the spirit guardians are here, perhaps we shall finally be saved.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #54459 /* ~Except for... except for my wife. My poor wife and so many others. I... p-please excuse me... I must grieve for my family. I...~ */
  IF ~~ THEN EXIT
END

IF ~True()~ THEN BEGIN 9 // from:
  SAY #54460 /* ~Please... leave me be. All that I have ever loved is dead. I must mourn for the fallen...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 6.0
  SAY #54467 /* ~If... if you can save any of our people, stranger... we would be grateful. I saw the high priestess of Rillifane some time ago in the southwest. Perhaps... perhaps she could help you. Or you her...~ */
  IF ~~ THEN UNSOLVED_JOURNAL #15748 /* ~Getting inside the palace in Suldanessellar

One of the local elves told me that he saw High Priestess Demin battling creatures in the southwestern portion of the city. Perhaps she has retreated into one of the buildings there.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #54468 /* ~But I shall go to the gates now. There are likely to be many... many wounded there. Who I can, at least, help...~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
