// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MTOB2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MTOB2~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7503 /* ~Your ignorance seems voluntary, woodwalker. Conversation is not only the vehicle of thought, it is a tremendous and efficient instrument in thinking.~ */
  IF ~~ THEN REPLY #7508 /* ~At least I don't find it necessary to have others write my life for me or have its mundane plot plagiarized from common sources.~ */ GOTO 1
  IF ~~ THEN REPLY #7509 /* ~As an actor, it is mandatory to be able to express and convey emotion, not be emotional. As for your inastute observation, a critic is a legless man who teaches running to the fleet of foot.~ [HAERDA66] */ GOTO 2
  IF ~~ THEN REPLY #7510 /* ~Aerie, I've noticed the unfortunate fact that you live by one of the great lessons of history that nothing is often a good thing to do and a clever thing to say.~ [EDWIN62] */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7504 /* ~Aim your words elsewhere, mage; I don't know why you've targeted me, but I won't take your bait today.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7505 /* ~It is as I have always thought; I can neither appreciate nor understand the mind of a mage, especially one so fond of his own voice.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7506 /* ~Then what's your excuse for that steady stream of mindless pollution you call talking, Edwin? ~ */
  IF ~~ THEN EXIT
END

IF ~True()
~ THEN BEGIN 4 // from:
  SAY #7507 /* ~Bard, my considered and correct opinion of actors is this: You are irresponsible, irrational, and incapable of adult emotion without first reducing it to some banal personal, material, or sexual credo.~ [EDWIN60] */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #7511 /* ~Ruffle your feathers? Just clipping your wings to ensure you remain obsequious to your vastly superiors, my little chickadee.~ */
  IF ~~ THEN DO ~GivePartyGold(1)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #9180 /* ~You're an odd little fellow, Korgan. I'm not quite sure what to make of you and your chagrins.~ */
  IF ~~ THEN EXIT
END
