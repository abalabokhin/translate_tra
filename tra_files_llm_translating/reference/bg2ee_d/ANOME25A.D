// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ANOME25A.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ANOME25A~

IF ~Global("AnomenSummoned","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #65127 /* ~So, our paths do cross once again! I knew they would, even when I first laid eyes upon you. So... what use do you have for me in this... this place?~ [ANOM2501] */
  IF ~!Alignment("Anomen",CHAOTIC_NEUTRAL)~ THEN REPLY #65132 /* ~I need your help, Anomen. I need you to travel with me.~ */ DO ~SetGlobal("AnomenSummoned","GLOBAL",2)~ GOTO 1
  IF ~Alignment("Anomen",CHAOTIC_NEUTRAL)~ THEN REPLY #65133 /* ~I need your help, Anomen. I need you to travel with me.~ */ DO ~SetGlobal("AnomenSummoned","GLOBAL",2)~ GOTO 7
  IF ~~ THEN REPLY #65134 /* ~I don't have much use for you, priest, unless your attitude has changed.~ */ DO ~SetGlobal("AnomenSummoned","GLOBAL",2)~ GOTO 10
END

IF ~~ THEN BEGIN 1 // from: 0.0 10.0
  SAY #65136 /* ~My duties with the Order are many... and my fellows have their suspicions about you, a spawn of the dead Lord of Murder. I can see the marks that the taint has made upon your soul.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #65137 /* ~But I am not blind to the events that ravage the land. I will join you, <CHARNAME>, to see that the right prevails. And if you are part of these evils... then I will stop you.~ */
  IF ~~ THEN REPLY #65138 /* ~Fair enough. I'll take what help I can get.~ */ DO ~JoinParty()~ EXIT
  IF ~~ THEN REPLY #65139 /* ~Don't threaten me, priest. You don't know what you're talking about.~ */ GOTO 3
  IF ~~ THEN REPLY #65140 /* ~You'll do what I say, or you'll rot here; I don't care what your opinion is.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #65141 /* ~Perhaps not. It is difficult to say whether you will serve the cause of good or evil in the end. But, by Helm, I will watch you closely and serve in what I believe is my best judgment.~ */
  IF ~~ THEN REPLY #65142 /* ~Come with me, then.~ */ DO ~JoinParty()~ EXIT
  IF ~~ THEN REPLY #65143 /* ~You'll do what I say or you'll rot here, do you understand that?~ */ GOTO 4
  IF ~~ THEN REPLY #65148 /* ~You'll wait here for now.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 2.2 3.1
  SAY #65144 /* ~I am a high priest of Helm, and I can only serve as the Watcher wills. I do not claim to know where your destiny lies, Bhaalspawn... Take me or leave me here.~ */
  IF ~~ THEN REPLY #65145 /* ~Fine. That's good enough for me.~ */ DO ~JoinParty()~ EXIT
  IF ~~ THEN REPLY #65146 /* ~Damn straight. Get in line and don't bother me.~ */ GOTO 6
  IF ~~ THEN REPLY #65147 /* ~Stay here, then. ~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 3.2 4.2 10.2
  SAY #65149 /* ~My fate has brought me here, it seems... and I will live or die according to your actions. So be it. I am at your mercy, Bhaalspawn.~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([1470.1400])
Face(0)~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #65150 /* ~Helm will watch over and guide me. You, Bhaalspawn, have much more to fear than I.~ */
  IF ~~ THEN DO ~JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.1 10.1
  SAY #65151 /* ~You need my help, is it? I am no member of the Order, thanks to you... but I am still a priest of Helm, the Watcher God. I can see the marks that your taint has made on your soul.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #65152 /* ~Do I want to get caught up in whatever dangerous future you have? I wanted adventure once, didn't I? Hah! So be it. Let's see what fate has lurking for you, Bhaalspawn.~ */
  IF ~~ THEN REPLY #65153 /* ~Fine, let's go.~ */ DO ~JoinParty()~ EXIT
  IF ~~ THEN REPLY #65154 /* ~Then wait here for now. I'll come back for you.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.1 10.3
  SAY #65155 /* ~That does not sound as exciting, certainly... but I'll not tell you what to decide. Do as you wish.~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([1470.1400])
Face(0)~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 0.2
  SAY #65156 /* ~And I have little use for you, Bhaalspawn. So we are even. If you have something to say, then spit it out.~ */
  IF ~!Alignment("Anomen",CHAOTIC_NEUTRAL)~ THEN REPLY #65157 /* ~I need you to travel with me.~ */ GOTO 1
  IF ~Alignment("Anomen",CHAOTIC_NEUTRAL)~ THEN REPLY #65158 /* ~I need you to travel with me.~ */ GOTO 7
  IF ~!Alignment("Anomen",CHAOTIC_NEUTRAL)~ THEN REPLY #65159 /* ~Forget it. Stay here and rot... I'll decide what to do with you later.~ */ GOTO 5
  IF ~Alignment("Anomen",CHAOTIC_NEUTRAL)~ THEN REPLY #65160 /* ~Forget it. Stay here and rot... I'll decide what to do with you later.~ */ GOTO 9
END

IF ~Global("AnomenSummoned","GLOBAL",2)~ THEN BEGIN 11 // from:
  SAY #65161 /* ~So... do you require me to travel with you, Bhaalspawn? Or am I to remain in this hellish place interminably?~ [ANOM2528] */
  IF ~~ THEN REPLY #65162 /* ~Yes, come with me.~ */ DO ~JoinParty()~ EXIT
  IF ~~ THEN REPLY #65163 /* ~No, stay here awhile longer.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.1
  SAY #65164 /* ~As you say, though it brings me no pleasure. Why I have been brought here just to stand about, I cannot imagine.~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([1470.1400])
Face(0)~ EXIT
END
