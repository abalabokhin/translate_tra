// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HOUSG4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HOUSG4~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7570 /* ~Protection From Energy~ */
  IF ~~ THEN REPLY #7575 /* ~This topic is not open for discussion at the moment.~ */ JOURNAL #8730 /* ~Chapter 3

Throughout my time in Athkatla and my adventures in and around the city, I have seen hints of some great struggle between the Shadow Thieves and some other source... a guild filled with vampires and perhaps even greater evils.

The enemies of the Shadow Thieves are now my enemy, of that I am sure. Gaelan has sent me with a key to meet the Shadowmaster of the Shadow Thieves, he who controls the entirety of this powerful organization: Aran Linvail. This is by far preferable to receiving "help" from vampires... although I somehow doubt that the gold I gave Gaelan is the last of the final price I will have to pay for help from the Shadow Thieves.~ */ GOTO 1
  IF ~PartyGoldGT(9)
~ THEN REPLY #7576 /* ~It was wonderful. I felt enriched for slaying my own flesh and blood.~ */ GOTO 4
  IF ~~ THEN REPLY #7577 /* ~It was a necessary means to an end.~ */ GOTO 2
  IF ~~ THEN REPLY #7578 /* ~Dead? By Helm! Murdered? How can this be? Why would you say such a thing?~ */ GOTO 7
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7571 /* ~Protection From Electricity~ */
  IF ~PartyGoldGT(9)
~ THEN REPLY #7579 /* ~You look pleasant enough; are you friends of that charming Lord Coprith? I've made very few friends among the merchants.~ */ GOTO 4
  IF ~~ THEN REPLY #7580 /* ~Yours is a decent face, however, and I bear you no ill will. My name is Lord Logan Coprith, and I am the High Merchant of this place.~ */ GOTO 7
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #7572 /* ~Protection From Electricity
(Abjuration)

Level: 5
Range: Touch
Duration: 1 turn/level
Casting Time: 5
Area of Effect: 1 creature
Saving Throw: None

When the spell is cast, it confers complete invulnerability to all electrical attacks, whether magical or non-magical, such as Lightning Bolt or certain breath weapons. This effect lasts for the duration of the spell or until dispelled.~ */
  IF ~PartyGoldGT(9)
~ THEN REPLY #7581 /* ~I am truly sorry, m'lord. Perhaps you should return to your home as your father has requested.~ */ GOTO 4
  IF ~~ THEN REPLY #7582 /* ~When the spirit moves you, I'd be interested in your considered reflections.~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from:
  SAY #7574 /* ~I'm curious, how did it feel to watch the light fade in your brother's eyes as the killing stroke found purchase? I speak of your battle with Sarevok, back in Baldur's Gate.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1 1.0 2.0
  SAY #7585 /* ~If you happened upon another of your bloodline, what would transpire then?~ */
  IF ~~ THEN DO ~TakePartyGold(10)
~ EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #8854 /* ~Spell cast at double level~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #9259 /* ~Why, turnip peeling, for one.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.3 1.1 2.1
  SAY #11248 /* ~I remember a few of the elven gods, but... oh, it was so long ago. And here I am, neither elf nor gnome nor human in my beliefs but a—a hodge-podge of them all... Am I wrong to be that way, Keldorn?~ */
  IF ~~ THEN EXIT
END
