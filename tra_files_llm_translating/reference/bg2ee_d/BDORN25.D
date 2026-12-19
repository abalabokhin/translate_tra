// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BDORN25.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BDORN25~

IF ~~ THEN BEGIN 0 // from:
  SAY #99728 /* ~High praise.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 154
END

IF ~~ THEN BEGIN 1 // from:
  SAY #99730 /* ~Normally, I'd slay you for that—but I imagine you're used to dying by now.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 155
END

IF ~~ THEN BEGIN 2 // from:
  SAY #99732 /* ~No. You're bound to <CHARNAME>.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 156
END

IF ~~ THEN BEGIN 3 // from:
  SAY #99734 /* ~Tell it to someone else, Sarevok. Tell it to yourself, if it makes you feel better. I know the truth.~ */
  IF ~~ THEN EXIT
END

IF ~  IfValidForPartyDialogue("Sarevok")
IfValidForPartyDialogue("Dorn")
IfValidForPartyDialogue("Korgan")
CombatCounter(0)
See("Korgan")
See("Sarevok")
Alignment("Sarevok",MASK_EVIL)
!AreaType(DUNGEON)
Global("OHD_sarevok_korgan","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #99754 /* ~...and so I threw him into the volcano!~ */
  IF ~~ THEN DO ~SetGlobal("OHD_sarevok_korgan","GLOBAL",1)
~ EXTERN ~BKORGA25~ 78
END

IF ~~ THEN BEGIN 5 // from:
  SAY #99760 /* ~I think we're all agreed the fool ended up where he belonged.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 81
END

IF ~~ THEN BEGIN 6 // from:
  SAY #99764 /* ~I'm sure <CHARNAME> will give us ample opportunity to shed blood by the bucketful.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 83
END

IF ~~ THEN BEGIN 7 // from:
  SAY #99768 /* ~The screams of your victims as you cleave them in twain?~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 85
END

IF ~~ THEN BEGIN 8 // from:
  SAY #99771 /* ~A little abstract for my taste.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 162
END

IF ~~ THEN BEGIN 9 // from:
  SAY #99774 /* ~Only for now. Some time soon, the three of us shall visit a tavern.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 163
END

IF ~  IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("Dorn")
CombatCounter(0)
See("Aerie")
!AreaType(DUNGEON)
Global("OHD_aerie25","GLOBAL",0)
~ THEN BEGIN 10 // from:
  SAY #101984 /* ~You have become a powerful witch, Aerie. You are a child no more, yet you cling to your ideals like a babe to her mother's teat.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_aerie25","GLOBAL",1)
~ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #101985 /* ~Why not take your first steps as a woman and throw aside these ridiculous standards? Embrace power, as you were meant to!~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 169
END

IF ~~ THEN BEGIN 12 // from:
  SAY #101987 /* ~I know it. Mercy is weakness. Hesitation is death. Your flawed morals blind you to the truth.~ */
  IF ~~ THEN EXIT
  IF ~  Global("OHD_urgothoz_patron","GLOBAL",0)
Global("OHD_azothet_patron","GLOBAL",0)
~ THEN EXTERN ~BAERIE25~ 171
  IF ~  OR(2)
Global("OHD_urgothoz_patron","GLOBAL",1)
Global("OHD_azothet_patron","GLOBAL",1)
~ THEN GOTO 13
  IF ~  OR(2)
Global("OHD_urgothoz_patron","GLOBAL",1)
Global("OHD_azothet_patron","GLOBAL",1)
~ THEN EXTERN ~BAERIE25~ 170
END

IF ~~ THEN BEGIN 13 // from: 12.2
  SAY #101989 /* ~Careful, girl. Or you may feel the power of that vile demon firsthand.~ */
  IF ~~ THEN EXIT
  IF ~  Global("OHD_urgothoz_patron","GLOBAL",0)
Global("OHD_azothet_patron","GLOBAL",0)
~ THEN EXTERN ~BAERIE25~ 171
END

IF ~  IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("Dorn")
CombatCounter(0)
See("Anomen")
Alignment("Anomen",CHAOTIC_NEUTRAL)
!AreaType(DUNGEON)
Global("OHD_anomen25_CN","GLOBAL",0)
~ THEN BEGIN 14 // from:
  SAY #101991 /* ~I see potential in you, Anomen.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_anomen25_CN","GLOBAL",1)
~ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #101992 /* ~You are bitter, righteously angry at the insults and injuries you have endured. Now you see the world as it truly is.~ */
  IF ~~ THEN EXTERN ~BANOME25~ 139
END

IF ~~ THEN BEGIN 16 // from:
  SAY #101994 /* ~I offer an alliance.~ */
  IF ~~ THEN EXTERN ~BANOME25~ 140
END

IF ~~ THEN BEGIN 17 // from:
  SAY #101996 /* ~We could do great things together, you and I.~ */
  IF ~~ THEN EXTERN ~BANOME25~ 141
END

IF ~~ THEN BEGIN 18 // from:
  SAY #101999 /* ~Someone's blood would be.~ */
  IF ~~ THEN EXTERN ~BANOME25~ 144
END

IF ~~ THEN BEGIN 19 // from:
  SAY #102001 /* ~I act for my own good, no other's.~ */
  IF ~~ THEN EXTERN ~BANOME25~ 145
END

IF ~~ THEN BEGIN 20 // from:
  SAY #102003 /* ~When it is done, I may begin my own crusade of blood. Perhaps you will be the first to fall.~ */
  IF ~~ THEN EXTERN ~BANOME25~ 146
END

IF ~  IfValidForPartyDialogue("Cernd")
IfValidForPartyDialogue("Dorn")
CombatCounter(0)
See("Cernd")
!AreaType(DUNGEON)
Global("OHD_cernd25","GLOBAL",0)
~ THEN BEGIN 21 // from:
  SAY #102005 /* ~I do not understand you, druid. You profess a desire to protect nature, but neglect to harness her destructive strength. Why?~ */
  IF ~~ THEN DO ~SetGlobal("OHD_cernd25","GLOBAL",1)
~ EXTERN ~BCERND25~ 55
END

IF ~~ THEN BEGIN 22 // from:
  SAY #102007 /* ~Necessary? Forests fall to woodsmen's axes, animals are hunted to rarity, and rivers are poisoned by the sewage of cities!~ */
  IF ~~ THEN EXTERN ~BCERND25~ 56
END

IF ~~ THEN BEGIN 23 // from:
  SAY #102009 /* ~Even so. I have seen storms the likes of which can devastate large towns. Wildfires that burned through entire forests. Why do you hold back?~ */
  IF ~~ THEN EXTERN ~BCERND25~ 57
END

IF ~~ THEN BEGIN 24 // from:
  SAY #102012 /* ~You are weak.~ */
  IF ~~ THEN EXTERN ~BCERND25~ 59
END

IF ~~ THEN BEGIN 25 // from:
  SAY #102022 /* ~Why would I listen to the word of a disgraced Red Wizard?~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 43
END

IF ~~ THEN BEGIN 26 // from:
  SAY #102024 /* ~Provide it quickly, then.~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 44
END

IF ~~ THEN BEGIN 27 // from:
  SAY #102026 /* ~My patron affords me more power than you will ever wield, mage. It is well worth the cost.~ */
  IF ~~ THEN GOTO 28
  IF ~  Global("OHD_azothet_patron","GLOBAL",1)
~ THEN EXTERN ~BEDWIN25~ 46
  IF ~  Global("OHD_urgothoz_patron","GLOBAL",1)
~ THEN EXTERN ~BEDWIN25~ 45
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #102029 /* ~If you are, I'll not burn alone.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 29 // from:
  SAY #102031 /* ~Did I ask your opinion, mage?~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 48
END

IF ~~ THEN BEGIN 30 // from:
  SAY #102033 /* ~But is it worth the cost?~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 49
END

IF ~~ THEN BEGIN 31 // from:
  SAY #102036 /* ~Yes.~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 66
END

IF ~~ THEN BEGIN 32 // from:
  SAY #102038 /* ~It is there, planewalker, but you want no part of it.~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 67
END

IF ~~ THEN BEGIN 33 // from:
  SAY #102040 /* ~I am not your friend.~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 68
END

IF ~~ THEN BEGIN 34 // from:
  SAY #102042 /* ~An ally. For now.~ */
  IF ~~ THEN EXIT
END

IF ~  IfValidForPartyDialogue("Imoen2")
IfValidForPartyDialogue("Dorn")
CombatCounter(0)
See("Imoen2")
!AreaType(DUNGEON)
Global("OHD_imoen25","GLOBAL",0)
~ THEN BEGIN 35 // from:
  SAY #102049 /* ~Where is your bloodlust, girl? Your insatiable urge to kill? A child of Bhaal should be of more use than this.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_imoen25","GLOBAL",1)
~ EXTERN ~BIMOEN25~ 118
END

IF ~~ THEN BEGIN 36 // from:
  SAY #102051 /* ~You battle your birthright more than your enemies. You are weak.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 119
END

IF ~~ THEN BEGIN 37 // from:
  SAY #102053 /* ~There are other uses for that strength. Better ones.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 121
  IF ~  OR(2)
Global("OHD_urgothoz_patron","GLOBAL",1)
Global("OHD_azothet_patron","GLOBAL",1)
~ THEN GOTO 38
  IF ~  OR(2)
Global("OHD_urgothoz_patron","GLOBAL",1)
Global("OHD_azothet_patron","GLOBAL",1)
~ THEN EXTERN ~BIMOEN25~ 120
END

IF ~~ THEN BEGIN 38 // from: 37.1
  SAY #102055 /* ~You are the child of a god.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 121
END

IF ~  IfValidForPartyDialogue("Jaheira")
IfValidForPartyDialogue("Dorn")
CombatCounter(0)
See("Jaheira")
!AreaType(DUNGEON)
Global("OHD_jaheira25","GLOBAL",0)
~ THEN BEGIN 39 // from:
  SAY #102057 /* ~You have fire. I respect that. But I warn you, druid: Attempt to poison me again and you will not see the next sunrise.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_jaheira25","GLOBAL",1)
~ EXTERN ~BJAHEI25~ 105
END

IF ~~ THEN BEGIN 40 // from:
  SAY #102059 /* ~This concoction. You neglected to account for my orc blood. Next time, try something more potent.~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 106
END

IF ~~ THEN BEGIN 41 // from:
  SAY #102061 /* ~Then how do you explain this vile brew?~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 107
END

IF ~~ THEN BEGIN 42 // from:
  SAY #102063 /* ~IT IS POISON.~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 108
END

IF ~~ THEN BEGIN 43 // from:
  SAY #102066 /* ~Then you have a limited imagination, dwarf.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 89
END

IF ~~ THEN BEGIN 44 // from:
  SAY #102068 /* ~I have seen your women, dwarf. That you were born at all tells me it is not a matter of great concern for your kind.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 90
END

IF ~~ THEN BEGIN 45 // from:
  SAY #102070 /* ~It is all a matter of power and pleasure. I will take those things with whomever I can.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 91
END

IF ~  IfValidForPartyDialogue("Mazzy")
IfValidForPartyDialogue("Dorn")
CombatCounter(0)
See("Mazzy")
!AreaType(DUNGEON)
Global("OHD_mazzy25","GLOBAL",0)
~ THEN BEGIN 46 // from:
  SAY #102072 /* ~That one of your limited stature should be so irritating... it is truly impressive.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_mazzy25","GLOBAL",1)
~ EXTERN ~BMAZZY25~ 70
END

IF ~~ THEN BEGIN 47 // from:
  SAY #102074 /* ~Hrm. You are a vile pest, halfling, but you are not without wit.~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 71
END

IF ~~ THEN BEGIN 48 // from:
  SAY #102076 /* ~But?~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 72
END

IF ~  IfValidForPartyDialogue("Minsc")
IfValidForPartyDialogue("Dorn")
CombatCounter(0)
See("Minsc")
!AreaType(DUNGEON)
Global("OHD_minsc25","GLOBAL",0)
~ THEN BEGIN 49 // from:
  SAY #102078 /* ~Cease your whistling, Rashemi, before I end your halfwit existence once and for all.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_minsc25","GLOBAL",1)
~ EXTERN ~BMINSC25~ 61
END

IF ~~ THEN BEGIN 50 // from:
  SAY #102080 /* ~Your blood will join it if you don't cease that infernal noise!~ */
  IF ~~ THEN EXTERN ~BMINSC25~ 62
END

IF ~~ THEN BEGIN 51 // from:
  SAY #102082 /* ~You are nothing more than a child. I've better things to do with my time than argue with you.~ */
  IF ~~ THEN EXIT
END

IF ~  IfValidForPartyDialogue("Viconia")
IfValidForPartyDialogue("Dorn")
CombatCounter(0)
See("Viconia")
!AreaType(DUNGEON)
Global("OHD_viconia25","GLOBAL",0)
~ THEN BEGIN 52 // from:
  SAY #102087 /* ~So here we are again, in the eye of the storm.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_viconia25","GLOBAL",1)
~ EXTERN ~BVICON25~ 160
END

IF ~~ THEN BEGIN 53 // from:
  SAY #102089 /* ~Aye. A whirlwind of chaos and death, striking out across Tethyr... My kind of fight.~ */
  IF ~~ THEN EXTERN ~BVICON25~ 161
END

IF ~~ THEN BEGIN 54 // from:
  SAY #102091 /* ~You are not?~ */
  IF ~~ THEN EXTERN ~BVICON25~ 162
END

IF ~~ THEN BEGIN 55 // from:
  SAY #102093 /* ~You worry we're too exposed?~ */
  IF ~~ THEN EXTERN ~BVICON25~ 163
END

IF ~~ THEN BEGIN 56 // from:
  SAY #102095 /* ~The terror in our enemies' eyes as their bodies burn is a reward worth the risk.~ */
  IF ~~ THEN EXIT
END

IF ~  IfValidForPartyDialogue("Rasaad")
IfValidForPartyDialogue("Dorn")
CombatCounter(0)
See("Rasaad")
!AreaType(DUNGEON)
GlobalGT("OHR_TOB_PLOT","GLOBAL",8)
Global("OHD_rasaad25","GLOBAL",0)
~ THEN BEGIN 57 // from:
  SAY #102102 /* ~Tell me, monk: Do you feel better now, having faced Alorgoth?~ */
  IF ~~ THEN DO ~SetGlobal("OHD_rasaad25","GLOBAL",1)
~ EXTERN ~BRASAA25~ 40
END

IF ~~ THEN BEGIN 58 // from:
  SAY #102104 /* ~I don't care. I am just... curious.~ */
  IF ~~ THEN EXTERN ~BRASAA25~ 41
END

IF ~~ THEN BEGIN 59 // from:
  SAY #102106 /* ~Have I hit a nerve, Selûnite? Has your encounter left you drained? Unsure?~ */
  IF ~~ THEN EXTERN ~BRASAA25~ 42
END

IF ~~ THEN BEGIN 60 // from:
  SAY #102108 /* ~Your rage is a source of strength, Rasaad. Harness that anger and it will become a weapon.~ */
  IF ~~ THEN EXTERN ~BRASAA25~ 43
END

IF ~~ THEN BEGIN 61 // from:
  SAY #102110 /* ~It's never too late to start.~ */
  IF ~~ THEN EXIT
END

IF ~  IfValidForPartyDialogue("Hexxat")
IfValidForPartyDialogue("Dorn")
CombatCounter(0)
See("Hexxat")
!AreaType(DUNGEON)
!Global("OHH_cabkorkleave","GLOBAL",1)
!Global("OHH_finaljournal","GLOBAL",1)
Global("OHD_hexxat25","GLOBAL",0)
~ THEN BEGIN 62 // from:
  SAY #102111 /* ~You are making a mistake.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_hexxat25","GLOBAL",1)
~ EXTERN ~BHEXXA25~ 3
END

IF ~~ THEN BEGIN 63 // from:
  SAY #102113 /* ~Don't play the fool with me, vampire.~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 4
END

IF ~~ THEN BEGIN 64 // from:
  SAY #102115 /* ~I am a blackguard no longer. I saw the folly of my ways and corrected them. You would do well to follow my example.~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 5
  IF ~  OR(2)
Global("OHD_urgothoz_patron","GLOBAL",1)
Global("OHD_azothet_patron","GLOBAL",1)
~ THEN GOTO 65
END

IF ~~ THEN BEGIN 65 // from: 64.1
  SAY #102116 /* ~I say it is. You are making a mistake, one you will regret 'til the end of your all-too-mortal—~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 5
END

IF ~~ THEN BEGIN 66 // from:
  SAY #102118 /* ~I respected you once.~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 6
END

IF ~~ THEN BEGIN 67 // from:
  SAY #102121 /* ~Trained?~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 165
END

IF ~~ THEN BEGIN 68 // from:
  SAY #102123 /* ~My skills are borne of battle and blood, not leeched from some aging fool.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 166
END

IF ~~ THEN BEGIN 69 // from:
  SAY #102125 /* ~Regrets? I've had a few. I doubt casting aspersions upon your precious mentor will ever be counted among them.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 70 // from:
  SAY #88629 /* ~Mark me, <CHARNAME>—this will be but a temporary respite. Say the word and I shall silence them permanently. ~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BRASAA25~ 44
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~BHEXXA25~ 52
  IF ~  IfValidForPartyDialogue("JAN")
~ THEN EXTERN ~BJAN25~ 98
  IF ~  IfValidForPartyDialogue("MAZZY")
~ THEN EXTERN ~BMAZZY25~ 77
END

IF ~  IfValidForPartyDialogue("Dorn")
IfValidForPartyDialogue("Neera")
CombatCounter(0)
See("Neera")
!AreaType(DUNGEON)
Global("OHN_dorn25","GLOBAL",0)
~ THEN BEGIN 71 // from:
  SAY #101821 /* ~Has the time come, girl? Are you ready to embrace the power within you?~ */
  IF ~~ THEN DO ~SetGlobal("OHN_dorn25","GLOBAL",1)
~ EXTERN ~BNEERA25~ 57
END

IF ~~ THEN BEGIN 72 // from:
  SAY #101823 /* ~I know you feel it within you. Do not deny yourself, Neera.~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 58
END

IF ~~ THEN BEGIN 73 // from:
  SAY #101825 /* ~Such destructive potential, wasted. You disappoint me.~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 59
END
