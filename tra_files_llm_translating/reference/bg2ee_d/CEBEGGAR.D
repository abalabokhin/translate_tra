// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CEBEGGAR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CEBEGGAR~

IF ~InParty("Cernd")
See("cernd")
AreaCheckObject("AR0708","CERND")
!StateCheck("Cernd",STATE_SLEEPING)
!Dead("Cernd")~ THEN BEGIN 0 // from:
  SAY #8569 /* ~Awright, I be moving, guv. No need to get yer boots out. Hey, you ain't no city guard. Push off, this here is my squat. Get your own.~ */
  IF ~~ THEN DO ~SetGlobal("CerndComplainHome","GLOBAL",0)
SetGlobal("CerndBeggar","GLOBAL",1)~ EXTERN ~CERNDJ~ 5
END

IF ~~ THEN BEGIN 1 // from:
  SAY #8571 /* ~Leastwise you could tell the truth if'n ye're gonna talk. I knows you ain't the owner. He wouldn't show his face here... abandoned his wife, they say.~ */
  IF ~~ THEN EXTERN ~CERNDJ~ 6
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8572 /* ~Maybe you is him. Yous talk like him. He had a load of reasons too, and I mean a LOAD. Ain't no wonder she hooked up with that bastard when ol' nature boy left.~ */
  IF ~~ THEN EXTERN ~CERNDJ~ 7
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8574 /* ~Galia? I just knows she took her little 'un and went looking where she could for help. Get lost, nature boy. No sympathy from me.~ */
  IF ~~ THEN EXTERN ~CERNDJ~ 8
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8575 /* ~Must? Of all the people, it is you that SHOULD know, but now you gotta ask the gutter boy? I say you a sad one. Go ask Fennecia; maybe she pity you too.~ */
  IF ~~ THEN EXTERN ~CERNDJ~ 9
END

IF ~~ THEN BEGIN 5 // from:
  SAY #8577 /* ~I bet you were. Well, she's turned nanny now. Ain't but up the steps. Don't think she be sympathetic tho', havin' to take nature boy's place.~ */
  IF ~~ THEN EXTERN ~CERNDJ~ 10
END

IF ~~ THEN BEGIN 6 // from:
  SAY #8579 /* ~Yammer, yammer, yammer. Save it for someone who cares. ~ */
  IF ~~ THEN EXTERN ~CERNDJ~ 11
END

IF ~~ THEN BEGIN 7 // from:
  SAY #8581 /* ~Thanks, guv. I'll send it to me kids. I knows where mine are. ~ */
  IF ~~ THEN DO ~EscapeArea()
~ UNSOLVED_JOURNAL #10127 /* ~Cernd's child

In Cernd's home, we encountered a beggar who remembered Cernd's wife and their servant, Fennecia. He said that Fennecia was now working as a nanny in her home, which should be on my map. He did not know what happened to Cernd's wife, although Fennecia certainly might.~ */ EXIT
END

IF ~OR(4)
!InParty("Cernd")
!See("cernd")
!AreaCheckObject("AR0708","CERND")
Dead("Cernd")~ THEN BEGIN 8 // from:
  SAY #8591 /* ~Who's about? Guards? Why don'tcha go bother slavers instead of the gutter boys? Ain't nobody here to mind. Hey, you ain't no guard. Get off, this is my squat.~ */
  IF ~~ THEN REPLY #8592 /* ~This is no more your home than it is mine. I travel with the former owner, and he never mentioned you.~ */ DO ~SetGlobal("CerndBeggar","GLOBAL",1)~ GOTO 9
  IF ~~ THEN REPLY #8593 /* ~If you aren't the owner, who is? I doubt they would appreciate you lounging in their home. ~ */ DO ~SetGlobal("CerndBeggar","GLOBAL",1)~ GOTO 10
  IF ~~ THEN REPLY #8595 /* ~Sod off. If you ain't got legal call to this place, then I'll come and go as I please.~ */ DO ~SetGlobal("CerndBeggar","GLOBAL",1)~ GOTO 11
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #8596 /* ~I'd say he'd have no business knowin' me. Fennecia says the cadder left his wife to rot and took off. I's just a gutterlad, but I knows duty to family!~ */
  IF ~~ THEN REPLY #8612 /* ~Fennecia? Who is she and where can I find her? I would like to speak with her.~ */ GOTO 12
  IF ~~ THEN REPLY #8613 /* ~What would this Fennecia know? Maybe the man just had important duties to take care of.~ */ GOTO 13
  IF ~~ THEN REPLY #8614 /* ~I bet you do. You look to be a real provider. ~ */ GOTO 14
END

IF ~~ THEN BEGIN 10 // from: 8.1
  SAY #8598 /* ~Shows what you know. He ran out on this place, wife and all! Fennecia says he's livin' in the woods now! I's on the street, but I still knows where my family be.~ */
  IF ~~ THEN REPLY #8615 /* ~Fennecia? Should I know that name? What link does she have to this place?~ */ GOTO 12
  IF ~~ THEN REPLY #8616 /* ~What would this Fennecia know? Who does she claim to be?~ */ GOTO 13
  IF ~~ THEN REPLY #8618 /* ~Yes, you look like a real family man here in your filth and poverty.~ */ GOTO 14
END

IF ~~ THEN BEGIN 11 // from: 8.2
  SAY #8600 /* ~Come and go... just like the owner. 'Cept he never come back. Some kinda nature freak, loved his animals more than his family, Fennecia says.~ */
  IF ~~ THEN REPLY #8619 /* ~Who is this Fennecia? Can I speak with her?~ */ GOTO 12
  IF ~~ THEN REPLY #8625 /* ~This Fennecia certainly claims to know a lot about this place.~ */ GOTO 13
  IF ~~ THEN REPLY #8626 /* ~You look especially qualified to judge a man's worth to his family.~ */ GOTO 14
END

IF ~~ THEN BEGIN 12 // from: 9.0 10.0 11.0
  SAY #8665 /* ~She served as nanny when nature boy abandoned his wife with child. She lives not but up the steps. I's sure she'll welcome friends o' nature boy.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from: 9.1 10.1 11.1
  SAY #8669 /* ~She knows! After nature boy ran off, she was nanny to his wife's child 'fore movin' up the steps. Go pester her. Say you know nature boy. She'll love that.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from: 9.2 10.2 11.2
  SAY #8670 /* ~I's stay here to save money on inns! I send all my coin to the young 'uns. Go pester Fennecia, up the steps. She'll love to meet nature boy's friends.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedToGT(0)
OR(3)
!InParty("Cernd")
!AreaCheckObject("AR0708","CERND")
Dead("Cernd")~ THEN BEGIN 15 // from:
  SAY #8672 /* ~Get lost. I don't need none o' you bothering me. Gotta gets some sleep so's I can work tomorrow.~ */
  IF ~~ THEN EXIT
END
