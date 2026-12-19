// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRTREYA.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRTREYA~

IF ~~ THEN BEGIN 0 // from:
  SAY #77558 /* ~They've got a point.~ [OH77558] */
  IF ~~ THEN REPLY #77559 /* ~Tell me more about this traitor.~ */ EXTERN ~OHRSSM01~ 9
  IF ~~ THEN REPLY #77560 /* ~Why would this Rasaad turn on his own order?~ */ EXTERN ~OHRSSM01~ 10
  IF ~~ THEN REPLY #77561 /* ~There's a valuable lesson for you in all this. I hope you've learned it. Fare thee well.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #77562 /* ~You tell it true.~ [OH77562] */
  IF ~~ THEN REPLY #77563 /* ~Tell me more about this traitor.~ */ EXTERN ~OHRSSM01~ 9
  IF ~~ THEN REPLY #77564 /* ~Why would this Rasaad turn on his own order?~ */ EXTERN ~OHRSSM01~ 10
  IF ~~ THEN REPLY #77565 /* ~There's a valuable lesson for you in all this. I hope you've learned it. Fare thee well.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #77570 /* ~No. It was nothing like that.~ [OH77570] */
  IF ~~ THEN REPLY #77571 /* ~Oh well. Go on.~ */ EXTERN ~OHRSSM01~ 10
  IF ~~ THEN REPLY #77572 /* ~That's a shame. Reality has no sense of drama. So what happened?~ */ EXTERN ~OHRSSM01~ 10
  IF ~~ THEN REPLY #77573 /* ~Then I'm really not interested. ~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #78534 /* ~And scrawled in blood on the wall, the name of their killer: Rasaad yn Bashir, who was once their brother! You should have made sure Schaal was dead before you fled, murderer.~ [OH78534] */
  IF ~~ THEN REPLY #78535 /* ~You cannot believe Rasaad did this thing.~ */ EXTERN ~OHRSSCAR~ 19
  IF ~~ THEN REPLY #78536 /* ~So you accuse him not only of multiple murder, but incompetence. Do any of you actually know this man? And if so, how can you possibly believe he is capable of what you've described?~ */ EXTERN ~OHRSAHAN~ 4
  IF ~~ THEN REPLY #78537 /* ~I'm afraid when it comes to matters of mindless, bloody slaughter, Rasaad has much to learn. You will be his next lesson.~ */ EXTERN ~OHRSSCAR~ 65
END

IF ~~ THEN BEGIN 4 // from:
  SAY #78573 /* ~How do you come to that?~ */
  IF ~~ THEN EXTERN ~OHRSSCAR~ 27
END

IF ~~ THEN BEGIN 5 // from:
  SAY #78577 /* ~I... must consider this matter.~ [OH78577] */
  IF ~~ THEN REPLY #78578 /* ~I can ask nothing more.~ */ EXTERN ~OHRSSCAR~ 28
END

IF ~~ THEN BEGIN 6 // from:
  SAY #78590 /* ~Damn it, Sixscar, don't make this more difficult than it already is—~ [OH78590] */
  IF ~~ THEN EXTERN ~OHRSSCAR~ 31
END

IF ~~ THEN BEGIN 7 // from:
  SAY #78616 /* ~When you put it like that, it does sound kind of suspect...~ [OH78616] */
  IF ~~ THEN EXTERN ~OHRSSCAR~ 39
END

IF ~~ THEN BEGIN 8 // from:
  SAY #78641 /* ~Perhaps they are right, Sixscar.~ [OH78641] */
  IF ~~ THEN EXTERN ~OHRSSCAR~ 42
END

IF ~~ THEN BEGIN 9 // from:
  SAY #78651 /* ~Perhaps we should give the matter more thought...~ [OH78651] */
  IF ~~ THEN EXTERN ~OHRSSCAR~ 43
END

IF ~~ THEN BEGIN 10 // from:
  SAY #78716 /* ~Rasaad could not have been behind the temple massacre.~ [OH78716] */
  IF ~~ THEN EXTERN ~OHRSAHAN~ 16
END

IF ~~ THEN BEGIN 11 // from:
  SAY #78743 /* ~May Selûne smile upon you in your endeavors.~ [OH78743] */
  IF ~~ THEN EXTERN ~OHRSAHAN~ 19
END

IF ~~ THEN BEGIN 12 // from:
  SAY #78816 /* ~May Selûne smile upon you in your endeavors.~ */
  IF ~~ THEN EXTERN ~OHRSAHAN~ 22
END

IF ~~ THEN BEGIN 13 // from:
  SAY #78828 /* ~The cost is too great, Rasaad. If you don't care about your own soul, consider what your actions are doing to us.~ [OH78828] */
  IF ~~ THEN EXTERN ~RASAADJ~ 477
END

IF ~~ THEN BEGIN 14 // from:
  SAY #78830 /* ~Then go. Go and never return.~ [OH78830] */
  IF ~~ THEN DO ~EscapeArea()
~ EXTERN ~OHRGHELL~ 12
END

IF ~~ THEN BEGIN 15 // from:
  SAY #78839 /* ~You could not recognize her light, even if you saw it.~ [OH78839] */
  IF ~~ THEN EXTERN ~OHRGHELL~ 12
END

IF ~  Global("OHR_TEARS_OUTCOME","GLOBAL",3)
Global("OHR_TEARS_TALK","OH4010",1)
!Dead("ohrghell")
~ THEN BEGIN 16 // from:
  SAY #86725 /* ~Damn you, Bashir! Your madness has tainted the Sun Soul. Where does it end?~ [OH86725] */
  IF ~~ THEN REPLY #86726 /* ~Your friend asks a good question, Rasaad. When will you realize the folly of the path you're on and return to Selûne's light?~ */ DO ~SetGlobal("OHR_TEARS_TALK","OH4010",2)
~ EXTERN ~RASAADJ~ 485
  IF ~~ THEN REPLY #86727 /* ~It will end when Rasaad has taken control of the Twofold Trust.~ */ DO ~SetGlobal("OHR_TEARS_TALK","OH4010",2)
~ GOTO 18
  IF ~~ THEN REPLY #86729 /* ~It ends with Alorgoth's death.~ */ DO ~SetGlobal("OHR_TEARS_TALK","OH4010",2)
~ GOTO 21
END

IF ~~ THEN BEGIN 17 // from: 20.0 22.0 23.0
  SAY #86732 /* ~May the Moonmaiden, in her infinite grace, smile upon you. For my part, I pray never to set eyes on you again.~ [OH86732] */
  IF ~~ THEN DO ~EscapeArea()
~ EXTERN ~RASAADJ~ 488
END

IF ~~ THEN BEGIN 18 // from: 16.1
  SAY #86733 /* ~What is this? Bad enough you turn your back on the Sun Soul, but now you would lead its enemies against us?~ [OH86733] */
  IF ~~ THEN EXTERN ~RASAADJ~ 486
END

IF ~~ THEN BEGIN 19 // from:
  SAY #86738 /* ~Enough! I cannot let such heresy go unchallenged!~ [OH86738] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 20 // from:
  SAY #86739 /* ~There is a price for abandoning one's faith. Sometimes physical, certainly spiritual.~ [OH86739] */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 21 // from: 16.2
  SAY #86741 /* ~Alorgoth? What nonsense is this you speak?~ [OH86741] */
  IF ~~ THEN REPLY #86726 /* ~Your friend asks a good question, Rasaad. When will you realize the folly of the path you're on and return to Selûne's light?~ */ EXTERN ~RASAADJ~ 487
  IF ~~ THEN REPLY #86727 /* ~It will end when Rasaad has taken control of the Twofold Trust.~ */ GOTO 22
  IF ~~ THEN REPLY #86729 /* ~It ends with Alorgoth's death.~ */ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.1 21.2
  SAY #78830 /* ~Then go. Go and never return.~ [OH78830] */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 23 // from:
  SAY #86748 /* ~Your brother's loss has broken you, Bashir. The heretics and the Sharrans are at each other's throats. Alorgoth has ordered the Twofold's extermination. To believe he seeks anything other than the heretics' destruction is lunacy.~ [OH86748] */
  IF ~~ THEN GOTO 17
END
