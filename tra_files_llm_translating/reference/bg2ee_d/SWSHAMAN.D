// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SWSHAMAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SWSHAMAN~

IF ~Global("StaffPipe","AR0404",1)
!PartyHasItem("MISC5T")
!Dead("swsfoll1")
!StateCheck("swsfoll1",STATE_SLEEPING)
!Dead("swsfoll2")
!StateCheck("swsfoll2",STATE_SLEEPING)
!Dead("swsfoll3")
!StateCheck("swsfoll3",STATE_SLEEPING)
!Dead("swsfoll4")
!StateCheck("swsfoll4",STATE_SLEEPING)
!Dead("swsfoll5")
!StateCheck("swsfoll5",STATE_SLEEPING)
!Dead("swsfoll6")
!StateCheck("swsfoll6",STATE_SLEEPING)~ THEN BEGIN 0 // from:
  SAY #27262 /* ~KREEEaaaghhh! Here you come to domain of Crragtail! You come for why?! Speak or fall on blades!~ */
  IF ~~ THEN REPLY #27276 /* ~What manner of creature are you? I do not often see kobolds that speak.~ */ GOTO 1
  IF ~~ THEN REPLY #27277 /* ~It doesn't matter why I have come! You will die regardless!~ */ GOTO 2
  IF ~~ THEN REPLY #27278 /* ~A voice has bid me to quest in your... great land. I am not here to hurt you.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #27279 /* ~You not know the glory of Crragtail! You stupid <PRO_RACE> of above, where sun causes rot and dryout! Down here, all is moist and soft, and good throne!~ */
  IF ~~ THEN EXTERN ~SWSFOLL1~ 0
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #27285 /* ~So you challenge might of Crragtail! You foolish! We rule beneath and above. You just not know of it yet! Follow and fight!~ */
  IF ~~ THEN EXTERN ~SWSFOLL3~ 0
END

IF ~~ THEN BEGIN 3 // from:
  SAY #27293 /* ~You not know much! Stupid from above! We hear lot talk of underdark, so we take over! This under and this dark! Now, say what you want or be fodder in stink-bed! You don't want be in stink-bed!~ */
  IF ~~ THEN EXTERN ~SWSFOLL5~ 0
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #27303 /* ~You not hurt us? I think you lie! Surface come to hunt and smack with sword and club! We go into light, and hero put smack down! Why believe? WHY?!~ */
  IF ~~ THEN EXTERN ~SWSFOLL5~ 1
END

IF ~~ THEN BEGIN 5 // from:
  SAY #27309 /* ~Staff? You want Stick of Many Foods?! You not get! You come to steal greatest treasure of Crragtail empire! Better than Throne of Comfy, or Pipe That Smell Not Quite So Much! ~ */
  IF ~~ THEN EXTERN ~SWSFOLL3~ 1
END

IF ~~ THEN BEGIN 6 // from:
  SAY #27317 /* ~That you try to buy my glory show you stupid! Stick of Many Foods keep us fed and rolling in berry, and it keep stupid follower from kill Crragtail.~ */
  IF ~~ THEN EXTERN ~SWSFOLL5~ 2
END

IF ~~ THEN BEGIN 7 // from:
  SAY #27321 /* ~No, ah, you not get glory, glory of our clan! Clan mean you guys! We get stupids from surface! We keep Stick! We rule the under and dark! You die!~ */
  IF ~~ THEN EXTERN ~SWSFOLL3~ 0
END

IF ~~ THEN BEGIN 8 // from: 10.1
  SAY #27322 /* ~You think we just give Stick of Many Foods? Stick of Many Foods feed all our realm till we sick on berry! Bounty also keep stupid follower from kill Crragtail.~ */
  IF ~~ THEN EXTERN ~SWSFOLL5~ 2
END

IF ~~ THEN BEGIN 9 // from:
  SAY #27323 /* ~Insult that you try to buy great stick! You insult all us and...~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #27324 /* ~Ehh... how much you say? What wa' dat?~ */
  IF ~~ THEN REPLY #27325 /* ~2,000 gold for the glory of your realm. ~ */ GOTO 11
  IF ~~ THEN REPLY #27326 /* ~I was taunting you. I offer nothing! You live in a fools realm!~ */ GOTO 8
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #27327 /* ~Yeah, glory, whateverrrr. Stick yours. Have funs above. ~ */
  IF ~~ THEN DO ~TakePartyGold(2000)
GiveItem("MISC5T",[PC])
~ EXTERN ~SWSFOLL3~ 2
END

IF ~~ THEN BEGIN 12 // from:
  SAY #27330 /* ~We live in sewer, stupids! Stinky not funs! You sit and have realm. Stupid number three new leader. I go beaches and golds. Bye bye.~ */
  IF ~~ THEN EXTERN ~SWSFOLL6~ 1
END

IF ~True()~ THEN BEGIN 13 // from:
  SAY #59544 /* ~Sewer is no place for you. Sewer is our place. Go now or face my wrath!~ */
  IF ~~ THEN EXIT
END
