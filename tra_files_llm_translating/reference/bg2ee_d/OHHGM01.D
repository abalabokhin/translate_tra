// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHGM01.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHGM01~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #82150 /* ~Intruders! Intruders in the crypt!~ */
  IF ~~ THEN DO ~Shout(64)
~ EXTERN ~OHHGM02~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #82389 /* ~They seek the Claw of the Black Leopard!~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #82392 /* ~Graverobbers must die!~ */
  IF ~~ THEN EXTERN ~OHHKENO~ 2
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #82409 /* ~They must be slain!~ */
  IF ~~ THEN EXTERN ~OHHKENO~ 5
END

IF ~~ THEN BEGIN 4 // from:
  SAY #82426 /* ~I'll give you a way out, you filthy dog!~ */
  IF ~~ THEN EXTERN ~OHHKENO~ 5
END

IF ~~ THEN BEGIN 5 // from:
  SAY #82429 /* ~Underdark creatures infest the crypt. Vile animals!~ */
  IF ~~ THEN EXTERN ~OHHKENO~ 6
END

IF ~~ THEN BEGIN 6 // from:
  SAY #82496 /* ~You've gone mad, Keno! You can't let them pass.~ */
  IF ~~ THEN EXTERN ~OHHKENO~ 9
END

IF ~~ THEN BEGIN 7 // from:
  SAY #82510 /* ~I've heard enough! Die!~ */
  IF ~~ THEN DO ~AddJournalEntry(84970,INFO)
ActionOverride("OHHKENO",Enemy())
Enemy()
Shout(66)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #83291 /* ~Keno, no. You cannot let them pass.~ */
  IF ~~ THEN EXTERN ~OHHKENO~ 13
END

IF ~~ THEN BEGIN 9 // from:
  SAY #83331 /* ~You fulfilled your end of your bargain with Keno. I thank you for that.~ */
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83332 /* ~I'm glad we were able to help.~ */ GOTO 10
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83332 /* ~I'm glad we were able to help.~ */ EXTERN ~HEXXATJ~ 379
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83333 /* ~Yay! We saved some brains!~ */ GOTO 10
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83333 /* ~Yay! We saved some brains!~ */ EXTERN ~HEXXATJ~ 378
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83334 /* ~And so you should. Now tell me where I can find the Claw of the Black Leopard.~ */ GOTO 10
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83334 /* ~And so you should. Now tell me where I can find the Claw of the Black Leopard.~ */ EXTERN ~HEXXATJ~ 378
END

IF ~~ THEN BEGIN 10 // from: 9.0 9.2 9.4
  SAY #83335 /* ~In his desperation, Keno made a mistake. It was not his place to grant you access to the crypt, nor is it mine. Out of respect for what you've done for us, I will allow you to leave.~ */
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #83336 /* ~You speak of respect. Have you none for your fallen commander?~ */ GOTO 12
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83337 /* ~I can live with that.~ */ EXIT
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83337 /* ~I can live with that.~ */ EXTERN ~HEXXATJ~ 380
  IF ~~ THEN REPLY #83338 /* ~I'm not going anywhere without the Black Leopard's Claw.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.3
  SAY #83342 /* ~So be it!~ */
  IF ~~ THEN DO ~AddJournalEntry(99997,INFO)
Enemy()
Shout(66)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.0
  SAY #83343 /* ~I respect Keno deeply. But I also respect the vows I took to guard this place from all who would defile it. Go now.~ */
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83344 /* ~Very well.~ */ EXIT
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83344 /* ~Very well.~ */ EXTERN ~HEXXATJ~ 380
  IF ~~ THEN REPLY #83345 /* ~I'll go when I hold the Claw, monk!~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.2
  SAY #83346 /* ~Then join the others who trespassed here in death!~ */
  IF ~~ THEN DO ~AddJournalEntry(85118,INFO)
Enemy()
Shout(66)
~ EXIT
END
