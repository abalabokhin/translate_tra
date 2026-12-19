// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UHPAT01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UHPAT01~

IF ~Global("villagesaved","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #44801 /* ~Ahhhh... *hic*... now, I nae be recognizin' ye. Should I be? Are ye kin, mayhap, come t' take me home?~ */
  IF ~~ THEN REPLY #44802 /* ~That depends... where is your home?~ */ GOTO 1
  IF ~~ THEN REPLY #44803 /* ~No, old man, you'll stay right where you are.~ */ GOTO 3
  IF ~~ THEN REPLY #44804 /* ~Actually, I'd like to ask you what you know about the killings around here.~ */ GOTO 4
  IF ~~ THEN REPLY #44805 /* ~I'll be on my way.~ */ GOTO 7
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #44806 /* ~Well... Vincenzo's inn here be as good a home of mine as any. Sometime, I do sleep in a barn or on a haystack. Sometime, I do sleep in thar woods.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #44807 /* ~Of late, with these murderin's an' all, Vincenzo does let poor Travor sleep in the attic, he does. *hic* He be a good man, that Vincenzo.~ */
  IF ~~ THEN REPLY #44808 /* ~Well, if this is your home, why were you asking if I was going to take you there?~ */ GOTO 8
  IF ~~ THEN REPLY #44809 /* ~What do you know about these "murderings," as you call them?~ */ GOTO 4
  IF ~~ THEN REPLY #44810 /* ~I'll be going, then.~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #44811 /* ~Hmph. As is well an' good, I suppose. *hic* With all th' bloody murderin's out there, a town drunk doesn't want t' be sleepin' in the road anymore, now, does he? *hic* I'll be right here, yes, <SIRMAAM>!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2 2.1 8.0
  SAY #44812 /* ~Ehhh, I know that the streets nae be a safe place for a poor drunk t' nap in, that's for sure. Vincenzo took me in, dear man that he be, so I nae be taken by the Umar witch, aye?~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #44813 /* ~Meself, I nae be knowin' if the Umar witch is back. I seen black shapes movin' in the nights, like livin' shadows... but then I be the town drunk and nobody listens t' what I has t' say.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #44814 /* ~Truth be told, I be more 'n a little frightened to sleep outside these days. *hic* But then, this inn is where you'd find me likely as not, so little 'as changed, aye?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.3 2.2 8.1
  SAY #44815 /* ~Well, 'ave a drink on me. Tell Vincenzo t' put it on Travor's tab. Heh heh heeee...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.0
  SAY #44817 /* ~I was wonderin' if ye were kin, not if this were me home, blasted <GIRLBOY>. Y' think a drunk can properly remember if someone be kin or not? *hic* Not this one.~ */
  IF ~~ THEN REPLY #44818 /* ~Well, what do you know about the killings around here?~ */ GOTO 4
  IF ~~ THEN REPLY #44819 /* ~I'll be on my way.~ */ GOTO 7
END

IF ~Global("villagesaved","GLOBAL",1)
!InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 9 // from:
  SAY #44820 /* ~Well, if it nae be one o' the folk who've saved the village! 'Allo to ye, me <GIRLBOY>! 'Ave a drink on me... jus' tell that fusspot Vincenzo t' put it on Travor's tab... heh heee...~ */
  IF ~~ THEN EXIT
END

IF ~Global("villagesaved","GLOBAL",1)
InPartySlot(LastTalkedToBy,0)
Global("rangerprotector","GLOBAL",0)~ THEN BEGIN 10 // from:
  SAY #44821 /* ~Hmm... I hear ye're responsible fer all them shadows leavin', ye are. *hic* Good job, <PRO_GIRLBOY>! Too bad ye're nae a ranger, as ye'd make a mighty fine protector for this town now 'at poor Merella be dead.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0 12.0
  SAY #44822 /* ~Ahhh, she were a fine, fine soul! *hic* To our dear, departed Merella! May she rest in peace, aye! I'll drink t' that!~ */
  IF ~~ THEN EXIT
END

IF ~Global("villagesaved","GLOBAL",1)
InPartySlot(LastTalkedToBy,0)
GlobalGT("rangerprotector","GLOBAL",0)~ THEN BEGIN 12 // from:
  SAY #44823 /* ~So. *hic* Ye be the <PRO_GIRLBOY> who's replaced Merella, eh? Well, I be the town drunk, Travor... so if I wanders o'er to yer cabin at night fer a place t' sleep, ye won't skewer me, will ye? *hic*~ */
  IF ~~ THEN GOTO 11
END
