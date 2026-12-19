// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNSNAKE.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNSNAKE~

IF ~  NumberOfTimesTalkedTo(0)
Range("neera",45)
IfValidForPartyDialogue("neera")
~ THEN BEGIN 0 // from:
  SAY #89546 /* ~Death awaitsss, <PRO_RACE>! Death awaitsss, and I show the way.~ */
  IF ~~ THEN EXTERN ~NEERAJ~ 74
END

IF ~~ THEN BEGIN 1 // from:
  SAY #89571 /* ~Death awaitsss, and I show the way. I am no man, but the sssnake at the door of death.~ [OH89571] */
  IF ~~ THEN REPLY #89572 /* ~So you have not been transformed. There's danger ahead, you say?~ */ GOTO 3
  IF ~~ THEN REPLY #89573 /* ~What do you mean, "show the way"?~ */ GOTO 4
  IF ~~ THEN REPLY #89574 /* ~I've heard enough. Die, serpent!~ */ DO ~AddJournalEntry(89598,INFO)
ActionOverride("ohnsnake",Enemy())
~ EXIT
  IF ~~ THEN REPLY #89575 /* ~I see. Farewell.~ */ DO ~AddJournalEntry(89599,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #89576 /* ~Death awaitsss, and I show the way. ~ [OH89576] */
  IF ~~ THEN REPLY #89577 /* ~You mentioned that. Could you be more specific? What kind of death?~ */ GOTO 3
  IF ~~ THEN REPLY #89578 /* ~How do you manage that, exactly?~ */ GOTO 4
  IF ~~ THEN REPLY #89574 /* ~I've heard enough. Die, serpent!~ */ DO ~AddJournalEntry(89598,INFO)
ActionOverride("ohnsnake",Enemy())
~ EXIT
  IF ~~ THEN REPLY #89575 /* ~I see. Farewell.~ */ DO ~AddJournalEntry(89599,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.0
  SAY #89579 /* ~Death and death alone. Passs me and you will sssee.~ [OH89579] */
  IF ~~ THEN REPLY #89580 /* ~Is that a threat? ~ */ GOTO 4
  IF ~~ THEN REPLY #89581 /* ~Anything else to add?~ */ GOTO 5
  IF ~~ THEN REPLY #89582 /* ~Enough with the death chatter.~ */ GOTO 6
  IF ~~ THEN REPLY #89574 /* ~I've heard enough. Die, serpent!~ */ DO ~AddJournalEntry(89598,INFO)
ActionOverride("ohnsnake",Enemy())
~ EXIT
  IF ~~ THEN REPLY #89583 /* ~Maybe that's what I'll do, then. Farewell.~ */ DO ~AddJournalEntry(89599,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1 2.1 3.0
  SAY #89584 /* ~Death has coilsss, and sssooo do I.~ [OH89584] */
  IF ~~ THEN REPLY #89585 /* ~Do you have anything more to say?~ */ GOTO 5
  IF ~~ THEN REPLY #89582 /* ~Enough with the death chatter.~ */ GOTO 6
  IF ~~ THEN REPLY #89586 /* ~Let us test those coils, snake! Prepare to die!~ */ DO ~AddJournalEntry(89598,INFO)
ActionOverride("ohnsnake",Enemy())
~ EXIT
  IF ~~ THEN REPLY #89575 /* ~I see. Farewell.~ */ DO ~AddJournalEntry(89599,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1 4.0
  SAY #89587 /* ~The death! The death awaitsss!~ [OH89587] */
  IF ~~ THEN REPLY #89588 /* ~I'll take my chances. Farewell.~ */ DO ~AddJournalEntry(89599,INFO)
~ EXIT
  IF ~~ THEN REPLY #89589 /* ~I'll take what little you've told me into consideration. Thanks and farewell.~ */ DO ~AddJournalEntry(89599,INFO)
~ EXIT
  IF ~~ THEN REPLY #89590 /* ~You play this part well. I hope you're getting compensated with voles or small mice. Goodbye.~ */ DO ~AddJournalEntry(89599,INFO)
~ EXIT
  IF ~~ THEN REPLY #89591 /* ~You're right: Death IS waiting. Prepare to meet it, snake!~ */ DO ~AddJournalEntry(89598,INFO)
ActionOverride("ohnsnake",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.2 4.1
  SAY #89592 /* ~But there isss ssso much death to ssspeak of. Passs me and you will ssseee.~ [OH89592] */
  IF ~~ THEN REPLY #89588 /* ~I'll take my chances. Farewell.~ */ DO ~AddJournalEntry(89599,INFO)
~ EXIT
  IF ~~ THEN REPLY #89589 /* ~I'll take what little you've told me into consideration. Thanks and farewell.~ */ DO ~AddJournalEntry(89599,INFO)
~ EXIT
  IF ~~ THEN REPLY #89590 /* ~You play this part well. I hope you're getting compensated with voles or small mice. Goodbye.~ */ DO ~AddJournalEntry(89599,INFO)
~ EXIT
  IF ~~ THEN REPLY #89591 /* ~You're right: Death IS waiting. Prepare to meet it, snake!~ */ DO ~AddJournalEntry(89598,INFO)
ActionOverride("ohnsnake",Enemy())
~ EXIT
END

IF ~  !NumberOfTimesTalkedTo(0)
~ THEN BEGIN 7 // from:
  SAY #89593 /* ~SSSTAY OUT!~ [OH89593] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
OR(2)
!Range("neera",45)
!IfValidForPartyDialogue("neera")
~ THEN BEGIN 8 // from:
  SAY #89546 /* ~Death awaitsss, <PRO_RACE>! Death awaitsss, and I show the way.~ */
  IF ~~ THEN REPLY #89594 /* ~What is this?! A talking snake? Why are you here?~ */ GOTO 10
  IF ~~ THEN REPLY #89595 /* ~You speak! Are you human? Have you been transformed?~ */ GOTO 9
  IF ~~ THEN REPLY #89596 /* ~Death awaits? What do you mean?~ */ GOTO 10
  IF ~~ THEN REPLY #89597 /* ~Death may wait, but I will not. Prepare to die!~ */ DO ~AddJournalEntry(89598,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #89571 /* ~Death awaitsss, and I show the way. I am no man, but the sssnake at the door of death.~ [OH89571] */
  IF ~~ THEN REPLY #89572 /* ~So you have not been transformed. There's danger ahead, you say?~ */ GOTO 11
  IF ~~ THEN REPLY #89573 /* ~What do you mean, "show the way"?~ */ GOTO 12
  IF ~~ THEN REPLY #89574 /* ~I've heard enough. Die, serpent!~ */ DO ~AddJournalEntry(89598,INFO)
Enemy()
~ EXIT
  IF ~~ THEN REPLY #89575 /* ~I see. Farewell.~ */ DO ~AddJournalEntry(89599,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.0 8.2
  SAY #89576 /* ~Death awaitsss, and I show the way. ~ [OH89576] */
  IF ~~ THEN REPLY #89577 /* ~You mentioned that. Could you be more specific? What kind of death?~ */ GOTO 11
  IF ~~ THEN REPLY #89578 /* ~How do you manage that, exactly?~ */ GOTO 12
  IF ~~ THEN REPLY #89574 /* ~I've heard enough. Die, serpent!~ */ DO ~AddJournalEntry(89598,INFO)
Enemy()
~ EXIT
  IF ~~ THEN REPLY #89575 /* ~I see. Farewell.~ */ DO ~AddJournalEntry(89599,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.0 10.0
  SAY #89579 /* ~Death and death alone. Passs me and you will sssee.~ [OH89579] */
  IF ~~ THEN REPLY #89580 /* ~Is that a threat? ~ */ GOTO 12
  IF ~~ THEN REPLY #89581 /* ~Anything else to add?~ */ GOTO 13
  IF ~~ THEN REPLY #89582 /* ~Enough with the death chatter.~ */ GOTO 14
  IF ~~ THEN REPLY #89574 /* ~I've heard enough. Die, serpent!~ */ DO ~AddJournalEntry(89598,INFO)
Enemy()
~ EXIT
  IF ~~ THEN REPLY #89583 /* ~Maybe that's what I'll do, then. Farewell.~ */ DO ~AddJournalEntry(89599,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 9.1 10.1 11.0
  SAY #89584 /* ~Death has coilsss, and sssooo do I.~ [OH89584] */
  IF ~~ THEN REPLY #89585 /* ~Do you have anything more to say?~ */ GOTO 13
  IF ~~ THEN REPLY #89582 /* ~Enough with the death chatter.~ */ GOTO 14
  IF ~~ THEN REPLY #89586 /* ~Let us test those coils, snake! Prepare to die!~ */ DO ~AddJournalEntry(89598,INFO)
Enemy()
~ EXIT
  IF ~~ THEN REPLY #89575 /* ~I see. Farewell.~ */ DO ~AddJournalEntry(89599,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.1 12.0
  SAY #89587 /* ~The death! The death awaitsss!~ [OH89587] */
  IF ~~ THEN REPLY #89588 /* ~I'll take my chances. Farewell.~ */ DO ~AddJournalEntry(89599,INFO)
~ EXIT
  IF ~~ THEN REPLY #89589 /* ~I'll take what little you've told me into consideration. Thanks and farewell.~ */ DO ~AddJournalEntry(89599,INFO)
~ EXIT
  IF ~~ THEN REPLY #89590 /* ~You play this part well. I hope you're getting compensated with voles or small mice. Goodbye.~ */ DO ~AddJournalEntry(89599,INFO)
~ EXIT
  IF ~~ THEN REPLY #89591 /* ~You're right: Death IS waiting. Prepare to meet it, snake!~ */ DO ~AddJournalEntry(89598,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 11.2 12.1
  SAY #89592 /* ~But there isss ssso much death to ssspeak of. Passs me and you will ssseee.~ [OH89592] */
  IF ~~ THEN REPLY #89588 /* ~I'll take my chances. Farewell.~ */ DO ~AddJournalEntry(89599,INFO)
~ EXIT
  IF ~~ THEN REPLY #89589 /* ~I'll take what little you've told me into consideration. Thanks and farewell.~ */ DO ~AddJournalEntry(89599,INFO)
~ EXIT
  IF ~~ THEN REPLY #89590 /* ~You play this part well. I hope you're getting compensated with voles or small mice. Goodbye.~ */ DO ~AddJournalEntry(89599,INFO)
~ EXIT
  IF ~~ THEN REPLY #89591 /* ~You're right: Death IS waiting. Prepare to meet it, snake!~ */ DO ~AddJournalEntry(89598,INFO)
Enemy()
~ EXIT
END

IF ~  !NumberOfTimesTalkedTo(0)
~ THEN BEGIN 15 // from:
  SAY #89593 /* ~SSSTAY OUT!~ [OH89593] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
