// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BHEXXA25.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BHEXXA25~

IF ~  IfValidForPartyDialogue("Hexxat")
IfValidForPartyDialogue("Rasaad")
CombatCounter(0)
See("Rasaad")
!AreaType(DUNGEON)
Global("OHR_hexxat25","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #101932 /* ~Still suspicious, Rasaad? Don't you think if I wanted your blood, I'd have taken it by now?~ */
  IF ~~ THEN DO ~SetGlobal("OHR_hexxat25","GLOBAL",1)
~ EXTERN ~BRASAA25~ 18
END

IF ~~ THEN BEGIN 1 // from:
  SAY #101934 /* ~Rest easy. I would never partake of a friend of <CHARNAME>—at least, not uninvited. It would be... discourteous.~ */
  IF ~~ THEN EXTERN ~BRASAA25~ 19
END

IF ~~ THEN BEGIN 2 // from:
  SAY #101936 /* ~It is, however, something I'd expect from a Selûnite monk. Expectations are such slippery things, aren't they?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #102112 /* ~Oh?~ */
  IF ~~ THEN EXTERN ~BDORN25~ 63
END

IF ~~ THEN BEGIN 4 // from:
  SAY #102114 /* ~It is not your place to judge my decisions, blackguard.~ */
  IF ~~ THEN GOTO 5
  IF ~  OR(2)
Global("OHD_urgothoz_patron","GLOBAL",1)
Global("OHD_azothet_patron","GLOBAL",1)
~ THEN EXTERN ~BDORN25~ 65
  IF ~  Global("OHD_urgothoz_patron","GLOBAL",0)
Global("OHD_azothet_patron","GLOBAL",0)
~ THEN EXTERN ~BDORN25~ 64
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #102117 /* ~Enough! My decision is made. Neither you nor any other will sway me from my path.~ */
  IF ~~ THEN EXTERN ~BDORN25~ 66
END

IF ~~ THEN BEGIN 6 // from:
  SAY #102119 /* ~That is a mistake I never made with you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #99095 /* ~Please, Aerie. Call me Hexxat.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 173
END

IF ~~ THEN BEGIN 8 // from:
  SAY #99097 /* ~Your suffering will end soon, I promise you that.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_aeriefight","GLOBAL",1)
~ EXIT
END

IF ~  IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Anomen")
!AreaType(DUNGEON)
Global("OHH_anomen25","GLOBAL",0)
~ THEN BEGIN 9 // from:
  SAY #102139 /* ~There are few things we agree on, you and I.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_anomen25","GLOBAL",1)
~ EXTERN ~BANOME25~ 147
END

IF ~~ THEN BEGIN 10 // from:
  SAY #102141 /* ~The Bhaalspawn threat must be eradicated, though. We are of one mind on that?~ */
  IF ~~ THEN EXTERN ~BANOME25~ 148
END

IF ~~ THEN BEGIN 11 // from:
  SAY #102143 /* ~Then focus on killing the enemy, Anomen. Not on those who stand by your side.~ */
  IF ~~ THEN EXTERN ~BANOME25~ 149
END

IF ~~ THEN BEGIN 12 // from:
  SAY #102145 /* ~Yet here I am.~ */
  IF ~~ THEN EXTERN ~BANOME25~ 150
END

IF ~~ THEN BEGIN 13 // from:
  SAY #102147 /* ~Well?~ */
  IF ~~ THEN EXTERN ~BANOME25~ 151
END

IF ~  HasItem("ohhcloak",Myself)
IfValidForPartyDialogue("Edwin")
IfValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Edwin")
!AreaType(DUNGEON)
Global("OHH_edwin25","GLOBAL",0)
~ THEN BEGIN 14 // from:
  SAY #102159 /* ~No.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_edwin25","GLOBAL",1)
~ EXTERN ~BEDWIN25~ 50
END

IF ~~ THEN BEGIN 15 // from:
  SAY #102161 /* ~Hands off.~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 51
END

IF ~~ THEN BEGIN 16 // from:
  SAY #102163 /* ~I said no!~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 52
END

IF ~~ THEN BEGIN 17 // from:
  SAY #102165 /* ~Not five minutes, not one minute, not one godsdamned second. The answer is no.~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 53
END

IF ~~ THEN BEGIN 18 // from:
  SAY #102169 /* ~<CHARNAME> is helping me complete a task. You know this.~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 70
END

IF ~~ THEN BEGIN 19 // from:
  SAY #102171 /* ~Perhaps, perhaps not. In my experience, one can never have too many friends.~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 71
END

IF ~~ THEN BEGIN 20 // from:
  SAY #102173 /* ~I am an open book, Haer'Dalis, to anyone with the eyes to see.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 21 // from:
  SAY #102175 /* ~Thank you, but no.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 123
END

IF ~~ THEN BEGIN 22 // from:
  SAY #102179 /* ~I'm glad someone can forget, if only momentarily. It's a luxury I am, regrettably, not afforded.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 23 // from:
  SAY #102181 /* ~Of course.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 127
END

IF ~~ THEN BEGIN 24 // from:
  SAY #102184 /* ~I know what you meant.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 129
END

IF ~~ THEN BEGIN 25 // from:
  SAY #102186 /* ~Would you enjoy it? Never dying, never enjoying food, never feeling the sun on your face? Never feeling warmth.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 130
END

IF ~~ THEN BEGIN 26 // from:
  SAY #102188 /* ~Oh yes. Much more.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 27 // from:
  SAY #102190 /* ~Oh?~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 110
END

IF ~~ THEN BEGIN 28 // from:
  SAY #102192 /* ~I would feel the same in your position.~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 111
END

IF ~~ THEN BEGIN 29 // from:
  SAY #102194 /* ~I'll be sure to bear that in mind.~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 112
END

IF ~~ THEN BEGIN 30 // from:
  SAY #102196 /* ~That means a lot to me, Jaheira. Sincerely. Thank you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 31 // from:
  SAY #102198 /* ~It's nothing.~ */
  IF ~~ THEN EXTERN ~BKELDO25~ 57
END

IF ~~ THEN BEGIN 32 // from:
  SAY #102200 /* ~Your concern is touching, paladin.~ */
  IF ~~ THEN EXTERN ~BKELDO25~ 58
END

IF ~~ THEN BEGIN 33 // from:
  SAY #102202 /* ~If there were anything I could do to change that, I would. I'm afraid it's out of my hands.~ */
  IF ~~ THEN EXTERN ~BKELDO25~ 59
END

IF ~~ THEN BEGIN 34 // from:
  SAY #102204 /* ~I'll go do that... over there, if it's all the same to you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 35 // from:
  SAY #102206 /* ~Many don't.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 93
END

IF ~~ THEN BEGIN 36 // from:
  SAY #102208 /* ~More than one, I think.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 94
END

IF ~~ THEN BEGIN 37 // from:
  SAY #102210 /* ~Sleep with it atop your bedroll, dwarf. Keep it beneath and you'll never reach it in time.~ */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.0
  SAY #102211 /* ~Not that you'll ever need it. But if you did... Yes, best to keep it on top.~ */
  IF ~~ THEN EXIT
END

IF ~  IfValidForPartyDialogue("Mazzy")
IfValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Mazzy")
!AreaType(DUNGEON)
Global("OHH_mazzy25","GLOBAL",0)
~ THEN BEGIN 39 // from:
  SAY #102212 /* ~Thank you, Mazzy.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_mazzy25","GLOBAL",1)
~ EXTERN ~BMAZZY25~ 73
END

IF ~~ THEN BEGIN 40 // from:
  SAY #102214 /* ~I saw what you did in that last fight. You put yourself in harm's way to protect me.~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 74
END

IF ~~ THEN BEGIN 41 // from:
  SAY #102216 /* ~I appreciate it.~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 75
END

IF ~~ THEN BEGIN 42 // from:
  SAY #102218 /* ~I'm sorry to hear that.~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 76
END

IF ~  IfValidForPartyDialogue("Nalia")
IfValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Nalia")
!AreaType(DUNGEON)
Global("OHH_nalia25","GLOBAL",0)
~ THEN BEGIN 43 // from:
  SAY #102226 /* ~You've become quite the archmage, Nalia.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_nalia25","GLOBAL",1)
~ EXTERN ~BNALIA25~ 62
END

IF ~~ THEN BEGIN 44 // from:
  SAY #102228 /* ~To offer some advice. You are powerful, but do not—~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 63
END

IF ~~ THEN BEGIN 45 // from:
  SAY #102230 /* ~Nothing good comes of hubris, mage. Remember that.~ */
  IF ~~ THEN EXIT
END

IF ~  IfValidForPartyDialogue("Sarevok")
IfValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Sarevok")
!AreaType(DUNGEON)
Alignment("Sarevok",MASK_EVIL)
Global("OHH_sarevok25","GLOBAL",0)
~ THEN BEGIN 46 // from:
  SAY #102239 /* ~So it was you who caused <CHARNAME> so much trouble on the Sword Coast.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_sarevok25","GLOBAL",1)
~ EXTERN ~BSAREV25~ 167
END

IF ~~ THEN BEGIN 47 // from:
  SAY #102241 /* ~History is written by the victors.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 168
END

IF ~~ THEN BEGIN 48 // from:
  SAY #102243 /* ~None have written of me yet; I doubt any will start now. In death I shall be no different than I was in life: in the shadows, forgotten, naught but whispers and secrets.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 169
END

IF ~~ THEN BEGIN 49 // from:
  SAY #102259 /* ~It can be difficult.~ */
  IF ~~ THEN EXTERN ~BVICON25~ 165
END

IF ~~ THEN BEGIN 50 // from:
  SAY #102261 /* ~It's nothing I can't handle. Unless you're offering...?~ */
  IF ~~ THEN EXTERN ~BVICON25~ 166
END

IF ~~ THEN BEGIN 51 // from:
  SAY #102263 /* ~Watch yourself, drow. A vampire's attention can be a dangerous thing.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 52 // from:
  SAY #88632 /* ~We should enjoy the silence while we may.~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BRASAA25~ 44
END

IF ~~ THEN BEGIN 53 // from:
  SAY #102232 /* ~You are very observant.~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 95
END

IF ~~ THEN BEGIN 54 // from:
  SAY #102236 /* ~Have I mentioned how observant you are recently, Neera?~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 98
END
