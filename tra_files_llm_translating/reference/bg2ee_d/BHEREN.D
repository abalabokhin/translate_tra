// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BHEREN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BHEREN~

IF ~NumTimesTalkedTo(0)
ReputationGT(LastTalkedToBy,14)
~ THEN BEGIN 0 // from:
  SAY #15132 /* ~Apparently not as much as you. Cut out the chatter, will you?~ */
  IF ~~ THEN JOURNAL #15745 /* ~Inside the drow city

I have convinced Solaufein to return to the city, leaving me to deal with the svirfneblin on my own. I am to go to the tavern in Ust Natha to meet Phaere after I am done, bringing with me the gnome patrol leader's helmet as proof of the deed.~ */ EXIT
END

IF ~NumTimesTalkedTo(0)
ReputationLT(LastTalkedToBy,15)
~ THEN BEGIN 1 // from:
  SAY #15133 /* ~I can affect my immediate future, but there are other factors in the long term.~ */
  IF ~~ THEN JOURNAL #15746 /* ~Inside the drow city

Now that the beholder is dead, Phaere and Solaufein have gone to report to the matron mothers. Phaere has commanded me to meet with her again in the tavern within three days.~ */ EXIT
END

IF ~ReputationLT(LastTalkedToBy,8)
Dead("PetrinesCat")
Global("HelpBheren","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #15134 /* ~Sir William of Thorpe~ */
  IF ~~ THEN DO ~SetGlobal("HelpBheren","GLOBAL",1)
GiveItem("CLCK01",LastTalkedToBy)
~ EXIT
END

IF ~ReputationGT(LastTalkedToBy,7)
Dead("PetrinesCat")
Global("HelpBheren","GLOBAL",0)
~ THEN BEGIN 3 // from:
  SAY #15135 /* ~We shall see when Fate plays her hand who shall be the last one standing.~ */
  IF ~~ THEN DO ~SetGlobal("HelpBheren","GLOBAL",1)
AddexperienceParty(400)
ReputationInc(-1)
~ EXIT
END

IF ~false()~ THEN BEGIN 4 // from:
  SAY #15136 /* ~Mark my words, the glorious day will come when the maligned shall have their time in the sun, and let all the world tremble at the prospect.~ */
  IF ~~ THEN EXIT
END

IF ~Global("HelpBheren","GLOBAL",1)
~ THEN BEGIN 5 // from:
  SAY #15137 /* ~Catis~ */
  IF ~~ THEN EXIT
END
