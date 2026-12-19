// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DFISHER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DFISHER~

IF ~RandomNum(8,1)~ THEN BEGIN 0 // from:
  SAY #22513 /* ~Bah! The catch o' fish has been awful in the last few days!~ */
  IF ~!IsValidForPartyDialogue("CERND")
!IsValidForPartyDialogue("EDWIN")~ THEN EXIT
  IF ~IsValidForPartyDialogue("CERND")~ THEN EXTERN ~CERNDJ~ 95
  IF ~!IsValidForPartyDialogue("CERND")
IsValidForPartyDialogue("EDWIN")~ THEN EXTERN ~EDWINJ~ 62
END

IF ~RandomNum(8,2)~ THEN BEGIN 1 // from:
  SAY #22514 /* ~Eh? That smell ye wrinkle yer nose at be the smell o' fish, an' it's what feeds me children, that's what!~ */
  IF ~!IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("AERIE")~ THEN EXIT
  IF ~IsValidForPartyDialogue("KORGAN")~ THEN EXTERN ~KORGANJ~ 86
  IF ~!IsValidForPartyDialogue("KORGAN")
IsValidForPartyDialogue("AERIE")~ THEN EXTERN ~AERIEJ~ 79
END

IF ~RandomNum(8,3)~ THEN BEGIN 2 // from:
  SAY #22515 /* ~There be only two reasons to come to the docks. One, ye has a ship to catch or fish from. Two, ye're a no-good thief.~ */
  IF ~!IsValidForPartyDialogue("HAERDALIS")
!IsValidForPartyDialogue("ANOMEN")~ THEN EXIT
  IF ~IsValidForPartyDialogue("HAERDALIS")~ THEN EXTERN ~HAERDAJ~ 78
  IF ~!IsValidForPartyDialogue("HAERDALIS")
IsValidForPartyDialogue("ANOMEN")~ THEN EXTERN ~ANOMENJ~ 208
END

IF ~RandomNum(8,4)~ THEN BEGIN 3 // from:
  SAY #22516 /* ~Well, if that don't take all. The thieves have finally stolen me fishing boat. What in blazes am I supposed to do now?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(8,5)~ THEN BEGIN 4 // from:
  SAY #22517 /* ~Talk amongst the fishermen is that ye have t' talk to Renal the Bloodscalp if ye wants to talk to the Shadow Thieves. Better than talkin' to Mae'Var... he's a frightening one, he is.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(8,6)~ THEN BEGIN 5 // from:
  SAY #22518 /* ~I can't believe there be a nobleman walkin' plain as day by the docks. Walkin' about and hasn't been robbed, that is.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(8,7)~ THEN BEGIN 6 // from:
  SAY #22519 /* ~Saw the nobleman... what was 'is name?... Xzar? I think that be it. He was down by the docks last I saw him, looking to employ people like yourselves.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(8,8)~ THEN BEGIN 7 // from:
  SAY #22520 /* ~There be some manner of nobleman down by the docks. Can't believe he don't recoil from all the fish bein' brought in. Strange one, that.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #49190 /* ~Let an old man gripe, son. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #49192 /* ~Words don't fill the nets, missy. Thanks anyway.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #49196 /* ~Ahh, get your soft hands outta here.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #49200 /* ~That attitude will do you no good around these parts.~ */
  IF ~~ THEN EXIT
END
