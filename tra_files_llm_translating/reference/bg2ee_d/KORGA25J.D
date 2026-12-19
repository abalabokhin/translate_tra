// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KORGA25J.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KORGA25J~

IF ~~ THEN BEGIN 0 // from:
  SAY #67767 /* ~Everywhere ye go, ye find bloody do-gooders sticking thar noses in where they canna be welcome! ~ */
  IF ~~ THEN EXTERN ~SARBAR01~ 8
END

IF ~~ THEN BEGIN 1 // from:
  SAY #67768 /* ~Har! A little pickle tickle with the Sister in the back of the church, eh? Ye know what they say... nun is better! HAR! HAR! HAR!~ */
  IF ~~ THEN EXTERN ~SARBAR01~ 9
END

IF ~~ THEN BEGIN 2 // from:
  SAY #67876 /* ~Hmph. I nae see the difficulty for ye, <CHARNAME>. Take yer power... ye fought for it hard an' well enough. There be no need to give it up, and no one worth givin' it up for.~ [KORG2519] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #67878 /* ~And besides all o' that... if ye becomes a power, ye can reward us all the better for following ye about all these months. I've had enough of yer smell... ha! Some gold would be fine—indeed! Ha har har!~ [KORG2520] */
  IF ~True()~ THEN EXTERN ~FINSOL01~ 28
  IF ~IsValidForPartyDialogue("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 3
  IF ~IsValidForPartyDialog("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 11
  IF ~IsValidForPartyDialog("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 8
  IF ~IsValidForPartyDialog("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 9
  IF ~IsValidForPartyDialog("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 9
  IF ~IsValidForPartyDialogue("Valygar")
!Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 2
  IF ~IsValidForPartyDialog("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 10
  IF ~IsValidForPartyDialog("Viconia")
!Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 6
  IF ~IsValidForPartyDialog("Aerie")
!Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 7
  IF ~IsValidForPartyDialog("Jaheira")
!Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 7
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 15
  IF ~IsValidForPartyDialog("Sarevok")
!Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 2
  IF ~IsValidForPartyDialog("Sarevok")
Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 3
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 0
  IF ~IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIA25J~ 1
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERD25J~ 1
  IF ~IsValidForPartyDialog("Jan")~ THEN EXTERN ~JAN25J~ 3
  IF ~IsValidForPartyDialog("Cernd")~ THEN EXTERN ~CERND25J~ 0
  IF ~IsValidForPartyDialog("Mazzy")~ THEN EXTERN ~MAZZY25J~ 0
  IF ~IsValidForPartyDialog("Edwin")~ THEN EXTERN ~EDWIN25J~ 0
END

IF ~~ THEN BEGIN 4 // from:
  SAY #70380 /* ~The lass shoulda known better than to get between a mercenary and his coin!~ */
  IF ~~ THEN EXTERN ~AMMAYOR~ 6
  IF ~IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIA25J~ 4
END

IF ~~ THEN BEGIN 5 // from:
  SAY #70410 /* ~I've no objection to testin' me mettle against a demon prince, <CHARNAME>—though ye should make sure the reward be worth the trouble!~ */
  IF ~~ THEN EXTERN ~GORAPP1~ 11
  IF ~IsValidForPartyDialog("Cernd")~ THEN EXTERN ~CERND25J~ 4
  IF ~IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEI25J~ 24
END

IF ~~ THEN BEGIN 6 // from:
  SAY #70432 /* ~Stow it, ye runty windbag! I can't hear the dying screams of me enemies if ye're prattlin' on!~ */
  IF ~~ THEN EXTERN ~JAN25J~ 14
END

IF ~~ THEN BEGIN 7 // from:
  SAY #70472 /* ~*snort* I kin just imagine the kind o' deal yon laddie has in store for ye, <CHARNAME>. I've made a deal or two o' that sort meself.~ */
  IF ~~ THEN EXTERN ~SAREV25A~ 14
END

IF ~~ THEN BEGIN 8 // from:
  SAY #70521 /* ~So go into yon dungeon and clear it out yerselves, ye blasted sissies! What good are ye, anyway?!~ */
  IF ~~ THEN EXTERN ~GORODR1~ 12
END

IF ~~ THEN BEGIN 9 // from:
  SAY #70528 /* ~So ye sent us in to be torn t' bloody chunks?! I'm tempted to show ye how we treated yer sorry demon! <CHARNAME>, let's hack this sot apart and be done with 'em all!~ */
  IF ~~ THEN EXTERN ~GORODR1~ 36
END

IF ~~ THEN BEGIN 10 // from:
  SAY #70536 /* ~Hmph. (*grumble* *grumble*... I haven't been talked t' like I were a wee stupid babe except by the last bloke I bloody well beheaded...)~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #71307 /* ~I see violence in yer stares... go ahead and make yer move, ye greasy, grabby gits! I promise ye won't live past happy hour!~ */
  IF ~~ THEN EXTERN ~SARBUL06~ 3
END

IF ~~ THEN BEGIN 12 // from:
  SAY #71451 /* ~Look at them point-ears run! Move them gangly legs, or the soldiers are gonna get ye! HAR! HAR! HAR!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #71634 /* ~Damn right.~ */
  IF ~~ THEN EXTERN ~SARVOLO~ 9
END

IF ~~ THEN BEGIN 14 // from:
  SAY #72342 /* ~I sense the whiff o' potential profit, <CHARNAME>! Grieving mothers be a soft touch!~ */
  IF ~~ THEN EXTERN ~SARCNT01~ 10
END

IF ~~ THEN BEGIN 15 // from:
  SAY #72569 /* ~Kobolds? I can hardly even work up a sweat against those ankle-biting fleabags anymore, <CHARNAME>! But wholesale slaughter can be fun too, aye!~ */
  IF ~~ THEN EXTERN ~BAZEYE01~ 13
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 13
END

IF ~~ THEN BEGIN 16 // from:
  SAY #83020 /* ~Yer underground glows are usually white, yellow, or green. Never seen purple before. Kinda wish I wasn't seeing it now.~ */
  IF ~~ THEN EXTERN ~RASAA25J~ 109
END

IF ~  AreaCheck("OH4230")
Global("OHR_FINALE","GLOBAL",17)
~ THEN BEGIN 17 // from:
  SAY #83162 /* ~In my experience, it's better to be diggin' into a place than tryin' to dig out of it.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",18)
SetGlobalTimer("OHR_TIMER_ALORFIGHT","OH4230",15)
~ EXIT
  IF ~  IfValidForPartyDialogue("HAERDALIS")
~ THEN EXTERN ~HAERD25J~ 16
END

IF ~~ THEN BEGIN 18 // from:
  SAY #82096 /* ~And then we kill 'em!~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICON25J~ 47
END

IF ~~ THEN BEGIN 19 // from:
  SAY #82784 /* ~Aye, don't be afraid—be bloody terrified!~ */
  IF ~~ THEN EXTERN ~OHRSHANI~ 1
END

IF ~~ THEN BEGIN 20 // from:
  SAY #82790 /* ~Eat steel, y'Sharran maggot!~ */
  IF ~~ THEN EXTERN ~OHRSHANI~ 4
END

IF ~~ THEN BEGIN 21 // from:
  SAY #82805 /* ~Well, <PRO_HESHE>'s right about that.~ */
  IF ~~ THEN EXTERN ~OHRSHANI~ 5
END

IF ~~ THEN BEGIN 22 // from:
  SAY #82996 /* ~The monk's right. There's only one fit response to those trespassing in a clanhold.~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("IMOEN2")
~ THEN EXTERN ~IMOEN25J~ 35
END

IF ~~ THEN BEGIN 23 // from:
  SAY #82998 /* ~This is no trespass, girlie. Least not one worth the name.~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERA25J~ 4
END

IF ~~ THEN BEGIN 24 // from:
  SAY #82732 /* ~Aye. It's what they've done here that drives ye. Pull the other one, y'bloody hypocrite.~ */
  IF ~~ THEN EXTERN ~OHRKILLI~ 0
END

IF ~  Global("OHD_constelterject","OH5500",1)
~ THEN BEGIN 25 // from:
  SAY #89868 /* ~I'd rather jam hot pokers in my ears than listen to this righteous wailing.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_constelterject","OH5500",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXA25J~ 11
END

IF ~  Global("OHD_homeagain","OH5400",1)
~ THEN BEGIN 26 // from:
  SAY #92236 /* ~Hah! Who'd have thought a Bloodaxe would ever see the skies of Lunia? Not this dwarf, I'll tell you that much.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_homeagain","OH5400",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("jan")
~ THEN EXTERN ~JAN25J~ 22
  IF ~  IfValidForPartyDialogue("valygar")
~ THEN EXTERN ~VALYG25J~ 27
  IF ~  IfValidForPartyDialogue("nalia")
~ THEN EXTERN ~NALIA25J~ 14
  IF ~  IfValidForPartyDialogue("mazzy")
~ THEN EXTERN ~MAZZY25J~ 13
END

IF ~~ THEN BEGIN 27 // from:
  SAY #92110 /* ~I've never much favored the "leave no man behind" philosophy anyway.~ */
  IF ~~ THEN EXTERN ~OHDDIXTH~ 6
  IF ~  IfValidForPartyDialogue("neera")
~ THEN EXTERN ~NEERA25J~ 10
  IF ~  IfValidForPartyDialogue("viconia")
~ THEN EXTERN ~VICON25J~ 50
  IF ~  IfValidForPartyDialogue("minsc")
~ THEN EXTERN ~MINSC25J~ 19
  IF ~  IfValidForPartyDialogue("haerdalis")
~ THEN EXTERN ~HAERD25J~ 19
  IF ~  IfValidForPartyDialogue("edwin")
~ THEN EXTERN ~EDWIN25J~ 16
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXA25J~ 14
END

IF ~~ THEN BEGIN 28 // from:
  SAY #85377 /* ~I've seen your magic at work, girlie. You're as like to be cremated before you die as after.~ */
  IF ~~ THEN EXTERN ~NEERA25J~ 13
END

IF ~~ THEN BEGIN 29 // from:
  SAY #85379 /* ~Observant?~ */
  IF ~~ THEN EXTERN ~NEERA25J~ 14
END
