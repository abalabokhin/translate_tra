// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BEGGAR3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BEGGAR3~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #19931 /* ~A foin business t' ye, me <PRO_LADYLORD>. Moyt I be askin' such a foin <PRO_LADYLORD> for a spare coin or two t' feed a poor woman's wee ones?~ */
  IF ~PartyGoldGT(0)
~ THEN REPLY #19932 /* ~Certainly. Here is a gold piece for you.~ */ DO ~TakePartyGold(1)
~ GOTO 1
  IF ~~ THEN REPLY #19935 /* ~And just how many children do you have?~ */ GOTO 2
  IF ~~ THEN REPLY #19937 /* ~Away from me, beggar!~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 4.0
  SAY #19945 /* ~Oh, you is a moyty <PRO_LADYLORD> fer sure, ye is!~ */
  IF ~!IsValidForPartyDialog("Nalia")
!IsValidForPartyDialog("Anomen")~ THEN EXIT
  IF ~IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIAJ~ 138
  IF ~!IsValidForPartyDialog("Nalia")
IsValidForPartyDialog("Anomen")~ THEN EXTERN ~ANOMENJ~ 157
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19947 /* ~I be havin' two lil wee ones... no, FOUR wee ones... all wi' their starvin' mouths... er...~ */
  IF ~~ THEN REPLY #19948 /* ~I see. You don't know how many children you have, exactly?~ */ GOTO 4
  IF ~~ THEN REPLY #19949 /* ~Ha! Can't keep your story straight, eh? You'll get no money from me.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.2 2.1 4.2
  SAY #19952 /* ~Oh, ye're a sodden piece o' ore, you is! Bleedin' kobold!~ */
  IF ~True()~ THEN EXIT
  IF ~PartyGoldGT(4)
IsValidForPartyDialog("Nalia")~ THEN DO ~TakePartyGold(5)~ EXTERN ~NALIAJ~ 135
  IF ~!IsValidForPartyDialog("Nalia")
IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERDAJ~ 60
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #15437 /* ~Oh, ye is far too smart for me, me <PRO_LADYLORD>. I ha' nae wee ones. But me drunkard husband will beat me blue an' black if I return with nae a coin or two!~ */
  IF ~PartyGoldGT(0)
~ THEN REPLY #15443 /* ~I see. Very well then, here is a gold coin for you.~ */ DO ~TakePartyGold(1)
~ GOTO 1
  IF ~~ THEN REPLY #15451 /* ~I can afford nothing for you, I am afraid.~ */ GOTO 5
  IF ~~ THEN REPLY #15460 /* ~That's not my problem. Begone.~ */ GOTO 3
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #19954 /* ~Ooooh, a bleedin' brass day, this is! I'll be a pulp fer sure!~ */
  IF ~~ THEN EXIT
END
