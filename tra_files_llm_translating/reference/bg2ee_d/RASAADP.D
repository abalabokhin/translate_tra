// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RASAADP.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RASAADP~

IF ~  GlobalGT("ohr_rasaad_stays_tft","global",0)
~ THEN BEGIN 0 // from:
  SAY #87213 /* ~We've much work to do, my friends. Take this time to tend to the wounded, then eat and rest. Come the morning, we will rebuild.~ [OH87213] */
  IF ~~ THEN REPLY #87214 /* ~I can tell you'll do well here, Rasaad.~ */ GOTO 1
  IF ~~ THEN REPLY #87215 /* ~Are you sure you want to stay here? You'll be dead of boredom within a week.~ */ GOTO 2
  IF ~~ THEN REPLY #87216 /* ~It's not too late to change your mind about this nonsense.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #87217 /* ~I hope you're right, <CHARNAME>. Fare thee well.~ [OH87217] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 0.2
  SAY #87218 /* ~I cannot tell you what our time together has meant to me, <CHARNAME>. Even now, there is a part of me that yearns to join you on your adventures. But I must stay where the need is greatest.~ [OH87218] */
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #87219 /* ~May Selûne smile twice upon you, my friend.~ */ EXTERN ~VICONIJ~ 299
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #87219 /* ~May Selûne smile twice upon you, my friend.~ */ GOTO 3
  IF ~~ THEN REPLY #87220 /* ~I've got 50 gold that says we meet again before the year is out.~ */ GOTO 4
  IF ~~ THEN REPLY #87221 /* ~So be it.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1 2.3
  SAY #87223 /* ~Fare thee well, <CHARNAME>.~ [OH87223] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.2
  SAY #87224 /* ~I look forward to that day.~ [OH87224] */
  IF ~~ THEN EXIT
END

IF ~  Global("KickedOut","LOCALS",0)
!HappinessLT(Myself,-290)
~ THEN BEGIN 5 // from:
  SAY #86947 /* ~Is this truly how things will end between us, <CHARNAME>? I do not wish for our adventures together to end so prematurely.~ [OH86947] */
  IF ~  !AreaCheck("AR0601")
!AreaCheck("AR0602")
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
~ THEN REPLY #86948 /* ~I'm afraid so.~ */ GOTO 6
  IF ~~ THEN REPLY #84997 /* ~I do. Wait for me here, and I shall return.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
  IF ~~ THEN REPLY #86949 /* ~An end may come, Rasaad, but it hasn't come yet.~ */ DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #86950 /* ~I see. Although I am sad to take my leave of you, I will enjoy the memories we shared. I will use Trademeet as my base of operations, and if ever you need me, please do not hesitate to come.~ [OH86950] */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("AR2000",1673,1503,S)
~ EXIT
END

IF ~  Global("KickedOut","LOCALS",1)
~ THEN BEGIN 7 // from:
  SAY #86951 /* ~Ah, you have returned. Do you have another adventure to abduct me into?~ [OH86951] */
  IF ~  ReputationGT(Player1,7)
~ THEN REPLY #86952 /* ~Why don't you come with me and see?~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
  IF ~  ReputationLT(Player1,8)
~ THEN REPLY #86952 /* ~Why don't you come with me and see?~ */ GOTO 8
  IF ~~ THEN REPLY #86953 /* ~I've no time to talk right now. Stay here and I'll return for you directly.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 7.1
  SAY #86954 /* ~I am... afraid that I cannot join you, <CHARNAME>. While I am pleased to see that you are well, word of your recent deeds makes me reticent to join you. Perhaps we will join together again when you have come back to the path of light.~ [OH86954] */
  IF ~~ THEN EXIT
END

IF ~  HappinessLT(Myself,-290)
~ THEN BEGIN 9 // from:
  SAY #85142 /* ~I must have words with you, <CHARNAME>.~ [OH85142] */
  IF ~~ THEN REPLY #85143 /* ~Of course, Rasaad. What can I do for you?~ */ GOTO 10
  IF ~~ THEN REPLY #85144 /* ~Must you? Really?~ */ GOTO 13
  IF ~~ THEN REPLY #85145 /* ~Sounds serious.~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #85146 /* ~You can alter course, drastically and immediately.~ [OH85146] */
  IF ~~ THEN REPLY #85147 /* ~What are you suggesting?~ */ GOTO 11
  IF ~~ THEN REPLY #85148 /* ~Why would I want to do that?~ */ GOTO 11
  IF ~~ THEN REPLY #85149 /* ~I shan't be doing that.~ */ GOTO 14
END

IF ~~ THEN BEGIN 11 // from: 9.2 10.0 10.1 13.0
  SAY #85150 /* ~The path I walk is more than dark enough as it is. Bloodshed and chaos seem unavoidable in your company.~ [OH85150] */
  IF ~~ THEN REPLY #85151 /* ~It has been a rough several years. I wish I could promise you things would change, but...~ */ GOTO 14
  IF ~~ THEN REPLY #85152 /* ~Really? You think I'M the one attracting chaos and bloodshed?~ */ GOTO 15
  IF ~~ THEN REPLY #85153 /* ~I'm hardly the only one whose wake is littered with carnage and destruction, Rasaad.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.2
  SAY #85154 /* ~Nevertheless, <CHARNAME>, this is where we must part ways.~ [OH85154] */
  IF ~~ THEN REPLY #85155 /* ~If that is your wish. Farewell, Rasaad yn Bashir.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #85156 /* ~I am sorry to hear it... and now I'm over it. Have a good life, Rasaad.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #85157 /* ~Go then. I've no use for mewling babes who cry at the first sight of blood.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 9.1
  SAY #85158 /* ~I fear you've left me with little choice.~ [OH85158] */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 14 // from: 10.2 11.0
  SAY #85159 /* ~I feared as much. This is where we must part ways.~ [OH85159] */
  IF ~~ THEN REPLY #85160 /* ~If that is your wish. Farewell, Rasaad yn Bashir.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #85161 /* ~I am sorry to hear it... and now I'm over it. Have a good life, Rasaad.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #85162 /* ~Go then. I've no use for mewling babes who cry at the first sight of blood.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 11.1
  SAY #85163 /* ~I fear so. Fare thee well, <CHARNAME>.~ [OH85163] */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeArea()
~ EXIT
END
