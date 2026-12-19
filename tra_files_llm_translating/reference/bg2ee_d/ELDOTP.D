// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ELDOTP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ELDOTP~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~False()~ THEN BEGIN 0 // from:
  SAY #16164 /* ~I will not trouble you. You have no need to worry.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~False()~ THEN BEGIN 1 // from:
  SAY #16165 /* ~Monster Summoning IV
(Conjuration/Summoning)

Level: 6
Range: 120 ft.
Duration: 5 rounds + 1 round/level
Casting Time: 6
Area of Effect: Special
Saving Throw: None

This spell is much like the 3rd-level monster summoning I spell, except that this spell summons 6-HD monsters. There is a 60% chance of receiving one monster and a 40% chance of receiving two monsters. These monster(s) appear within spell range and attack the caster's opponents until the spell duration expires or until they are slain. ~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~False()~ THEN BEGIN 2 // from:
  SAY #16166 /* ~Fine. I'll be going, then.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~False()~ THEN BEGIN 3 // from:
  SAY #16167 /* ~It does not. (Hurrrm.) But it does allow you to remain. (Hurrrm.)~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 9 even though they appear after this state */
~!Dead("Skie")
~ THEN BEGIN 4 // from:
  SAY #16168 /* ~(Hurrrmm... hurrm.) Nay. I do not believe you. You stink of trouble. Begone.~ */
  IF ~~ THEN REPLY #16173 /* ~You are rather unfriendly for an innkeeper. Rather odd, I should think.~ */ GOTO 6
  IF ~~ THEN REPLY #16175 /* ~No, thanks. I'll be going.~ */ GOTO 8
END

IF WEIGHT #6 /* Triggers after states #: 9 even though they appear after this state */
~Dead("Skie")
~ THEN BEGIN 5 // from:
  SAY #16169 /* ~(Hurrrrm.) You are back. I see. You wish something else?~ */
  IF ~~ THEN REPLY #16174 /* ~I've heard of slaves being moved about the slums at night... some to this tavern. Do you know anything about that?~ */ GOTO 7
  IF ~~ THEN REPLY #16176 /* ~If that is what you wish, then that is what we will do. I trust your judgment, Jaheira. You know you needn't ask me twice. Welcome back to the party, and to my side.~ */ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 4.0
  SAY #16170 /* ~Monster Summoning V
(Conjuration/Summoning)

Level: 7
Range: 120 ft.
Duration: 6 rounds + 1 round/level
Casting Time: 6
Area of Effect: Special
Saving Throw: None

Within one round of casting this spell, the wizard magically conjures 1d4 5-HD monsters. These monster(s) appear within spell range and attack the caster's opponents until the spell duration expires or until they are slain. ~ */
  IF ~~ THEN DO ~ActionOverride("Skie",JoinParty())
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.0
  SAY #16171 /* ~Yes. Let me see what services you have available.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.1 5.1
  SAY #16172 /* ~I didn't catch your name the first time. I am <GABBER>.~ */
  IF ~~ THEN DO ~ActionOverride("Skie",ChangeAIScript("",DEFAULT))
ActionOverride("Skie",LeaveParty())
ActionOverride("Skie",SetDialog("SkieP"))
~ EXIT
END

IF WEIGHT #4 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 9 // from:
  SAY #16762 /* ~Ahh, I know well the importance of this. It was I that called you.~ */
  IF ~~ THEN EXIT
END
