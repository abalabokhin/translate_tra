// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DRSHLO01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DRSHLO01~

IF ~Global("LorenTalk","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #49123 /* ~Are you the one who has come to... to kill me? I hear you... whispering all the time. I just want it to stop! I want it all to stop!~ */
  IF ~~ THEN REPLY #49124 /* ~I care not for your childish fantasies. Move aside, boy!~ */ GOTO 1
  IF ~~ THEN REPLY #49126 /* ~I am the druid <CHARNAME>, Loren. I am here to save you from these voices. They want to hurt you, but I do not.~ */ GOTO 2
  IF ~~ THEN REPLY #49127 /* ~Tell me about these voices, child.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.1 3.2 4.1 5.1 6.1
  SAY #49125 /* ~I just... the darkness said... I'm sorry to bother you, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #49128 /* ~How can you save me, <PRO_SIRMAAM>? They killed my parents, and they... they say that they own me now. They say that they're inside of me. I... I can't seem to do anything to get them out!~ */
  IF ~~ THEN REPLY #49139 /* ~You must fight against the voices. You must cast them out from your body, and I shall do battle with them. Then we shall find a safe place for you.~ */ GOTO 5
  IF ~~ THEN REPLY #49141 /* ~I cannot save you, boy.~ */ GOTO 1
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #49129 /* ~They won't stop talking to me. They say... they say that they own me... and that they'll kill me and that Marek cannot help me. Are you Marek? They seem to be afraid of him.~ */
  IF ~~ THEN REPLY #49130 /* ~Marek is the strength within you, boy. You must fight against the voices. You must cast them out from your body, and I shall do battle with them. ~ */ GOTO 5
  IF ~~ THEN REPLY #49131 /* ~You are a descendant of Marek, who was destroyed by these same spirits that haunt you.~ */ GOTO 4
  IF ~~ THEN REPLY #49132 /* ~I should go now.~ */ GOTO 1
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #49133 /* ~Then I am doomed. They'll kill me just like they killed him... *sob*... I don't want to die, <PRO_SIRMAAM>... please help me!~ */
  IF ~~ THEN REPLY #49134 /* ~Marek is the strength within you, boy. His spirit still protects you. You must fight against the voices. You must cast them out from your body, and I shall do battle with them.~ */ GOTO 5
  IF ~~ THEN REPLY #49138 /* ~I cannot help you. Goodbye.~ */ GOTO 1
END

IF ~~ THEN BEGIN 5 // from: 2.0 3.0 4.0
  SAY #49142 /* ~I will try... They are angry now, the voices. They want you to leave...~ */
  IF ~~ THEN REPLY #49143 /* ~Tell them that I won't leave. Tell them to come out and face me.~ */ GOTO 6
  IF ~~ THEN REPLY #49144 /* ~I will leave.~ */ GOTO 1
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #49145 /* ~Aaghh... they're hurting me, <PRO_SIRMAAM>! They say that they'll kill me if you don't leave!~ */
  IF ~~ THEN REPLY #49146 /* ~If they could kill you, they would have done it by now. They must fight me. They have no choice.~ */ GOTO 7
  IF ~~ THEN REPLY #49147 /* ~I will leave.~ */ GOTO 1
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #49148 /* ~Aaaaaaaaahhhhhh...~ */
  IF ~~ THEN DO ~ChangeAnimation("drshlo02")
SetGlobal("LorenTalk","GLOBAL",1)~ EXIT
END

IF ~Global("DruidQuest2","GLOBAL",2)
Global("LorenTalk","GLOBAL",1)~ THEN BEGIN 8 // from:
  SAY #49154 /* ~Hello, <PRO_SIRMAAM>. Thank you for saving me. I... I had almost lost all hope.~ */
  IF ~~ THEN REPLY #49158 /* ~What will you do now?~ */ GOTO 9
  IF ~~ THEN REPLY #49159 /* ~I am happy to help. Goodbye.~ */ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #49160 /* ~I have spoken with... the spirit. I want to become a druid, I guess. It said that I will protect the grove when you have moved on... that I have a destiny here.~ */
  IF ~~ THEN REPLY #49162 /* ~This is true, Loren. Learn well and stay safe.~ */ GOTO 10
  IF ~~ THEN REPLY #49163 /* ~It seems we both have a destiny. Hopefully we both succeed.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 8.1 9.0 9.1
  SAY #49164 /* ~Thank you, <PRO_SIRMAAM>! Farewell!~ */
  IF ~~ THEN EXIT
END
