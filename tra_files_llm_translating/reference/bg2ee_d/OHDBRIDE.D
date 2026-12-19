// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDBRIDE.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDBRIDE~

IF ~~ THEN BEGIN 0 // from:
  SAY #74813 /* ~No, please! Spare us! I swear we'll tell no one!~ [OH74813] */
  IF ~~ THEN REPLY #74814 /* ~I'm reminded of another, similar slaughter, Dorn. Can I expect you to betray us as you were betrayed by Simmeon?~ */ EXTERN ~DORNJ~ 307
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #74815 /* ~Sheath your sword, Dorn. These people have suffered enough for one day and know the fate awaiting them if they expose us.~ */ EXTERN ~DORNJ~ 306
  IF ~  !CheckStatGT(Player1,15,CHR)
~ THEN REPLY #74815 /* ~Sheath your sword, Dorn. These people have suffered enough for one day and know the fate awaiting them if they expose us.~ */ EXTERN ~DORNJ~ 310
  IF ~  IfValidForPartyDialogue("MINSC")
~ THEN REPLY #74816 /* ~It's your slaughter, Dorn. Finish it if you must; I won't stop you.~ */ EXTERN ~MINSCJ~ 251
  IF ~  !IfValidForPartyDialogue("MINSC")
~ THEN REPLY #74816 /* ~It's your slaughter, Dorn. Finish it if you must; I won't stop you.~ */ DO ~Enemy()
~ EXIT
  IF ~  IfValidForPartyDialogue("MINSC")
~ THEN REPLY #74817 /* ~Feel free to tell Kelemvor whatever you wish.~ */ EXTERN ~MINSCJ~ 251
  IF ~  !IfValidForPartyDialogue("MINSC")
~ THEN REPLY #74817 /* ~Feel free to tell Kelemvor whatever you wish.~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #74755 /* ~Wait, wait—I can't do it. I can't go through with this.~ [OH74755] */
  IF ~~ THEN EXTERN ~OHDBFATH~ 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #74757 /* ~Forgive me, Father, I lied. I'm not with child.~ [OH74757] */
  IF ~~ THEN EXTERN ~OHDCOLIN~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #74759 /* ~I knew you wanted me out of the house, Father, and Colin is a good, kind man. He would be a good provider for me and our child—~ [OH74759] */
  IF ~~ THEN EXTERN ~OHDCOLIN~ 4
END

IF ~~ THEN BEGIN 4 // from:
  SAY #74763 /* ~Colin, please, forgive me. I did it for love.~ [OH74763] */
  IF ~~ THEN EXTERN ~OHDFIREJ~ 0
  IF ~  IfValidForPartyDialogue("JAN")
~ THEN EXTERN ~JANJ~ 195
END

IF ~~ THEN BEGIN 5 // from:
  SAY #74771 /* ~You treacherous swine! You told me I was the only one!~ [OH74771] */
  IF ~~ THEN EXTERN ~OHDCOLIN~ 6
END
