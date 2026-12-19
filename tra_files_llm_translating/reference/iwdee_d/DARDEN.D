// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DARDEN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DARDEN~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #25400 /* ~I beg your pardon, but I do not recall giving you leave to enter my home. I suggest you leave here at once, or I shall be forced to call down my husband to deal with you.~ */
  IF ~  CheckStatGT(LastTalkedToBy,14,CHR)
~ THEN REPLY #25413 /* ~My apologies, lady. We did not mean to intrude.~ */ GOTO 1
  IF ~  Global("Know_Baldemar","GLOBAL",1)
~ THEN REPLY #25414 /* ~Actually, we've come to speak with Baldemar. Is he your husband?~ */ GOTO 10
  IF ~  Global("Know_Baldemar","GLOBAL",0)
~ THEN REPLY #25415 /* ~Your husband?~ */ DO ~SetGlobal("Know_Baldemar","GLOBAL",1)
~ GOTO 13
  IF ~~ THEN REPLY #25417 /* ~Out of the way, woman. We're here on urgent business.~ */ EXIT
  IF ~~ THEN REPLY #25418 /* ~We were just leaving. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #25401 /* ~Yes, well... it's bad enough that we must live amongst the filth and squalor of this miserable place. I will not tolerate having my carpets muddied by the boots of every piece of riffraff that wanders through town.~ */
  IF ~~ THEN REPLY #25419 /* ~I take it you don't get very many guests.~ */ GOTO 2
  IF ~~ THEN REPLY #25420 /* ~You don't sound like you're very happy here.~ */ GOTO 9
  IF ~  PartyGoldGT(0)
~ THEN REPLY #25421 /* ~Here's a gold piece for your trouble. We'll try not to break anything while we have a look around.~ */ DO ~TakePartyGold(1)
~ EXIT
  IF ~~ THEN REPLY #25422 /* ~Then we'll be on our way. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0 9.0
  SAY #25402 /* ~Hardly. Only the occasional boorish tradesmen that shuffle in to beg my husband for business. Although we did have one guest stay with us several nights ago. Queer fellow, that one.~ */
  IF ~  Global("Know_Assassin","GLOBAL",1)
Global("Know_Guest","GLOBAL",0)
~ THEN REPLY #25423 /* ~Yes, we heard. He was a representative from the Ten Towns council, was he not?~ */ DO ~SetGlobal("Know_Guest","GLOBAL",1)
AddJournalEntry(25432,INFO)
~ GOTO 3
  IF ~  Global("Know_Assassin","GLOBAL",0)
~ THEN REPLY #25424 /* ~Tell me about this guest.~ */ DO ~SetGlobal("Know_Assassin","GLOBAL",1)
~ GOTO 4
  IF ~~ THEN REPLY #25433 /* ~What sort of business is your husband in?~ */ GOTO 7
  IF ~~ THEN REPLY #25434 /* ~I see. Farewell, then.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #25403 /* ~I couldn't say. I hardly spoke more than two words to him. Baldemar ushered him up to his private study the moment he arrived. The two of them were up all night talking, and then he was off the next morning.~ */
  IF ~~ THEN REPLY #25435 /* ~What did he look like?~ */ GOTO 4
  IF ~~ THEN REPLY #25436 /* ~Do you know what they talked about?~ */ GOTO 5
  IF ~~ THEN REPLY #25433 /* ~What sort of business is your husband in?~ */ GOTO 7
  IF ~~ THEN REPLY #262 /* ~Interesting. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1 3.0
  SAY #25404 /* ~He was a southern gentleman, I believe. He was rather tall and fairly handsome. I remember he wore a patch over one eye. Yes... it didn't suit him at all. It made him seem somewhat roguish.~ */
  IF ~  Global("Know_Guest","GLOBAL",0)
~ THEN REPLY #25439 /* ~What was the purpose of his visit?~ */ DO ~SetGlobal("Know_Guest","GLOBAL",1)
AddJournalEntry(25425,INFO)
~ GOTO 12
  IF ~~ THEN REPLY #25433 /* ~What sort of business is your husband in?~ */ GOTO 7
  IF ~~ THEN REPLY #262 /* ~Interesting. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #25405 /* ~You would have to ask my husband about that. I don't bother to involve myself with Baldemar's petty business schemes.~ */
  IF ~~ THEN REPLY #25442 /* ~Where can we find your husband?~ */ GOTO 6
  IF ~~ THEN REPLY #25434 /* ~I see. Farewell, then.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0 7.1 8.0 9.2 11.1 12.0
  SAY #25406 /* ~Where he always is... upstairs in his study, scribbling in his ridiculous ledgers.~ */
  IF ~~ THEN REPLY #18109 /* ~Thank you. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.2 3.2 4.1 9.1 10.1 13.1
  SAY #25407 /* ~Baldemar is a cartwright by trade. He made his "fortune" by supplying caravan wagons to the trading costers in the region.~ */
  IF ~~ THEN REPLY #25445 /* ~Judging by the size of your home, I'd say wagon-making must be a lucrative business in these parts.~ */ GOTO 8
  IF ~~ THEN REPLY #25442 /* ~Where can we find your husband?~ */ GOTO 6
  IF ~~ THEN REPLY #25434 /* ~I see. Farewell, then.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #25408 /* ~He doesn't build wagons any longer. Now that he has been elected to serve as Lonelywood's representative to the council of the Ten Towns, such menial labor is beneath his station.~ */
  IF ~~ THEN REPLY #25442 /* ~Where can we find your husband?~ */ GOTO 6
  IF ~~ THEN REPLY #25434 /* ~I see. Farewell, then.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 1.1 10.0 11.0 13.0
  SAY #25409 /* ~Very perceptive of you. I am the hapless victim of an arranged marriage. I never imagined my life would turn out this way... all alone in this wooden shack, married to a buffoon like Baldemar.~ */
  IF ~~ THEN REPLY #25419 /* ~I take it you don't get very many guests.~ */ GOTO 2
  IF ~~ THEN REPLY #25433 /* ~What sort of business is your husband in?~ */ GOTO 7
  IF ~~ THEN REPLY #25442 /* ~Where can we find your husband?~ */ GOTO 6
  IF ~~ THEN REPLY #25434 /* ~I see. Farewell, then.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 0.1
  SAY #25410 /* ~Unfortunately, yes. I'll never forgive my father for marrying me to such a churlish lout. If he could only see the deplorable conditions I've been forced to endure as the wife of a second rate businessman.~ */
  IF ~~ THEN REPLY #25420 /* ~You don't sound like you're very happy here.~ */ GOTO 9
  IF ~~ THEN REPLY #25433 /* ~What sort of business is your husband in?~ */ GOTO 7
  IF ~~ THEN REPLY #25434 /* ~I see. Farewell, then.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 11 // from:
  SAY #25411 /* ~You again? My life is miserable enough without having to deal with the constant irritation of unwelcome guests.~ */
  IF ~~ THEN REPLY #25420 /* ~You don't sound like you're very happy here.~ */ GOTO 9
  IF ~~ THEN REPLY #25442 /* ~Where can we find your husband?~ */ GOTO 6
  IF ~~ THEN REPLY #25418 /* ~We were just leaving. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 4.0
  SAY #25412 /* ~I couldn't say. I hardly spoke more than two words to him. Baldemar ushered him up to his private study the moment he arrived. The two of them were up all night talking, and then he was off the next morning.~ */
  IF ~~ THEN REPLY #25442 /* ~Where can we find your husband?~ */ GOTO 6
  IF ~~ THEN REPLY #25434 /* ~I see. Farewell, then.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 0.2
  SAY #25416 /* ~Yes... my husband, Baldemar. I'll never forgive my father for marrying me to such a churlish lout. If he could only see the deplorable conditions I've been forced to endure as the wife of a second rate businessman.~ */
  IF ~~ THEN REPLY #25420 /* ~You don't sound like you're very happy here.~ */ GOTO 9
  IF ~~ THEN REPLY #25433 /* ~What sort of business is your husband in?~ */ GOTO 7
  IF ~~ THEN REPLY #25434 /* ~I see. Farewell, then.~ */ EXIT
END
