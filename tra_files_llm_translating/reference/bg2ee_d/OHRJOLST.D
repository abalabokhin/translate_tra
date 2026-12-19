// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRJOLST.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRJOLST~

IF ~~ THEN BEGIN 0 // from:
  SAY #79161 /* ~Something with claws is never defenseless, Horvat.~ [OH79161] */
  IF ~~ THEN EXTERN ~OHRCOREN~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #79168 /* ~Yo!~ [OH79168] */
  IF ~~ THEN EXTERN ~OHRBLYNN~ 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #79212 /* ~Ho there. You'll want to keep your distance from the bear—he's of a slashing temperament.~ [OH79212] */
  IF ~~ THEN REPLY #79213 /* ~I have nothing to fear from him.~ */ EXTERN ~WILSON~ 10
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #79214 /* ~I shall do so.~ */ EXTERN ~VICONIJ~ 311
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #79214 /* ~I shall do so.~ */ EXIT
  IF ~~ THEN REPLY #79215 /* ~I am <CHARNAME>. I wish to purchase this bear. Is he for sale?~ */ GOTO 8
  IF ~~ THEN REPLY #79216 /* ~If it slashes me, it'll soon learn the error of its ways. Its... slashing ways.~ */ EXTERN ~WILSON~ 10
END

IF ~  Global("ohr_wilson_free","oh4100",0)
~ THEN BEGIN 3 // from:
  SAY #79219 /* ~Best be on your way, <PRO_RACE>. The Twofolders'll be back soon, and they're not too picky about whose blood they shed.~ [OH79219] */
  IF ~~ THEN REPLY #79220 /* ~I'll leave when my business here is done.~ */ GOTO 5
  IF ~~ THEN REPLY #79221 /* ~I hear what you're saying. Farewell.~ */ EXIT
  IF ~~ THEN REPLY #79222 /* ~Nor am I.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.2
  SAY #79223 /* ~And who are you, then?~ [OH79223] */
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN REPLY #79224 /* ~My name is <CHARNAME>. I would have this bear as a companion. Name your price.~ */ EXTERN ~NEERAJ~ 6
  IF ~  !IfValidForPartyDialogue("NEERA")
~ THEN REPLY #79224 /* ~My name is <CHARNAME>. I would have this bear as a companion. Name your price.~ */ GOTO 8
  IF ~~ THEN REPLY #79225 /* ~Doesn't matter. Fare you well, beastmaster.~ */ EXIT
  IF ~~ THEN REPLY #79226 /* ~I am this bear's new owner.~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 3.0
  SAY #79230 /* ~What business is that?~ [OH79230] */
  IF ~~ THEN REPLY #79231 /* ~To free this bear.~ */ GOTO 8
  IF ~~ THEN REPLY #79232 /* ~To purchase a blanket. Do you have one?~ */ GOTO 6
  IF ~  CheckStatGT(Player1,14,DEX)
~ THEN REPLY #79233 /* ~I would see the monster who imprisoned this noble beast dead. That's you, isn't it? It would be terribly convenient if it were.~ */ GOTO 19
  IF ~  CheckStatLT(Player1,15,DEX)
~ THEN REPLY #79233 /* ~I would see the monster who imprisoned this noble beast dead. That's you, isn't it? It would be terribly convenient if it were.~ */ GOTO 20
END

IF ~~ THEN BEGIN 6 // from: 5.1
  SAY #79234 /* ~Not for sale.~ [OH79234] */
  IF ~~ THEN REPLY #79235 /* ~A pity. I'll be on my way, then.~ */ EXIT
  IF ~~ THEN REPLY #79236 /* ~In that case, I'll settle for taking this bear.~ */ GOTO 8
  IF ~  CheckStatGT(Player1,14,DEX)
~ THEN REPLY #79237 /* ~Then I'll warm myself with your blood!~ */ GOTO 19
  IF ~  CheckStatLT(Player1,15,DEX)
~ THEN REPLY #79237 /* ~Then I'll warm myself with your blood!~ */ GOTO 20
END

IF ~~ THEN BEGIN 7 // from: 4.3
  SAY #79238 /* ~You seem to have skipped over the bargaining element of this transaction, <PRO_RACE>.~ [OH79238] */
  IF ~~ THEN REPLY #79239 /* ~How much do you want for the bear?~ */ GOTO 8
  IF ~  CheckStatGT(Player1,15,STR)
CheckStatGT(Player1,15,CHR)
~ THEN REPLY #79240 /* ~And you seem to have skipped over the running for your life part of this transaction.~ */ GOTO 21
  IF ~  OR(2)
CheckStatLT(Player1,16,STR)
CheckStatLT(Player1,16,CHR)
CheckStatGT(Player1,14,DEX)
~ THEN REPLY #79240 /* ~And you seem to have skipped over the running for your life part of this transaction.~ */ GOTO 19
  IF ~  OR(2)
CheckStatLT(Player1,16,STR)
CheckStatLT(Player1,16,CHR)
CheckStatLT(Player1,15,DEX)
~ THEN REPLY #79240 /* ~And you seem to have skipped over the running for your life part of this transaction.~ */ GOTO 20
  IF ~  CheckStatGT(Player1,15,STR)
CheckStatGT(Player1,15,CHR)
~ THEN REPLY #79241 /* ~Here's my bargain: I'll take the bear, and you'll live.~ */ GOTO 21
  IF ~  OR(2)
CheckStatLT(Player1,16,STR)
CheckStatLT(Player1,16,CHR)
CheckStatGT(Player1,14,DEX)
~ THEN REPLY #79241 /* ~Here's my bargain: I'll take the bear, and you'll live.~ */ GOTO 19
  IF ~  OR(2)
CheckStatLT(Player1,16,STR)
CheckStatLT(Player1,16,CHR)
CheckStatLT(Player1,15,DEX)
~ THEN REPLY #79241 /* ~Here's my bargain: I'll take the bear, and you'll live.~ */ GOTO 20
END

IF ~~ THEN BEGIN 8 // from: 2.3 4.1 5.0 6.1 7.0
  SAY #79242 /* ~You want me to sell such a fine specimen? I'd sooner part with my own wife.~ [OH79242] */
  IF ~~ THEN REPLY #79243 /* ~I only want the bear.~ */ GOTO 10
  IF ~~ THEN REPLY #79244 /* ~She must be quite a woman. How much do you want for her?~ */ GOTO 10
  IF ~~ THEN REPLY #79245 /* ~Don't try to upsell me, you manipulative rodent. I saw what happened to the other animals—clearly, you've little use for the beasts in your care.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.2
  SAY #79246 /* ~The Twofolders pay good coin to slaughter the beasts. If you want the bear, I expect you'll do the same—and beat their price to boot.~ [OH79246] */
  IF ~~ THEN REPLY #79247 /* ~And what is their price?~ */ GOTO 11
  IF ~~ THEN REPLY #79248 /* ~Eh. I'm not of a mind to bargain with the likes of you, sleazy.~ */ EXIT
  IF ~  CheckStatGT(Player1,15,STR)
CheckStatGT(Player1,15,CHR)
~ THEN REPLY #79249 /* ~I'm about to beat something to within an inch of their miserable life. Give me the bear, beastmonger. ~ */ GOTO 21
  IF ~  OR(2)
CheckStatLT(Player1,16,STR)
CheckStatLT(Player1,16,CHR)
CheckStatGT(Player1,14,DEX)
~ THEN REPLY #79249 /* ~I'm about to beat something to within an inch of their miserable life. Give me the bear, beastmonger. ~ */ GOTO 19
  IF ~  OR(2)
CheckStatLT(Player1,16,STR)
CheckStatLT(Player1,16,CHR)
CheckStatLT(Player1,15,DEX)
~ THEN REPLY #79249 /* ~I'm about to beat something to within an inch of their miserable life. Give me the bear, beastmonger. ~ */ GOTO 20
END

IF ~~ THEN BEGIN 10 // from: 8.0 8.1
  SAY #79250 /* ~Hah! Good one.~ [OH79250] */
  IF ~~ THEN REPLY #79251 /* ~It was, wasn't it? Many thanks, good day!~ */ EXIT
  IF ~~ THEN REPLY #79252 /* ~Never mind her, then. How much for the bear?~ */ GOTO 11
  IF ~  CheckStatGT(Player1,15,STR)
CheckStatGT(Player1,15,CHR)
~ THEN REPLY #79253 /* ~Here's another good one: Give me the bear, and I won't slay you and your entire family.~ */ GOTO 21
  IF ~  OR(2)
CheckStatLT(Player1,16,STR)
CheckStatLT(Player1,16,CHR)
CheckStatGT(Player1,14,DEX)
~ THEN REPLY #79253 /* ~Here's another good one: Give me the bear, and I won't slay you and your entire family.~ */ GOTO 19
  IF ~  OR(2)
CheckStatLT(Player1,16,STR)
CheckStatLT(Player1,16,CHR)
CheckStatLT(Player1,15,DEX)
~ THEN REPLY #79253 /* ~Here's another good one: Give me the bear, and I won't slay you and your entire family.~ */ GOTO 20
END

IF ~~ THEN BEGIN 11 // from: 9.0 10.1
  SAY #79254 /* ~1,000 gold pieces.~ [OH79254] */
  IF ~  PartyGoldGT(999)
Global("ohr_wilson_plot","global",1)
~ THEN REPLY #79255 /* ~Done!~ */ DO ~TakePartyGold(1000)
SetGlobal("ohr_wilson_free","oh4100",1)
AddexperienceParty(5000)
Unlock("door_wilson")
OpenDoor("door_wilson")
ActionOverride("wilson",EscapeArea())
AddJournalEntry(85051,INFO)
~ EXIT
  IF ~  PartyGoldGT(999)
Global("ohr_wilson_plot","global",0)
~ THEN REPLY #79255 /* ~Done!~ */ DO ~TakePartyGold(1000)
SetGlobal("ohr_wilson_free","oh4100",1)
AddexperienceParty(5000)
Unlock("door_wilson")
OpenDoor("door_wilson")
ActionOverride("wilson",EscapeArea())
~ EXIT
  IF ~~ THEN REPLY #79256 /* ~That's way beyond what I can afford.~ */ GOTO 12
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #79257 /* ~1,000 gold pieces for this mangy creature? Have you been struck about the head recently?~ */ GOTO 12
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #79257 /* ~1,000 gold pieces for this mangy creature? Have you been struck about the head recently?~ */ GOTO 14
END

IF ~~ THEN BEGIN 12 // from: 11.2 11.3 14.4
  SAY #79258 /* ~All right then. 750, and not a copper less. I've a family to feed.~ [OH79258] */
  IF ~  PartyGoldGT(749)
Global("ohr_wilson_plot","global",1)
~ THEN REPLY #79259 /* ~750 gold. I can manage that.~ */ DO ~TakePartyGold(750)
SetGlobal("ohr_wilson_free","oh4100",1)
AddexperienceParty(5000)
Unlock("door_wilson")
OpenDoor("door_wilson")
ActionOverride("wilson",EscapeArea())
AddJournalEntry(85051,INFO)
~ EXIT
  IF ~  PartyGoldGT(749)
Global("ohr_wilson_plot","global",0)
~ THEN REPLY #79259 /* ~750 gold. I can manage that.~ */ DO ~TakePartyGold(750)
SetGlobal("ohr_wilson_free","oh4100",1)
AddexperienceParty(5000)
Unlock("door_wilson")
OpenDoor("door_wilson")
ActionOverride("wilson",EscapeArea())
~ EXIT
  IF ~~ THEN REPLY #79260 /* ~I can see there's going to be no reasoning with you. Good day.~ */ EXIT
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #79261 /* ~A family you'd sooner sell than this bear, if I recall correctly. 500 gold pieces.~ */ GOTO 15
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #79261 /* ~A family you'd sooner sell than this bear, if I recall correctly. 500 gold pieces.~ */ GOTO 13
  IF ~  CheckStatGT(Player1,17,CHR)
~ THEN REPLY #79262 /* ~I'll take the flea-bitten monster off you for 25 gold pieces. And I'll be doing you a favor.~ */ GOTO 21
  IF ~  CheckStatGT(Player1,14,CHR)
CheckStatLT(Player1,18,CHR)
~ THEN REPLY #79262 /* ~I'll take the flea-bitten monster off you for 25 gold pieces. And I'll be doing you a favor.~ */ GOTO 13
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #79262 /* ~I'll take the flea-bitten monster off you for 25 gold pieces. And I'll be doing you a favor.~ */ GOTO 17
END

IF ~~ THEN BEGIN 13 // from: 12.4 12.6 14.6
  SAY #79263 /* ~I said 750, and I meant it, <PRO_RACE>.~ [OH79263] */
  IF ~  PartyGoldGT(749)
Global("ohr_wilson_plot","global",1)
~ THEN REPLY #79264 /* ~Very well.~ */ DO ~TakePartyGold(750)
SetGlobal("ohr_wilson_free","oh4100",1)
AddexperienceParty(5000)
Unlock("door_wilson")
OpenDoor("door_wilson")
ActionOverride("wilson",EscapeArea())
AddJournalEntry(85051,INFO)
~ EXIT
  IF ~  PartyGoldGT(749)
Global("ohr_wilson_plot","global",0)
~ THEN REPLY #79264 /* ~Very well.~ */ DO ~TakePartyGold(750)
SetGlobal("ohr_wilson_free","oh4100",1)
AddexperienceParty(5000)
Unlock("door_wilson")
OpenDoor("door_wilson")
ActionOverride("wilson",EscapeArea())
~ EXIT
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #79265 /* ~It will snow in Hell sooner than I'll give you 750 for this ragged monstrosity.~ */ GOTO 15
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #79265 /* ~It will snow in Hell sooner than I'll give you 750 for this ragged monstrosity.~ */ GOTO 17
  IF ~  CheckStatGT(Player1,17,CHR)
~ THEN REPLY #79266 /* ~Are you really prepared to die over 750 gold pieces?~ */ GOTO 21
  IF ~  CheckStatGT(Player1,14,CHR)
CheckStatLT(Player1,18,CHR)
~ THEN REPLY #79266 /* ~Are you really prepared to die over 750 gold pieces?~ */ GOTO 15
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #79266 /* ~Are you really prepared to die over 750 gold pieces?~ */ GOTO 19
END

IF ~~ THEN BEGIN 14 // from: 11.4
  SAY #79267 /* ~Let's be reasonable here, friend. You want me to sell the last animal I've got available and risk the wrath of the Twofolders who've paid a pretty penny for dozens of others I've brought them. You've got to make it worth my while. 1,000 gold pieces.~ [OH79267] */
  IF ~  PartyGoldGT(999)
Global("ohr_wilson_plot","global",1)
~ THEN REPLY #79268 /* ~Very well. 1,000 gold pieces it is.~ */ DO ~TakePartyGold(1000)
SetGlobal("ohr_wilson_free","oh4100",1)
AddexperienceParty(5000)
Unlock("door_wilson")
OpenDoor("door_wilson")
ActionOverride("wilson",EscapeArea())
AddJournalEntry(85051,INFO)
~ EXIT
  IF ~  PartyGoldGT(999)
Global("ohr_wilson_plot","global",0)
~ THEN REPLY #79268 /* ~Very well. 1,000 gold pieces it is.~ */ DO ~TakePartyGold(1000)
SetGlobal("ohr_wilson_free","oh4100",1)
AddexperienceParty(5000)
Unlock("door_wilson")
OpenDoor("door_wilson")
ActionOverride("wilson",EscapeArea())
~ EXIT
  IF ~~ THEN REPLY #79269 /* ~Choke on your bear!~ */ EXIT
  IF ~  PartyGoldGT(499)
CheckStatGT(Player1,15,CHR)
~ THEN REPLY #79270 /* ~I'll give you 500. It's a good offer.~ */ GOTO 16
  IF ~  PartyGoldGT(499)
CheckStatLT(Player1,16,CHR)
~ THEN REPLY #79270 /* ~I'll give you 500. It's a good offer.~ */ GOTO 12
  IF ~  CheckStatGT(Player1,17,CHR)
~ THEN REPLY #79271 /* ~Here's me being reasonable: You hand over the bear to me, and I won't hand your decapitated head over to your wife.~ */ GOTO 21
  IF ~  CheckStatGT(Player1,14,CHR)
CheckStatLT(Player1,18,CHR)
~ THEN REPLY #79271 /* ~Here's me being reasonable: You hand over the bear to me, and I won't hand your decapitated head over to your wife.~ */ GOTO 13
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #79271 /* ~Here's me being reasonable: You hand over the bear to me, and I won't hand your decapitated head over to your wife.~ */ GOTO 17
END

IF ~~ THEN BEGIN 15 // from: 12.3 13.2 13.5
  SAY #79273 /* ~600, then. Final offer.~ [OH79273] */
  IF ~  PartyGoldGT(599)
Global("ohr_wilson_plot","global",1)
~ THEN REPLY #79274 /* ~Done!~ */ DO ~TakePartyGold(600)
SetGlobal("ohr_wilson_free","oh4100",1)
AddexperienceParty(5000)
Unlock("door_wilson")
OpenDoor("door_wilson")
ActionOverride("wilson",EscapeArea())
AddJournalEntry(85051,INFO)
~ EXIT
  IF ~  PartyGoldGT(599)
Global("ohr_wilson_plot","global",0)
~ THEN REPLY #79274 /* ~Done!~ */ DO ~TakePartyGold(600)
SetGlobal("ohr_wilson_free","oh4100",1)
AddexperienceParty(5000)
Unlock("door_wilson")
OpenDoor("door_wilson")
ActionOverride("wilson",EscapeArea())
~ EXIT
  IF ~  PartyGoldGT(499)
CheckStatGT(Player1,15,CHR)
~ THEN REPLY #79275 /* ~500. Best I can do.~ */ GOTO 16
  IF ~  OR(2)
PartyGoldLT(500)
CheckStatLT(Player1,16,CHR)
~ THEN REPLY #79275 /* ~500. Best I can do.~ */ GOTO 17
  IF ~  CheckStatGT(Player1,14,STR)
CheckStatGT(Player1,17,CHR)
~ THEN REPLY #79276 /* ~Give me the bear and continue breathing. Final offer.~ */ GOTO 21
  IF ~  OR(2)
CheckStatLT(Player1,15,CHR)
CheckStatLT(Player1,18,CHR)
~ THEN REPLY #79276 /* ~Give me the bear and continue breathing. Final offer.~ */ GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 14.3 15.2 17.0
  SAY #79277 /* ~500 gold. Fine. My children will starve, but don't let that bother you.~ [OH79277] */
  IF ~  Global("ohr_wilson_plot","global",1)
~ THEN DO ~TakePartyGold(500)
SetGlobal("ohr_wilson_free","oh4100",1)
AddexperienceParty(5000)
Unlock("door_wilson")
OpenDoor("door_wilson")
ActionOverride("wilson",EscapeArea())
AddJournalEntry(85051,INFO)
~ EXIT
  IF ~  Global("ohr_wilson_plot","global",0)
~ THEN DO ~TakePartyGold(500)
SetGlobal("ohr_wilson_free","oh4100",1)
AddexperienceParty(5000)
Unlock("door_wilson")
OpenDoor("door_wilson")
ActionOverride("wilson",EscapeArea())
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 12.7 13.3 14.7 15.3 15.5
  SAY #79278 /* ~And here I thought we were bargaining in good faith. I can see you don't really want the bear at all.~ [OH79278] */
  IF ~  PartyGoldGT(499)
~ THEN REPLY #79279 /* ~I want it. I just want it for a reasonable price. 500 gold.~ */ GOTO 16
  IF ~~ THEN REPLY #79280 /* ~All right, if you don't want a sale, I won't force you.~ */ EXIT
  IF ~~ THEN REPLY #79281 /* ~I do want the bear. I simply don't want to pay for him.~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.2
  SAY #79282 /* ~Get out of here, <PRO_RACE>.~ [OH79282] */
  IF ~~ THEN REPLY #79283 /* ~All right.~ */ EXIT
  IF ~  CheckStatGT(Player1,14,DEX)
~ THEN REPLY #79284 /* ~I will—when I've got the bear.~ */ GOTO 19
  IF ~  CheckStatLT(Player1,15,DEX)
~ THEN REPLY #79284 /* ~I will—when I've got the bear.~ */ GOTO 20
  IF ~  CheckStatGT(Player1,14,DEX)
~ THEN REPLY #79285 /* ~I'll leave when you're good and dead.~ */ GOTO 19
  IF ~  CheckStatLT(Player1,15,DEX)
~ THEN REPLY #79285 /* ~I'll leave when you're good and dead.~ */ GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 5.2 6.2 7.2 7.5 9.3 10.3 13.6 18.1 18.3
  SAY #79286 /* ~The bear will dine on your flesh!~ [OH79286] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 5.3 6.3 7.3 7.6 9.4 10.4 18.2 18.4
  SAY #79287 /* ~I am attacked! Help me! HELP!~ [OH79287] */
  IF ~~ THEN DO ~Enemy()
Shout(151)
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 7.1 7.4 9.2 10.2 12.5 13.4 14.5 15.4
  SAY #79288 /* ~Eh, take it. The frowzy brute's more trouble than it's worth, anyway.~ [OH79288] */
  IF ~  Global("ohr_wilson_plot","global",1)
~ THEN DO ~SetGlobal("ohr_wilson_free","oh4100",2)
AddexperienceParty(5000)
Unlock("door_wilson")
OpenDoor("door_wilson")
ActionOverride("wilson",EscapeArea())
AddJournalEntry(85051,INFO)
~ EXIT
  IF ~  Global("ohr_wilson_plot","global",0)
~ THEN DO ~SetGlobal("ohr_wilson_free","oh4100",2)
AddexperienceParty(5000)
Unlock("door_wilson")
OpenDoor("door_wilson")
ActionOverride("wilson",EscapeArea())
~ EXIT
END

IF ~  Global("ohr_wilson_free","oh4100",1)
Global("OHR_SHARRANS","OH4100",0)
~ THEN BEGIN 22 // from:
  SAY #93783 /* ~Hah! I told you the beast was trouble.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_wilson_free","oh4100",2)
Global("OHR_SHARRANS","OH4100",0)
~ THEN BEGIN 23 // from:
  SAY #93784 /* ~Hah! Looks like you get what you paid for there, <PRO_RACE>!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_wilson_free","oh4100",3)
~ THEN BEGIN 24 // from:
  SAY #79289 /* ~Hey! That one just stole my bear!~ [OH79289] */
  IF ~~ THEN DO ~Enemy()
Shout(151)
~ EXIT
END

IF ~  Global("OHR_SHARRANS","OH4100",1)
~ THEN BEGIN 25 // from:
  SAY #87225 /* ~So, will my services still be needed here or not?~ [OH87225] */
  IF ~~ THEN REPLY #87226 /* ~Doesn't look like it.~ */ GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #87227 /* ~Feh!~ [OH87227] */
  IF ~~ THEN EXIT
END
