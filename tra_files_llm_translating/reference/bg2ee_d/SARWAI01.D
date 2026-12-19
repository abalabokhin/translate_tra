// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARWAI01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARWAI01~

IF ~Global("Waitress","AR5003",0)
~ THEN BEGIN 0 // from:
  SAY #71392 /* ~Why won't those soldiers leave me alone? *sob* They must enjoy torturing us townsfolk.~ */
  IF ~~ THEN GOTO 1
  IF ~IsValidForPartyDialogue("Edwin")~ THEN EXTERN ~EDWIN25J~ 8
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #71395 /* ~I wish someone would stand up to them... but everyone's afraid of Gromnir. *sniff* I guess I'll just have to put up with it.~ */
  IF ~~ THEN EXIT
  IF ~IsValidForPartyDialogue("Minsc")~ THEN EXTERN ~MINSC25J~ 8
END

IF ~Global("Waitress","AR5003",2)~ THEN BEGIN 2 // from: 3.0 5.0
  SAY #71402 /* ~I want to thank you for what you did... it's a relief to not have to worry about those soldiers pawing at me anymore. But I better get back to work now.~ */
  IF ~~ THEN EXIT
END

IF ~Global("Waitress","AR5003",1)~ THEN BEGIN 3 // from:
  SAY #71415 /* ~Gromnir's soldiers are nothing but gutter trash! Maybe it comes from spending all that time running around the sewers.~ */
  IF ~~ THEN REPLY #71416 /* ~We're just glad to help you out, miss.~ */ GOTO 2
  IF ~~ THEN REPLY #71417 /* ~Why are Gromnir's soldiers running around the sewers?~ */ GOTO 4
  IF ~!Dead("gromnir")
~ THEN REPLY #71418 /* ~Since we helped you out, maybe you can help us get inside Gromnir's castle.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.1 3.2
  SAY #71419 /* ~All I know is a few rumors. They say Gromnir locked all the entrances to the sewers because the invaders could come in through them, but I bet you it's because you can enter the castle that way.~ */
  IF ~~ THEN DO ~SetGlobal("Waitress","AR5003",2)~ UNSOLVED_JOURNAL #73957 /* ~Dealing with Gromnir

A tavern waitress whom I rescued from some bullying soldiers mentioned that the city sewers are likely an entry into the castle. The entry to the sewers is sealed, however, and likely only Gromnir's men would know more about it.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #71732 /* ~But the sewers *are* sealed... and I have no idea how you'd be able to get down there, sorry.~ */
  IF ~~ THEN GOTO 2
END
