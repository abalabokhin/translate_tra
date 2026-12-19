// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FIRBAN02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FIRBAN02~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #34279 /* ~We have taken Garren's child! Now it is time for his bothersome friends to die!~ */
  IF ~~ THEN REPLY #34284 /* ~Can we not talk? Why have you stormed this peaceful home?~ */ DO ~SetGlobal("FirbanFight","GLOBAL",1)
TriggerActivation("Tran1200",TRUE)~ GOTO 1
  IF ~~ THEN REPLY #34285 /* ~What manner of bandits are you? You have orcs among your number! ~ */ DO ~SetGlobal("FirbanFight","GLOBAL",1)
TriggerActivation("Tran1200",TRUE)~ GOTO 2
  IF ~Global("FollowedGarren","GLOBAL",0)~ THEN REPLY #34286 /* ~What? Why are you here? Did that Lord Jierdan send you? I would speak with him!~ */ DO ~SetGlobal("FirbanFight","GLOBAL",1)
TriggerActivation("Tran1200",TRUE)~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #34312 /* ~To shatter the peace, to ruin your name, to torment that old fool Garren. Above all, we are to deliver a message, a message to you! A challenge is given!~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #34313 /* ~We have all that serve Lord Firkraag, regardless of race. If it serves to distract, all the better! Your destruction will continue regardless, at Firkraag's request!~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #34314 /* ~You seek Lord Firkraag? He seeks you as well, though only once you are destroyed! A challenge is issued, if you live to face it!~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 4 // from: 8.0
  SAY #34316 /* ~Lord Firkraag watches with amusement as you die a public death again and again! So much more entertaining than simple killing!~ */
  IF ~Gender(Player1,MALE)
~ THEN REPLY #34318 /* ~But what have I done to offend him? What crime could be so great?~ */ DO ~SetGlobal("Kidnap","GLOBAL",2)~ GOTO 5
  IF ~  Gender(Player1,MALE)
OR(2)
!Class(Player1,PALADIN)
Kit(Player1,Blackguard)
~ THEN REPLY #34319 /* ~I will answer his threats in kind! He cannot harm me!~ */ DO ~SetGlobal("Kidnap","GLOBAL",2)~ GOTO 6
  IF ~  !Kit(Player1,Blackguard)
Gender(Player1,MALE)
Class(Player1,PALADIN)
~ THEN REPLY #34322 /* ~I will answer his threats in kind! He cannot harm me!~ */ DO ~SetGlobal("Kidnap","GLOBAL",2)~ GOTO 7
  IF ~Gender(Player1,FEMALE)
~ THEN REPLY #34326 /* ~But what have I done to offend him? What crime could be so great?~ */ DO ~SetGlobal("Kidnap","GLOBAL",1)
~ GOTO 5
  IF ~  Gender(Player1,FEMALE)
OR(2)
!Class(Player1,PALADIN)
Kit(Player1,Blackguard)
~ THEN REPLY #34327 /* ~I will answer his threats in kind! He cannot harm me!~ */ DO ~SetGlobal("Kidnap","GLOBAL",1)~ GOTO 6
  IF ~  !Kit(Player1,Blackguard)
Gender(Player1,FEMALE)
Class(Player1,PALADIN)
~ THEN REPLY #34328 /* ~I will answer his threats in kind! He cannot harm me!~ */ DO ~SetGlobal("Kidnap","GLOBAL",1)~ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.3
  SAY #34317 /* ~That friends of yours wronged him is all that matters. The magnitude is irrelevant! Now you are destroyed, and your reputation fails! Revenge against you is revenge against those that are safe in the arms of death!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1 4.4
  SAY #34320 /* ~He already has! Your reputation is defiled, and if we kill you now, your memory will live on in shame! This is revenge against those beyond reach, against friends of yours that were enemies long past!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.2 4.5
  SAY #34321 /* ~He already has, fallen one, and he will do so again! Each strike to your reputation is revenge, revenge against those that knew you and wronged him! If we kill you, your memory will still live on in shame! Die!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 1.0 2.0 3.0
  SAY #42713 /* ~Your ruin continues with the devastation of Garren Windspear in your name. Away goes his child from under your nose, and I wonder who shall bear the blame! ~ */
  IF ~~ THEN GOTO 4
END
