// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DADROW21.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DADROW21~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #57447 /* ~I greet you, <MALEFEMALE>, by the Dark Mother and the pleasure her children are entitled to. Here we breathe spices of luxury and enjoy the fruits of our conquests.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #57448 /* ~I have been trained in the temples to master the arts of oiled massage and other exotic pleasures, both to repair the aura and calm the soul.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #57449 /* ~It is a lengthy process, but a night under my care is worth a fortnight of rest in the finest boudoir... if one has the time for such a diversion, of course.~ */
  IF ~  !Name("Hexxat",LastTalkedToBy)
!Name("Neera",LastTalkedToBy)
!Name("Aerie",LastTalkedToBy)
!Name("Jaheira",LastTalkedToBy)
!Name("Mazzy",LastTalkedToBy)
!Name("Rasaad",LastTalkedToBy)
Gender(LastTalkedToBy,MALE)
!InPartySlot(LastTalkedToBy,0)
!Name("Anomen",LastTalkedToBy)
!Name("Keldorn",LastTalkedToBy)
!Name("Edwin",LastTalkedToBy)
!Name("Cernd",LastTalkedToBy)
!Name("Korgan",LastTalkedToBy)
!Name("Jan",LastTalkedToBy)
!Name("Minsc",LastTalkedToBy)~ THEN REPLY #57450 /* ~I could use that kind of rest. What do I need to do?~ */ GOTO 4
  IF ~  !Name("Rasaad",LastTalkedToBy)
!Name("Anomen",LastTalkedToBy)
!Name("Keldorn",LastTalkedToBy)
!Name("Edwin",LastTalkedToBy)
!Name("Cernd",LastTalkedToBy)
!Name("Korgan",LastTalkedToBy)
!Name("Jan",LastTalkedToBy)
!Name("Minsc",LastTalkedToBy)
!Name("Hexxat",LastTalkedToBy)
!Name("Neera",LastTalkedToBy)
Gender(LastTalkedToBy,FEMALE)
!InPartySlot(LastTalkedToBy,0)
!Name("Aerie",LastTalkedToBy)
!Name("Jaheira",LastTalkedToBy)
!Name("Mazzy",LastTalkedToBy)~ THEN REPLY #57451 /* ~I might be interested in such a night, male. Show me your skills.~ */ GOTO 4
  IF ~  !InPartySlot(LastTalkedToBy,0)
Name("Neera",LastTalkedToBy)
!Global("NeeraRomanceActive","GLOBAL",1)
!Global("NeeraRomanceActive","GLOBAL",2)
~ THEN REPLY #57451 /* ~I might be interested in such a night, male. Show me your skills.~ */ GOTO 4
  IF ~  !Global("AnomenRomanceActive","GLOBAL",1)
!Global("AnomenRomanceActive","GLOBAL",2)
!Global("DornRomanceActive","GLOBAL",1)
!Global("DornRomanceActive","GLOBAL",2)
!Global("HexxatRomanceActive","GLOBAL",1)
!Global("HexxatRomanceActive","GLOBAL",2)
!Global("NeeraRomanceActive","GLOBAL",1)
!Global("NeeraRomanceActive","GLOBAL",2)
!Global("RasaadRomanceActive","GLOBAL",1)
!Global("RasaadRomanceActive","GLOBAL",2)
Gender(LastTalkedToBy,MALE)
InPartySlot(LastTalkedToBy,0)
!Global("JaheiraRomanceActive","GLOBAL",1)
!Global("JaheiraRomanceActive","GLOBAL",2)
!Global("AerieRomanceActive","GLOBAL",1)
!Global("AerieRomanceActive","GLOBAL",2)~ THEN REPLY #57452 /* ~I could use that kind of rest. What do I need to do?~ */ GOTO 4
  IF ~  !Global("AerieRomanceActive","GLOBAL",1)
!Global("AerieRomanceActive","GLOBAL",2)
!Global("DornRomanceActive","GLOBAL",1)
!Global("DornRomanceActive","GLOBAL",2)
!Global("HexxatRomanceActive","GLOBAL",1)
!Global("HexxatRomanceActive","GLOBAL",2)
!Global("NeeraRomanceActive","GLOBAL",1)
!Global("NeeraRomanceActive","GLOBAL",2)
!Global("JaheiraRomanceActive","GLOBAL",1)
!Global("JaheiraRomanceActive","GLOBAL",2)
!Global("RasaadRomanceActive","GLOBAL",1)
!Global("RasaadRomanceActive","GLOBAL",2)
Gender(LastTalkedToBy,FEMALE)
InPartySlot(LastTalkedToBy,0)
!Global("AnomenRomanceActive","GLOBAL",1)
!Global("AnomenRomanceActive","GLOBAL",2)~ THEN REPLY #57453 /* ~I might be interested in such a night, male. Show me your skills.~ */ GOTO 4
  IF ~~ THEN REPLY #57454 /* ~I don't think I'd be interested in anything like that.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.5
  SAY #57456 /* ~As you wish. The lust chambers are available to all who wish them, and all is permissible in the greater name of the Dark Mother here.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0 2.1 2.2 2.3 2.4
  SAY #57459 /* ~There are cushions aplenty here, <MALEFEMALE>. Sit and relax yourself... any friends you have can similarly be seated. I concentrate my arts on you alone, however. Come...~ */
  IF ~~ THEN DO ~ApplySpell(LastTalkedToBy,CLERIC_CURE_SERIOUS_WOUNDS)
RestParty()~ EXIT
END
