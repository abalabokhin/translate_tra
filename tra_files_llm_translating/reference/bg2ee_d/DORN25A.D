// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DORN25A.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DORN25A~

IF ~  Global("OHD_DornSummoned","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #91785 /* ~What is this now?~ [OH91785] */
  IF ~~ THEN REPLY #91786 /* ~Welcome, Dorn Il-Khan.~ */ DO ~SetGlobal("OHD_DornSummoned","GLOBAL",2)
SetGlobal("OHD_azothet_patron","GLOBAL",1)
SetGlobal("OHD_urgothoz_sword","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #91787 /* ~It's a pocket plane. You don't have one?~ */ DO ~SetGlobal("OHD_DornSummoned","GLOBAL",2)
SetGlobal("OHD_azothet_patron","GLOBAL",1)
SetGlobal("OHD_urgothoz_sword","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #91788 /* ~Dorn. I have need of you.~ */ DO ~SetGlobal("OHD_DornSummoned","GLOBAL",2)
SetGlobal("OHD_azothet_patron","GLOBAL",1)
SetGlobal("OHD_urgothoz_sword","GLOBAL",1)
~ GOTO 3
END

IF ~  Global("OHD_DornSummoned","GLOBAL",2)
~ THEN BEGIN 1 // from:
  SAY #91831 /* ~Well, <CHARNAME>? Have you come to your senses yet?~ [OH91831] */
  IF ~~ THEN REPLY #91835 /* ~Common sense tells me I'm better off without you.~ */ GOTO 14
  IF ~~ THEN REPLY #91836 /* ~Perhaps, perhaps not. Either way, I would have you join me.~ */ GOTO 12
  IF ~~ THEN REPLY #91837 /* ~I have need of you, Dorn Il-Khan.~ */ GOTO 13
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1
  SAY #91789 /* ~<CHARNAME>. Why have you called me here?~ [OH91789] */
  IF ~~ THEN REPLY #91799 /* ~I have need of your talents.~ */ GOTO 3
  IF ~~ THEN REPLY #91800 /* ~No particular reason. I just thought you might like to see the place. It's got a very Dorn Il-Khan feel to it, don't you think?~ */ GOTO 8
  IF ~~ THEN REPLY #91801 /* ~Power and glory await us both—if you will stand with me once again.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 0.2 2.0 8.0 8.2
  SAY #91790 /* ~I'm sure that you do. What do you offer me to make it worth my effort?~ [OH91790] */
  IF ~~ THEN REPLY #3477 /* ~What do you want?~ [KIVAN18] */ GOTO 9
  IF ~~ THEN REPLY #91802 /* ~For one thing, I think you'll find it difficult to leave this place without me.~ */ GOTO 4
  IF ~~ THEN REPLY #91803 /* ~Power and glory.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #91791 /* ~You'll have to do better than that.~ [OH91791] */
  IF ~~ THEN REPLY #91804 /* ~Do as I say, half-orc. You'd rather me an ally than enemy.~ */ GOTO 9
  IF ~~ THEN REPLY #91805 /* ~Come on, Dorn. You know I'll make this worth your while. As I recall, our past association was quite rewarding.~ */ GOTO 7
  IF ~~ THEN REPLY #91806 /* ~Blood, carnage, and death, then. How does that sound?~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 2.2 3.2 4.2 11.2
  SAY #91792 /* ~You know what I like, <PRO_RACE>. Very well, I am with you.~ [OH91792] */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #91793 /* ~Ah, it is you, <CHARNAME>. You say you need me?~ [OH91793] */
  IF ~~ THEN REPLY #91807 /* ~Our fates are entwined. We are tied together by blood, darkness, and death. Join me again, and I promise you more of the same.~ */ GOTO 10
  IF ~~ THEN REPLY #91808 /* ~I have much to do. I could do it better with one such as you at my side.~ */ GOTO 9
  IF ~~ THEN REPLY #91809 /* ~I can use your talents, as you can use mine. Our past association was rewarding, was it not?~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 4.1 6.2 11.1
  SAY #91794 /* ~It was. Very well, then. I am with you.~ [OH91794] */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.1
  SAY #91795 /* ~You waste my time, <PRO_RACE>. Tell me why you have summoned me or return me whence I came.~ [OH91795] */
  IF ~~ THEN REPLY #91810 /* ~A grand adventure beckons. I would have you stand at my side once more.~ */ GOTO 3
  IF ~~ THEN REPLY #91811 /* ~You never were one for small talk, were you?~ */ GOTO 11
  IF ~~ THEN REPLY #91812 /* ~I have need of your skills.~ */ GOTO 3
END

IF ~~ THEN BEGIN 9 // from: 3.0 4.0 6.1 11.0
  SAY #91796 /* ~Our past adventures were tales of mayhem written in the blood of our enemies. Promise me more of the same, and you can count me in.~ [OH91796] */
  IF ~~ THEN REPLY #91813 /* ~Dorn Il-Khan and <CHARNAME>, together. None can stand against us.~ */ GOTO 10
  IF ~~ THEN REPLY #91814 /* ~You need to ask if there'll be mayhem and blood? I'm almost insulted.~ */ GOTO 10
  IF ~~ THEN REPLY #91815 /* ~Done.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 6.0 9.0 9.1
  SAY #91797 /* ~Hah! Well said. Very well then. I am with you.~ [OH91797] */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 8.1
  SAY #91798 /* ~My patience wears thin, <CHARNAME>.~ [OH91798] */
  IF ~~ THEN REPLY #91816 /* ~Don't threaten me, half-orc. You don't want me as an enemy.~ */ GOTO 9
  IF ~~ THEN REPLY #91817 /* ~Come on, Dorn. Whatever the circumstances, you know I'll make this worth your while. As I recall, our past association was quite rewarding.~ */ GOTO 7
  IF ~~ THEN REPLY #91818 /* ~I offer you blood, carnage, and death, then. How does that sound?~ */ GOTO 5
END

IF ~~ THEN BEGIN 12 // from: 1.1
  SAY #91832 /* ~Oh yes? And why should I do that?~ [OH91832] */
  IF ~~ THEN REPLY #91838 /* ~You know what I have to offer one such as you. Are you with me or not?~ */ GOTO 13
  IF ~~ THEN REPLY #91839 /* ~Do it or don't. I'm not going to beg.~ */ GOTO 13
  IF ~~ THEN REPLY #91840 /* ~Because I said so. Do not defy me, half-orc.~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 1.2 12.0 12.1 12.2
  SAY #91833 /* ~Seeing as you ask so nicely, I will rejoin you.~ [OH91833] */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 1.0
  SAY #91834 /* ~Get out of my sight, you wheyfaced wretch. ~ [OH91834] */
  IF ~~ THEN EXIT
END
