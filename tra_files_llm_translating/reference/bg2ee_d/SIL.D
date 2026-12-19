// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SIL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SIL~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #2011 /* ~Uh, the chicken?~ */
  IF ~~ THEN DO ~Shout(1)
Enemy()
~ EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #2013 /* ~Nay. Now leave me to me workin' before I paddle yer bottom.~ */
  IF ~~ THEN DO ~Shout(1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #2014 /* ~Aye, she's been hurt. Poor lass— WHERE'S THAT CURSED POTION?~ */
  IF ~~ THEN EXTERN ~CHARMC~ 0
END

IF ~~ THEN BEGIN 3 // from:
  SAY #2015 /* ~Can this hurt be healed, Gerhardt?~ */
  IF ~~ THEN EXTERN ~CHARMC~ 1
END

IF ~~ THEN BEGIN 4 // from:
  SAY #2016 /* ~Which particular potion did you need?~ */
  IF ~~ THEN EXTERN ~CHARMC~ 2
END

IF ~~ THEN BEGIN 5 // from:
  SAY #2017 /* ~Why did ye drop it?~ */
  IF ~~ THEN EXTERN ~CHARMC~ 3
END

IF ~~ THEN BEGIN 6 // from: 8.2
  SAY #2018 /* ~It burned me.~ */
  IF ~~ THEN REPLY #2019 /* ~Ye are truly a naughty child. Now piss off before I paddle yer bottom!~ */ EXIT
  IF ~~ THEN REPLY #2020 /* ~Ye've come about the girl, eh?~ */ EXIT
  IF ~~ THEN REPLY #2021 /* ~Yes. Do you know anything about her illness?~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #2023 /* ~Chicken, chicken. Yes, the chicken! Go!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #2024 /* ~ 'Tis a hurt of the mind. Only one rich in such powers can heal her.~ */
  IF ~~ THEN REPLY #2025 /* ~Investigate and destroy the cult of the eyeless

I have spoken to the avatar of a god that no longer has the faith of the guardians who live in this dungeon. He asked me to take the relic he has vowed to protect and combine it with the half that the beholder has. I may use the completed item to destroy the beholder... on several conditions. One: It can only be used once. Two: I tell his people I intend to complete the item so that it can be returned here and be destroyed fully. Three: I bring the completed rod back and instill even the briefest moment of faith in his people so the avatar might have the power to destroy the rod and end the service the guardians have been bound to.~ */ GOTO 9
  IF ~~ THEN REPLY #2027 /* ~Where can I find such a person?~ */ GOTO 11
  IF ~~ THEN REPLY #2026 /* ~What are you talking about?~ */ GOTO 6
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #2028 /* ~Investigate and destroy the cult of the eyeless

Now that I have returned with half of the rod, Sassar has told me of how to steal the other half from the beholder. The beholder lives in a great pit in the cult's temple that cannot be entered directly. I am to find a friend of Sassar's who stands near the Pit of the Faithless and, through him, gain access to a secret entrance to the pit and a niche where the beholder keeps his treasures... including the other half of the rod.~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 10 // from:
  SAY #2029 /* ~Not a potion, boorish fool. A sausage. Are you hungry? Methinks I've got some sausages under me bed.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 8.1
  SAY #2030 /* ~I'm fine, really. Do you have any idea what might be causing that little girl's illness?~ */
  IF ~~ THEN EXIT
END
