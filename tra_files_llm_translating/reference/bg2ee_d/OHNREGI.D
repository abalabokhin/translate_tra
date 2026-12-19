// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNREGI.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNREGI~

IF ~  AreaCheck("OH6100")
Global("ohn_regi_plot","global",0)
~ THEN BEGIN 0 // from:
  SAY #88207 /* ~I've heard of you. I'll make this short. I'm Reginald. You're not. Talk's done.~ [OH88207] */
  IF ~~ THEN REPLY #88208 /* ~Hello, Reginald. I see you're a half-orc.~ */ DO ~SetGlobal("ohn_regi_plot","global",1)
~ GOTO 1
  IF ~~ THEN REPLY #88209 /* ~Where do you come from, Reginald?~ */ DO ~SetGlobal("ohn_regi_plot","global",1)
~ GOTO 4
  IF ~~ THEN REPLY #88210 /* ~What are you doing here?~ */ DO ~SetGlobal("ohn_regi_plot","global",1)
~ GOTO 5
  IF ~~ THEN REPLY #88211 /* ~Are you a wild mage?~ */ DO ~SetGlobal("ohn_regi_plot","global",1)
~ GOTO 6
  IF ~~ THEN REPLY #88212 /* ~Understood. I'm going.~ */ DO ~SetGlobal("ohn_regi_plot","global",1)
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #88213 /* ~So you have eyes. Good.~ [OH88213] */
  IF ~~ THEN GOTO 3
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN EXTERN ~DORNJ~ 829
END

IF ~~ THEN BEGIN 2 // from:
  SAY #88215 /* ~Hail, fellow half-orc. We are sons of Gruumsh.~ [OH88215] */
  IF ~~ THEN EXTERN ~DORNJ~ 830
END

IF ~~ THEN BEGIN 3 // from: 1.0 4.0 5.0 6.0
  SAY #88217 /* ~No more talking. Go.~ [OH88217] */
  IF ~~ THEN REPLY #88218 /* ~A half-orc wild mage, eh? You must have a fascinating story.~ */ GOTO 7
  IF ~~ THEN REPLY #88219 /* ~Wait! I've some questions for you. ~ */ GOTO 7
  IF ~~ THEN REPLY #88220 /* ~Very well. I will take my leave of you.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1
  SAY #88221 /* ~A tribe in Damara. Banished for my wild magic.~ [OH88221] */
  IF ~~ THEN GOTO 3
  IF ~  IfValidForPartyDialogue("neera")
~ THEN EXTERN ~NEERAJ~ 71
END

IF ~~ THEN BEGIN 5 // from: 0.2
  SAY #88223 /* ~I stand and wait with the other wild mages.~ [OH88223] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 6 // from: 0.3
  SAY #88224 /* ~I am here, aren't I?~ [OH88224] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 7 // from: 3.0 3.1
  SAY #88225 /* ~Idle chat makes me angry. Go.~ [OH88225] */
  IF ~~ THEN GOTO 8
  IF ~  IfValidForPartyDialogue("neera")
~ THEN EXTERN ~NEERAJ~ 72
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #88227 /* ~Why are you still here? I said go.~ [OH88227] */
  IF ~~ THEN REPLY #88228 /* ~Relax, Reginald. Perhaps you're unhappy because you haven't had a good long talk in a while.~ */ GOTO 9
  IF ~~ THEN REPLY #88229 /* ~I'll leave when I choose. I am here to help you people.~ */ GOTO 9
  IF ~~ THEN REPLY #88230 /* ~I see there is nothing to be gained here. Goodbye, Reginald.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 8.0 8.1 15.0 17.0
  SAY #88231 /* ~That's it! I'll give you one chance to walk away. Else I attack.~ [OH88231] */
  IF ~~ THEN REPLY #88232 /* ~Is that a challenge? I cannot stand down from a challenge.~ */ DO ~SetGlobal("ohn_regi_plot","global",2)
SetGlobalTimer("ohn_regi_fight","locals",18)
~ EXIT
  IF ~~ THEN REPLY #88233 /* ~You want to tussle? Fine. Let's go.~ */ DO ~SetGlobal("ohn_regi_plot","global",2)
SetGlobalTimer("ohn_regi_fight","locals",18)
~ EXIT
  IF ~~ THEN REPLY #88234 /* ~Very well. I'm walking away. ~ */ EXIT
END

IF ~  AreaCheck("OH6100")
Global("ohn_regi_plot","global",3)
HPPercentGT(Myself,50)
~ THEN BEGIN 10 // from:
  SAY #88235 /* ~You won't finish the job?~ [OH88235] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("OH6100")
OR(3)
Global("ohn_regi_plot","global",2)
Global("ohn_regi_plot","global",3)
Global("ohn_regi_plot","global",4)
!HPPercentGT(Myself,50)
~ THEN BEGIN 11 // from:
  SAY #88236 /* ~I surrender! Do not kill me.~ [OH88236] */
  IF ~~ THEN DO ~SetGlobal("ohn_regi_plot","global",4)
~ EXIT
END

IF ~  AreaCheck("OH6100")
Global("ohn_regi_plot","global",1)
~ THEN BEGIN 12 // from:
  SAY #88237 /* ~What now?~ [OH88237] */
  IF ~~ THEN REPLY #88238 /* ~I had a question.~ */ GOTO 13
  IF ~~ THEN REPLY #88239 /* ~I thought I'd provoke you some more.~ */ GOTO 14
  IF ~~ THEN REPLY #88240 /* ~Sorry to bother you. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #88241 /* ~I have no need of further talk. You have no need of further talk.~ [OH88241] */
  IF ~~ THEN REPLY #88242 /* ~But I do—please, just one question.~ */ GOTO 16
  IF ~~ THEN REPLY #88243 /* ~Sorry to bother you. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.1
  SAY #88244 /* ~You're doing a good job of it, <PRO_RACE>.~ [OH88244] */
  IF ~~ THEN REPLY #88245 /* ~I do not like the way you talk!~ */ GOTO 15
  IF ~~ THEN REPLY #88246 /* ~I see. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #88247 /* ~I talk only because you make me talk.~ [OH88247] */
  IF ~~ THEN REPLY #88248 /* ~And I only talk in order to make you talk!~ */ GOTO 9
  IF ~~ THEN REPLY #88249 /* ~Never mind. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 13.0
  SAY #88250 /* ~No talk. Go.~ [OH88250] */
  IF ~~ THEN REPLY #88251 /* ~I implore you.~ */ GOTO 17
  IF ~~ THEN REPLY #88252 /* ~Sorry to bother you, then. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #88253 /* ~Better implore the sky. Sky's less likely to beat you into a bloody pulp.~ [OH88253] */
  IF ~~ THEN REPLY #88254 /* ~I beseech you, then.~ */ GOTO 9
  IF ~~ THEN REPLY #88255 /* ~I see, I see. Farewell.~ */ EXIT
END

IF ~  AreaCheck("OH6100")
Global("ohn_regi_plot","global",6)
~ THEN BEGIN 18 // from:
  SAY #88256 /* ~You may talk much, but you fight well. And you didn't attack me when you could have. Your restraint is... admirable.~ [OH88256] */
  IF ~~ THEN DO ~SetGlobal("ohn_regi_plot","global",7)
~ EXIT
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN EXTERN ~DORNJ~ 831
END

IF ~  AreaCheck("OH6100")
Global("ohn_regi_plot","global",7)
~ THEN BEGIN 19 // from:
  SAY #88257 /* ~Thank you. I will remember this lesson.~ [OH88257] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("OH6100")
Global("ohn_regi_plot","global",5)
~ THEN BEGIN 20 // from:
  SAY #88258 /* ~Stay away! I do not want to fight.~ [OH88258] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("OH6300")
GlobalLT("OHNSUB9","OH6300",2)
~ THEN BEGIN 21 // from:
  SAY #93118 /* ~You there! Please help. I hate this cage!~ [OH93118] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("OH6300")
Global("OHNSUB9","OH6300",2)
~ THEN BEGIN 22 // from:
  SAY #93134 /* ~AHH! Freedom! I only wish I could have crushed Lanneth myself. Farewell, <CHARNAME>—I'll see you back at the camp. ~ [OH93134] */
  IF ~~ THEN DO ~IncrementGlobal("OHN_WM_FREED","GLOBAL",1)
AddexperienceParty(5000)
FadeFromColor([30.0],0)
MoveBetweenAreas("OH6200",[1900.810],S)
~ EXIT
END

IF ~  AreaCheck("OH6200")
Global("OHN_REGINALD_FINALE","LOCALS",0)
~ THEN BEGIN 23 // from:
  SAY #93484 /* ~Of all who are here, <CHARNAME>, I am happiest to see you.~ [OH93484] */
  IF ~~ THEN REPLY #93485 /* ~Thank you, Reginald. That is very kind of you.~ */ DO ~SetGlobal("OHN_REGINALD_FINALE","LOCALS",1)
~ GOTO 26
  IF ~~ THEN REPLY #93486 /* ~Oh? Why is that?~ */ DO ~SetGlobal("OHN_REGINALD_FINALE","LOCALS",1)
~ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.1
  SAY #93487 /* ~I was foolish, and you were wise. I was weak, and you were strong.~ [OH93487] */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0 26.0
  SAY #93488 /* ~You have been both teacher and savior. In return, I give you this. ~ [OH93488] */
  IF ~~ THEN REPLY #93489 /* ~An enchanted hammer? It's... it's really quite nice.~ */ DO ~GiveItemCreate("ohnhamm1",Player1,1,0,0)
~ GOTO 27
  IF ~~ THEN REPLY #93490 /* ~A brick attached to a pole. I... thank you.~ */ DO ~GiveItemCreate("ohnhamm1",Player1,1,0,0)
~ GOTO 27
  IF ~~ THEN REPLY #93491 /* ~If this is what you give teachers and saviors, what do you give casual acquaintances? Hot dung?~ */ DO ~GiveItemCreate("ohnhamm1",Player1,1,0,0)
~ GOTO 28
END

IF ~~ THEN BEGIN 26 // from: 23.0
  SAY #93492 /* ~You are welcome! It is a small thing, thanks.~ [OH93492] */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 27 // from: 25.0 25.1 28.0
  SAY #93493 /* ~It is yours. It works good against mages—throw it sometime, you'll see. Best not throw it here, though. My thanks again, <CHARNAME>. Farewell.~ [OH93493] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 28 // from: 25.2
  SAY #93494 /* ~No! They get small things of little value. Jeweled trinkets or gold. This is better. I made it with Knocktor!~ [OH93494] */
  IF ~~ THEN GOTO 27
END

IF ~  AreaCheck("OH6200")
Global("OHN_REGINALD_FINALE","LOCALS",1)
~ THEN BEGIN 29 // from:
  SAY #93487 /* ~I was foolish, and you were wise. I was weak, and you were strong.~ [OH93487] */
  IF ~~ THEN EXIT
END
