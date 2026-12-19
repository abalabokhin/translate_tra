// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHMIRRI.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHMIRRI~

IF ~~ THEN BEGIN 0 // from:
  SAY #83946 /* ~It makes no difference. Their fate is written.~ [OH83946] */
  IF ~~ THEN REPLY #83947 /* ~I am <CHARNAME>. I come here seeking the Shroud of the Unproved.~ */ EXTERN ~OHHAYESH~ 6
  IF ~~ THEN REPLY #83948 /* ~Writing can be rewritten. Nothing is certain.~ */ EXTERN ~OHHHAFSA~ 0
  IF ~~ THEN REPLY #83949 /* ~I am the author of my own destiny, witch.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #83950 /* ~Your story ends here!~ [OH83950] */
  IF ~~ THEN DO ~AddJournalEntry(85177,INFO)
Enemy()
ActionOverride("OHHAYESH",Enemy())
ActionOverride("OHHHAFSA",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 9.2 14.2 16.2
  SAY #83960 /* ~I'll grind your bones to dust!~ [OH83960] */
  IF ~~ THEN DO ~AddJournalEntry(85177,INFO)
Enemy()
ActionOverride("OHHAYESH",Enemy())
ActionOverride("OHHHAFSA",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #83976 /* ~The fiendish caliph of Halwa trapped our spirits here.~ [OH83976] */
  IF ~~ THEN EXTERN ~OHHAYESH~ 1
END

IF ~~ THEN BEGIN 4 // from:
  SAY #83978 /* ~It is cruel and pointless.~ [OH83978] */
  IF ~~ THEN REPLY #83979 /* ~What were you punished for?~ */ GOTO 5
  IF ~~ THEN REPLY #83980 /* ~I'm sorry to hear that, but I'd be sorrier still to hear more about it.~ */ GOTO 6
  IF ~~ THEN REPLY #83981 /* ~It is of no interest to me. Where is the Shroud of the Unproved?~ */ EXTERN ~OHHAYESH~ 6
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #83982 /* ~For nothing!~ [OH83982] */
  IF ~~ THEN EXTERN ~OHHHAFSA~ 3
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #83983 /* ~The caliph's treachery makes for a dark tale indeed.~ [OH83983] */
  IF ~~ THEN EXTERN ~OHHHAFSA~ 2
END

IF ~~ THEN BEGIN 7 // from:
  SAY #83992 /* ~They are right. There is no justice in our plight.~ [OH83992] */
  IF ~~ THEN EXTERN ~OHHHAFSA~ 4
END

IF ~~ THEN BEGIN 8 // from:
  SAY #84015 /* ~The caliph was a petty man.~ [OH84015] */
  IF ~~ THEN EXTERN ~OHHAYESH~ 3
END

IF ~~ THEN BEGIN 9 // from:
  SAY #84017 /* ~We did all that we could. It was not enough for the caliph. Once he lost his precious Badiat, we were doomed.~ [OH84017] */
  IF ~~ THEN REPLY #84018 /* ~A tragic tale. I am truly sorry for your misfortune.~ */ EXTERN ~OHHAYESH~ 4
  IF ~~ THEN REPLY #84019 /* ~The caliph sounds like a bit of a bastard.~ */ GOTO 12
  IF ~~ THEN REPLY #84020 /* ~Your days of telling tales and guarding the dead are over now, wraith. I come to bring you a final, lasting peace.~ */ GOTO 2
END

IF ~~ THEN BEGIN 10 // from:
  SAY #84023 /* ~Yes, the usurper and the unborn are the only ones worthy of sympathy here. Spare not a thought for the poor, rejected Raffiyah or we four unjustly punished guardians of the truth.~ [OH84023] */
  IF ~~ THEN REPLY #84024 /* ~There's room enough in my heart to feel pity for you all.~ */ EXTERN ~OHHHAFSA~ 5
  IF ~~ THEN REPLY #84025 /* ~All right. We need the Shroud of the Unproved. Can you give it to us?~ */ EXTERN ~OHHAYESH~ 6
END

IF ~~ THEN BEGIN 11 // from:
  SAY #84031 /* ~Go, enjoy it. Take what you will and destroy what you don't. We cannot avenge ourselves, but you can strike a blow against the memory of the caliph and the Prophet Unproved.~ [OH84031] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 9.1
  SAY #84032 /* ~He grasped and clawed his way to power and would have done anything to preserve it. He only took Badiat in because he sought to exploit her unborn child.~ [OH84032] */
  IF ~~ THEN EXTERN ~OHHAYESH~ 5
END

IF ~~ THEN BEGIN 13 // from:
  SAY #84034 /* ~My sisters' loyalty blinds them to the truth. Ignore them.~ [OH84034] */
  IF ~~ THEN REPLY #84035 /* ~Very well. I seek the Shroud of the Unproved. Where can I find it?~ */ GOTO 16
  IF ~~ THEN REPLY #84036 /* ~After all the time that's passed, I kind of think the truth about the caliph is pretty much irrelevant.~ */ DO ~AddJournalEntry(85176,INFO)
~ EXIT
  IF ~~ THEN REPLY #84037 /* ~I think I'll ignore all four of you.~ */ DO ~AddJournalEntry(85176,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #84042 /* ~They have a point. Go there, through the webs. You'll find everything you seek within.~ [OH84042] */
  IF ~~ THEN REPLY #84043 /* ~I thank you for your guidance.~ */ DO ~AddJournalEntry(85176,INFO)
~ EXIT
  IF ~~ THEN REPLY #84044 /* ~I'm not sure I trust you.~ */ GOTO 15
  IF ~~ THEN REPLY #84045 /* ~Don't get crusty with me, sand-witch! I'll cut you down!~ */ GOTO 2
END

IF ~~ THEN BEGIN 15 // from: 14.1 16.1
  SAY #84046 /* ~The other doors are closed for a reason. Open them if you wish, but I warn you now you do so at your own risk.~ [OH84046] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from: 13.0
  SAY #84052 /* ~Go there, through the webs. You'll find everything you seek within.~ [OH84052] */
  IF ~~ THEN REPLY #84053 /* ~I thank you for your guidance.~ */ DO ~AddJournalEntry(85176,INFO)
~ EXIT
  IF ~~ THEN REPLY #84054 /* ~I'm not sure I trust you.~ */ GOTO 15
  IF ~~ THEN REPLY #84055 /* ~Perhaps I shall, but not until I'm sure we'll not have this place's spirit guardians hounding us from the rear.~ */ GOTO 2
END

IF ~~ THEN BEGIN 17 // from:
  SAY #83999 /* ~Hah! The caliph's interest in Badiat had nothing to do with protecting her. Though she was heavy with another man's child, the lecherous eel made her part of his harem.~ [OH83999] */
  IF ~~ THEN EXTERN ~OHHHAFSA~ 8
END

IF ~~ THEN BEGIN 18 // from:
  SAY #84001 /* ~He tried to curry favor with the prophet's mother. In doing so, he did a grave injustice to his other wives.~ [OH84001] */
  IF ~~ THEN EXTERN ~OHHHAFSA~ 9
END

IF ~~ THEN BEGIN 19 // from:
  SAY #84003 /* ~Badiat leveraged her unborn son's future power to usurp Raffiyah's rightful role.~ [OH84003] */
  IF ~~ THEN EXTERN ~OHHAYESH~ 11
END

IF ~~ THEN BEGIN 20 // from:
  SAY #84005 /* ~She earned Raffiyah's enmity and paid the price.~ [OH84005] */
  IF ~~ THEN EXTERN ~OHHAYESH~ 12
END

IF ~~ THEN BEGIN 21 // from:
  SAY #84008 /* ~As was the supposed prophet she carried in her womb.~ [OH84008] */
  IF ~~ THEN GOTO 22
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXATJ~ 4
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #84010 /* ~Blinded by fury, the caliph had us buried down here.~ [OH84010] */
  IF ~~ THEN EXTERN ~OHHAYESH~ 2
END
