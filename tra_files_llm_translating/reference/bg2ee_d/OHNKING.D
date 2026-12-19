// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNKING.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNKING~

IF ~~ THEN BEGIN 0 // from:
  SAY #93210 /* ~We forbid your surrender! Your king is too powerful to be contained here; we can use the bow of love to melt her heart! We can transform her into a mongoose and wrestle her to the floor!~ [OH93210] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #93211 /* ~AHHHHHHHHHHHHHHH!~ */
  IF ~~ THEN EXTERN ~OHNLANNE~ 20
END

IF ~~ THEN BEGIN 2 // from:
  SAY #93217 /* ~We forbid your surrender! Your king is too powerful to be contained here; we can use the bow of love to melt her heart! We can transform her into a mongoose and wrestle her to the floor!~ */
  IF ~~ THEN EXTERN ~OHNLANNE~ 25
END

IF ~~ THEN BEGIN 3 // from:
  SAY #93220 /* ~They have? It hasn't? Then we are saved! We'll just wait here, then.~ [OH93220] */
  IF ~~ THEN EXTERN ~NEERAJ~ 88
END

IF ~  AreaCheck("OH6300")
GlobalGT("OHN_PLOT","GLOBAL",4)
CombatCounter(0)
~ THEN BEGIN 4 // from:
  SAY #93125 /* ~We are elated! We would offer you three great treasures... if we could remember where we put them, hm. We are leaving this place forever! The end! Or should we say, "THE END??"~ [OH93125] */
  IF ~~ THEN DO ~IncrementGlobal("OHN_WM_FREED","GLOBAL",1)
AddexperienceParty(5000)
FadeFromColor([30.0],0)
MoveBetweenAreas("OH6200",[1290.605],NE)
~ EXIT
END

IF ~  AreaCheck("OH6100")
Global("ohn_king_plot","global",0)
~ THEN BEGIN 5 // from:
  SAY #88099 /* ~Ah, the agents of the Society of the Black Mantle! We thought you might come for us. Good thing we have an assortment of items with which to defeat you.~ [OH88099] */
  IF ~~ THEN REPLY #88100 /* ~You must have me confused with someone else. My name is <CHARNAME>.~ */ DO ~SetGlobal("ohn_king_plot","global",1)
~ GOTO 6
  IF ~~ THEN REPLY #88101 /* ~You've found me out! Let us battle!~ */ DO ~SetGlobal("ohn_king_plot","global",1)
~ GOTO 7
  IF ~~ THEN REPLY #88102 /* ~Do not try my patience with your delusions, gnome.~ */ DO ~SetGlobal("ohn_king_plot","global",1)
~ GOTO 8
  IF ~  !IfValidForPartyDialogue("anomen")
~ THEN REPLY #88103 /* ~Who's this "we"? I only see one of you.~ */ DO ~SetGlobal("ohn_king_plot","global",1)
~ GOTO 9
  IF ~  IfValidForPartyDialogue("anomen")
~ THEN REPLY #88103 /* ~Who's this "we"? I only see one of you.~ */ DO ~SetGlobal("ohn_king_plot","global",1)
~ EXTERN ~ANOMENJ~ 352
  IF ~  !IfValidForPartyDialogue("neera")
~ THEN REPLY #88104 /* ~Then I'd better go, hadn't I? Farewell.~ */ DO ~SetGlobal("ohn_king_plot","global",1)
~ GOTO 13
  IF ~  IfValidForPartyDialogue("neera")
~ THEN REPLY #88104 /* ~Then I'd better go, hadn't I? Farewell.~ */ DO ~SetGlobal("ohn_king_plot","global",1)
~ EXTERN ~NEERAJ~ 94
END

IF ~~ THEN BEGIN 6 // from: 5.0 9.0
  SAY #88105 /* ~It is? Well, you're not part of the society, as far as we know. Unless you're in disguise, like that troublesome genie... We knew it! We saw the twinkle in your eye just now!~ [OH88105] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 7 // from: 5.1 9.1
  SAY #88106 /* ~Battle? Ha ha! Battle?! King Gramm does not "battle." We do, however, have a ham in our overcoat. Perhaps you'd like a taste? We think you'd find it... relaxing. No? Well, off you go, then.~ [OH88106] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 5.2 9.2
  SAY #88107 /* ~You sound like my Cyric-worshipping cousin up north. We have no delusions—we see especially clearly with our magic mirror. Off you go.~ [OH88107] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 5.3
  SAY #88109 /* ~We do not deign to answer such a question from the likes of you.~ [OH88109] */
  IF ~~ THEN REPLY #88110 /* ~You must have me confused with someone else. My name is <CHARNAME>.~ */ GOTO 6
  IF ~~ THEN REPLY #88111 /* ~If you won't answer my question, perhaps you would rather do battle?~ */ GOTO 7
  IF ~~ THEN REPLY #88112 /* ~Do not try my patience with your delusions, gnome.~ */ GOTO 8
  IF ~  !IfValidForPartyDialogue("neera")
~ THEN REPLY #88113 /* ~I see. Goodbye, then.~ */ GOTO 13
  IF ~  IfValidForPartyDialogue("neera")
~ THEN REPLY #88113 /* ~I see. Goodbye, then.~ */ EXTERN ~NEERAJ~ 94
END

IF ~~ THEN BEGIN 10 // from: 6.0 7.0 8.0
  SAY #88114 /* ~Go on, go on! We have our mortality and the dismal destiny of our kingdom to contemplate. Our heir is enslaved by an evil wizard, for all we know, and may at this very moment be cleaning a chicken coop on some forlorn crag.~ [OH88114] */
  IF ~~ THEN REPLY #88115 /* ~You seem to be in quite the state—is there anything I can do to help?~ */ GOTO 11
  IF ~~ THEN REPLY #88116 /* ~You're completely cracked, aren't you?~ */ GOTO 12
  IF ~  !IfValidForPartyDialogue("neera")
~ THEN REPLY #88117 /* ~I take my leave of you with pleasure, Your Majesty.~ */ GOTO 13
  IF ~  IfValidForPartyDialogue("neera")
~ THEN REPLY #88117 /* ~I take my leave of you with pleasure, Your Majesty.~ */ EXTERN ~NEERAJ~ 94
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #88118 /* ~Help? No. We've always solved our problems by ourselves and in the most ludicrous ways imaginable. Off with you!~ [OH88118] */
  IF ~  !IfValidForPartyDialogue("neera")
~ THEN REPLY #88119 /* ~Very well, then. Farewell.~ */ GOTO 13
  IF ~  IfValidForPartyDialogue("neera")
~ THEN REPLY #88119 /* ~Very well, then. Farewell.~ */ EXTERN ~NEERAJ~ 94
  IF ~  !IfValidForPartyDialogue("neera")
~ THEN REPLY #88117 /* ~I take my leave of you with pleasure, Your Majesty.~ */ GOTO 13
  IF ~  IfValidForPartyDialogue("neera")
~ THEN REPLY #88117 /* ~I take my leave of you with pleasure, Your Majesty.~ */ EXTERN ~NEERAJ~ 94
END

IF ~~ THEN BEGIN 12 // from: 10.1
  SAY #88120 /* ~We are a mighty king, exiled from our country, in a land that respects us not. The great Zemblan monarch of legend was not more disenfranchised. We weep, we weep! Look what you have made us do. Please go.~ [OH88120] */
  IF ~  !IfValidForPartyDialogue("neera")
~ THEN REPLY #88119 /* ~Very well, then. Farewell.~ */ GOTO 13
  IF ~  IfValidForPartyDialogue("neera")
~ THEN REPLY #88119 /* ~Very well, then. Farewell.~ */ EXTERN ~NEERAJ~ 94
  IF ~  !IfValidForPartyDialogue("neera")
~ THEN REPLY #88117 /* ~I take my leave of you with pleasure, Your Majesty.~ */ GOTO 13
  IF ~  IfValidForPartyDialogue("neera")
~ THEN REPLY #88117 /* ~I take my leave of you with pleasure, Your Majesty.~ */ EXTERN ~NEERAJ~ 94
END

IF ~~ THEN BEGIN 13 // from: 5.5 9.3 10.2 11.0 11.2 12.0 12.2
  SAY #88122 /* ~Cidrick! Cidrick! You bumbling bird, where are you?~ [OH88122] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("OH6100")
Global("ohn_king_plot","global",1)
RandomNum(5,1)
~ THEN BEGIN 14 // from:
  SAY #88123 /* ~That magic fruit would have made us whole.~ [OH88123] */
  IF ~~ THEN EXIT
END

IF ~  Global("ohn_king_plot","global",1)
RandomNum(5,2)
~ THEN BEGIN 15 // from:
  SAY #88124 /* ~We're hungry. FILL. FILL! FILL!! Why isn't it working?~ [OH88124] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("OH6100")
Global("ohn_king_plot","global",1)
RandomNum(5,3)
~ THEN BEGIN 16 // from:
  SAY #88125 /* ~Why can't a king just DEMAND a custard pie?!~ [OH88125] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("OH6100")
Global("ohn_king_plot","global",1)
RandomNum(5,4)
~ THEN BEGIN 17 // from:
  SAY #88126 /* ~We wish we could go back to Delthuntle.~ [OH88126] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("OH6100")
Global("ohn_king_plot","global",1)
RandomNum(5,5)
~ THEN BEGIN 18 // from:
  SAY #88127 /* ~We've checked every stump and fallen log. No sapphire jewelry!~ [OH88127] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("OH6200")
Global("OHN_KING_FINALE","LOCALS",0)
~ THEN BEGIN 19 // from:
  SAY #93525 /* ~A tinny fanfare for you all! We are most pleased with your efforts.~ [OH93525] */
  IF ~~ THEN REPLY #93526 /* ~Thank you. I'm happy to see you back here in one piece, Gramm.~ */ DO ~SetGlobal("OHN_KING_FINALE","LOCALS",1)
~ GOTO 20
  IF ~~ THEN REPLY #93527 /* ~It was truly an honor, Your Majesty.~ */ DO ~SetGlobal("OHN_KING_FINALE","LOCALS",1)
~ GOTO 20
  IF ~~ THEN REPLY #93528 /* ~Wonderful. A token of your gratitude, perhaps?~ */ DO ~SetGlobal("OHN_KING_FINALE","LOCALS",1)
~ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0 19.1 19.2
  SAY #93529 /* ~Hmm... Perhaps... Yes, you will do. Ahem! We are old. Our son, daughter, and wife are missing. We would name you heir, that our kingdom continues after our time has come.~ [OH93529] */
  IF ~~ THEN REPLY #93530 /* ~Oh... Uh, I suppose. Yes, why not?~ */ GOTO 21
  IF ~~ THEN REPLY #93531 /* ~Though the crown be heavy on my head, Your Majesty, I will become your heir and reign when you are gone.~ */ GOTO 21
  IF ~~ THEN REPLY #93532 /* ~Sure. What's one more burdensome legacy?~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0 20.1 20.2
  SAY #93533 /* ~Then we name you our heir, <CHARNAME>. Congratulations. Now leave me! We are still king, and we have many kingly duties. GOOD DAY!~ [OH93533] */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~MINSCJ~ 260
  IF ~  IfValidForPartyDialogue("NALIA")
~ THEN EXTERN ~NALIAJ~ 325
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERAJ~ 531
END

IF ~  AreaCheck("OH6200")
Global("OHN_KING_FINALE","LOCALS",1)
~ THEN BEGIN 22 // from:
  SAY #93537 /* ~Sorry. We are too busy reigning at the moment.~ [OH93537] */
  IF ~~ THEN EXIT
END
