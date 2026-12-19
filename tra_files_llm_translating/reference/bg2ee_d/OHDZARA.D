// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDZARA.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDZARA~

IF ~  Global("OHD_playerkillstree","OH5500",6)
~ THEN BEGIN 0 // from:
  SAY #90146 /* ~Did I hear someone mention pleasure—?~ */
  IF ~~ THEN DO ~SetGlobal("OHD_playerkillstree","OH5500",10)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #90147 /* ~Gods, no! What have you done?~ */
  IF ~  Global("OHD_urgothoz_patron","GLOBAL",1)
~ THEN EXTERN ~DORN25J~ 175
  IF ~  Global("OHD_azothet_patron","GLOBAL",1)
~ THEN EXTERN ~DORN25J~ 176
END

IF ~  Global("OHD_playerkillstree","OH5500",8)
~ THEN BEGIN 2 // from:
  SAY #90152 /* ~Is everything all right here?~ */
  IF ~~ THEN REPLY #90164 /* ~We're fine, thanks. My friend's just having trouble dealing with Lunia's assorted wonders.~ */ DO ~SetGlobal("OHD_playerkillstree","OH5500",10)
~ GOTO 3
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #90165 /* ~Wonderful, fine; we're wonderful. Why do you ask?~ */ DO ~SetGlobal("OHD_playerkillstree","OH5500",10)
~ GOTO 5
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #90165 /* ~Wonderful, fine; we're wonderful. Why do you ask?~ */ DO ~SetGlobal("OHD_playerkillstree","OH5500",10)
~ GOTO 4
  IF ~  Global("OHD_azothet_patron","GLOBAL",1)
~ THEN REPLY #90166 /* ~It was until you arrived.~ */ DO ~SetGlobal("OHD_playerkillstree","OH5500",10)
~ EXTERN ~DORN25J~ 180
  IF ~  Global("OHD_urgothoz_patron","GLOBAL",1)
~ THEN REPLY #90166 /* ~It was until you arrived.~ */ DO ~SetGlobal("OHD_playerkillstree","OH5500",10)
~ EXTERN ~DORN25J~ 179
END

IF ~~ THEN BEGIN 3 // from: 2.0 4.1
  SAY #90153 /* ~I've seen it before. He should spend some time reflecting at the Constellations.~ */
  IF ~~ THEN REPLY #90167 /* ~Good idea. I'll take him there directly.~ */ EXIT
  IF ~  Global("OHD_azothet_patron","GLOBAL",1)
~ THEN REPLY #90168 /* ~And you should spend some time in bloody chunks, you prying harpy.~ */ EXTERN ~DORN25J~ 180
  IF ~  Global("OHD_urgothoz_patron","GLOBAL",1)
~ THEN REPLY #90168 /* ~And you should spend some time in bloody chunks, you prying harpy.~ */ EXTERN ~DORN25J~ 179
END

IF ~~ THEN BEGIN 4 // from: 2.2
  SAY #90156 /* ~Your friend seems... distressed.~ */
  IF ~~ THEN REPLY #90169 /* ~I'm sure he'll be fine, in time.~ */ GOTO 5
  IF ~~ THEN REPLY #90170 /* ~Who, him? Nah, this is him on a good day. He's just got the spirit of Tyr in him, shaking him up. You know how it is.~ */ GOTO 3
  IF ~  Global("OHD_azothet_patron","GLOBAL",1)
~ THEN REPLY #90171 /* ~You want to see distressed?~ */ EXTERN ~DORN25J~ 180
  IF ~  Global("OHD_urgothoz_patron","GLOBAL",1)
~ THEN REPLY #90171 /* ~You want to see distressed?~ */ EXTERN ~DORN25J~ 179
END

IF ~~ THEN BEGIN 5 // from: 2.1 4.0
  SAY #90157 /* ~It just— Wait, what is that? Is that a sword in the tree...?~ */
  IF ~  Global("OHD_azothet_patron","GLOBAL",1)
~ THEN EXTERN ~DORN25J~ 180
  IF ~  Global("OHD_urgothoz_patron","GLOBAL",1)
~ THEN EXTERN ~DORN25J~ 179
END

IF ~  NumberOfTimesTalkedTo(0)
IfValidForPartyDialogue("dorn")
!Global("OHD_azothet_patron","GLOBAL",1)
!Global("OHD_urgothoz_patron","GLOBAL",1)
~ THEN BEGIN 6 // from:
  SAY #89966 /* ~Good evening, strangers. Are you here to partake of the flesh of the divine?~ */
  IF ~~ THEN REPLY #90041 /* ~No, but I thank you for the offer.~ */ GOTO 11
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #90042 /* ~What sort of disgusting barbarian would eat the flesh of a god?~ */ GOTO 8
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #90042 /* ~What sort of disgusting barbarian would eat the flesh of a god?~ */ EXTERN ~DORN25J~ 181
  IF ~~ THEN REPLY #90045 /* ~I hadn't planned on it.~ */ GOTO 9
END

IF ~  NumberOfTimesTalkedTo(0)
!IfValidForPartyDialogue("dorn")
~ THEN BEGIN 7 // from:
  SAY #89966 /* ~Good evening, strangers. Are you here to partake of the flesh of the divine?~ */
  IF ~~ THEN REPLY #90041 /* ~No, but I thank you for the offer.~ */ GOTO 11
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #90042 /* ~What sort of disgusting barbarian would eat the flesh of a god?~ */ GOTO 8
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #90042 /* ~What sort of disgusting barbarian would eat the flesh of a god?~ */ EXTERN ~DORN25J~ 181
  IF ~~ THEN REPLY #90045 /* ~I hadn't planned on it.~ */ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 6.1 7.1
  SAY #89969 /* ~You misunderstand. Ingesting the Silver Apples is a holy ritual.~ */
  IF ~~ THEN EXTERN ~OHDRIKKO~ 0
END

IF ~~ THEN BEGIN 9 // from: 6.3 7.3
  SAY #89972 /* ~But you must! The Silver Apples are one of the true wonders of Lunia.~ */
  IF ~~ THEN EXTERN ~OHDRIKKO~ 0
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXA25J~ 17
END

IF ~~ THEN BEGIN 10 // from:
  SAY #89977 /* ~Your humility is admirable, though I think it misplaced. The unworthy are few and far between in this place. Still, the choice is yours.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 6.0 7.0 10.0
  SAY #90119 /* ~Fare thee well, <PRO_RACE>.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #90120 /* ~Then take a bite and experience the joy for yourself.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #90125 /* ~There's no forgiveness required, <PRO_RACE>. This is Lunia.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
IfValidForPartyDialogue("dorn")
OR(2)
Global("OHD_azothet_patron","GLOBAL",1)
Global("OHD_urgothoz_patron","GLOBAL",1)
~ THEN BEGIN 14 // from:
  SAY #89966 /* ~Good evening, strangers. Are you here to partake of the flesh of the divine?~ */
  IF ~~ THEN REPLY #90041 /* ~No, but I thank you for the offer.~ */ GOTO 18
  IF ~~ THEN REPLY #90042 /* ~What sort of disgusting barbarian would eat the flesh of a god?~ */ GOTO 15
  IF ~~ THEN REPLY #90045 /* ~I hadn't planned on it.~ */ GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 14.1
  SAY #89969 /* ~You misunderstand. Ingesting the Silver Apples is a holy ritual.~ */
  IF ~~ THEN EXTERN ~OHDRIKKO~ 6
END

IF ~~ THEN BEGIN 16 // from: 14.2
  SAY #89972 /* ~But you must! The Silver Apples are one of the true wonders of Lunia.~ */
  IF ~~ THEN EXTERN ~OHDRIKKO~ 6
END

IF ~~ THEN BEGIN 17 // from:
  SAY #89977 /* ~Your humility is admirable, though I think it misplaced. The unworthy are few and far between in this place. Still, the choice is yours.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 14.0 17.0
  SAY #89981 /* ~Fare thee well, <PRO_RACE>.~ */
  IF ~~ THEN EXTERN ~DORN25J~ 187
END
