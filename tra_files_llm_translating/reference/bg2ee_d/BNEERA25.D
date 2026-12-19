// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BNEERA25.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BNEERA25~

IF ~  !Global("NeeraRomanceActive","GLOBAL",1)
!Global("NeeraRomanceActive","GLOBAL",2)
IfValidForPartyDialogue(Player1)
IfValidForPartyDialogue(Myself)
CombatCounter(0)
!See([ENEMY])
!AreaType(DUNGEON)
!Global("chapter","GLOBAL",5)
OR(2)
GlobalLT("OHN_TOB_PLOT","GLOBAL",6)
GlobalGT("OHN_TOB_PLOT","GLOBAL",14)
Global("OHN_tobfriendtalks","GLOBAL",1)
RealGlobalTimerExpired("OHN_tobfriendtalkstimer","GLOBAL")
~ THEN BEGIN 0 // from:
  SAY #98593 /* ~If you weren't a Bhaalspawn and didn't have to be in the middle of all this, do you have any idea what you'd be doing?~ */
  IF ~~ THEN REPLY #98594 /* ~Yes, I've often dreamed about what my life would be like otherwise.~ */ DO ~SetGlobal("OHN_tobfriendtalks","GLOBAL",2)
~ GOTO 1
  IF ~~ THEN REPLY #98595 /* ~I'm not sure. My destiny has consumed my entire adult life; I know little else.~ */ DO ~SetGlobal("OHN_tobfriendtalks","GLOBAL",2)
~ GOTO 2
  IF ~~ THEN REPLY #98596 /* ~It's impossible to conceive. A child of Bhaal is what I am and have always been.~ */ DO ~SetGlobal("OHN_tobfriendtalks","GLOBAL",2)
~ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #98597 /* ~You'll have to tell me about those dreams some time. Or who knows? Maybe you'll even have a chance to live out one or two of them once this is all over.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1 0.2
  SAY #98598 /* ~That's sad. I think I'd like to see what having a destiny was like for a day or two, but I'm sure I'd get bored of it.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.0
  SAY #98599 /* ~If I weren't here with you, I'm not sure where I'd be. Birdwatching, maybe? Inventing new ways to stick it to the Thayans? Eating lunch?~ */
  IF ~~ THEN REPLY #98600 /* ~Birdwatching? Jerome and Anton aren't enough for you?~ */ GOTO 4
  IF ~~ THEN REPLY #98601 /* ~Are you hungry, Neera?~ */ GOTO 5
  IF ~~ THEN REPLY #98602 /* ~You can still invent new ways to stick it to the Thayans. I hope I'm not keeping you from that.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #98603 /* ~Oh, they're fine, but they're very busy. I hardly get any opportunity to admire the wonders of their plumage.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #98604 /* ~Always! But I just meant to say that if I weren't here, I might not be doing much of anything at all right now. ~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 3.2
  SAY #98605 /* ~I guess I wasn't drawing a very clear line between doing and daydreaming, was I? Maybe it's better that way. Revenge is the stuff of great daydreams, but actual revenge might be the stuff of nightmares.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 4.0 5.0 6.0
  SAY #98606 /* ~Anyway, it's kind of hard to think about being anyplace else. I don't trust fate or the gods or whatever well enough to say that my part has a purpose in your little drama, but who knows? Maybe it does. But I'd like to think it's not because the gods gave me that part.~ */
  IF ~~ THEN REPLY #98607 /* ~What would you prefer to think, then?~ */ GOTO 9
  IF ~~ THEN REPLY #98608 /* ~They didn't. I did, remember? You're a useful part of the group.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.1
  SAY #98609 /* ~Sure, sure. Technically, I guess you're right. Still—~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 7.0 8.0
  SAY #98610 /* ~I'd prefer to think that I'm playing a part I created and acted all by myself.~ */
  IF ~~ THEN EXIT
END

IF ~  IfValidForPartyDialogue("NEERA")
IfValidForPartyDialogue("IMOEN2")
CombatCounter(0)
See("IMOEN2")
!AreaType(DUNGEON)
Global("OHN_imoen","GLOBAL",2)
Global("OHN_imoen25","GLOBAL",0)
~ THEN BEGIN 10 // from:
  SAY #88608 /* ~The Soulful Wizards. The Uncowled Wizards. The Uncowled Green Wizards.~ */
  IF ~~ THEN DO ~SetGlobal("OHN_imoen25","GLOBAL",1)
~ EXTERN ~BIMOEN25~ 131
END

IF ~~ THEN BEGIN 11 // from:
  SAY #88610 /* ~The Magical Women. The Wizards of Hope. The Witches of What.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 132
END

IF ~~ THEN BEGIN 12 // from:
  SAY #88612 /* ~Yeah, I don't know where that came from. Wild surge, I guess.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 133
END

IF ~~ THEN BEGIN 13 // from:
  SAY #88614 /* ~Sorcerers of Surge? That makes no sense. We're not sorcerers, and you don't use wild magic.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 134
END

IF ~~ THEN BEGIN 14 // from:
  SAY #88616 /* ~I don't think it's a bad way to pass the time, but I suppose you're right. Let's give it a rest.~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BRASAA25~ 44
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~BHEXXA25~ 52
  IF ~  IfValidForPartyDialogue("JAN")
~ THEN EXTERN ~BJAN25~ 98
  IF ~  IfValidForPartyDialogue("MAZZY")
~ THEN EXTERN ~BMAZZY25~ 77
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDORN25~ 70
  IF ~  IfValidForPartyDialogue("VALYGAR")
~ THEN EXTERN ~BVALYG25~ 66
  IF ~  IfValidForPartyDialogue("SAREVOK")
~ THEN EXTERN ~BSAREV25~ 170
  IF ~  IfValidForPartyDialogue("HAERDALIS")
~ THEN EXTERN ~BHAERD25~ 72
  IF ~  IfValidForPartyDialogue("CERND")
~ THEN EXTERN ~BCERND25~ 60
  IF ~  IfValidForPartyDialogue("KELDORN")
~ THEN EXTERN ~BKELDO25~ 60
  IF ~  IfValidForPartyDialogue("ANOMEN")
~ THEN EXTERN ~BANOME25~ 152
  IF ~  IfValidForPartyDialogue("AERIE")
~ THEN EXTERN ~BAERIE25~ 174
  IF ~  IfValidForPartyDialogue("NALIA")
~ THEN EXTERN ~BNALIA25~ 64
  IF ~  IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~BMINSC25~ 63
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~BVICON25~ 167
  IF ~  IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~BKORGA25~ 95
  IF ~  IfValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~BJAHEI25~ 113
END

IF ~~ THEN BEGIN 15 // from:
  SAY #88655 /* ~I remember that it ended with you crying. That's Neera! If she can't do you in with uncontrollable arcane might, she'll beat you down with rampant insensitivity.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 176
END

IF ~~ THEN BEGIN 16 // from:
  SAY #88657 /* ~Yes.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 177
END

IF ~~ THEN BEGIN 17 // from:
  SAY #88659 /* ~More or less. I can't always control the impression's size, shape, or color, though. Or smell. Or anything, really.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 178
END

IF ~~ THEN BEGIN 18 // from:
  SAY #88662 /* ~No. Maybe? I don't know. If you ask me, what matters is your conviction that you can do good without them.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from:
  SAY #88690 /* ~Of course! How could it not be?! I walk it, so it's my path. Even if <CHARNAME> DOES get all the attention.~ */
  IF ~~ THEN EXTERN ~BKELDO25~ 62
END

IF ~~ THEN BEGIN 20 // from:
  SAY #88692 /* ~I'm sure I do, somewhere. I try not to keep track of them, though. What about you? A little anxious, I take it?~ */
  IF ~~ THEN EXTERN ~BKELDO25~ 63
END

IF ~~ THEN BEGIN 21 // from:
  SAY #88694 /* ~Inevitabilities and outcomes! No offense, Keldorn, but I'm happy not to be as worried as you. I'm a little worried, maybe. About some things. But they're not keeping me up at night. Mostly.~ */
  IF ~~ THEN EXTERN ~BKELDO25~ 64
END

IF ~~ THEN BEGIN 22 // from:
  SAY #88696 /* ~Everything is a whirl of who-knows, but I'm certain about one thing.~ */
  IF ~~ THEN EXTERN ~BKELDO25~ 65
END

IF ~~ THEN BEGIN 23 // from:
  SAY #88698 /* ~Have you even been listening? That the path I'm on is my own. That's all I really need.~ */
  IF ~~ THEN EXIT
END

IF ~  IfValidForPartyDialogue("NEERA")
IfValidForPartyDialogue("NALIA")
CombatCounter(0)
See("NALIA")
!AreaType(DUNGEON)
Global("OHN_nalia","GLOBAL",1)
Global("OHN_nalia25","GLOBAL",0)
~ THEN BEGIN 24 // from:
  SAY #88821 /* ~Hey, Nalia. I wanted to say sorry if I was a little short with you a while back. Not halfling short. Abrupt, you know?~ */
  IF ~~ THEN DO ~SetGlobal("OHN_nalia25","GLOBAL",1)
~ EXTERN ~BNALIA25~ 65
END

IF ~~ THEN BEGIN 25 // from:
  SAY #88823 /* ~Yes. It was... a sensitive topic for me. ~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 66
END

IF ~~ THEN BEGIN 26 // from:
  SAY #88825 /* ~No, no. Looking back now, it all seems so small and quaint and unreal. With all the death and war we've seen, I don't know if there's really any such thing as safety. There's no utopia, that's for sure.~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 67
END

IF ~~ THEN BEGIN 27 // from:
  SAY #88827 /* ~Yep. And every day they get shaken a little more. Soon, all that's left will be ideal soup.~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 68
END

IF ~~ THEN BEGIN 28 // from:
  SAY #88829 /* ~The world's grim realities still challenging your ideals, huh?~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 69
END

IF ~  IfValidForPartyDialogue("NEERA")
IfValidForPartyDialogue("SAREVOK")
CombatCounter(0)
See("SAREVOK")
!AreaType(DUNGEON)
Alignment("Sarevok",MASK_EVIL)
Global("OHN_sarevok25","GLOBAL",0)
~ THEN BEGIN 29 // from:
  SAY #88831 /* ~You don't frighten me, Sarevok.~ */
  IF ~~ THEN DO ~SetGlobal("OHN_sarevok25","GLOBAL",1)
~ EXTERN ~BSAREV25~ 171
END

IF ~~ THEN BEGIN 30 // from:
  SAY #88833 /* ~I'm standing right here, you know. I can hear you.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 172
END

IF ~~ THEN BEGIN 31 // from:
  SAY #88835 /* ~Wishful thinking? I bet you do a lot of that, what with your half-<PRO_BROTHERSISTER> climbing the tree you thought only you could climb.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 173
END

IF ~~ THEN BEGIN 32 // from:
  SAY #88837 /* ~Because you tried to kill <CHARNAME>? Because you tried to instigate a massacre on the Sword Coast? No. Because I don't trust you and want you to know it.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 174
END

IF ~~ THEN BEGIN 33 // from:
  SAY #88839 /* ~Why would I?~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 175
END

IF ~~ THEN BEGIN 34 // from:
  SAY #88841 /* ~I wouldn't just be "cast aside."~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 176
END

IF ~~ THEN BEGIN 35 // from:
  SAY #88843 /* ~Like you know. Like you could EVER know.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 177
END

IF ~  IfValidForPartyDialogue("NEERA")
IfValidForPartyDialogue("RASAAD")
CombatCounter(0)
See("RASAAD")
!AreaType(DUNGEON)
Global("OHN_rasaad25","GLOBAL",0)
~ THEN BEGIN 36 // from:
  SAY #91772 /* ~I'm not sure you'll appreciate this, Rasaad, but I understand how you feel. To have led so many in a cause you believe in and seen them suffer...~ */
  IF ~~ THEN DO ~SetGlobal("OHN_rasaad25","GLOBAL",1)
~ EXTERN ~BRASAA25~ 45
END

IF ~~ THEN BEGIN 37 // from:
  SAY #91774 /* ~Oh, I know nothing I say could stop your suffering. If either one of us ever thought that—well, we've both grown up a bit, haven't we?~ */
  IF ~~ THEN EXTERN ~BRASAA25~ 46
END

IF ~~ THEN BEGIN 38 // from:
  SAY #91776 /* ~Because I know how thoughts can get. Especially guilty ones. There may be no cure for your suffering, but that doesn't mean you need to make yourself suffer more.~ */
  IF ~~ THEN EXTERN ~BRASAA25~ 47
END

IF ~~ THEN BEGIN 39 // from:
  SAY #91778 /* ~I've tricked one more person into thinking I have a sunny disposition.~ */
  IF ~~ THEN EXTERN ~BRASAA25~ 48
END

IF ~~ THEN BEGIN 40 // from:
  SAY #91780 /* ~I'm not big on the brooding, but I'm no sunshine.~ */
  IF ~~ THEN EXTERN ~BRASAA25~ 49
END

IF ~~ THEN BEGIN 41 // from:
  SAY #91782 /* ~That doesn't sound bad. Poetic, melancholy, sublime. Yeah, that's basically me—hey! You're laughing!~ */
  IF ~~ THEN EXTERN ~BRASAA25~ 50
END

IF ~~ THEN BEGIN 42 // from:
  SAY #101795 /* ~What's what?~ */
  IF ~~ THEN EXTERN ~BANOME25~ 154
END

IF ~~ THEN BEGIN 43 // from:
  SAY #101797 /* ~Uh, I don't think so.~ */
  IF ~~ THEN EXTERN ~BANOME25~ 155
END

IF ~~ THEN BEGIN 44 // from:
  SAY #101799 /* ~You really want to do this? Fine...~ */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #101800 /* ~Oh yes, great knight, take me! Here, now, in front of everyone! I am powerless to resist you!~ */
  IF ~~ THEN EXTERN ~BANOME25~ 156
END

IF ~~ THEN BEGIN 46 // from:
  SAY #101802 /* ~I've denied it all this time, but you're right, so right! Oh, how I've longed for your manly touch!~ */
  IF ~~ THEN GOTO 49
  IF ~  !Global("NeeraRomanceActive","GLOBAL",2)
!Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~BANOME25~ 159
  IF ~  Global("AnomenRomanceActive","GLOBAL",2)
~ THEN GOTO 48
  IF ~  Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~BANOME25~ 158
  IF ~  Global("NeeraRomanceActive","GLOBAL",2)
~ THEN GOTO 47
  IF ~  Global("NeeraRomanceActive","GLOBAL",2)
~ THEN EXTERN ~BANOME25~ 157
END

IF ~~ THEN BEGIN 47 // from: 46.4
  SAY #101804 /* ~[if neera in romance] He means nothing to me! Nothing compares, nothing compares... to you.~ */
  IF ~~ THEN GOTO 49
  IF ~  !Global("NeeraRomanceActive","GLOBAL",2)
!Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~BANOME25~ 159
  IF ~  Global("AnomenRomanceActive","GLOBAL",2)
~ THEN GOTO 48
  IF ~  Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~BANOME25~ 158
END

IF ~~ THEN BEGIN 48 // from: 46.2 47.2
  SAY #101806 /* ~[if anomen in romance] It's not your heart I'm after.~ */
  IF ~~ THEN GOTO 49
  IF ~  !Global("NeeraRomanceActive","GLOBAL",2)
!Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~BANOME25~ 159
END

IF ~~ THEN BEGIN 49 // from: 46.0 47.0 48.0
  SAY #101808 /* ~We should shout our love from the treetops and stamp it onto the faces of our enemies!~ */
  IF ~~ THEN GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 49.0
  SAY #101809 /* ~How do you stamp love onto the face of an enemy? I don't know, but, darling Anomen, we WILL find a way!~ */
  IF ~~ THEN EXTERN ~BANOME25~ 160
END

IF ~~ THEN BEGIN 51 // from:
  SAY #101811 /* ~But, darling, we must be together forever! Our hearts eternally entwined, never to be parted—~ */
  IF ~~ THEN EXTERN ~BANOME25~ 161
END

IF ~~ THEN BEGIN 52 // from:
  SAY #101813 /* ~Sounds like a plan.~ */
  IF ~~ THEN EXIT
END

IF ~  IfValidForPartyDialogue("Cernd")
IfValidForPartyDialogue("Neera")
CombatCounter(0)
See("Cernd")
!AreaType(DUNGEON)
Global("OHN_cernd25","GLOBAL",0)
~ THEN BEGIN 53 // from:
  SAY #101814 /* ~It must be nice, being so peaceful all the time.~ */
  IF ~~ THEN DO ~SetGlobal("OHN_cernd25","GLOBAL",1)
~ EXTERN ~BCERND25~ 61
END

IF ~~ THEN BEGIN 54 // from:
  SAY #101816 /* ~Do you enjoy being so cryptic?~ */
  IF ~~ THEN EXTERN ~BCERND25~ 62
END

IF ~~ THEN BEGIN 55 // from:
  SAY #101818 /* ~I'll take that as a yes.~ */
  IF ~~ THEN EXTERN ~BCERND25~ 63
END

IF ~~ THEN BEGIN 56 // from:
  SAY #101820 /* ~I'm gonna go talk to someone else now.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 57 // from:
  SAY #101822 /* ~This again? Come on, Dorn, just leave me alone.~ */
  IF ~~ THEN EXTERN ~BDORN25~ 72
END

IF ~~ THEN BEGIN 58 // from:
  SAY #101824 /* ~I'm not denying anything. You might be willing to give up whatever soul you've got left for power, but I'm happy the way I am.~ */
  IF ~~ THEN EXTERN ~BDORN25~ 73
END

IF ~~ THEN BEGIN 59 // from:
  SAY #101826 /* ~You know what? I can live with that. Now go pester someone else about their destructive potential, why don't you?~ */
  IF ~~ THEN EXIT
END

IF ~  IfValidForPartyDialogue("Edwin")
IfValidForPartyDialogue("Neera")
CombatCounter(0)
See("Edwin")
!AreaType(DUNGEON)
Global("OHN_edwin25","GLOBAL",0)
~ THEN BEGIN 60 // from:
  SAY #101827 /* ~You should watch yourself, Edwin. <CHARNAME> wants us to work together, so I won't deliberately kill you. But it'd be an awful shame if I accidentally surged and you got turned into a sandwich.~ */
  IF ~~ THEN DO ~SetGlobal("OHN_edwin25","GLOBAL",1)
~ EXTERN ~BEDWIN25~ 55
END

IF ~~ THEN BEGIN 61 // from:
  SAY #101829 /* ~Don't try me, Red Wizard. I've had more than enough of your kind in my life.~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 56
END

IF ~~ THEN BEGIN 62 // from:
  SAY #101831 /* ~Blink. Blink blink. Blinky blink blink blink.~ */
  IF ~~ THEN GOTO 63
END

IF ~~ THEN BEGIN 63 // from: 62.0
  SAY #101832 /* ~Still here. You're all talk, Edwin.~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 57
END

IF ~  IfValidForPartyDialogue("Haerdalis")
IfValidForPartyDialogue("Neera")
CombatCounter(0)
See("Haerdalis")
!AreaType(DUNGEON)
Global("OHN_haerdalis25","GLOBAL",0)
~ THEN BEGIN 64 // from:
  SAY #101834 /* ~Haer'Dalis, remember that time I lent you my comb?~ */
  IF ~~ THEN DO ~SetGlobal("OHN_haerdalis25","GLOBAL",1)
~ EXTERN ~BHAERD25~ 73
END

IF ~~ THEN BEGIN 65 // from:
  SAY #101836 /* ~Well, it's time for payback.~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 74
END

IF ~~ THEN BEGIN 66 // from:
  SAY #101838 /* ~Eww! No. Gods, no. Is that all you ever think about? Ewwwwww. Ew, ew, ewwww.~ */
  IF ~~ THEN GOTO 67
END

IF ~~ THEN BEGIN 67 // from: 66.0
  SAY #101839 /* ~I was going to ask for a song, but you know what? I think I'm okay. I'll just stand over there, crying on the inside.~ */
  IF ~~ THEN EXIT
END

IF ~  IfValidForPartyDialogue("Jaheira")
IfValidForPartyDialogue("Neera")
CombatCounter(0)
See("Jaheira")
!AreaType(DUNGEON)
Global("OHN_jaheira25","GLOBAL",0)
~ THEN BEGIN 68 // from:
  SAY #101840 /* ~Ohmigosh. Oh, Jaheira, I am so, so sorry!~ */
  IF ~~ THEN DO ~SetGlobal("OHN_jaheira25","GLOBAL",1)
~ EXTERN ~BJAHEI25~ 114
END

IF ~~ THEN BEGIN 69 // from:
  SAY #101842 /* ~A lot of things, actually, like the time I lit your hair on fire or the time I elbowed you in the stomach trying to get out of your way or—~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 115
END

IF ~~ THEN BEGIN 70 // from:
  SAY #101844 /* ~I just realized—I never said I was sorry about Khalid.~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 116
END

IF ~~ THEN BEGIN 71 // from:
  SAY #101846 /* ~I liked Khalid; he was nice. He made me soup once, when we were in Bridgefort.~ */
  IF ~~ THEN GOTO 72
END

IF ~~ THEN BEGIN 72 // from: 71.0
  SAY #101847 /* ~Come to think of it, it was REALLY GOOD soup. You wouldn't happen to know the recipe, would you?~ */
  IF ~~ THEN GOTO 73
END

IF ~~ THEN BEGIN 73 // from: 72.0
  SAY #101848 /* ~Er. Never mind. Not the time.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 74 // from:
  SAY #101850 /* ~Uh, no. No. I have not.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 100
END

IF ~~ THEN BEGIN 75 // from:
  SAY #101852 /* ~Accom-assistant?~ */
  IF ~~ THEN EXTERN ~BJAN25~ 101
END

IF ~~ THEN BEGIN 76 // from:
  SAY #101854 /* ~What do you mean, terrifying hair?~ */
  IF ~~ THEN EXTERN ~BJAN25~ 102
END

IF ~~ THEN BEGIN 77 // from:
  SAY #101856 /* ~Turnip-launcher...? Wait, no. I'm good, Jan. Thanks, but I'm just not the thieving type.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 103
END

IF ~~ THEN BEGIN 78 // from:
  SAY #101858 /* ~I think I'll still have to pass.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 104
END

IF ~~ THEN BEGIN 79 // from:
  SAY #101861 /* ~Mooning? Who said I was mooning?~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 97
END

IF ~~ THEN BEGIN 80 // from:
  SAY #101863 /* ~I thought the only things you cared about were food and blood.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 98
END

IF ~~ THEN BEGIN 81 // from:
  SAY #101865 /* ~Whoring and beer?~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 99
END

IF ~~ THEN BEGIN 82 // from:
  SAY #101867 /* ~If you tore it still beating from the chest of an enemy, maybe.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 100
END

IF ~~ THEN BEGIN 83 // from:
  SAY #101870 /* ~That might actually be a not terrible idea. Thanks, Korgan.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 102
END

IF ~  IfValidForPartyDialogue("Mazzy")
IfValidForPartyDialogue("Neera")
CombatCounter(0)
See("Mazzy")
!AreaType(DUNGEON)
Global("OHN_mazzy25","GLOBAL",0)
~ THEN BEGIN 84 // from:
  SAY #101872 /* ~Gah! Damn it!~ */
  IF ~~ THEN DO ~SetGlobal("OHN_mazzy25","GLOBAL",1)
~ EXTERN ~BMAZZY25~ 78
END

IF ~~ THEN BEGIN 85 // from:
  SAY #101874 /* ~No! Your stupid god has!~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 79
END

IF ~~ THEN BEGIN 86 // from:
  SAY #101876 /* ~I'm sorry, it's just—ugh! How can you NOT be angry at him?~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 80
END

IF ~~ THEN BEGIN 87 // from:
  SAY #101878 /* ~I don't get it. You want to be a paladin, HIS paladin. You're qualified, and you've done so much good in his name. Why would he not make you a paladin?~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 81
END

IF ~~ THEN BEGIN 88 // from:
  SAY #101880 /* ~It just doesn't seem fair.~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 82
END

IF ~  IfValidForPartyDialogue("Valygar")
IfValidForPartyDialogue("Neera")
CombatCounter(0)
See("Valygar")
!AreaType(DUNGEON)
Global("OHN_valygar25","GLOBAL",0)
~ THEN BEGIN 89 // from:
  SAY #101891 /* ~Hey, Valygar! How do you keep your braids so neat?~ */
  IF ~~ THEN DO ~SetGlobal("OHN_valygar25","GLOBAL",1)
~ EXTERN ~BVALYG25~ 67
END

IF ~~ THEN BEGIN 90 // from:
  SAY #101893 /* ~Any tips?~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 68
END

IF ~~ THEN BEGIN 91 // from:
  SAY #101895 /* ~Right. Well.~ */
  IF ~~ THEN GOTO 92
END

IF ~~ THEN BEGIN 92 // from: 91.0
  SAY #101896 /* ~Good chat! Let's do it again sometime.~ */
  IF ~~ THEN GOTO 93
END

IF ~~ THEN BEGIN 93 // from: 92.0
  SAY #101897 /* ~Or, you know. Not.~ */
  IF ~~ THEN EXIT
END

IF ~  IfValidForPartyDialogue("Neera")
IfValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Hexxat")
!AreaType(DUNGEON)
Global("OHH_neera25","GLOBAL",0)
~ THEN BEGIN 94 // from:
  SAY #102231 /* ~You know, Hexxat, you've never told us how old you actually are.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_neera25","GLOBAL",1)
~ EXTERN ~BHEXXA25~ 53
END

IF ~~ THEN BEGIN 95 // from:
  SAY #102233 /* ~Oh.~ */
  IF ~~ THEN GOTO 96
END

IF ~~ THEN BEGIN 96 // from: 95.0
  SAY #102234 /* ~All right then.~ */
  IF ~~ THEN GOTO 97
END

IF ~~ THEN BEGIN 97 // from: 96.0
  SAY #102235 /* ~But if you don't mind my asking—~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 54
END

IF ~~ THEN BEGIN 98 // from:
  SAY #102237 /* ~Yeah, all right. I get it.~ */
  IF ~~ THEN GOTO 99
END

IF ~~ THEN BEGIN 99 // from: 98.0
  SAY #102238 /* ~I guess I'll talk to you later, then.~ */
  IF ~~ THEN EXIT
END
