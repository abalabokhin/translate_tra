// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CLMOM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CLMOM~

IF ~NumTimesTalkedTo(0)
!Dead("cldad")
!StateCheck("cldad",STATE_SLEEPING)
!Dead("Lanie")
!StateCheck("Lanie",STATE_SLEEPING)~ THEN BEGIN 0 // from:
  SAY #27768 /* ~You! You are Talon Nirkhas, priest of Talos, are you not?!~ */
  IF ~~ THEN EXTERN ~CLDAD~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #27770 /* ~You don't remember me? We laid together an evening many moons ago. And this here is your daughter. Lanie, greet your father, darling.~ */
  IF ~~ THEN EXTERN ~CLKID~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #27773 /* ~You were deep into your cups that eve, Nirkhas. Blame me not if you have no memory of the event.~ */
  IF ~~ THEN EXTERN ~CLDAD~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #27775 /* ~I want you to take responsibility for your child, foolish man.~ */
  IF ~~ THEN EXTERN ~CLKID~ 1
END

IF ~~ THEN BEGIN 4 // from:
  SAY #27778 /* ~Hush, child!~ */
  IF ~~ THEN EXTERN ~CLDAD~ 3
END

IF ~~ THEN BEGIN 5 // from:
  SAY #27779 /* ~Heh heh... oh, nothing, Talon Nirkhas. A simple mistake, perhaps, on my part. Please do excuse me. (You are in SUCH trouble, girl!)~ */
  IF ~~ THEN EXTERN ~CLDAD~ 4
END

IF ~Gender(LastTalkedToBy,FEMALE)
~ THEN BEGIN 6 // from:
  SAY #27788 /* ~And just what are you looking at? A woman has to make a living.~ */
  IF ~~ THEN EXIT
END

IF ~Gender(LastTalkedToBy,MALE)
~ THEN BEGIN 7 // from:
  SAY #27789 /* ~You! I know you! This child here is yours! It is time that you paid your dues for your foolish behavior!~ */
  IF ~~ THEN REPLY #27790 /* ~The child is mine... like she was the cleric's? Or the gods know only how many other men's?~ */ GOTO 8
  IF ~~ THEN REPLY #27791 /* ~You'll hold your tongue, woman, or pay dearly for such slander.~ */ GOTO 9
  IF ~~ THEN REPLY #27792 /* ~She is? Er... how much do I owe you?~ */ GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 7.0 9.0
  SAY #27793 /* ~Oh, er... perhaps I was mistaken. You look very similar to another I had... spent time with. Excuse me, my lord.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.1
  SAY #27794 /* ~Hold my tongue? Hold my tongue?! How dare you treat the mother of your child in this manner! HELP! HELLLP! THIS FIENDISH BRUTE IS ATTEMPTING TO CHEAT HIS OWN BLOOD!~ */
  IF ~~ THEN REPLY #27795 /* ~You'll quit your lies, woman, or lose your tongue. Now.~ */ GOTO 8
  IF ~~ THEN REPLY #27796 /* ~Enough, woman, enough! How much coin will it take to keep you quiet?!~ */ GOTO 10
  IF ~~ THEN REPLY #27797 /* ~You can scream all you want. The child is not mine.~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 7.2 9.1
  SAY #27798 /* ~Oh, I don't know. I suppose 100 gold pieces will allow your little girl to live a half-decent life. For a while.~ */
  IF ~PartyGoldGT(99)
~ THEN REPLY #27799 /* ~Here, then. Take it and begone.~ */ DO ~TakePartyGold(100)
~ GOTO 12
  IF ~PartyGoldGT(99)
~ THEN REPLY #27800 /* ~I'll give you the money... for the little girl's sake if nothing else.~ */ DO ~TakePartyGold(100)
~ GOTO 12
  IF ~~ THEN REPLY #27802 /* ~I am afraid you're barking up the wrong tree... I do not have that to give you.~ */ GOTO 11
  IF ~~ THEN REPLY #27801 /* ~Hah! You'll not get a red copper from me, you conniving thief!~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 9.2 10.2 10.3
  SAY #27803 /* ~Hmph. Miserly bastard. Very well then, off you go.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.0 10.1
  SAY #27806 /* ~Thank you, my lord. My name, by the way, is Miranda... and this is your, um, daughter, Lanie. We appreciate your dedication to duty and will see you anon, perhaps.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
