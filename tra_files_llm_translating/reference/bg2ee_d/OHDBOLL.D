// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDBOLL.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDBOLL~

IF ~  Global("OHD_bollard","OH5500",2)
~ THEN BEGIN 0 // from:
  SAY #89882 /* ~YOU! HOW DARE YOU DEFILE THIS PLACE WITH YOUR FOUL PRESENCE?~ [OH89882] */
  IF ~~ THEN REPLY #89935 /* ~Are you speaking to me, sir?~ */ DO ~SetGlobal("OHD_bollard","OH5500",3)
~ GOTO 1
  IF ~  CheckStatLT(Player1,18,CHR)
~ THEN REPLY #89936 /* ~I don't— Are you all right, sir? You seem... vexed.~ */ DO ~SetGlobal("OHD_bollard","OH5500",3)
~ GOTO 2
  IF ~  CheckStatGT(Player1,17,CHR)
~ THEN REPLY #89936 /* ~I don't— Are you all right, sir? You seem... vexed.~ */ DO ~SetGlobal("OHD_bollard","OH5500",3)
~ GOTO 4
  IF ~~ THEN REPLY #89937 /* ~With dignity and aplomb. And a bloodthirsty half-orc.~ */ DO ~SetGlobal("OHD_bollard","OH5500",3)
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #89885 /* ~I speak to the half-orc. MURDERER! BLASPHEMER AGAINST TORM!~ [OH89885] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1 4.0 5.1 7.1
  SAY #89888 /* ~MURDERER! BLASPHEMER AGAINST ALL THAT IS HOLY!~ [OH89888] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.3 1.0 2.0 5.2
  SAY #89891 /* ~My killer walks in Lunia! This travesty cannot stand!~ [OH89891] */
  IF ~~ THEN EXTERN ~DORN25J~ 73
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #89896 /* ~Don't play pretty with me, <PRO_RACE>. I know my killer's face!~ [OH89896] */
  IF ~~ THEN REPLY #89938 /* ~I'm sorry, but I really do think you're mistaken.~ */ GOTO 2
  IF ~~ THEN REPLY #89939 /* ~Think for a second. What would your killer be doing here in this place? How could he even get here?~ */ GOTO 5
  IF ~~ THEN REPLY #89940 /* ~You'll know his sword in a few seconds...~ */ EXTERN ~DORN25J~ 73
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #89899 /* ~It's him! I know it's him!~ [OH89899] */
  IF ~~ THEN REPLY #89941 /* ~You must let the nightmare of your life go, friend. You are in a better place now. Relinquish the fear, hate, and anger in your heart.~ */ GOTO 6
  IF ~~ THEN REPLY #89942 /* ~Your soul is not at peace, brother. I pity you.~ */ GOTO 2
  IF ~~ THEN REPLY #89943 /* ~Would you truly turn this place of joy and harmony into a scene of chaos and bloodshed? Show some respect.~ */ GOTO 3
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #89901 /* ~But—I can't just let him walk away.~ [OH89901] */
  IF ~~ THEN REPLY #89944 /* ~For the sake of your soul, you must.~ */ GOTO 7
  IF ~~ THEN REPLY #89945 /* ~If it makes you feel better, we'll run.~ */ EXTERN ~DORN25J~ 74
  IF ~~ THEN REPLY #89946 /* ~Then you'll pay the price for your obstinance, you stubborn old goat.~ */ EXTERN ~DORN25J~ 73
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #89906 /* ~For my soul...? Torm save me! Even in death, there's no end to my torment.~ [OH89906] */
  IF ~~ THEN REPLY #89947 /* ~Reflect on the gifts Torm has given you. Give it time. You'll feel better soon.~ */ GOTO 8
  IF ~~ THEN REPLY #89948 /* ~That's what a life of service gets you. Gods, huh? What can you say?~ */ GOTO 2
  IF ~~ THEN REPLY #89949 /* ~Be at peace. Your torment is nearly at an end.~ */ EXTERN ~DORN25J~ 73
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #89908 /* ~I— I pray you're right, <PRO_RACE>. Now please, go. Whether it be real, a shapeshifting spirit, or mine own imagination, I can look upon the half-orc no longer.~ [OH89908] */
  IF ~~ THEN DO ~AddJournalEntry(89953,INFO)
~ EXTERN ~DORN25J~ 75
END

IF ~  Global("OHD_bollreturns","OH5500",2)
~ THEN BEGIN 9 // from:
  SAY #92201 /* ~There! There, it is him! I knew it! That is the half-orc that murdered me!~ [OH92201] */
  IF ~~ THEN REPLY #92205 /* ~I thought we'd sorted this out.~ */ GOTO 10
  IF ~~ THEN REPLY #92207 /* ~This half-orc? No, no, I don't think so.~ */ GOTO 10
  IF ~~ THEN REPLY #92208 /* ~And I am the <PRO_RACE> that murdered you again.~ */ EXTERN ~DORN25J~ 138
END

IF ~~ THEN BEGIN 10 // from: 9.0 9.1
  SAY #92202 /* ~You tricked me at first, but I know my own killer's face.~ [OH92202] */
  IF ~~ THEN EXTERN ~DORN25J~ 138
END

IF ~~ THEN BEGIN 11 // from:
  SAY #92204 /* ~Kill the defilers! Kill them!~ [OH92204] */
  IF ~~ THEN DO ~SetGlobal("OHD_bollreturns","OH5500",3)
~ EXIT
END
