// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DORNP.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DORNP~

IF ~  HappinessLT(Myself,-290)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #93045 /* ~We must speak, <CHARNAME>.~ [OH93045] */
  IF ~~ THEN REPLY #93050 /* ~About what, Dorn?~ */ GOTO 1
  IF ~~ THEN REPLY #93051 /* ~If you give it a little effort, I'm sure you'll discover that we don't REALLY have to speak. Try it!~ */ GOTO 1
  IF ~~ THEN REPLY #93052 /* ~Speak, then.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #93046 /* ~Your antics of late have pleased many, <PRO_RACE>. But they do not please me.~ [OH93046] */
  IF ~~ THEN REPLY #93053 /* ~I am sorry to hear that.~ */ GOTO 2
  IF ~~ THEN REPLY #93054 /* ~You're a hard man to please.~ */ GOTO 3
  IF ~~ THEN REPLY #93055 /* ~You're free to go if it pleases you, Dorn.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0 3.0
  SAY #93047 /* ~Your charity and heroism—your vanity—makes you weak. I'll not let you drag me down with you. We're done.~ [OH93047] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #93048 /* ~I'm a hard man, period.~ [OH93048] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #93049 /* ~We're finished, <CHARNAME>.~ [OH93049] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~  Global("KickedOut","LOCALS",0)
~ THEN BEGIN 5 // from:
  SAY #93056 /* ~You want me to leave? You're making a grave mistake, <CHARNAME>.~ [OH93056] */
  IF ~~ THEN REPLY #100202 /* ~Never mind. Stay.~ */ DO ~JoinParty()
~ EXIT
  IF ~~ THEN REPLY #93059 /* ~Perhaps. I think the greater mistake would be allowing you to remain.~ */ GOTO 9
  IF ~~ THEN REPLY #93060 /* ~It wouldn't be the first.~ */ GOTO 8
  IF ~~ THEN REPLY #93061 /* ~My mistake to make, half-orc. Begone.~ */ GOTO 8
END

IF ~  Global("KickedOut","LOCALS",1)
ReputationGT(Player1,18)
~ THEN BEGIN 6 // from:
  SAY #102466 /* ~If you think I've any interest in associating with a group of weak-willed, pandering fools, you are mistaken. Get out of my sight.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("KickedOut","LOCALS",1)
~ THEN BEGIN 7 // from:
  SAY #93062 /* ~What do you want, <PRO_RACE>?~ [OH93062] */
  IF ~~ THEN REPLY #100274 /* ~Nothing. I'll leave you be.~ */ EXIT
  IF ~  ReputationGT(Player1,14)
~ THEN REPLY #93072 /* ~I would have you join me again, Dorn Il-Khan.~ */ GOTO 10
  IF ~  ReputationGT(Player1,14)
~ THEN REPLY #93073 /* ~World peace. To get it, I'm going to have to kill a whole lot of people. Help me.~ */ GOTO 10
  IF ~  ReputationGT(Player1,14)
~ THEN REPLY #93074 /* ~I've people to slaughter, riches to steal, and power to obtain. Join me.~ */ GOTO 10
  IF ~  !ReputationGT(Player1,14)
~ THEN REPLY #93072 /* ~I would have you join me again, Dorn Il-Khan.~ */ GOTO 11
  IF ~  !ReputationGT(Player1,14)
~ THEN REPLY #93073 /* ~World peace. To get it, I'm going to have to kill a whole lot of people. Help me.~ */ GOTO 15
  IF ~  !ReputationGT(Player1,14)
~ THEN REPLY #93074 /* ~I've people to slaughter, riches to steal, and power to obtain. Join me.~ */ GOTO 14
END

IF ~~ THEN BEGIN 8 // from: 5.2 5.3 9.0
  SAY #93057 /* ~You're a fool, <PRO_RACE>. I thought I might help you rise above your limitations. I see now I was wrong.~ [OH93057] */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
  IF ~  !AreaCheck("AR0602")
!AreaCheck("AR0603")
!AreaCheck("AR0410")
!AreaCheck("AR0411")
!AreaCheck("AR0412")
!AreaCheck("AR0413")
!AreaCheck("AR0414")
!AreaCheck("AR1512")
!AreaCheck("AR1513")
!AreaCheck("AR1514")
!AreaCheck("AR1515")
!AreaCheck("AR1516")
!AreaCheck("AR1501")
!AreaCheck("AR1502")
!AreaCheck("AR1503")
!AreaCheck("AR1504")
!AreaCheck("AR1505")
!AreaCheck("AR1506")
!AreaCheck("AR1507")
!AreaCheck("AR1508")
!AreaCheck("AR1509")
!AreaCheck("AR1510")
!AreaCheck("AR1511")
!AreaCheck("AR2100")
!AreaCheck("AR2101")
!AreaCheck("AR2102")
!AreaCheck("AR2200")
!AreaCheck("AR2202")
!AreaCheck("AR2203")
!AreaCheck("AR2204")
!AreaCheck("AR2205")
!AreaCheck("AR2206")
!AreaCheck("AR2207")
!AreaCheck("AR2208")
!AreaCheck("AR2209")
!AreaCheck("AR2210")
!AreaCheck("AR2300")
!AreaCheck("AR2400")
!AreaCheck("AR2401")
!AreaCheck("AR2402")
!AreaCheck("AR2900")
!AreaCheck("AR2901")
!AreaCheck("AR2902")
!AreaCheck("AR2903")
!AreaCheck("AR2904")
!AreaCheck("AR2905")
!AreaCheck("AR2906")
~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
MoveGlobal("AR0900","Dorn",[2550.3394])
~ EXIT
  IF ~  HappinessLT(Myself,-299)
~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.1
  SAY #93058 /* ~Mark my words, you will regret this. I am the only one with the strength to see you where you need to go.~ [OH93058] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 10 // from: 7.1 7.2 7.3
  SAY #93063 /* ~I bet you would. But I'll not preen and prance for the applause of strangers. Begone, <CHARNAME>. Come back when you're ready for the hard, dirty work of conquest.~ [OH93063] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 7.4
  SAY #93064 /* ~Oh? And what makes you think I'd care to join you?~ [OH93064] */
  IF ~~ THEN REPLY #93075 /* ~You don't want to join me?~ */ GOTO 16
  IF ~~ THEN REPLY #93076 /* ~Come on, Dorn. Don't make me beg.~ */ GOTO 17
  IF ~~ THEN REPLY #93077 /* ~You know what I have to offer. Don't be a fool.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.2
  SAY #93065 /* ~You call me a fool?~ [OH93065] */
  IF ~~ THEN REPLY #93078 /* ~Only if you're fool enough to reject my offer.~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0 14.0 15.0 16.0
  SAY #93066 /* ~I'll give you a chance, <CHARNAME>. One chance. See that you don't disappoint me.~ [OH93066] */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 7.6
  SAY #93067 /* ~You make a compelling case.~ [OH93067] */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 15 // from: 7.5
  SAY #93068 /* ~Peace is not an option until all your enemies lie broken and defeated before you.~ [OH93068] */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 16 // from: 11.0 17.0
  SAY #93069 /* ~You have potential, though too often that potential goes unrealized.~ [OH93069] */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 17 // from: 11.1
  SAY #93070 /* ~That you'd even consider begging concerns me.~ [OH93070] */
  IF ~~ THEN GOTO 16
END
