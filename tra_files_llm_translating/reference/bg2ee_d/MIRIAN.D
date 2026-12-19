// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MIRIAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MIRIAN~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #14968 /* ~That's a tough break, child. Too bad.~ */
  IF ~~ THEN JOURNAL #15725 /* ~Inside the drow city

I have met Phaere, the daughter of the matron mother, at the tavern as commanded. It seems her mother is very interested in me, and we are to perform another task. After Phaere leaves, Solaufein and I are to meet her within a few days at the city entrance to receive further instructions. Until then, my time is my own.~ */ EXIT
END

IF ~ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
PartyHasItem("SCRL3I")
~ THEN BEGIN 1 // from:
  SAY #14971 /* ~Get away from me, peasant! I'll not be chummied by the likes of you!~ */
  IF ~~ THEN DO ~GiveItem("RING06",LastTalkedToBy)
TakePartyItem("SCRL3I")
AddexperienceParty(300)
~ JOURNAL #16671 /* ~Finding Irenicus in Hell

I encountered a demon who told me that the two paths I see before me will both lead to the Tear of Bhaal... but that the path I take will affect another. It then stole away one of my companions. I suppose the path I take will have a bearing directly on my companion, and I will have to make a choice as to which way I go. But why? He says that the path to his left will require me to make a sacrifice for my companion. If I go to his right, I need not sacrifice anything.~ */ EXIT
END

IF ~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
PartyHasItem("SCRL3I")
~ THEN BEGIN 2 // from:
  SAY #14975 /* ~Bah! I'll not lower myself to deal with one who is so obviously base!~ */
  IF ~~ THEN DO ~GiveItem("RING06",LastTalkedToBy)
TakePartyItem("SCRL3I")
AddexperienceParty(300)
~ JOURNAL #16671 /* ~Finding Irenicus in Hell

I encountered a demon who told me that the two paths I see before me will both lead to the Tear of Bhaal... but that the path I take will affect another. It then stole away one of my companions. I suppose the path I take will have a bearing directly on my companion, and I will have to make a choice as to which way I go. But why? He says that the path to his left will require me to make a sacrifice for my companion. If I go to his right, I need not sacrifice anything.~ */ EXIT
END

IF ~False()
~ THEN BEGIN 3 // from:
  SAY #14978 /* ~What is this? A member of the dark elves brazenly wandering the streets?! Outrageous!~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~True()
~ THEN BEGIN 4 // from:
  SAY #14980 /* ~Such a... lovely specimen of the elven race you have there. Might she be available, hm?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~False()~ THEN BEGIN 5 // from:
  SAY #15726 /* ~I'm looking for special equipment, perhaps something potent and magical. Do you have something like that?~ */
  IF ~~ THEN DO ~~ JOURNAL #15727 /* ~Investigate the deaths in the Umar Hills

It is done. The Shade Lord is dead, and his altar has been destroyed. Already one can feel the darkness being lifted from this place.~ */ EXIT
END
