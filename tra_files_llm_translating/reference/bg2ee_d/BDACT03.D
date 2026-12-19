// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BDACT03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BDACT03~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 8 11 3 2 even though they appear after this state */
~  GlobalLT("PlayQuality","GLOBAL",6)
GlobalGT("PlayQuality","GLOBAL",0)
!Global("BardPlotOn","GLOBAL",2)
~ THEN BEGIN 0 // from:
  SAY #40978 /* ~Oooh... Sometimes I get such bad stage fright, I can barely stand it!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 8 11 3 2 even though they appear after this state */
~Global("BardPlot1","GLOBAL",30)~ THEN BEGIN 1 // from:
  SAY #40980 /* ~I knew it! I knew it! Things always go wrong during the Turmish play! Oh, I just wonder what's going to go wrong, now that the play will be going on for a long time...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("BardPlot1","GLOBAL",20)~ THEN BEGIN 2 // from:
  SAY #40981 /* ~*sigh* Higgold has been spending so much time with Wynn. I just know that I'm not going to get a big part next year. I wish you all had stayed as the owners.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~Global("BardPlot1","GLOBAL",25)~ THEN BEGIN 3 // from:
  SAY #40982 /* ~Ooooh, this is SO wonderful! Actors are never looked on highly here, but this... this is SUCH an honor! I... I could become famous!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #41078 /* ~Oh... yes. Greetings to you, <PRO_LADYLORD> patron, of course...~ */
  IF ~~ THEN EXTERN ~BDACT04~ 5
END

IF ~~ THEN BEGIN 5 // from:
  SAY #41080 /* ~What makes you a better actress than me, Iltheia?~ */
  IF ~~ THEN EXTERN ~BDACT04~ 6
END

IF ~~ THEN BEGIN 6 // from:
  SAY #41082 /* ~Hmph. There's no need to be arrogant about it!~ */
  IF ~~ THEN EXTERN ~BDACT04~ 7
END

IF ~~ THEN BEGIN 7 // from:
  SAY #41085 /* ~But I really want to be Karenina, Higgold! I'm perfect for the role! Iltheia... Iltheia isn't the type! Karenina is innocent... naive...~ */
  IF ~~ THEN EXTERN ~BDACT04~ 8
END

IF WEIGHT #3 /* Triggers after states #: 11 even though they appear after this state */
~Global("PlayLead","GLOBAL",2)
Global("BardPlot1","GLOBAL",5)~ THEN BEGIN 8 // from:
  SAY #41201 /* ~Good, the <PRO_LADYLORD> patron is here! Now maybe <PRO_HESHE> can do something about you!~ */
  IF ~~ THEN EXTERN ~BDACT04~ 9
END

IF ~~ THEN BEGIN 9 // from:
  SAY #41203 /* ~Nothing?! You upstage me whenever you get the chance! You speak your lines like you're a queen, you stand in front of me on the stage... and last night you knocked me down with that... that arm flourish of yours!~ */
  IF ~~ THEN EXTERN ~BDACT04~ 10
END

IF ~~ THEN BEGIN 10 // from:
  SAY #41205 /* ~A better...! Ahhh! Higgold, do you HEAR this?! I can't take any more of this! All she wants to do is soak up the front of the stage!~ */
  IF ~~ THEN EXTERN ~BDACT04~ 11
END

IF WEIGHT #2 ~Global("PlayLead","GLOBAL",1)
Global("BardPlot1","GLOBAL",5)~ THEN BEGIN 11 // from:
  SAY #41210 /* ~Oh, good... it's the <PRO_LADYLORD> patron. Now, maybe <PRO_HESHE> can do something about you and your attitude.~ */
  IF ~~ THEN EXTERN ~BDACT04~ 13
END

IF ~~ THEN BEGIN 12 // from:
  SAY #41213 /* ~What?! You are not my better, Iltheia! All you do is strut about like you're a queen ever since you got placed in the lead! And yet you still find time to complain constantly!~ */
  IF ~~ THEN EXTERN ~BDACT04~ 14
END

IF ~~ THEN BEGIN 13 // from:
  SAY #41215 /* ~Recognition? What, you want us all to lie at your feet now?!~ */
  IF ~~ THEN EXTERN ~BDACT04~ 15
END

IF ~~ THEN BEGIN 14 // from:
  SAY #41217 /* ~You've got a lot of nerve! I bet that I could play Kar—~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 68
END

IF ~~ THEN BEGIN 15 // from:
  SAY #41226 /* ~Wh-what?! You... you would just... take it away from me? But it isn't my fault!~ */
  IF ~~ THEN EXTERN ~BDACT04~ 16
END

IF ~~ THEN BEGIN 16 // from:
  SAY #41229 /* ~I think your only talent lies in your overestimation of your ability...~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 70
END

IF ~~ THEN BEGIN 17 // from:
  SAY #41231 /* ~But... but that goes against what the play is supposed to be about! You can't just give into her like this!~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 70
END

IF ~~ THEN BEGIN 18 // from:
  SAY #41233 /* ~Well, <PRO_HESHE> has a sense of justice, at least, and I can play the role just fine, thank you. I'll do it better just to spite you, if I have to.~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 70
END

IF ~~ THEN BEGIN 19 // from:
  SAY #41243 /* ~Wonderful! Now she will be completely impossible to live with!~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 70
END

IF ~~ THEN BEGIN 20 // from:
  SAY #41248 /* ~You... you're going to LET her blackmail you?!~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 70
END

IF ~~ THEN BEGIN 21 // from:
  SAY #41255 /* ~What?! You're going to do NOTHING?!~ */
  IF ~~ THEN EXTERN ~BDACT04~ 24
END

IF ~~ THEN BEGIN 22 // from:
  SAY #42064 /* ~But it still went well overall. At least we didn't get booed and Lord Tanislove didn't walk out on us...~ */
  IF ~~ THEN EXTERN ~BDACT02~ 17
END

IF ~~ THEN BEGIN 23 // from:
  SAY #42089 /* ~Oh my... I already got an invitation to a noble's estate for dinner! This... this is going to be all so very strange...~ */
  IF ~GlobalLT("playmistake","GLOBAL",3)~ THEN EXTERN ~BDHIGG01~ 160
  IF ~GlobalGT("playmistake","GLOBAL",2)~ THEN EXTERN ~BDHIGG01~ 161
END

IF WEIGHT #6 ~GlobalLT("PlayQuality","GLOBAL",1)
!Global("BardPlotOn","GLOBAL",2)~ THEN BEGIN 24 // from:
  SAY #42107 /* ~I'm so frustrated, I'm ready to tear my hair out! This is going so wrong, everything's wrong! I... I can barely sleep! How am I going to act?!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 ~GlobalGT("PlayQuality","GLOBAL",9)
!Global("BardPlotOn","GLOBAL",2)~ THEN BEGIN 25 // from:
  SAY #42108 /* ~This is going to be wonderful... everyone here is butting heads all the time, but there's this... feeling... that we're doing something great.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 ~GlobalLT("PlayQuality","GLOBAL",10)
GlobalGT("PlayQuality","GLOBAL",5)
!Global("BardPlotOn","GLOBAL",2)~ THEN BEGIN 26 // from:
  SAY #42111 /* ~I... I know I'm going to do well on stage. I'm convincing myself of that... I WILL do well!~ */
  IF ~~ THEN EXIT
END
