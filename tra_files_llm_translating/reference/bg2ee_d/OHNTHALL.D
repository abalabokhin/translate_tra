// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNTHALL.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNTHALL~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #99958 /* ~What?! Who are you? Where did you come from? You're after my mistress, aren't you?~ */
  IF ~~ THEN REPLY #99959 /* ~Yes. Do not attempt to hinder us. What can you tell us?~ */ GOTO 1
  IF ~~ THEN REPLY #99960 /* ~No, we are here to help her. We hear that assassins are after her.~ */ GOTO 2
  IF ~~ THEN REPLY #99961 /* ~Yes, and that means we need to keep you quiet. Sorry.~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #99962 /* ~I—I can't! I can't tell you anything.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #99963 /* ~Yes, she warned the household that assassins would soon be coming for her—assassins matching your description.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.0
  SAY #99964 /* ~Please do not kill me, though. I am just a lowly slave.~ */
  IF ~~ THEN REPLY #99965 /* ~We have no quarrel with you, only your mistress: She has killed many of our friends. Please. If you have ever known Vicross to be unjust, think of that and help us. ~ */ GOTO 4
  IF ~~ THEN REPLY #99966 /* ~You may be a lowly slave, but you can still raise an alarm. Tell us what we need to know or we will kill you.~ */ GOTO 5
  IF ~~ THEN REPLY #99967 /* ~Then we will leave you in peace and trust that you won't raise the alarm.~ */ GOTO 6
  IF ~~ THEN REPLY #99968 /* ~I am sorry. This is the only way.~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #99969 /* ~It's—it's true. She killed Izer, my husband. I have no love for her.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 3.1 4.0
  SAY #99970 /* ~Very well. Vicross is meeting with her lieutenants in the courtyard, and her other guards keep watch in the rooms around the courtyard's perimeter. If you can deal with the guards in each of these rooms first—~ */
  IF ~~ THEN REPLY #99971 /* ~I see. She will be unable to call for them, and if we deal with them quickly, they will be unable to raise an alarm themselves.~ */ GOTO 7
  IF ~~ THEN REPLY #99972 /* ~Go on.~ */ GOTO 8
  IF ~~ THEN REPLY #99973 /* ~Deal with them? How?~ */ GOTO 9
END

IF ~~ THEN BEGIN 6 // from: 3.2
  SAY #99974 /* ~Thank you, thank you! I shall remember this kindness and wait quietly in the slaves' quarters until—until whatever comes to pass.~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([600.1445])
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.0
  SAY #99975 /* ~Correct.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 5.1 9.0
  SAY #99976 /* ~They won't be able to help Vicross. If you do it fast enough, you can probably keep them from raising an alarm too.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 5.2
  SAY #99977 /* ~Coming upon them unawares and attacking swiftly.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 10 // from: 7.0 8.0
  SAY #99978 /* ~Do not worry. I will raise no alarm myself. Now I go—whichever side the gods favor, I do not want to witness the coming battle.~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([600.1445])
DestroySelf()
~ EXIT
END
