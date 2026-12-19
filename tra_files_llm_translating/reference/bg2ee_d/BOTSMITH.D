// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BOTSMITH.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BOTSMITH~

IF ~  Global("TalkedToBotsmith","GLOBAL",0)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 0 // from:
  SAY #66536 /* ~Err, uh... hullo!~ [BOTSM01] */
  IF ~~ THEN REPLY #66537 /* ~And what are you supposed to be?~ */ DO ~SetGlobal("TalkedToBotsmith","GLOBAL",1)
~ GOTO 146
  IF ~~ THEN REPLY #66538 /* ~Hello yourself.~ */ DO ~SetGlobal("TalkedToBotsmith","GLOBAL",1)
~ GOTO 146
  IF ~~ THEN REPLY #72881 /* ~Another demon? You shall die, fiend!~ */ DO ~SetGlobal("TalkedToBotsmith","GLOBAL",1)
~ GOTO 147
END

IF ~~ THEN BEGIN 1 // from: 148.0
  SAY #66551 /* ~Yes, oh yes! Call on me you may. Use my recipes for you will— I—I make the shiny ones. Have not done this for some time, no... no new master have I.~ [BOTSM17] */
  IF ~~ THEN GOTO 2
END

IF ~  Global("TalkedToBotsmith","GLOBAL",1)
Global("ItemMaker","GLOBAL",0)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 2 // from: 1.0
  SAY #66553 /* ~Cespenar gladly serve the great one! Cespenar make good butler, yes? Would you like me to make you shiny ones? I have many recipes!~ [BOTSM02] */
  IF ~~ THEN REPLY #66554 /* ~Uhhh... sure. Go ahead and show me what you can do.~ */ GOTO 4
  IF ~~ THEN REPLY #66555 /* ~All right. Just don't destroy anything.~ */ GOTO 4
  IF ~~ THEN REPLY #66556 /* ~No, not right now. Go back to doing whatever it was... you do.~ */ GOTO 3
  IF ~~ THEN REPLY #72897 /* ~Do you have a list of your... recipes? It might make this easier.~ */ GOTO 151
END

IF ~~ THEN BEGIN 3 // from: 2.2 151.2
  SAY #66557 /* ~All right. I will make the shiny ones for you later. Cespenar go back to cleaning and findings the recipes, oh yes!~ [BOTSM18] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0 2.1 151.0 151.1
  SAY #66558 /* ~Ooo! Needs must I look through your belongings? Match them to recipes, must I? Let me see...~ [BOTSM19] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
  IF ~  PartyHasItem("quiver05")
~ THEN GOTO 93
  IF ~  PartyHasItem("slng08")
~ THEN GOTO 90
  IF ~  PartyHasItem("xbow15")
PartyHasItem("compon10")
~ THEN GOTO 87
  IF ~  PartyHasItem("quiver01")
~ THEN GOTO 83
  IF ~  PartyHasItem("compon10")
~ THEN GOTO 77
  IF ~  PartyHasItem("hamm10")
~ THEN GOTO 73
  IF ~  OR(2)
PartyHasItem("blun14")
PartyHasItem("blun30c")
~ THEN GOTO 68
  IF ~  PartyHasItem("blun28")
~ THEN GOTO 64
  IF ~  PartyHasItem("blun26")
~ THEN GOTO 60
  IF ~  PartyHasItem("sw1h70")
~ THEN GOTO 56
  IF ~  PartyHasItem("sw1h68")
~ THEN GOTO 52
  IF ~  PartyHasItem("halb10")
~ THEN GOTO 48
  IF ~  PartyHasItem("staf21")
~ THEN GOTO 44
  IF ~  PartyHasItem("ax1h14")
~ THEN GOTO 40
  IF ~  OR(2)
PartyHasItem("dagg23")
PartyHasItem("sper11")
~ THEN GOTO 36
  IF ~  PartyHasItem("dagg21")
~ THEN GOTO 32
  IF ~  PartyHasItem("sw2h10")
~ THEN GOTO 28
  IF ~  PartyHasItem("sw2h17")
~ THEN GOTO 24
  IF ~  PartyHasItem("sw1h64")
~ THEN GOTO 20
  IF ~  PartyHasItem("sw1h62")
~ THEN GOTO 16
  IF ~  PartyHasItem("sw1h60")
~ THEN GOTO 12
  IF ~  PartyHasItem("sw1h58")
~ THEN GOTO 6
  IF ~  PartyHasItem("ohdscale")
~ THEN GOTO 156
END

IF ~~ THEN BEGIN 5 // from: 4.0 9.0 15.0 19.0 23.0 27.0 31.0 35.0 39.0 43.0 47.0 51.0 55.0 59.0 63.0 67.0 72.0 76.0 82.0 86.0 89.0 92.0 96.0 100.0 105.0 109.0 115.0 119.0 122.0 126.0 130.0 162.0
  SAY #66560 /* ~Hmm. Nope. Nope! I sees nothing more that matches with my recipes. No more shiny ones. Oh well. Back to cleaning, I guesses.~ [BOTSM20] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.34 162.34
  SAY #66590 /* ~Ooo! Is nice sword, maybe...~ [BOTSM21] */
  IF ~  !PartyHasItem("compon15")
~ THEN GOTO 7
  IF ~  PartyHasItem("compon15")
~ THEN GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #66591 /* ~Has recipe for Sword of Mask, I do. Needing Heart of the Damned, though, oh yes. No idea where to find one, though.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #66593 /* ~Has recipe for Sword of Mask, I do. Is combined with Heart of the Damned. That and 5,000 gp and I will do it for you. Want you that?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66594 /* ~I don't have that much money.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66595 /* ~Sure... put them together.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",1)
TakePartyGold(5000)
TakePartyItemNum("sw1h58",1)
TakePartyItemNum("compon15",1)
DestroyItem("sw1h58")
DestroyItem("compon15")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66597 /* ~No, not really. Is there anything else?~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 7.0 8.2
  SAY #66599 /* ~I keep lookings. You has lots of stuff, you do. Pack rat, you is. You going to Hell!~ [BOTSM22] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
  IF ~  PartyHasItem("quiver05")
~ THEN GOTO 93
  IF ~  PartyHasItem("slng08")
~ THEN GOTO 90
  IF ~  PartyHasItem("xbow15")
PartyHasItem("compon10")
~ THEN GOTO 87
  IF ~  PartyHasItem("quiver01")
~ THEN GOTO 83
  IF ~  PartyHasItem("compon10")
~ THEN GOTO 77
  IF ~  PartyHasItem("hamm10")
~ THEN GOTO 73
  IF ~  OR(2)
PartyHasItem("blun14")
PartyHasItem("blun30c")
~ THEN GOTO 68
  IF ~  PartyHasItem("blun28")
~ THEN GOTO 64
  IF ~  PartyHasItem("blun26")
~ THEN GOTO 60
  IF ~  PartyHasItem("sw1h70")
~ THEN GOTO 56
  IF ~  PartyHasItem("sw1h68")
~ THEN GOTO 52
  IF ~  PartyHasItem("halb10")
~ THEN GOTO 48
  IF ~  PartyHasItem("staf21")
~ THEN GOTO 44
  IF ~  PartyHasItem("ax1h14")
~ THEN GOTO 40
  IF ~  OR(2)
PartyHasItem("dagg23")
PartyHasItem("sper11")
~ THEN GOTO 36
  IF ~  PartyHasItem("dagg21")
~ THEN GOTO 32
  IF ~  PartyHasItem("sw2h10")
~ THEN GOTO 28
  IF ~  PartyHasItem("sw2h17")
~ THEN GOTO 24
  IF ~  PartyHasItem("sw1h64")
~ THEN GOTO 20
  IF ~  PartyHasItem("sw1h62")
~ THEN GOTO 16
  IF ~  PartyHasItem("sw1h60")
~ THEN GOTO 12
END

IF ~~ THEN BEGIN 10 // from: 8.0 14.0 18.0 22.0 26.0 30.0 34.0 38.0 42.0 46.0 50.0 54.0 58.0 62.0 66.0 70.0 71.0 75.0 79.0 80.0 81.0 85.0 88.0 91.0 95.0 102.0 103.0 104.0 112.0 113.0 114.0 118.0 121.0 125.0 129.0 133.0 137.0 141.0 145.0 153.0 160.0
  SAY #66601 /* ~Hm! All recipes I make needs gold, they do. Base of recipes. You have no gold—I can do nothing! Come back when richer you are, okay?~ [BOTSM23] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 8.1 14.1 18.1 22.1 26.1 30.1 34.1 38.1 42.1 46.1 50.1 54.1 58.1 62.1 66.1 70.1 71.1 75.1 79.1 79.2 80.1 81.1 85.1 88.1 91.1 95.1 99.1 102.1 103.1 104.1 104.2 108.1 112.1 113.1 114.1 118.1 121.1 125.1 129.1 133.1 137.1 141.1 145.1 153.1 160.1
  SAY #66602 /* ~Okay... stands back, then. Never use this recipe before... coulds be messy...~ [BOTSM24] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("cutsmith")
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 4.33 9.33 162.33
  SAY #66603 /* ~Ah? Sword that burns? Hm! Have cream for that.~ [BOTSM25] */
  IF ~  !PartyHasItem("compon01")
~ THEN GOTO 13
  IF ~  PartyHasItem("compon01")
~ THEN GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #66604 /* ~You has flaming sword of Angurvadal. Needs liquid mercury and maybe, oh, 10,000 gp. If you gets all that, I has really good recipe.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 14 // from: 12.1
  SAY #66605 /* ~You has flaming sword of Angurvadal. If I takes liquid mercury there and maybe 10,000 gp... I has good recipe. You wants me to make it?~ */
  IF ~  PartyGoldLT(10000)
~ THEN REPLY #66606 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(9999)
~ THEN REPLY #66607 /* ~Sure, put them together.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",2)
TakePartyGold(10000)
TakePartyItemNum("sw1h60",1)
DestroyItem("sw1h60")
TakePartyItemNum("compon01",1)
DestroyItem("compon01")
DestroyGold(10000)
~ GOTO 11
  IF ~~ THEN REPLY #66608 /* ~No. What else?~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 13.0 14.2
  SAY #66609 /* ~I keep lookings. You shoulds maybe clean pack more often.~ [BOTSM26] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
  IF ~  PartyHasItem("quiver05")
~ THEN GOTO 93
  IF ~  PartyHasItem("slng08")
~ THEN GOTO 90
  IF ~  PartyHasItem("xbow15")
PartyHasItem("compon10")
~ THEN GOTO 87
  IF ~  PartyHasItem("quiver01")
~ THEN GOTO 83
  IF ~  PartyHasItem("compon10")
~ THEN GOTO 77
  IF ~  PartyHasItem("hamm10")
~ THEN GOTO 73
  IF ~  OR(2)
PartyHasItem("blun14")
PartyHasItem("blun30c")
~ THEN GOTO 68
  IF ~  PartyHasItem("blun28")
~ THEN GOTO 64
  IF ~  PartyHasItem("blun26")
~ THEN GOTO 60
  IF ~  PartyHasItem("sw1h70")
~ THEN GOTO 56
  IF ~  PartyHasItem("sw1h68")
~ THEN GOTO 52
  IF ~  PartyHasItem("halb10")
~ THEN GOTO 48
  IF ~  PartyHasItem("staf21")
~ THEN GOTO 44
  IF ~  PartyHasItem("ax1h14")
~ THEN GOTO 40
  IF ~  OR(2)
PartyHasItem("dagg23")
PartyHasItem("sper11")
~ THEN GOTO 36
  IF ~  PartyHasItem("dagg21")
~ THEN GOTO 32
  IF ~  PartyHasItem("sw2h10")
~ THEN GOTO 28
  IF ~  PartyHasItem("sw2h17")
~ THEN GOTO 24
  IF ~  PartyHasItem("sw1h64")
~ THEN GOTO 20
  IF ~  PartyHasItem("sw1h62")
~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 4.32 9.32 15.32 162.32
  SAY #66610 /* ~Mm. Cool bastard sword, oh yes! Why bastard, you think? No parent?~ [BOTSM27] */
  IF ~  !PartyHasItem("compon03")
~ THEN GOTO 17
  IF ~  PartyHasItem("compon03")
~ THEN GOTO 18
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #66611 /* ~Anyway... Foebane sword need Fflar's scabbard. Get that, I adds lots powers, okay?~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 18 // from: 16.1
  SAY #66612 /* ~Anyway... you has Foebane sword, and you has Fflar's scabbard. I put together, add 5,000 gp, recipe adds lots power. You want that?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66613 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66616 /* ~Sure... let's do it.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",3)
TakePartyGold(5000)
TakePartyItemNum("sw1h62",1)
DestroyItem("sw1h62")
TakePartyItemNum("compon03",1)
DestroyItem("compon03")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66617 /* ~No. What else?~ */ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 17.0 18.2
  SAY #66620 /* ~Mm. Back to rummagings in stinky backpack.~ [BOTSM28] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
  IF ~  PartyHasItem("quiver03")
~ THEN GOTO 93
  IF ~  PartyHasItem("slng08")
~ THEN GOTO 90
  IF ~  PartyHasItem("xbow15")
PartyHasItem("compon10")
~ THEN GOTO 87
  IF ~  PartyHasItem("quiver01")
~ THEN GOTO 83
  IF ~  PartyHasItem("compon10")
~ THEN GOTO 77
  IF ~  PartyHasItem("hamm10")
~ THEN GOTO 73
  IF ~  OR(2)
PartyHasItem("blun14")
PartyHasItem("blun30c")
~ THEN GOTO 68
  IF ~  PartyHasItem("blun28")
~ THEN GOTO 64
  IF ~  PartyHasItem("blun26")
~ THEN GOTO 60
  IF ~  PartyHasItem("sw1h70")
~ THEN GOTO 56
  IF ~  PartyHasItem("sw1h68")
~ THEN GOTO 52
  IF ~  PartyHasItem("halb10")
~ THEN GOTO 48
  IF ~  PartyHasItem("staf21")
~ THEN GOTO 44
  IF ~  PartyHasItem("ax1h14")
~ THEN GOTO 40
  IF ~  OR(2)
PartyHasItem("dagg23")
PartyHasItem("sper11")
~ THEN GOTO 36
  IF ~  PartyHasItem("dagg21")
~ THEN GOTO 32
  IF ~  PartyHasItem("sw2h10")
~ THEN GOTO 28
  IF ~  PartyHasItem("sw2h17")
~ THEN GOTO 24
  IF ~  PartyHasItem("sw1h64")
~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 4.31 9.31 15.31 19.31 162.31
  SAY #66621 /* ~You has holy sword, does you? Hell isn't place for you, maybe, eh?~ [BOTSM29] */
  IF ~  !PartyHasItem("compon02")
~ THEN GOTO 21
  IF ~  PartyHasItem("compon02")
~ THEN GOTO 22
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #66622 /* ~I could makes Purifier holy sword better, oh yes. You needs to find pommel jewel... Eye of Tyr. Then I makes better.~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 20.1
  SAY #66623 /* ~I could makes Purifier holy sword better. You has Eye of Tyr... I adds pommel jewel and 5,000 gp and makes better, okay?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66624 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66625 /* ~Okay, let's see what it does.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",4)
TakePartyGold(5000)
TakePartyItemNum("sw1h64",1)
DestroyItem("sw1h64")
TakePartyItemNum("compon02",1)
DestroyItem("compon02")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66626 /* ~No. What else?~ */ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 21.0 22.2
  SAY #66627 /* ~I keeps looking through undies, then.~ [BOTSM30] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
  IF ~  PartyHasItem("quiver05")
~ THEN GOTO 93
  IF ~  PartyHasItem("slng08")
~ THEN GOTO 90
  IF ~  PartyHasItem("xbow15")
PartyHasItem("compon10")
~ THEN GOTO 87
  IF ~  PartyHasItem("quiver01")
~ THEN GOTO 83
  IF ~  PartyHasItem("compon10")
~ THEN GOTO 77
  IF ~  PartyHasItem("hamm10")
~ THEN GOTO 73
  IF ~  OR(2)
PartyHasItem("blun14")
PartyHasItem("blun30c")
~ THEN GOTO 68
  IF ~  PartyHasItem("blun28")
~ THEN GOTO 64
  IF ~  PartyHasItem("blun26")
~ THEN GOTO 60
  IF ~  PartyHasItem("sw1h70")
~ THEN GOTO 56
  IF ~  PartyHasItem("sw1h68")
~ THEN GOTO 52
  IF ~  PartyHasItem("halb10")
~ THEN GOTO 48
  IF ~  PartyHasItem("staf21")
~ THEN GOTO 44
  IF ~  PartyHasItem("ax1h14")
~ THEN GOTO 40
  IF ~  OR(2)
PartyHasItem("dagg23")
PartyHasItem("sper11")
~ THEN GOTO 36
  IF ~  PartyHasItem("dagg21")
~ THEN GOTO 32
  IF ~  PartyHasItem("sw2h10")
~ THEN GOTO 28
  IF ~  PartyHasItem("sw2h17")
~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 4.30 9.30 15.30 19.30 23.30 162.30
  SAY #66630 /* ~Ooo... what a big sword you has...~ [BOTSM31] */
  IF ~  !PartyHasItem("compon15")
~ THEN GOTO 25
  IF ~  PartyHasItem("compon15")
~ THEN GOTO 26
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #66631 /* ~You has Sword of Grief... I coulds give it more powers, I could, if you had Heart of the Damned. I has good recipe.~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 26 // from: 24.1
  SAY #66632 /* ~You has Sword of Grief... and you has Heart of the Damned and 5,000 gp maybe. I knows recipe... add life-draining powers, oh yes. You want me to make shiny one?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66633 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66634 /* ~Sure, let's see what you make of it.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",5)
TakePartyGold(5000)
TakePartyItemNum("sw2h17",1)
DestroyItem("sw2h17")
TakePartyItemNum("compon15",1)
DestroyItem("compon15")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66635 /* ~No. What else?~ */ GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 25.0 26.2
  SAY #66636 /* ~I keeps looking. You gots candy, maybe?~ [BOTSM32] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
  IF ~  PartyHasItem("quiver05")
~ THEN GOTO 93
  IF ~  PartyHasItem("slng08")
~ THEN GOTO 90
  IF ~  PartyHasItem("xbow15")
PartyHasItem("compon10")
~ THEN GOTO 87
  IF ~  PartyHasItem("quiver01")
~ THEN GOTO 83
  IF ~  PartyHasItem("compon10")
~ THEN GOTO 77
  IF ~  PartyHasItem("hamm10")
~ THEN GOTO 73
  IF ~  OR(2)
PartyHasItem("blun14")
PartyHasItem("blun30c")
~ THEN GOTO 68
  IF ~  PartyHasItem("blun28")
~ THEN GOTO 64
  IF ~  PartyHasItem("blun26")
~ THEN GOTO 60
  IF ~  PartyHasItem("sw1h70")
~ THEN GOTO 56
  IF ~  PartyHasItem("sw1h68")
~ THEN GOTO 52
  IF ~  PartyHasItem("halb10")
~ THEN GOTO 48
  IF ~  PartyHasItem("staf21")
~ THEN GOTO 44
  IF ~  PartyHasItem("ax1h14")
~ THEN GOTO 40
  IF ~  OR(2)
PartyHasItem("dagg23")
PartyHasItem("sper11")
~ THEN GOTO 36
  IF ~  PartyHasItem("dagg21")
~ THEN GOTO 32
  IF ~  PartyHasItem("sw2h10")
~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 4.29 9.29 15.29 19.29 23.29 27.29 162.29
  SAY #66637 /* ~Ooooo... holy avenger sword, huh? Nice.~ [BOTSM33] */
  IF ~  !PartyHasItem("compon02")
~ THEN GOTO 29
  IF ~  PartyHasItem("compon02")
~ THEN GOTO 30
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #66638 /* ~There is pommel jewel called Eye of Tyr... you finds it, and I can use recipe on Holy Avenger, oh yes. But you no has it right now, so oh well.~ */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 30 // from: 28.1
  SAY #66639 /* ~I can combines pommel jewel, Eye of Tyr, with Holy Avenger and 5,000 gp... makes it better I could. Good recipe. You want?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66640 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66641 /* ~Sure, let's see what you make.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",6)
TakePartyGold(5000)
TakePartyItemNum("sw2h10",1)
DestroyItem("sw2h10")
TakePartyItemNum("compon02",1)
DestroyItem("compon02")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66642 /* ~No. What else?~ */ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 29.0 30.2
  SAY #66643 /* ~Okaaaay. I keeps looking through stuff.~ [BOTSM34] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
  IF ~  PartyHasItem("quiver05")
~ THEN GOTO 93
  IF ~  PartyHasItem("slng08")
~ THEN GOTO 90
  IF ~  PartyHasItem("xbow15")
PartyHasItem("compon10")
~ THEN GOTO 87
  IF ~  PartyHasItem("quiver01")
~ THEN GOTO 83
  IF ~  PartyHasItem("compon10")
~ THEN GOTO 77
  IF ~  PartyHasItem("hamm10")
~ THEN GOTO 73
  IF ~  OR(2)
PartyHasItem("blun14")
PartyHasItem("blun30c")
~ THEN GOTO 68
  IF ~  PartyHasItem("blun28")
~ THEN GOTO 64
  IF ~  PartyHasItem("blun26")
~ THEN GOTO 60
  IF ~  PartyHasItem("sw1h70")
~ THEN GOTO 56
  IF ~  PartyHasItem("sw1h68")
~ THEN GOTO 52
  IF ~  PartyHasItem("halb10")
~ THEN GOTO 48
  IF ~  PartyHasItem("staf21")
~ THEN GOTO 44
  IF ~  PartyHasItem("ax1h14")
~ THEN GOTO 40
  IF ~  OR(2)
PartyHasItem("dagg23")
PartyHasItem("sper11")
~ THEN GOTO 36
  IF ~  PartyHasItem("dagg21")
~ THEN GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 4.28 9.28 15.28 19.28 23.28 27.28 31.28 162.28
  SAY #66645 /* ~Hmm. Bhaal had one of these. Used to pick teeth lots. No manners, he.~ [BOTSM35] */
  IF ~  NumItemsPartyLT("misc41",5)
~ THEN GOTO 33
  IF ~  NumItemsPartyGT("misc41",4)
~ THEN GOTO 34
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #66646 /* ~You has Dagger of the Star, oh yes. If you gets five star sapphires, I can makes it so much better. But you needs five, remembers that. Five.~ */
  IF ~~ THEN GOTO 35
END

IF ~~ THEN BEGIN 34 // from: 32.1
  SAY #66647 /* ~You has Dagger of the Star... and five star sapphires! Ooo! With 5,000 gp I coulds make it better! You wants this?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66648 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66649 /* ~Sure, let's see what it does.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",7)
TakePartyGold(5000)
TakePartyItemNum("dagg21",1)
DestroyItem("dagg21")
TakePartyItemNum("misc41",5)
DestroyItem("misc41")
DestroyItem("misc41")
DestroyItem("misc41")
DestroyItem("misc41")
DestroyItem("misc41")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66650 /* ~No. What else?~ */ GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 33.0 34.2
  SAY #66651 /* ~If I falls in backpack, fishes me out, okay?~ [BOTSM36] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
  IF ~  PartyHasItem("quiver05")
~ THEN GOTO 93
  IF ~  PartyHasItem("slng08")
~ THEN GOTO 90
  IF ~  PartyHasItem("xbow15")
PartyHasItem("compon10")
~ THEN GOTO 87
  IF ~  PartyHasItem("quiver01")
~ THEN GOTO 83
  IF ~  PartyHasItem("compon10")
~ THEN GOTO 77
  IF ~  PartyHasItem("hamm10")
~ THEN GOTO 73
  IF ~  OR(2)
PartyHasItem("blun14")
PartyHasItem("blun30c")
~ THEN GOTO 68
  IF ~  PartyHasItem("blun28")
~ THEN GOTO 64
  IF ~  PartyHasItem("blun26")
~ THEN GOTO 60
  IF ~  PartyHasItem("sw1h70")
~ THEN GOTO 56
  IF ~  PartyHasItem("sw1h68")
~ THEN GOTO 52
  IF ~  PartyHasItem("halb10")
~ THEN GOTO 48
  IF ~  PartyHasItem("staf21")
~ THEN GOTO 44
  IF ~  PartyHasItem("ax1h14")
~ THEN GOTO 40
  IF ~  OR(2)
PartyHasItem("dagg23")
PartyHasItem("sper11")
~ THEN GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 4.27 9.27 15.27 19.27 23.27 27.27 31.27 35.27 162.27
  SAY #66656 /* ~Oooo... what's this? Sharp!~ [BOTSM37] */
  IF ~  OR(2)
!PartyHasItem("dagg23")
!PartyHasItem("sper11")
~ THEN GOTO 37
  IF ~  PartyHasItem("dagg23")
PartyHasItem("sper11")
~ THEN GOTO 38
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #66657 /* ~Hmmm... hmm. Ummm. If you gets both Ixil's Spike AND Ixil's Nail... one a daggers, one a spears... then I puts them together. They meant to be together, oh yes.~ */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 38 // from: 36.1
  SAY #66660 /* ~Hmmm... hmm. Ummm. Oooo... you has BOTH Ixil's Spike and Ixil's Nail. They meant to go together. 5,000 gp and I do, you want?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66662 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66664 /* ~Sure, do it.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",8)
TakePartyGold(5000)
TakePartyItemNum("dagg23",1)
DestroyItem("dagg23")
TakePartyItemNum("sper11",1)
DestroyItem("sper11")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66665 /* ~No. What else?~ */ GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 37.0 38.2
  SAY #66666 /* ~I keeps looking. You has lots here...~ [BOTSM38] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
  IF ~  PartyHasItem("quiver05")
~ THEN GOTO 93
  IF ~  PartyHasItem("slng08")
~ THEN GOTO 90
  IF ~  PartyHasItem("xbow15")
PartyHasItem("compon10")
~ THEN GOTO 87
  IF ~  PartyHasItem("quiver01")
~ THEN GOTO 83
  IF ~  PartyHasItem("compon10")
~ THEN GOTO 77
  IF ~  PartyHasItem("hamm10")
~ THEN GOTO 73
  IF ~  OR(2)
PartyHasItem("blun14")
PartyHasItem("blun30c")
~ THEN GOTO 68
  IF ~  PartyHasItem("blun28")
~ THEN GOTO 64
  IF ~  PartyHasItem("blun26")
~ THEN GOTO 60
  IF ~  PartyHasItem("sw1h70")
~ THEN GOTO 56
  IF ~  PartyHasItem("sw1h68")
~ THEN GOTO 52
  IF ~  PartyHasItem("halb10")
~ THEN GOTO 48
  IF ~  PartyHasItem("staf21")
~ THEN GOTO 44
  IF ~  PartyHasItem("ax1h14")
~ THEN GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 4.26 9.26 15.26 19.26 23.26 27.26 31.26 35.26 39.26 162.26
  SAY #66671 /* ~Ooo, nice axe! Lops off heads like nobody's business! I like it!~ [BOTSM39] */
  IF ~  !PartyHasItem("compon04")
~ THEN GOTO 41
  IF ~  PartyHasItem("compon04")
~ THEN GOTO 42
END

IF ~~ THEN BEGIN 41 // from: 40.0
  SAY #66672 /* ~If you finds balor's claw, me can makes Axe of the Unyielding. Good recipe. Well... good recipe IF you has claw.~ */
  IF ~~ THEN GOTO 43
END

IF ~~ THEN BEGIN 42 // from: 40.1
  SAY #66673 /* ~You has balor's claw... and you has Axe of the Unyielding. Hmmm. Me has good good recipe. With 5,000 gp, me make axe that lops off heads. You wants?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66675 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66676 /* ~Sure, do it.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",9)
TakePartyGold(5000)
TakePartyItemNum("ax1h14",1)
DestroyItem("ax1h14")
TakePartyItemNum("compon04",1)
DestroyItem("compon04")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66677 /* ~No. What else?~ */ GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 41.0 42.2
  SAY #66674 /* ~I keeps looking, but me getting pretty hungry now.~ [BOTSM40] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
  IF ~  PartyHasItem("quiver05")
~ THEN GOTO 93
  IF ~  PartyHasItem("slng08")
~ THEN GOTO 90
  IF ~  PartyHasItem("xbow15")
PartyHasItem("compon10")
~ THEN GOTO 87
  IF ~  PartyHasItem("quiver01")
~ THEN GOTO 83
  IF ~  PartyHasItem("compon10")
~ THEN GOTO 77
  IF ~  PartyHasItem("hamm10")
~ THEN GOTO 73
  IF ~  OR(2)
PartyHasItem("blun14")
PartyHasItem("blun30c")
~ THEN GOTO 68
  IF ~  PartyHasItem("blun28")
~ THEN GOTO 64
  IF ~  PartyHasItem("blun26")
~ THEN GOTO 60
  IF ~  PartyHasItem("sw1h70")
~ THEN GOTO 56
  IF ~  PartyHasItem("sw1h68")
~ THEN GOTO 52
  IF ~  PartyHasItem("halb10")
~ THEN GOTO 48
  IF ~  PartyHasItem("staf21")
~ THEN GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 4.25 9.25 15.25 19.25 23.25 27.25 31.25 35.25 39.25 43.25 162.25
  SAY #66679 /* ~Is good staff, very firm, very strong. Makes for a good SWACK IN THE HEAD! KA-POWWW!~ [BOTSM41] */
  IF ~  !PartyHasItem("compon05")
~ THEN GOTO 45
  IF ~  PartyHasItem("compon05")
~ THEN GOTO 46
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #66686 /* ~You has Roranach's Horn, maybe? No? If you gets it, I has recipe for Staff of the Ram.~ */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 46 // from: 44.1
  SAY #66691 /* ~You has Staff of the Ram... 5,000 gp and the Roranach's Horn and upgrades it I can. Would you like?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66696 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66698 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",10)
TakePartyGold(5000)
TakePartyItemNum("staf21",1)
DestroyItem("staf21")
TakePartyItemNum("compon05",1)
DestroyItem("compon05")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66699 /* ~No. What else?~ */ GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 45.0 46.2
  SAY #66701 /* ~You demanding, you is. Remind me of Bhaal on mornings after big drinking binge, maybe...~ [BOTSM42] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
  IF ~  PartyHasItem("quiver05")
~ THEN GOTO 93
  IF ~  PartyHasItem("slng08")
~ THEN GOTO 90
  IF ~  PartyHasItem("xbow15")
PartyHasItem("compon10")
~ THEN GOTO 87
  IF ~  PartyHasItem("quiver01")
~ THEN GOTO 83
  IF ~  PartyHasItem("compon10")
~ THEN GOTO 77
  IF ~  PartyHasItem("hamm10")
~ THEN GOTO 73
  IF ~  OR(2)
PartyHasItem("blun14")
PartyHasItem("blun30c")
~ THEN GOTO 68
  IF ~  PartyHasItem("blun28")
~ THEN GOTO 64
  IF ~  PartyHasItem("blun26")
~ THEN GOTO 60
  IF ~  PartyHasItem("sw1h70")
~ THEN GOTO 56
  IF ~  PartyHasItem("sw1h68")
~ THEN GOTO 52
  IF ~  PartyHasItem("halb10")
~ THEN GOTO 48
END

IF ~~ THEN BEGIN 48 // from: 4.24 9.24 15.24 19.24 23.24 27.24 31.24 35.24 39.24 43.24 47.24 162.24
  SAY #66702 /* ~Oooo... big weapon, this. You overcompensating, maybe?~ [BOTSM43] */
  IF ~  !PartyHasItem("staf23")
~ THEN GOTO 49
  IF ~  PartyHasItem("staf23")
~ THEN GOTO 50
END

IF ~~ THEN BEGIN 49 // from: 48.0
  SAY #66703 /* ~Ravager is nice halberd. Very nice. If you finds Serpent Shaft, I makes even nicer! Good recipe!~ */
  IF ~~ THEN GOTO 51
END

IF ~~ THEN BEGIN 50 // from: 48.1
  SAY #66704 /* ~Ravager is nice halberd, oh yes. You has Serpent Shaft too... With 5,000 gp, I combines them and makes Ravager even nicer! You want?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66705 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66706 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",11)
TakePartyGold(5000)
TakePartyItemNum("halb10",1)
DestroyItem("halb10")
TakePartyItemNum("staf23",1)
DestroyItem("staf23")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66707 /* ~No. What else?~ */ GOTO 51
END

IF ~~ THEN BEGIN 51 // from: 49.0 50.2
  SAY #66708 /* ~I keep lookings in backpack. Coulds get lost in here... maybe you shoulds get me a candle. Or maybe a parakeet in cage... ugh, smelly...!~ [BOTSM44] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
  IF ~  PartyHasItem("quiver05")
~ THEN GOTO 93
  IF ~  PartyHasItem("slng08")
~ THEN GOTO 90
  IF ~  PartyHasItem("xbow15")
PartyHasItem("compon10")
~ THEN GOTO 87
  IF ~  PartyHasItem("quiver01")
~ THEN GOTO 83
  IF ~  PartyHasItem("compon10")
~ THEN GOTO 77
  IF ~  PartyHasItem("hamm10")
~ THEN GOTO 73
  IF ~  OR(2)
PartyHasItem("blun14")
PartyHasItem("blun30c")
~ THEN GOTO 68
  IF ~  PartyHasItem("blun28")
~ THEN GOTO 64
  IF ~  PartyHasItem("blun26")
~ THEN GOTO 60
  IF ~  PartyHasItem("sw1h70")
~ THEN GOTO 56
  IF ~  PartyHasItem("sw1h68")
~ THEN GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 4.23 9.23 15.23 19.23 23.23 27.23 31.23 35.23 39.23 43.23 47.23 51.23 162.23
  SAY #66709 /* ~Ooo! Turmish forging is such nice work. MAH-velous. Just MAH-velous.~ [BOTSM45] */
  IF ~  !PartyHasItem("compon06")
~ THEN GOTO 53
  IF ~  PartyHasItem("compon06")
~ THEN GOTO 54
END

IF ~~ THEN BEGIN 53 // from: 52.0
  SAY #66710 /* ~You has scimitar... Spectral Brand. Me has old, old recipe... if you finds Skull of the Lich, me makes it SOOO much better, oh yes.~ */
  IF ~~ THEN GOTO 55
END

IF ~~ THEN BEGIN 54 // from: 52.1
  SAY #66711 /* ~You has scimitar... Spectral Brand. Me has old, old recipe... adds Skull of the Lich and 5,000 gp and it is SOOOO much better. You want?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66712 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66713 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",12)
TakePartyGold(5000)
TakePartyItemNum("sw1h68",1)
DestroyItem("sw1h68")
TakePartyItemNum("compon06",1)
DestroyItem("compon06")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66714 /* ~No. What else?~ */ GOTO 55
END

IF ~~ THEN BEGIN 55 // from: 53.0 54.2
  SAY #66715 /* ~I keeps on lookin', like a wiiiilld ranger. Woahhhh...~ [BOTSM46] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
  IF ~  PartyHasItem("quiver05")
~ THEN GOTO 93
  IF ~  PartyHasItem("slng08")
~ THEN GOTO 90
  IF ~  PartyHasItem("xbow15")
PartyHasItem("compon10")
~ THEN GOTO 87
  IF ~  PartyHasItem("quiver01")
~ THEN GOTO 83
  IF ~  PartyHasItem("compon10")
~ THEN GOTO 77
  IF ~  PartyHasItem("hamm10")
~ THEN GOTO 73
  IF ~  OR(2)
PartyHasItem("blun14")
PartyHasItem("blun30c")
~ THEN GOTO 68
  IF ~  PartyHasItem("blun28")
~ THEN GOTO 64
  IF ~  PartyHasItem("blun26")
~ THEN GOTO 60
  IF ~  PartyHasItem("sw1h70")
~ THEN GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 4.22 9.22 15.22 19.22 23.22 27.22 31.22 35.22 39.22 43.22 47.22 51.22 55.22 162.22
  SAY #66716 /* ~*snicker* Hindo's Doom! Can you say it? Hindo's DOOOOOM...~ [BOTSM47] */
  IF ~  !PartyHasItem("compon07")
~ THEN GOTO 57
  IF ~  PartyHasItem("compon07")
~ THEN GOTO 58
END

IF ~~ THEN BEGIN 57 // from: 56.0
  SAY #66717 /* ~Anyway, if you finds Hindo's hand, I can makes katana better. You really have to wonders what happened to Hindo, hey?~ */
  IF ~~ THEN GOTO 59
END

IF ~~ THEN BEGIN 58 // from: 56.1
  SAY #66718 /* ~Anyway, since you has Hindo's hand, I can adds it to Hindo's Doom with 5,000 gp. Good resistances, nice recipe. You want?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66719 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66720 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",13)
TakePartyGold(5000)
TakePartyItemNum("sw1h70",1)
DestroyItem("sw1h70")
TakePartyItemNum("compon07",1)
DestroyItem("compon07")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66721 /* ~No. What else?~ */ GOTO 59
END

IF ~~ THEN BEGIN 59 // from: 57.0 58.2
  SAY #66722 /* ~I'm just a slaaaave, workin', slaaaavin' awaaaaay... oo, nice boots...~ [BOTSM48] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
  IF ~  PartyHasItem("quiver05")
~ THEN GOTO 93
  IF ~  PartyHasItem("slng08")
~ THEN GOTO 90
  IF ~  PartyHasItem("xbow15")
PartyHasItem("compon10")
~ THEN GOTO 87
  IF ~  PartyHasItem("quiver01")
~ THEN GOTO 83
  IF ~  PartyHasItem("compon10")
~ THEN GOTO 77
  IF ~  PartyHasItem("hamm10")
~ THEN GOTO 73
  IF ~  OR(2)
PartyHasItem("blun14")
PartyHasItem("blun30c")
~ THEN GOTO 68
  IF ~  PartyHasItem("blun28")
~ THEN GOTO 64
  IF ~  PartyHasItem("blun26")
~ THEN GOTO 60
END

IF ~~ THEN BEGIN 60 // from: 4.21 9.21 15.21 19.21 23.21 27.21 31.21 35.21 39.21 43.21 47.21 51.21 55.21 59.21 162.21
  SAY #66749 /* ~What's this? Oh... one hot club. POW, straight to the moon!~ [BOTSM49] */
  IF ~  !PartyHasItem("ring02")
~ THEN GOTO 61
  IF ~  PartyHasItem("ring02")
~ THEN GOTO 62
END

IF ~~ THEN BEGIN 61 // from: 60.0
  SAY #66750 /* ~There be a ways to make Club of Detonation more powerful. Just needs ring of fire resistance, is all. Heh heh... don'tcha just love this club? Boom!~ */
  IF ~~ THEN GOTO 63
END

IF ~~ THEN BEGIN 62 // from: 60.1
  SAY #66751 /* ~Love the club! Goes BOOM, it does! Make bigger boom, maybe, if I adds ring of fire resistance and 5,000 gp. You wants me to do that?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66752 /* ~I don't have enough gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66753 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",14)
TakePartyGold(5000)
TakePartyItemNum("blun26",1)
DestroyItem("blun26")
TakePartyItemNum("ring02",1)
DestroyItem("ring02")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66754 /* ~No. What else?~ */ GOTO 63
END

IF ~~ THEN BEGIN 63 // from: 61.0 62.2
  SAY #66755 /* ~What else? What else? What else?~ [BOTSM50] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
  IF ~  PartyHasItem("quiver05")
~ THEN GOTO 93
  IF ~  PartyHasItem("slng08")
~ THEN GOTO 90
  IF ~  PartyHasItem("xbow15")
PartyHasItem("compon10")
~ THEN GOTO 87
  IF ~  PartyHasItem("quiver01")
~ THEN GOTO 83
  IF ~  PartyHasItem("compon10")
~ THEN GOTO 77
  IF ~  PartyHasItem("hamm10")
~ THEN GOTO 73
  IF ~  OR(2)
PartyHasItem("blun14")
PartyHasItem("blun30c")
~ THEN GOTO 68
  IF ~  PartyHasItem("blun28")
~ THEN GOTO 64
END

IF ~~ THEN BEGIN 64 // from: 4.20 9.20 15.20 19.20 23.20 27.20 31.20 35.20 39.20 43.20 47.20 51.20 55.20 59.20 63.20 162.20
  SAY #66756 /* ~Mmm... a mace from the skies? Hit you on the head and leave lump, maybe?~ [BOTSM51] */
  IF ~  !PartyHasItem("compon08")
~ THEN GOTO 65
  IF ~  PartyHasItem("compon08")
~ THEN GOTO 66
END

IF ~~ THEN BEGIN 65 // from: 64.0
  SAY #66757 /* ~I cans upgrade your Storm Star, but I needs starfall ore. Or, at least, this is what the recipe says, okay?~ */
  IF ~~ THEN GOTO 67
END

IF ~~ THEN BEGIN 66 // from: 64.1
  SAY #66758 /* ~You has starfall ore... I can uses it and 5,000 gp to make your Storm Star much better, oh yes. You wants that?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66759 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66760 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",15)
TakePartyGold(5000)
TakePartyItemNum("blun28",1)
DestroyItem("blun28")
TakePartyItemNum("compon08",1)
DestroyItem("compon08")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66761 /* ~No. What else?~ */ GOTO 67
END

IF ~~ THEN BEGIN 67 // from: 65.0 66.2
  SAY #66762 /* ~Well, I keep on lookin'. What else I gots to do? Cut toenails? Wallpaper challenge rooms?~ [BOTSM52] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
  IF ~  PartyHasItem("quiver05")
~ THEN GOTO 93
  IF ~  PartyHasItem("slng08")
~ THEN GOTO 90
  IF ~  PartyHasItem("xbow15")
PartyHasItem("compon10")
~ THEN GOTO 87
  IF ~  PartyHasItem("quiver01")
~ THEN GOTO 83
  IF ~  PartyHasItem("compon10")
~ THEN GOTO 77
  IF ~  PartyHasItem("hamm10")
~ THEN GOTO 73
  IF ~  OR(2)
PartyHasItem("blun14")
PartyHasItem("blun30c")
~ THEN GOTO 68
END

IF ~~ THEN BEGIN 68 // from: 4.19 9.19 15.19 19.19 23.19 27.19 31.19 35.19 39.19 43.19 47.19 51.19 55.19 59.19 63.19 67.19 162.19
  SAY #66763 /* ~Aaah, the flail of many heads, it is. Ouch! Ooo, wrong head.~ [BOTSM53] */
  IF ~  PartyHasItem("blun14")
!PartyHasItem("blun30a")
~ THEN GOTO 69
  IF ~  PartyHasItem("blun14")
PartyHasItem("blun30a")
~ THEN GOTO 70
  IF ~  PartyHasItem("blun30c")
PartyHasItem("blun30b")
~ THEN GOTO 71
  IF ~  PartyHasItem("blun30c")
!PartyHasItem("blun30b")
~ THEN GOTO 69
END

IF ~~ THEN BEGIN 69 // from: 68.0 68.3
  SAY #66764 /* ~I knows recipes for two heads for Flail of Ages. First, you adds poison head... then you adds electricity head. Only recipes I have, sorry.~ */
  IF ~~ THEN GOTO 72
END

IF ~~ THEN BEGIN 70 // from: 68.1
  SAY #66765 /* ~You gots three heads there... I can adds poison heads to it. So four heads, you know? 5,000 gp and I can do it. You wants?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66768 /* ~I don't have that much money.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66769 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",16)
TakePartyGold(5000)
TakePartyItemNum("blun14",1)
DestroyItem("blun14")
TakePartyItemNum("blun30a",1)
DestroyItem("blun30a")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66770 /* ~No. What else?~ */ GOTO 72
END

IF ~~ THEN BEGIN 71 // from: 68.2
  SAY #66766 /* ~Ooo! You gots four heads, and I can add the final head. Real shocker, that one. 5,000 gp and I do it okay. You want?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66771 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66772 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",17)
TakePartyGold(5000)
TakePartyItemNum("blun30c",1)
DestroyItem("blun30c")
TakePartyItemNum("blun30b",1)
DestroyItem("blun30b")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66773 /* ~No. What else?~ */ GOTO 72
END

IF ~~ THEN BEGIN 72 // from: 69.0 70.2 71.2
  SAY #66767 /* ~You sure you not just want dump everything out? Easier that way...~ [BOTSM54] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
  IF ~  PartyHasItem("quiver05")
~ THEN GOTO 93
  IF ~  PartyHasItem("slng08")
~ THEN GOTO 90
  IF ~  PartyHasItem("xbow15")
PartyHasItem("compon10")
~ THEN GOTO 87
  IF ~  PartyHasItem("quiver01")
~ THEN GOTO 83
  IF ~  PartyHasItem("compon10")
~ THEN GOTO 77
  IF ~  PartyHasItem("hamm10")
~ THEN GOTO 73
END

IF ~~ THEN BEGIN 73 // from: 4.18 9.18 15.18 19.18 23.18 27.18 31.18 35.18 39.18 43.18 47.18 51.18 55.18 59.18 63.18 67.18 72.18 162.18
  SAY #66774 /* ~Mmm. What's this? You gots hammer? Bhaal once drop hammer on big godly toe. Jump around and swear for days, he did. Kicked poor me all the way to Baator. Very bad week, that.~ [BOTSM55] */
  IF ~  !PartyHasItem("compon09")
~ THEN GOTO 74
  IF ~  PartyHasItem("compon09")
~ THEN GOTO 75
END

IF ~~ THEN BEGIN 74 // from: 73.0
  SAY #66775 /* ~You has nice Runehammer. Find another rune, and maybe I coulds add it onto hammer. Maybe not... have to find recipe. Dog ate it, I thinks.~ */
  IF ~~ THEN GOTO 76
END

IF ~~ THEN BEGIN 75 // from: 73.1
  SAY #66776 /* ~Okay... you has Runehammer, and you has rune of Clangeddin. I can adds them together for 5,000 gp if you wants.~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66777 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66778 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",18)
TakePartyGold(5000)
TakePartyItemNum("hamm10",1)
DestroyItem("hamm10")
TakePartyItemNum("compon09",1)
DestroyItem("compon09")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66779 /* ~No. What else?~ */ GOTO 76
END

IF ~~ THEN BEGIN 76 // from: 74.0 75.2
  SAY #66780 /* ~Maybe you gots some bows in here... or armor... yeah, armor...~ [BOTSM56] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
  IF ~  PartyHasItem("quiver05")
~ THEN GOTO 93
  IF ~  PartyHasItem("slng08")
~ THEN GOTO 90
  IF ~  PartyHasItem("xbow15")
PartyHasItem("compon10")
~ THEN GOTO 87
  IF ~  PartyHasItem("quiver01")
~ THEN GOTO 83
  IF ~  PartyHasItem("compon10")
~ THEN GOTO 77
END

IF ~~ THEN BEGIN 77 // from: 4.17 9.17 15.17 19.17 23.17 27.17 31.17 35.17 39.17 43.17 47.17 51.17 55.17 59.17 63.17 67.17 72.17 76.17 162.17
  SAY #66781 /* ~Eh? String? Ooo, good string, it is! Like string when you tie shoelaces together, but better!~ [BOTSM57] */
  IF ~  !PartyHasItem("bow20")
!PartyHasItem("bow22")
~ THEN GOTO 78
  IF ~  PartyHasItem("bow20")
PartyHasItem("bow22")
~ THEN GOTO 79
  IF ~  PartyHasItem("bow20")
!PartyHasItem("bow22")
~ THEN GOTO 80
  IF ~  !PartyHasItem("bow20")
PartyHasItem("bow22")
~ THEN GOTO 81
END

IF ~~ THEN BEGIN 78 // from: 77.0
  SAY #66782 /* ~You has Bowstring of Gond! If you has Darkfire Bow, maybe, or Taralash... I has recipes for both, I do, oh yes! Finds one and I go make shiny, okay?~ */
  IF ~~ THEN GOTO 82
END

IF ~~ THEN BEGIN 79 // from: 77.1
  SAY #66783 /* ~You has Bowstring of Gond... I can adds with 5,000 gp to Darkfire Bow and Taralash. Both you have, only one I make better. You want me to fix one?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66784 /* ~I don't have enough gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66785 /* ~Use it on the Darkfire Bow.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",19)
TakePartyGold(5000)
TakePartyItemNum("compon10",1)
DestroyItem("compon10")
TakePartyItemNum("bow20",1)
DestroyItem("bow20")
DestroyGold(5000)
~ GOTO 11
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66786 /* ~Use it on Taralash.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",20)
TakePartyGold(5000)
TakePartyItemNum("compon10",1)
DestroyItem("compon10")
TakePartyItemNum("bow22",1)
DestroyItem("bow22")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66787 /* ~No. What else?~ */ GOTO 82
END

IF ~~ THEN BEGIN 80 // from: 77.2
  SAY #66788 /* ~You has Bowstring of Gond. Famous bowyer. I can adds to Darkfire Bow with 5,000 gp, if you likes. Wants me to do?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66790 /* ~I don't have enough gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66792 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",19)
TakePartyGold(5000)
TakePartyItemNum("compon10",1)
DestroyItem("compon10")
TakePartyItemNum("bow20",1)
DestroyItem("bow20")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66794 /* ~No. What else?~ */ GOTO 82
END

IF ~~ THEN BEGIN 81 // from: 77.3
  SAY #66789 /* ~You has Bowstring of Gond. Famous bowyer. I can adds to Taralash with 5,000 gp, if you likes. Wants me to do?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66791 /* ~I don't have enough gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66793 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",20)
TakePartyGold(5000)
TakePartyItemNum("compon10",1)
DestroyItem("compon10")
TakePartyItemNum("bow22",1)
DestroyItem("bow22")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66795 /* ~No. What else?~ */ GOTO 82
END

IF ~~ THEN BEGIN 82 // from: 78.0 79.3 80.2 81.2
  SAY #66796 /* ~*sigh* This coulds take all day...~ [BOTSM58] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
  IF ~  PartyHasItem("quiver05")
~ THEN GOTO 93
  IF ~  PartyHasItem("slng08")
~ THEN GOTO 90
  IF ~  PartyHasItem("xbow15")
PartyHasItem("compon10")
~ THEN GOTO 87
  IF ~  PartyHasItem("quiver01")
~ THEN GOTO 83
END

IF ~~ THEN BEGIN 83 // from: 4.16 9.16 15.16 19.16 23.16 27.16 31.16 35.16 39.16 43.16 47.16 51.16 55.16 59.16 63.16 67.16 72.16 76.16 82.16 162.16
  SAY #66797 /* ~Oooo... is very nice quiver, it is. Pretty colors.~ [BOTSM59] */
  IF ~  !PartyHasItem("misc45")
~ THEN GOTO 84
  IF ~  PartyHasItem("misc45")
~ THEN GOTO 85
END

IF ~~ THEN BEGIN 84 // from: 83.0
  SAY #66798 /* ~If you finds rogue stone, I has recipe for Quiver of Plenty. Make better arrows.~ */
  IF ~~ THEN GOTO 86
END

IF ~~ THEN BEGIN 85 // from: 83.1
  SAY #66799 /* ~You has rogue stone and Quiver of Plenty. Add 10,000 gp, and I has recipe to make better arrows. You wants?~ */
  IF ~  PartyGoldLT(10000)
~ THEN REPLY #66800 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(9999)
~ THEN REPLY #66801 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",21)
TakePartyGold(10000)
TakePartyItemNum("quiver01",1)
DestroyItem("quiver01")
TakePartyItemNum("misc45",1)
DestroyItem("misc45")
DestroyGold(10000)
~ GOTO 11
  IF ~~ THEN REPLY #66802 /* ~No. What else?~ */ GOTO 86
END

IF ~~ THEN BEGIN 86 // from: 84.0 85.2
  SAY #66803 /* ~There something else here? Hmm... old rations? Do you clean pack sometimes or just pretend?~ [BOTSM60] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
  IF ~  PartyHasItem("quiver05")
~ THEN GOTO 93
  IF ~  PartyHasItem("slng08")
~ THEN GOTO 90
  IF ~  PartyHasItem("xbow15")
PartyHasItem("compon10")
~ THEN GOTO 87
END

IF ~~ THEN BEGIN 87 // from: 4.15 9.15 15.15 19.15 23.15 27.15 31.15 35.15 39.15 43.15 47.15 51.15 55.15 59.15 63.15 67.15 72.15 76.15 82.15 86.15 162.15
  SAY #66855 /* ~Hmm... maybe could uses that string again. Not thinks of this one.~ [BOTSM61] */
  IF ~~ THEN GOTO 88
END

IF ~~ THEN BEGIN 88 // from: 87.0
  SAY #66856 /* ~You has Firetooth crossbow, I sees. With Bowstring of Gond and 5,000 gp, I could makes it better. Not much, but is just a stupid crossbow after all. You wants?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66860 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66862 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",22)
TakePartyGold(5000)
TakePartyItemNum("xbow15",1)
DestroyItem("xbow15")
TakePartyItemNum("compon10",1)
DestroyItem("compon10")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66863 /* ~No. What else?~ */ GOTO 89
END

IF ~~ THEN BEGIN 89 // from: 88.2
  SAY #66858 /* ~Fine, fine. Haves it your way. I goes back to digging through backpacks. Cespenar have no life anyway. Not even cute imp girlfriend.~ [BOTSM62] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
  IF ~  PartyHasItem("quiver05")
~ THEN GOTO 93
  IF ~  PartyHasItem("slng08")
~ THEN GOTO 90
END

IF ~~ THEN BEGIN 90 // from: 4.14 9.14 15.14 19.14 23.14 27.14 31.14 35.14 39.14 43.14 47.14 51.14 55.14 59.14 63.14 67.14 72.14 76.14 82.14 86.14 89.14 162.14
  SAY #66870 /* ~What? You uses sling? What is you, a big sissy?~ [BOTSM63] */
  IF ~~ THEN GOTO 91
END

IF ~~ THEN BEGIN 91 // from: 90.0
  SAY #66871 /* ~Hmph. Well, I haves a recipe for Erinne Sling, anyways. Imagine that. All you needs is 5,000 gp, and I can go and make sling better. As good as slings get, anyhow.~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66872 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66873 /* ~All right, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",23)
TakePartyGold(5000)
TakePartyItemNum("slng08",1)
DestroyItem("slng08")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66874 /* ~No. What else?~ */ GOTO 92
END

IF ~~ THEN BEGIN 92 // from: 91.2
  SAY #66876 /* ~You just needs gold for that, and you wants to pass it up? Hookay, is your game, I supposes.~ [BOTSM64] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
  IF ~  PartyHasItem("quiver05")
~ THEN GOTO 93
END

IF ~~ THEN BEGIN 93 // from: 4.13 9.13 15.13 19.13 23.13 27.13 31.13 35.13 39.13 43.13 47.13 51.13 55.13 59.13 63.13 67.13 72.13 76.13 82.13 86.13 89.13 92.13 162.13
  SAY #66888 /* ~Eh? Bag of rocks? What do you do with so many rocks? Need for head?~ [BOTSM65] */
  IF ~  !PartyHasItem("misc44")
~ THEN GOTO 94
  IF ~  PartyHasItem("misc44")
~ THEN GOTO 95
END

IF ~~ THEN BEGIN 94 // from: 93.0
  SAY #66889 /* ~Oh... is bag of bullets. I get. You finds king's tear gem, maybe, and I can makes better. Right now, is just bag of rocks still.~ */
  IF ~~ THEN GOTO 96
END

IF ~~ THEN BEGIN 95 // from: 93.1
  SAY #66890 /* ~Oh... is bag of bullets. I get. I gots recipe... king's tear and 10,000 gp... I can makes bag much better. You wants?~ */
  IF ~  PartyGoldLT(10000)
~ THEN REPLY #66891 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(9999)
~ THEN REPLY #66892 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",24)
TakePartyGold(10000)
TakePartyItemNum("quiver05",1)
DestroyItem("quiver05")
TakePartyItemNum("misc44",1)
DestroyItem("misc44")
DestroyGold(10000)
~ GOTO 11
  IF ~~ THEN REPLY #66893 /* ~No. What else?~ */ GOTO 96
END

IF ~~ THEN BEGIN 96 // from: 94.0 95.2
  SAY #66894 /* ~You not got better things to do than watch me search your bags? Like quest, maybe?~ [BOTSM66] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
END

IF ~~ THEN BEGIN 97 // from: 4.12 9.12 15.12 19.12 23.12 27.12 31.12 35.12 39.12 43.12 47.12 51.12 55.12 59.12 63.12 67.12 72.12 76.12 82.12 86.12 89.12 92.12 96.12 162.12
  SAY #66896 /* ~Ooo... you like this one, maybe...? Like a little smack on the tush, huh? Heh heh...~ [BOTSM67] */
  IF ~  !PartyHasItem("scrl6t")
~ THEN GOTO 98
  IF ~  PartyHasItem("scrl6t")
~ THEN GOTO 99
END

IF ~~ THEN BEGIN 98 // from: 97.0
  SAY #66897 /* ~You gots bladesinger chain mail, I sees. Elven chain? If you gets scroll for protection from normal weapons and LOTS of gold, I can makes even better! Impressive, huh? But you don't gots right now.~ */
  IF ~~ THEN GOTO 100
END

IF ~~ THEN BEGIN 99 // from: 97.1
  SAY #66898 /* ~You gots bladesinger chain mail, I sees. Elven chain? I have recipes that makes even better, I do. I uses your scroll protection from normal weapons and 40,000 gp. You wants?~ */
  IF ~  PartyGoldLT(40000)
~ THEN REPLY #66900 /* ~I don't have that much gold.~ */ GOTO 100
  IF ~  PartyGoldGT(39999)
~ THEN REPLY #66901 /* ~Sure, do it.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",25)
TakePartyGold(40000)
TakePartyItemNum("chan16",1)
DestroyItem("chan16")
TakePartyItemNum("scrl6t",1)
DestroyItem("scrl6t")
DestroyGold(40000)
~ GOTO 11
  IF ~~ THEN REPLY #66902 /* ~No. What else?~ */ GOTO 100
END

IF ~~ THEN BEGIN 100 // from: 98.0 99.0 99.2
  SAY #66899 /* ~Okays, I keep lookin'... what is this? Stale cookie? *crunch* *crunch* Ugggh... that is no cookie!~ [BOTSM68] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
END

IF ~~ THEN BEGIN 101 // from: 4.11 9.11 15.11 19.11 23.11 27.11 31.11 35.11 39.11 43.11 47.11 51.11 55.11 59.11 63.11 67.11 72.11 76.11 82.11 86.11 89.11 92.11 96.11 100.11 162.11
  SAY #66903 /* ~..eww... eugh... What is bad smell? You been killing dragons?~ [BOTSM69] */
  IF ~  PartyHasItem("compon18")
!PartyHasItem("compon19")
~ THEN GOTO 102
  IF ~  !PartyHasItem("compon18")
PartyHasItem("compon19")
~ THEN GOTO 103
  IF ~  PartyHasItem("compon18")
PartyHasItem("compon19")
~ THEN GOTO 104
  IF ~  PartyHasItem("scaleb")
~ THEN GOTO 153
END

IF ~~ THEN BEGIN 102 // from: 101.0
  SAY #66904 /* ~Oh, is white dragon scales, is it? I make good scale armor, protect you from cold maybe. 5,000 gp only, you wants?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66908 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66909 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",26)
TakePartyGold(5000)
TakePartyItemNum("compon18",1)
DestroyItem("compon18")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66910 /* ~No. What else?~ */ GOTO 105
END

IF ~~ THEN BEGIN 103 // from: 101.1
  SAY #66905 /* ~Oh, is blue dragon scales. Stinky. I make good plate armor, though... very light, very shiny. 5,000 gp... you wants?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66911 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66912 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",27)
TakePartyGold(5000)
TakePartyItemNum("compon19",1)
DestroyItem("compon19")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66913 /* ~No. What else?~ */ GOTO 105
END

IF ~~ THEN BEGIN 104 // from: 101.2
  SAY #66906 /* ~You gots... what?... blue and white scales. Yick, stinky. I can makes white dragon scale armor and, ummm, blue dragon plate mail. 5,000 gp each, ups to you.~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66914 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66915 /* ~Make the white dragon scale armor.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",26)
TakePartyGold(5000)
TakePartyItemNum("compon18",1)
DestroyItem("compon18")
DestroyGold(5000)
~ GOTO 11
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66916 /* ~Make the blue dragon plate mail.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",27)
TakePartyGold(5000)
TakePartyItemNum("compon19",1)
DestroyItem("compon19")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66917 /* ~Neither of them. What else?~ */ GOTO 105
END

IF ~~ THEN BEGIN 105 // from: 102.2 103.2 104.3 153.2
  SAY #66907 /* ~I keeps looking... and maybe sew a little hole in backpack here while I at it, okay?~ [BOTSM70] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
END

IF ~~ THEN BEGIN 106 // from: 4.10 9.10 15.10 19.10 23.10 27.10 31.10 35.10 39.10 43.10 47.10 51.10 55.10 59.10 63.10 67.10 72.10 76.10 82.10 86.10 89.10 92.10 96.10 100.10 105.10 162.10
  SAY #66931 /* ~*sings* Eh? Ooh! Shower curtain? Oh... is only a cloak! Nasty pattern, that.~ [BOTSM71] */
  IF ~  OR(2)
!PartyHasItem("scrl90")
!PartyHasItem("scrl7q")
~ THEN GOTO 107
  IF ~  PartyHasItem("scrl90")
PartyHasItem("scrl7q")
~ THEN GOTO 108
END

IF ~~ THEN BEGIN 107 // from: 106.0
  SAY #66933 /* ~Well, I haves a good recipe to make cloak of protection +2 better. You needs scrolls of invisibility and improved haste both though, so maybe later.~ */
  IF ~~ THEN GOTO 109
END

IF ~~ THEN BEGIN 108 // from: 106.1
  SAY #66934 /* ~I haves good recipe for cloak of protection +2. I uses 20,000 gp and scrolls of invisibility and improved haste. Good cloak, better than tablecloth. You wants?~ */
  IF ~  PartyGoldLT(20000)
~ THEN REPLY #66938 /* ~I don't have that much gold.~ */ GOTO 109
  IF ~  PartyGoldGT(19999)
~ THEN REPLY #66939 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",28)
TakePartyGold(20000)
TakePartyItemNum("clck02",1)
DestroyItem("clck02")
TakePartyItemNum("scrl90",1)
DestroyItem("scrl90")
TakePartyItemNum("scrl7q",1)
DestroyItem("scrl7q")
DestroyGold(20000)
~ GOTO 11
  IF ~~ THEN REPLY #66940 /* ~No. What else?~ */ GOTO 109
END

IF ~~ THEN BEGIN 109 // from: 107.0 108.0 108.2
  SAY #66935 /* ~*sings* I'se looking through stuffs that ain't mine! ...dum-dee-doo-doo-dum-dum-dum-dum...~ [BOTSM72] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
END

IF ~~ THEN BEGIN 110 // from: 4.9 9.9 15.9 19.9 23.9 27.9 31.9 35.9 39.9 43.9 47.9 51.9 55.9 59.9 63.9 67.9 72.9 76.9 82.9 86.9 89.9 92.9 96.9 100.9 105.9 109.9 162.9
  SAY #66945 /* ~What gots we here? A book? Is good bedtime readings, maybe? Oh... is tome of golems. Yecccch. BOR-ing.~ [BOTSM73] */
  IF ~  True()
~ THEN GOTO 111
  IF ~  PartyHasItem("tome01")
PartyHasItem("tome02a")
~ THEN GOTO 113
  IF ~  OR(2)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03a")
~ THEN GOTO 112
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
PartyHasItem("tome04a")
~ THEN GOTO 114
END

IF ~~ THEN BEGIN 111 // from: 110.0
  SAY #66947 /* ~There is pages that cans make book better. Make book make better golems. Heh... recipes for recipes! Is funny, yes? Well, you no have proper pages for current tome, so forgets about it.~ */
  IF ~~ THEN GOTO 115
END

IF ~~ THEN BEGIN 112 // from: 110.2
  SAY #66948 /* ~You haves a stone golem page, which makes tome better, oh yes. Just uses 10,000 gp and then you can makes all stone golems you wants, in fact.~ */
  IF ~  PartyGoldLT(10000)
~ THEN REPLY #66953 /* ~I don't have enough gold.~ */ GOTO 10
  IF ~  PartyGoldGT(9999)
~ THEN REPLY #66954 /* ~Sure, do it.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",30)
TakePartyGold(10000)
TakePartyItemNum("tome01",1)
TakePartyItemNum("tome02",1)
DestroyItem("tome02")
DestroyItem("tome01")
TakePartyItemNum("tome03a",1)
DestroyItem("tome03a")
DestroyGold(10000)
~ GOTO 11
  IF ~~ THEN REPLY #66955 /* ~No. What else?~ */ GOTO 115
END

IF ~~ THEN BEGIN 113 // from: 110.1
  SAY #66949 /* ~You haves a clay golem page, which makes tome better, oh yes. Just uses 5,000 gp and then you can makes all clay golems you wants, in fact.~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66956 /* ~I don't have enough gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66957 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",29)
TakePartyGold(5000)
TakePartyItemNum("tome01",1)
DestroyItem("tome01")
TakePartyItemNum("tome02a",1)
DestroyItem("tome02a")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66959 /* ~No. What else?~ */ GOTO 115
END

IF ~~ THEN BEGIN 114 // from: 110.3
  SAY #66950 /* ~You haves a juggernaut golem page, which makes tome better, oh yes. Just uses 15,000 gp and then you can makes all juggernaut golems you wants, in fact. Scary.~ */
  IF ~  PartyGoldLT(15000)
~ THEN REPLY #66961 /* ~I don't have enough gold.~ */ GOTO 10
  IF ~  PartyGoldGT(14999)
~ THEN REPLY #66962 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",31)
TakePartyGold(15000)
TakePartyItemNum("tome01",1)
TakePartyItemNum("tome02",1)
TakePartyItemNum("tome03",1)
DestroyItem("tome01")
DestroyItem("tome02")
DestroyItem("tome03")
TakePartyItemNum("tome04a",1)
DestroyItem("tome04a")
DestroyGold(15000)
~ GOTO 11
  IF ~~ THEN REPLY #66963 /* ~No. What else?~ */ GOTO 115
END

IF ~~ THEN BEGIN 115 // from: 111.0 112.2 113.2 114.2
  SAY #66952 /* ~I just puts book back... probably too many big words for youse anyway. Not enough neat pictures.~ */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
END

IF ~~ THEN BEGIN 116 // from: 4.8 9.8 15.8 19.8 23.8 27.8 31.8 35.8 39.8 43.8 47.8 51.8 55.8 59.8 63.8 67.8 72.8 76.8 82.8 86.8 89.8 92.8 96.8 100.8 105.8 109.8 115.8 162.8
  SAY #66973 /* ~Hmm... it seems you has lots of junks in here. Needs junk drawer.~ [BOTSM74] */
  IF ~  OR(2)
!PartyHasItem("compon17")
!PartyHasItem("helm27")
~ THEN GOTO 117
  IF ~  PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 118
END

IF ~~ THEN BEGIN 117 // from: 116.0
  SAY #66974 /* ~Let's see... nope. The other part isn't here. Well, if youse gets both Circlet of Netheril AND bronze ioun stone, I has great recipe. Good for mages, it is.~ */
  IF ~~ THEN GOTO 119
END

IF ~~ THEN BEGIN 118 // from: 116.1
  SAY #66975 /* ~Let's see... ooo! You has both! Circlet of Netheril and bronze ioun stone can be puts together with 5,000 gp! Good recipe! Good for mages! You wants?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66976 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66977 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",32)
TakePartyGold(5000)
TakePartyItemNum("helm27",1)
DestroyItem("helm27")
TakePartyItemNum("compon17",1)
DestroyItem("compon17")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66978 /* ~No. What else?~ */ GOTO 119
END

IF ~~ THEN BEGIN 119 // from: 117.0 118.2
  SAY #66979 /* ~I keep looking, but I runnings out of recipes soon. I needs to find Martha soon! She around Hell somewhere, I thinks.~ [BOTSM75] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
END

IF ~~ THEN BEGIN 120 // from: 4.7 9.7 15.7 19.7 23.7 27.7 31.7 35.7 39.7 43.7 47.7 51.7 55.7 59.7 63.7 67.7 72.7 76.7 82.7 86.7 89.7 92.7 96.7 100.7 105.7 109.7 115.7 119.7 162.7
  SAY #66980 /* ~*sings* Hmm. I think I sees bracers of goody-two-shoesness!~ [BOTSM76] */
  IF ~~ THEN GOTO 121
END

IF ~~ THEN BEGIN 121 // from: 120.0
  SAY #66981 /* ~Yup, yup, I did. You gots paladin's bracers. Needs good blessing and they becomes better. I knows priest who does it for 10,000 gp. Wants me to gets it done?~ */
  IF ~  PartyGoldLT(10000)
~ THEN REPLY #66983 /* ~I don't have enough gold.~ */ GOTO 10
  IF ~  PartyGoldGT(9999)
~ THEN REPLY #66984 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",33)
TakePartyGold(10000)
TakePartyItemNum("brac22",1)
DestroyItem("brac22")
DestroyGold(10000)
~ GOTO 11
  IF ~~ THEN REPLY #66985 /* ~No. What else?~ */ GOTO 122
END

IF ~~ THEN BEGIN 122 // from: 121.2
  SAY #66982 /* ~Okay, your loss. I see if youse got anything else...~ [BOTSM77] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
END

IF ~~ THEN BEGIN 123 // from: 4.6 9.6 15.6 19.6 23.6 27.6 31.6 35.6 39.6 43.6 47.6 51.6 55.6 59.6 63.6 67.6 72.6 76.6 82.6 86.6 89.6 92.6 96.6 100.6 105.6 109.6 115.6 119.6 122.6 162.6
  SAY #66986 /* ~Hmm... hmm... Oh, wait! Here's a glove. Only one? What is you, a rock star? Oh. Here's the other one...~ [BOTSM78] */
  IF ~  OR(4)
!PartyHasItem("misc43")
!PartyHasItem("misc42")
!PartyHasItem("misc41")
!PartyHasItem("misc45")
~ THEN GOTO 124
  IF ~  PartyHasItem("misc43")
PartyHasItem("misc42")
PartyHasItem("misc41")
PartyHasItem("misc45")
~ THEN GOTO 125
END

IF ~~ THEN BEGIN 124 // from: 123.0
  SAY #66987 /* ~These is bard's gloves. I has recipe which makes them very good for bards, but you needs LOTS of gems. One diamond, sapphire, emerald, and rogue stone in fact. You not got all that.~ */
  IF ~~ THEN GOTO 126
END

IF ~~ THEN BEGIN 125 // from: 123.1
  SAY #66988 /* ~These is bard's gloves! Good for bards! Recipe I has uses 5,000 gp along with one diamond, sapphire, emerald, and rogue stone... and you even gots all that.~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66990 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66991 /* ~Go ahead and make it, then.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",34)
TakePartyGold(5000)
TakePartyItemNum("brac24",1)
DestroyItem("brac24")
TakePartyItemNum("misc41",1)
DestroyItem("misc41")
TakePartyItemNum("misc42",1)
DestroyItem("misc42")
TakePartyItemNum("misc43",1)
DestroyItem("misc43")
TakePartyItemNum("misc45",1)
DestroyItem("misc45")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66992 /* ~Never mind. What else?~ */ GOTO 126
END

IF ~~ THEN BEGIN 126 // from: 124.0 125.2
  SAY #66989 /* ~You must have something in here worth me lookings. Maybe nice female imp? Nah...~ [BOTSM79] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
END

IF ~~ THEN BEGIN 127 // from: 4.5 9.5 15.5 19.5 23.5 27.5 31.5 35.5 39.5 43.5 47.5 51.5 55.5 59.5 63.5 67.5 72.5 76.5 82.5 86.5 89.5 92.5 96.5 100.5 105.5 109.5 115.5 119.5 122.5 126.5 162.5
  SAY #66993 /* ~Ah? You have something here, smells like dirt? Needs good washing, maybe.~ [BOTSM80] */
  IF ~  OR(2)
!PartyHasItem("compon16")
!PartyHasItem("compon11")
~ THEN GOTO 128
  IF ~  PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 129
END

IF ~~ THEN BEGIN 128 // from: 127.0
  SAY #66994 /* ~Oh oh oh... I haves recipe for this, actually. Ranger named Montolio once have cloak and clasp... finds both and I'se put together for you, okay? Good, good recipe.~ */
  IF ~~ THEN GOTO 130
END

IF ~~ THEN BEGIN 129 // from: 127.1
  SAY #66995 /* ~Oh oh oh... I see. I haves recipe for this. You have cloak and clasp once belong to ranger Montolio. I puts together for 5,000 gp, if you wants.~ */
  IF ~  PartyGoldLT(4999)
~ THEN REPLY #66996 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(5000)
~ THEN REPLY #66997 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",35)
TakePartyGold(5000)
TakePartyItemNum("compon11",1)
DestroyItem("compon11")
TakePartyItemNum("compon16",1)
DestroyItem("compon16")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66998 /* ~No. What else?~ */ GOTO 130
END

IF ~~ THEN BEGIN 130 // from: 128.0 129.2
  SAY #66999 /* ~Don't be so pushy! I looks when I'se good and ready. ... Okay, I'se ready.~ [BOTSM81] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
END

IF ~~ THEN BEGIN 131 // from: 4.4 9.4 15.4 19.4 23.4 27.4 31.4 35.4 39.4 43.4 47.4 51.4 55.4 59.4 63.4 67.4 72.4 76.4 82.4 86.4 89.4 92.4 96.4 100.4 105.4 109.4 115.4 119.4 122.4 126.4 130.4 162.4
  SAY #67000 /* ~Pfft! Yah! Nice helmet! Hey... waits, I knows this one!~ [BOTSM82] */
  IF ~  OR(3)
!PartyHasItem("helm31")
!PartyHasItem("compon12")
!PartyHasItem("compon13")
~ THEN GOTO 132
  IF ~  PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 133
END

IF ~~ THEN BEGIN 132 // from: 131.0
  SAY #67001 /* ~You gots pieces to make Helm of the Rock. Is good recipe for fighter, oh yes. Needs helmet and two horns... but you not gots it all, so just forgets I say anything, okay?~ */
  IF ~~ THEN GOTO 134
END

IF ~~ THEN BEGIN 133 // from: 131.1
  SAY #67002 /* ~You gots all pieces for Helm of the Rock. Is good recipe for fighter... 5,000 gp, helmet, two horns... yup, alls is here. You wants?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #67003 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #67004 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",36)
TakePartyGold(5000)
TakePartyItemNum("helm31",1)
DestroyItem("helm31")
TakePartyItemNum("compon12",1)
DestroyItem("compon12")
TakePartyItemNum("compon13",1)
DestroyItem("compon13")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #67005 /* ~No. What else?~ */ GOTO 134
END

IF ~~ THEN BEGIN 134 // from: 132.0 133.2
  SAY #67006 /* ~Okay, I... oh... I steps in somethin' squishy...~ [BOTSM83] */
  IF ~  True()
~ THEN GOTO 142
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
END

IF ~~ THEN BEGIN 135 // from: 4.3 9.3 15.3 19.3 23.3 27.3 31.3 35.3 39.3 43.3 47.3 51.3 55.3 59.3 63.3 67.3 72.3 76.3 82.3 86.3 89.3 92.3 96.3 100.3 105.3 109.3 115.3 119.3 122.3 126.3 130.3 134.3 162.3
  SAY #67007 /* ~I... hey, what is this? A hood? You off to visits grandmother or what?~ [BOTSM84] */
  IF ~  OR(2)
!PartyHasItem("ring05")
!PartyHasItem("potn20")
~ THEN GOTO 136
  IF ~  PartyHasItem("ring05")
PartyHasItem("potn20")
~ THEN GOTO 137
END

IF ~~ THEN BEGIN 136 // from: 135.0
  SAY #67008 /* ~Oh, is Thieves' Hood. I sees now. I haves good recipe for this... uses ring of invisibility and antidote potion, if I remembers right. But you not have all that, so what point in checking?~ */
  IF ~~ THEN GOTO 138
END

IF ~~ THEN BEGIN 137 // from: 135.1
  SAY #67009 /* ~Oh, is Thieves' Hood. I remembers now. I has good recipe... needs 10,000 gp plus ring of invisibility and an antidote potion. You wants me to make?~ */
  IF ~  PartyGoldLT(10000)
~ THEN REPLY #67011 /* ~I don't have enough gold.~ */ GOTO 10
  IF ~  PartyGoldGT(9999)
~ THEN REPLY #67012 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",37)
TakePartyGold(10000)
TakePartyItemNum("helm29",1)
TakePartyItemNum("ring05",1)
TakePartyItemNum("potn20",1)
DestroyItem("potn20")
DestroyItem("ring05")
DestroyItem("helm29")
DestroyGold(10000)
~ GOTO 11
  IF ~~ THEN REPLY #67013 /* ~No. What else?~ */ GOTO 138
END

IF ~~ THEN BEGIN 138 // from: 136.0 137.2
  SAY #67010 /* ~There only one more recipe I has. I check, but just for you because you so sweet.~ [BOTSM85] */
  IF ~  !PartyHasItem("ring43")
!PartyHasItem("compon14")
!PartyHasItem("quiver02")
~ THEN GOTO 142
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
END

IF ~~ THEN BEGIN 139 // from: 4.2 9.2 15.2 19.2 23.2 27.2 31.2 35.2 39.2 43.2 47.2 51.2 55.2 59.2 63.2 67.2 72.2 76.2 82.2 86.2 89.2 92.2 96.2 100.2 105.2 109.2 115.2 119.2 122.2 126.2 130.2 134.2 138.2 162.2
  SAY #67014 /* ~Okay... hmmm... maybe has something here. By the way, I organizes all your shoes, okay?~ [BOTSM86] */
  IF ~  OR(2)
!PartyHasItem("ring43")
!PartyHasItem("compon14")
~ THEN GOTO 140
  IF ~  PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 141
END

IF ~~ THEN BEGIN 140 // from: 139.0
  SAY #67015 /* ~I thoughts maybe you have pieces for Heartwood Ring. Good recipe for druid. But you needs both oaken ring and a nymph's tear. That a gem, if you not know. But who cares?~ */
  IF ~~ THEN GOTO 144
END

IF ~~ THEN BEGIN 141 // from: 139.1
  SAY #67016 /* ~You haves stuff for old druid recipe. Good recipe, too. Heartwood Ring... needs 5,000 gp, oaken ring, and a nymph's tear. You gots all that... wants me to make?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #67018 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #67019 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",38)
TakePartyGold(5000)
TakePartyItemNum("ring43",1)
TakePartyItemNum("compon14",1)
DestroyItem("ring43")
DestroyItem("compon14")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #67020 /* ~No, not really.~ */ GOTO 144
END

IF ~~ THEN BEGIN 142 // from: 134.0 138.0 144.1 145.2
  SAY #67017 /* ~Well, I don't sees anything else I can makes. So much for that, over and out, see ya... wouldn't wanna be ya and all that. Uh, Cespenar going now... I wants a nap, maybe.~ [BOTSM87] */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("ItemMaker","GLOBAL",0)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 143 // from:
  SAY #70888 /* ~Enjoy! Now Cespenar goes back to his duties, oh yes! Lots of goodies to find, lots to collect!~ [BOTSM10] */
  IF ~~ THEN DO ~SetGlobal("ItemMaker","GLOBAL",0)
~ EXIT
END

IF ~~ THEN BEGIN 144 // from: 140.0 141.2
  SAY #70890 /* ~*sigh* Well, I takes another look here, but I gots to tell ya, it doesn't look good. But maybe you know your stuff better than me; who can say?~ */
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  !PartyHasItem("quiver02")
~ THEN GOTO 142
END

IF ~~ THEN BEGIN 145 // from: 4.1 9.1 15.1 19.1 23.1 27.1 31.1 35.1 39.1 43.1 47.1 51.1 55.1 59.1 63.1 67.1 72.1 76.1 82.1 86.1 89.1 92.1 96.1 100.1 105.1 109.1 115.1 119.1 122.1 126.1 130.1 134.1 138.1 144.0 162.1
  SAY #70891 /* ~Hmmm. You know you gots quiver of bolts here, right? I can upgrades it so it makes +2 bolts. Crossbows be sucky, but not quite so sucky with better bolts. 5,000 gold and it be yours.~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #70892 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #70893 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",39)
TakePartyGold(5000)
TakePartyItemNum("quiver02",1)
DestroyGold(5000)
DestroyItem("quiver02")
~ GOTO 11
  IF ~~ THEN REPLY #70894 /* ~No, I don't want that.~ */ GOTO 142
END

IF ~~ THEN BEGIN 146 // from: 0.0 0.1
  SAY #72882 /* ~I ams the little butler for the great Bhaal, oh yes! Or I was... it has been very lonely for me. No more master to serve for a very long time! Until now, that is.~ [BOTSM12] */
  IF ~~ THEN REPLY #72884 /* ~You're a... a "butler"? What is it exactly that you do?~ */ GOTO 148
  IF ~~ THEN REPLY #72885 /* ~Are you implying that I am your master now?~ */ GOTO 149
  IF ~~ THEN REPLY #72886 /* ~I need no little demon servant! I would rather kill you, fiend!~ */ GOTO 150
END

IF ~~ THEN BEGIN 147 // from: 0.2
  SAY #72883 /* ~Oh no! Please do not be hurting poor Cespenar! I was the butler for great Bhaal, but... no master have I for such a long time, until now!~ [BOTSM13] */
  IF ~~ THEN REPLY #72887 /* ~A butler? Why would Bhaal need a butler? What do you do?~ */ GOTO 148
  IF ~~ THEN REPLY #72888 /* ~Are you implying that I am your master now?~ */ GOTO 149
  IF ~~ THEN REPLY #72889 /* ~Forget it! Your existence ends here!~ */ GOTO 150
END

IF ~~ THEN BEGIN 148 // from: 146.0 147.0 149.0 150.0
  SAY #72890 /* ~Oh, I does clean things. I goes and I collects the little things that finds their ways to the Abyss. And when my master requests, I uses the recipes to making the shiny ones for <PRO_HIMHER>, oh yes!~ [BOTSM14] */
  IF ~~ THEN REPLY #72893 /* ~The "shiny ones"?~ */ GOTO 1
END

IF ~~ THEN BEGIN 149 // from: 146.1 147.1
  SAY #72891 /* ~You did be callings me here, oh great one. You did be creating me again! Cespenar would be pleased to be your butler, oh yes!~ [BOTSM15] */
  IF ~~ THEN REPLY #72894 /* ~What use have I for a butler? What exactly do you do?~ */ GOTO 148
  IF ~~ THEN REPLY #72895 /* ~I would rather kill you, actually.~ */ GOTO 150
END

IF ~~ THEN BEGIN 150 // from: 146.2 147.2 149.1
  SAY #72892 /* ~But you can't! You can't, oh great one! You did call poor Cespenar here; you—you did creates me again! Cespenar cannot die if you are not dead! It—it would only hurts poor me—hurts, hurts! I would much rather serve the great one, oh yes!~ [BOTSM16] */
  IF ~~ THEN REPLY #72896 /* ~Serve me as a butler? Why would I need one? What do you do, exactly?~ */ GOTO 148
END

IF ~~ THEN BEGIN 151 // from: 2.3
  SAY #72898 /* ~Sadly, no. All recipes is up here, in Cespenar's head. So many I can never keeps all of 'ems straight. Is job security, maybe.~ */
  IF ~~ THEN REPLY #72899 /* ~Fine, fine. Just see if I have anything that you can use.~ */ GOTO 4
  IF ~~ THEN REPLY #72900 /* ~Right. Break anything and you can kiss your job security goodbye.~ */ GOTO 4
  IF ~~ THEN REPLY #72901 /* ~Well, forget it for now, then. I've got better things to do.~ */ GOTO 3
END

IF ~  !InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 152 // from:
  SAY #72902 /* ~Hm... Umm, Cespenar only serve the great one. Youse nice, maybe, but youse still a nobody.~ [BOTSM11] */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,45)
~ EXIT
END

IF ~~ THEN BEGIN 153 // from: 101.3
  SAY #102781 /* ~Hmm, is shadow dragon scales... stinky. I make good scale armor, protect you from acid maybe. 5,000 gp only, you wants?~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66908 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66909 /* ~Sure, go ahead.~ */ DO ~SetGlobal("ItemMaker","GLOBAL",-1)
SetGlobal("OHD_Cespy_Make","GLOBAL",2)
TakePartyGold(5000)
TakePartyItemNum("scaleb",1)
DestroyItem("scaleb")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66910 /* ~No. What else?~ */ GOTO 105
END

IF ~  OR(2)
Global("OHD_Cespy_Make","GLOBAL",1)
Global("OHD_Cespy_Make","GLOBAL",2)
~ THEN BEGIN 154 // from:
  SAY #91850 /* ~Here. Armor for you.~ */
  IF ~~ THEN GOTO 155
END

IF ~~ THEN BEGIN 155 // from: 154.0
  SAY #91851 /* ~Look good. Try not to get dirty.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_Cespy_Make","GLOBAL",0)
SetGlobal("ItemMaker","GLOBAL",0)
~ EXIT
END

IF ~~ THEN BEGIN 156 // from: 4.35
  SAY #91844 /* ~What this now? Dragon scales? Shiny.~ */
  IF ~~ THEN REPLY #91852 /* ~Can you make something of them?~ */ GOTO 157
END

IF ~~ THEN BEGIN 157 // from: 156.0
  SAY #91845 /* ~I's Cespenar! I can makes something of anything! What you want?~ */
  IF ~~ THEN REPLY #91853 /* ~A sword.~ */ GOTO 158
  IF ~~ THEN REPLY #91854 /* ~Armor.~ */ GOTO 160
  IF ~~ THEN REPLY #91855 /* ~A kettle.~ */ GOTO 161
  IF ~~ THEN REPLY #91856 /* ~Something useful.~ */ GOTO 160
END

IF ~~ THEN BEGIN 158 // from: 157.0
  SAY #91846 /* ~Making sword of dragon scales like making chariot into boat—take looong time, and even then it might not float so good.~ */
  IF ~~ THEN REPLY #91857 /* ~So what can you make of it?~ */ GOTO 159
END

IF ~~ THEN BEGIN 159 // from: 158.0 161.0
  SAY #91847 /* ~Abstract sculpture. Look nice on lawn. Make neighbors jealous. Or armor, maybe.~ */
  IF ~~ THEN REPLY #91858 /* ~Let's go with the armor.~ */ GOTO 160
END

IF ~~ THEN BEGIN 160 // from: 157.1 157.3 159.0
  SAY #91848 /* ~Armor it is.~ */
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #66908 /* ~I don't have that much gold.~ */ GOTO 10
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #66909 /* ~Sure, go ahead.~ */ DO ~SetGlobal("OHD_Cespy_Make","GLOBAL",1)
SetGlobal("ItemMaker","GLOBAL",-1)
TakePartyGold(5000)
TakePartyItemNum("ohdscale",1)
DestroyItem("ohdscale")
DestroyGold(5000)
~ GOTO 11
  IF ~~ THEN REPLY #66910 /* ~No. What else?~ */ GOTO 162
END

IF ~~ THEN BEGIN 161 // from: 157.2
  SAY #91849 /* ~I can makes kettle, but you nots want to drink from it. Silver dragon scales nice to look at—taste, ptooey! Not so good.~ */
  IF ~~ THEN REPLY #91859 /* ~So what can you do with them?~ */ GOTO 159
END

IF ~~ THEN BEGIN 162 // from: 160.2
  SAY #66907 /* ~I keeps looking... and maybe sew a little hole in backpack here while I at it, okay?~ [BOTSM70] */
  IF ~  True()
~ THEN GOTO 5
  IF ~  PartyHasItem("quiver02")
~ THEN GOTO 145
  IF ~  OR(2)
PartyHasItem("ring43")
PartyHasItem("compon14")
~ THEN GOTO 139
  IF ~  PartyHasItem("helm29")
~ THEN GOTO 135
  IF ~  OR(3)
PartyHasItem("helm31")
PartyHasItem("compon12")
PartyHasItem("compon13")
~ THEN GOTO 131
  IF ~  OR(2)
PartyHasItem("compon16")
PartyHasItem("compon11")
~ THEN GOTO 127
  IF ~  PartyHasItem("brac24")
~ THEN GOTO 123
  IF ~  PartyHasItem("brac22")
~ THEN GOTO 120
  IF ~  OR(2)
PartyHasItem("compon17")
PartyHasItem("helm27")
~ THEN GOTO 116
  IF ~  OR(3)
PartyHasItem("tome01")
PartyHasItem("tome02")
PartyHasItem("tome03")
~ THEN GOTO 110
  IF ~  PartyHasItem("clck02")
~ THEN GOTO 106
  IF ~  OR(3)
PartyHasItem("compon18")
PartyHasItem("compon19")
PartyHasItem("scaleb")
~ THEN GOTO 101
  IF ~  PartyHasItem("chan16")
~ THEN GOTO 97
  IF ~  PartyHasItem("quiver05")
~ THEN GOTO 93
  IF ~  PartyHasItem("slng08")
~ THEN GOTO 90
  IF ~  PartyHasItem("xbow15")
PartyHasItem("compon10")
~ THEN GOTO 87
  IF ~  PartyHasItem("quiver01")
~ THEN GOTO 83
  IF ~  PartyHasItem("compon10")
~ THEN GOTO 77
  IF ~  PartyHasItem("hamm10")
~ THEN GOTO 73
  IF ~  OR(2)
PartyHasItem("blun14")
PartyHasItem("blun30c")
~ THEN GOTO 68
  IF ~  PartyHasItem("blun28")
~ THEN GOTO 64
  IF ~  PartyHasItem("blun26")
~ THEN GOTO 60
  IF ~  PartyHasItem("sw1h70")
~ THEN GOTO 56
  IF ~  PartyHasItem("sw1h68")
~ THEN GOTO 52
  IF ~  PartyHasItem("halb10")
~ THEN GOTO 48
  IF ~  PartyHasItem("staf21")
~ THEN GOTO 44
  IF ~  PartyHasItem("ax1h14")
~ THEN GOTO 40
  IF ~  OR(2)
PartyHasItem("dagg23")
PartyHasItem("sper11")
~ THEN GOTO 36
  IF ~  PartyHasItem("dagg21")
~ THEN GOTO 32
  IF ~  PartyHasItem("sw2h10")
~ THEN GOTO 28
  IF ~  PartyHasItem("sw2h17")
~ THEN GOTO 24
  IF ~  PartyHasItem("sw1h64")
~ THEN GOTO 20
  IF ~  PartyHasItem("sw1h62")
~ THEN GOTO 16
  IF ~  PartyHasItem("sw1h60")
~ THEN GOTO 12
  IF ~  PartyHasItem("sw1h58")
~ THEN GOTO 6
END
