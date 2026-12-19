// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DXACTILE.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DXACTILE~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #24202 /* ~I am Xactile, priestess of Sekolah and custodian of the Field of Bones. How may I serve you?~ */
  IF ~~ THEN REPLY #9759 /* ~Can you heal me?~ */ DO ~StartStore("Xactile",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #21777 /* ~What do you do here?~ */ GOTO 1
  IF ~~ THEN REPLY #2557 /* ~Can you tell me about this place?~ */ GOTO 8
  IF ~~ THEN REPLY #24206 /* ~I seek the dragon Icasaracht. Do you know where she is?~ */ GOTO 4
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.1 8.0
  SAY #24208 /* ~Those who near death come to me. I tend them to make their passing as easy and painless as possible. Once their spirit has transcended, I place their bones to rest here.~ */
  IF ~~ THEN REPLY #24209 /* ~How do you do that?~ */ GOTO 2
  IF ~~ THEN REPLY #2557 /* ~Can you tell me about this place?~ */ GOTO 8
  IF ~~ THEN REPLY #24206 /* ~I seek the dragon Icasaracht. Do you know where she is?~ */ GOTO 4
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #24213 /* ~Some I return to the sea and others are used here in the construction of this temple. All who come to me may choose one or the other.~ */
  IF ~~ THEN REPLY #24214 /* ~I notice there are more than just sahuagin bones here. Why is that?~ */ GOTO 3
  IF ~~ THEN REPLY #2557 /* ~Can you tell me about this place?~ */ GOTO 8
  IF ~~ THEN REPLY #24206 /* ~I seek the dragon Icasaracht. Do you know where she is?~ */ GOTO 4
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #24218 /* ~Icasaracht wills it so. She orders the bone scavengers to bring all the dead here. She feels it discourages intruders.~ */
  IF ~~ THEN REPLY #24219 /* ~That large skeleton over there. What can you tell me about it?~ */ GOTO 10
  IF ~~ THEN REPLY #24220 /* ~Do you know where I can find Icasaracht?~ */ GOTO 4
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3 1.2 2.2 3.1 8.1 9.1 10.0
  SAY #24222 /* ~She lies beyond the door at the rear of the temple. I must ask you not to pursue her, dry one. Leave this place in peace.~ */
  IF ~~ THEN REPLY #24223 /* ~Why do you protect her?~ */ GOTO 5
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #24225 /* ~It is not Icasaracht that I protect, but my former people. They have served her for centuries and know no other way of life. They will die rather than allow you to reach her.~ */
  IF ~~ THEN REPLY #24226 /* ~Your former people?~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #24227 /* ~My position as custodian of the Field of Bones is one of honor and loneliness. I am denied contact with the living until it is their time to pass on.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #24228 /* ~I have spent almost my entire life among the dead... I fear that I have lost whatever it once was that bound me to my people.~ */
  IF ~~ THEN REPLY #24229 /* ~Can you heal me, Xactile?~ */ DO ~StartStore("Xactile",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 0.2 1.1 2.1
  SAY #24231 /* ~This is the Field of Bones. It is a holy place to the sahuagin who live here. It is here that they come when it is their time to die.~ */
  IF ~~ THEN REPLY #21777 /* ~What do you do here?~ */ GOTO 1
  IF ~~ THEN REPLY #24206 /* ~I seek the dragon Icasaracht. Do you know where she is?~ */ GOTO 4
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 9 // from:
  SAY #24235 /* ~Again you come. How may I serve you?~ */
  IF ~~ THEN REPLY #24229 /* ~Can you heal me, Xactile?~ */ DO ~StartStore("Xactile",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #24206 /* ~I seek the dragon Icasaracht. Do you know where she is?~ */ GOTO 4
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 3.0
  SAY #24239 /* ~Some say it was Icasaracht's mate, others say it was her rival. No one knows for certain. It has been here for all time.~ */
  IF ~~ THEN REPLY #24220 /* ~Do you know where I can find Icasaracht?~ */ GOTO 4
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END
