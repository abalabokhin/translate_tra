// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : EDWINP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~EDWINP~

IF ~Global("KickedOut","LOCALS",1)
Gender("Edwin",MALE)~ THEN BEGIN 0 // from:
  SAY #48541 /* ~So, you want me back, do you?~ [EDWIN91] */
  IF ~~ THEN REPLY #48542 /* ~Yes, I need your skills.~ */ GOTO 1
  IF ~~ THEN REPLY #48543 /* ~No.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 4.0 6.0 8.0
  SAY #48544 /* ~I knew you'd come to your senses.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 6.1
  SAY #48545 /* ~Fine, talk to me when you've come to appreciate what I can offer.~ */
  IF ~~ THEN EXIT
END

IF ~HappinessLT(Myself,-290)
Gender("Edwin",MALE)~ THEN BEGIN 3 // from:
  SAY #48546 /* ~I'm glad to finally be rid of you idiots!~ [EDWIN92] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~Global("KickedOut","LOCALS",0)
Gender("Edwin",MALE)~ THEN BEGIN 4 // from:
  SAY #48547 /* ~So is this to be it, then? (Only a true fool would not realize my importance.)~ [EDWIN93] */
  IF ~~ THEN REPLY #48549 /* ~No, don't leave. ~ */ GOTO 1
  IF ~~ THEN REPLY #48548 /* ~Yes, we no longer have need of your services.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.1 8.1
  SAY #48550 /* ~Fine! If you ever come to your senses (as unlikely as that may be), where exactly would you like to meet me, mm?~ */
  IF ~!AreaCheck("AR0602")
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
~ THEN REPLY #49701 /* ~Go wait for us at the Copper Coronet. If things change, we'll come meet you there.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("AR0406",689,1127,0)
~ EXIT
  IF ~!AreaCheck("AR0301")
!AreaCheck("AR0302")
!AreaCheck("AR0303")
!AreaCheck("AR0304")
!AreaCheck("AR0305")
!AreaCheck("AR0306")
!AreaCheck("AR0307")
!AreaCheck("AR0509")
!AreaCheck("AR0510")
!AreaCheck("AR0511")
!AreaCheck("AR1102")
!AreaCheck("AR1107")
!AreaCheck("AR0801")
!AreaCheck("AR0803")
!AreaCheck("AR1300")
!AreaCheck("AR1301")
!AreaCheck("AR1302")
!AreaCheck("AR1303")
!AreaCheck("AR0604")
!AreaCheck("AR0605")
!AreaCheck("AR0606")
!InWatchersKeep()
~ THEN REPLY #49703 /* ~Just wait for us right here. We'll be back later.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
END

IF ~Global("KickedOut","LOCALS",1)
Gender("Edwin",FEMALE)~ THEN BEGIN 6 // from:
  SAY #61534 /* ~So you want me back, do you?~ */
  IF ~~ THEN REPLY #61535 /* ~Yes, I need your skills.~ */ GOTO 1
  IF ~~ THEN REPLY #61536 /* ~No.~ */ GOTO 2
END

IF ~HappinessLT(Myself,-290)
Gender("Edwin",FEMALE)~ THEN BEGIN 7 // from:
  SAY #61537 /* ~I'm glad to finally be rid of you idiots.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~Global("KickedOut","LOCALS",0)
Gender("Edwin",FEMALE)~ THEN BEGIN 8 // from:
  SAY #61538 /* ~So! Is this to be it, then? (Only a true fool would not realize my importance.)~ */
  IF ~~ THEN REPLY #61539 /* ~No, don't leave. ~ */ GOTO 1
  IF ~~ THEN REPLY #61540 /* ~Yes, we no longer have need of your services.~ */ GOTO 5
END
