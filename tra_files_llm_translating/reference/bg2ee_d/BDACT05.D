// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BDACT05.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BDACT05~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #10 /* Triggers after states #: 26 35 34 33 25 24 8 4 3 2 even though they appear after this state */
~GlobalGT("PlayQuality","GLOBAL",5)
GlobalLT("PlayQuality","GLOBAL",10)
!Global("BardPlotOn","GLOBAL",2)~ THEN BEGIN 0 // from:
  SAY #40988 /* ~Why is everyone is such a fuss? Just a few lines to memorize and some prancin' about on stage. No big matter.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #11 /* Triggers after states #: 26 35 34 33 25 24 8 4 3 2 even though they appear after this state */
~GlobalGT("PlayQuality","GLOBAL",0)
GlobalLT("PlayQuality","GLOBAL",6)
!Global("BardPlotOn","GLOBAL",2)~ THEN BEGIN 1 // from:
  SAY #40989 /* ~You know... one of the stage gnomes fell off the scaffolding during out last rehearsal. 'Tis the curse. Should be a chuckle to see what happens next.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("BardPlot1","GLOBAL",30)~ THEN BEGIN 2 // from:
  SAY #40994 /* ~I... I feel a lump coming on. In my throat. Do you think it's the curse? Hmph. Maybe we shouldn't have done this play.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~Global("BardPlot1","GLOBAL",20)~ THEN BEGIN 3 // from:
  SAY #40996 /* ~I suppose Higgold can keep on doing whatever he was before. And just as well, too. Except that he spends money like a Calishite.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~Global("BardPlot1","GLOBAL",25)~ THEN BEGIN 4 // from:
  SAY #40997 /* ~It's a mighty great honor to be chosen by the council... I'm rather glad I came to this playhouse. Thinking I might just be here for a while, actually...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #41073 /* ~Higgold! Do not mention its name! Call it "the Turmish play" if you must. It is a masterpiece of theater, but the curse is real and you should heed it!~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 19
END

IF ~~ THEN BEGIN 6 // from:
  SAY #41138 /* ~I didn't suggest otherwise. But they say that the sorcerer that the play mocks really existed... and that he cursed the play for mocking him.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #41139 /* ~I joined for the chance to be part of this play, to play the sorcerer himself. Not many attempt it. But I won't have the curse taken lightly...~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 39
END

IF WEIGHT #3 ~Global("BardPlot1","GLOBAL",8)~ THEN BEGIN 8 // from:
  SAY #41280 /* ~Aha! Talking about me, are you?~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 73
END

IF ~~ THEN BEGIN 9 // from:
  SAY #41282 /* ~But I know that my character can be better than what's written here! Do you honestly think that the lines I put in don't make the play better?~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 74
END

IF ~~ THEN BEGIN 10 // from:
  SAY #41286 /* ~But my lines ARE better, aren't they? And this is the perfect place for it! This is the theater! Whatever makes the play better is best for all of us!~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 75
END

IF ~~ THEN BEGIN 11 // from:
  SAY #41288 /* ~Then let me make changes to the script! I know I could do it! I know I could, and it would be a better play! Velden needs more of an edge... and the romance with Karenina could be so much more... more passionate!~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 76
END

IF ~~ THEN BEGIN 12 // from:
  SAY #41296 /* ~YES! You are a wonderful <PRO_MANWOMAN>, patron! I won't let you down! The play will be the better for it, just you wait and see!~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 77
END

IF ~~ THEN BEGIN 13 // from:
  SAY #41299 /* ~There! See, Higgold? I told you that the <PRO_LADYLORD> patron knew what the theater was all about!~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 79
END

IF ~~ THEN BEGIN 14 // from:
  SAY #41302 /* ~*sigh* I know. I've always loved the Turmish play and wanted to play the lead. It's just that... now that I'm here, I just KNOW I could do so much more with it...~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #41303 /* ~I'll... do as you say, <PRO_LADYLORD> patron. I just don't know if my heart will be fully into it.~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 81
END

IF ~~ THEN BEGIN 16 // from:
  SAY #41308 /* ~And why not?! It's better, isn't it?~ */
  IF ~~ THEN EXTERN ~BDACT04~ 28
END

IF ~~ THEN BEGIN 17 // from:
  SAY #41311 /* ~There's nothing wrong with some imagination! If it feels right, you do it! You could use some real emotion in your acting, Iltheia!~ */
  IF ~~ THEN EXTERN ~BDACT04~ 30
END

IF ~~ THEN BEGIN 18 // from:
  SAY #41316 /* ~Aye! Iltheia has some ideas for her character... and I still know that Velden could be a much more powerful presence on the stage!~ */
  IF ~~ THEN EXTERN ~BDACT02~ 10
END

IF ~~ THEN BEGIN 19 // from:
  SAY #41320 /* ~And something better! Why not?!~ */
  IF ~~ THEN EXTERN ~BDACT04~ 29
END

IF ~~ THEN BEGIN 20 // from:
  SAY #41324 /* ~But if it makes the play better, then it's a good thing!~ */
  IF ~~ THEN EXTERN ~BDACT02~ 9
END

IF ~~ THEN BEGIN 21 // from:
  SAY #41329 /* ~If something isn't done, patron, we're walking out. None of us can take any more of this one way or another.~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 83
END

IF ~~ THEN BEGIN 22 // from:
  SAY #41370 /* ~So. That's how it is to be, then.~ */
  IF ~~ THEN EXTERN ~BDACT04~ 35
END

IF ~~ THEN BEGIN 23 // from:
  SAY #41376 /* ~This isn't what I wanted! I wanted more... more...~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 85
END

IF WEIGHT #4 ~Global("ZarenTalk1","AR0523",6)~ THEN BEGIN 24 // from:
  SAY #41377 /* ~I suppose this script will do. It has... just about... everything I wanted in it.~ */
  IF ~~ THEN DO ~SetGlobal("ZarenTalk1","AR0523",8)~ EXTERN ~BDACT02~ 15
END

IF WEIGHT #5 ~Global("ZarenTalk1","AR0523",7)~ THEN BEGIN 25 // from:
  SAY #41379 /* ~This... this script is wonderful, patron!~ */
  IF ~~ THEN DO ~SetGlobal("ZarenTalk1","AR0523",8)~ EXTERN ~BDACT04~ 37
END

IF WEIGHT #9 /* Triggers after states #: 35 34 33 even though they appear after this state */
~Global("BardPlot1","GLOBAL",18)~ THEN BEGIN 26 // from:
  SAY #41469 /* ~Thank Milil! The <PRO_LADYLORD> patron is here! Maybe <PRO_HESHE> can sort this whole mess out now.~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 104
END

IF ~~ THEN BEGIN 27 // from:
  SAY #41473 /* ~But Higgold, I told you that I do know of someone who is here in Athkatla who could replace your musician! In fact, I've already talked to him!~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 107
END

IF ~~ THEN BEGIN 28 // from:
  SAY #41476 /* ~Well, I will tell <PRO_HIMHER> myself, then. Patron! I know a rather famous harpist from Scornubel who happens to be in Athkatla currently.~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #41477 /* ~His name is Balmitance... and he's available if you wish to hire him. Better yet, he already knows the score to the Turmish play from memory.~ */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #41478 /* ~The only drawback... well, I did say he was famous. And he is a wonder to behold—he would add such beauty to the play! But... he asks 500 gold to do the task...~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 108
END

IF ~~ THEN BEGIN 31 // from:
  SAY #41483 /* ~That's great... but it doesn't solve our problem about not having the score, however.~ */
  IF ~~ THEN EXTERN ~BDACT06~ 9
END

IF ~~ THEN BEGIN 32 // from:
  SAY #41500 /* ~That's most excellent. And this means it all doesn't fall on you, eh, Marcus?~ */
  IF ~~ THEN EXTERN ~BDACT06~ 10
END

IF WEIGHT #6 ~Global("ZarenTalk1","AR0523",1)~ THEN BEGIN 33 // from:
  SAY #41508 /* ~...well... this is not unlike the original score, I suppose...~ */
  IF ~~ THEN DO ~SetGlobal("ZarenTalk1","AR0523",4)~ EXTERN ~BDACT06~ 12
END

IF WEIGHT #7 ~Global("ZarenTalk1","AR0523",2)~ THEN BEGIN 34 // from:
  SAY #41587 /* ~Ah, a most wondrous job, patron! You have recovered the score almost exactly!~ */
  IF ~~ THEN DO ~SetGlobal("ZarenTalk1","AR0523",4)~ EXTERN ~BDACT06~ 13
END

IF WEIGHT #8 ~Global("ZarenTalk1","AR0523",3)~ THEN BEGIN 35 // from:
  SAY #41589 /* ~P-patron? You... you are a genius! This is wondrous music... I would daresay it is even better than the original score...~ */
  IF ~~ THEN DO ~SetGlobal("ZarenTalk1","AR0523",4)~ EXTERN ~BDACT06~ 14
END

IF ~~ THEN BEGIN 36 // from:
  SAY #41618 /* ~You shall not die here this day, woman of the lands below. I have seen you wander through the wind and through the snow. And, though I wished it not, you made your way here...~ */
  IF ~~ THEN GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #41619 /* ~I shall call my servant to tend to you, quickly. But then you must go, I would fear.~ */
  IF ~~ THEN EXTERN ~BDACT08~ 1
END

IF ~~ THEN BEGIN 38 // from:
  SAY #41622 /* ~Ask no more questions, woman, but come inside from the cold. The keep is warm enough for now, and the boy will come as he was told.~ */
  IF ~~ THEN EXTERN ~BDACT08~ 2
END

IF ~~ THEN BEGIN 39 // from:
  SAY #41625 /* ~I... am the wizard Velden. Does this frighten you?~ */
  IF ~~ THEN EXTERN ~BDACT08~ 3
END

IF ~~ THEN BEGIN 40 // from:
  SAY #41633 /* ~You do not understand, my dear. I have watched centuries... ages... unfold. You are but a passing flame, soon extinguished... and one day, just a name.~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 40.0
  SAY #41634 /* ~I cannot embrace you as you wish, Karenina; this cannot be.~ */
  IF ~~ THEN EXTERN ~BDACT08~ 5
END

IF ~~ THEN BEGIN 42 // from:
  SAY #41637 /* ~To accept... would be a pain for me I cannot speak. Do not do this, good Karenina; I beg you, fly away...~ */
  IF ~~ THEN EXTERN ~BDACT08~ 7
END

IF ~~ THEN BEGIN 43 // from:
  SAY #41640 /* ~The kindest and cruelest act that I could summon, good pupil. The lass is gone. Now go.~ */
  IF ~~ THEN EXTERN ~BDACT06~ 21
END

IF ~~ THEN BEGIN 44 // from:
  SAY #41642 /* ~Karenina wished to join me in my never-ending life, good Whitten. But even I could not wish upon another such a fate. But, truer still, I could not bear to part with her... my wife.~ */
  IF ~~ THEN EXTERN ~BDACT06~ 22
END

IF ~~ THEN BEGIN 45 // from:
  SAY #41644 /* ~Aye. Married now and forevermore. Karenina will stand forever for me to look upon... and she will not suffer the long years or the pain that would make her weep...~ */
  IF ~~ THEN GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.0
  SAY #41645 /* ~For Karenina is now eternal stone... and in that blessed stone, forever shall she sleep...~ */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.0
  SAY #41646 /* ~Now go, my pupil... leave me with my bride. I shall touch her cold and unrelenting cheek once more... tonight a part of me has died inside.~ */
  IF ~~ THEN DO ~ActionOverride("bdact06",MoveToPoint([1384.420]))~ GOTO 48
END

IF ~~ THEN BEGIN 48 // from: 47.0
  SAY #41647 /* ~Death by pieces, small and many though they are...~ */
  IF ~~ THEN GOTO 49
END

IF ~~ THEN BEGIN 49 // from: 48.0
  SAY #41648 /* ~What crueler a fate... could await an eternal star?~ */
  IF ~GlobalGT("playquality","GLOBAL",9)~ THEN EXTERN ~BDHIGG01~ 123
  IF ~GlobalGT("playquality","GLOBAL",0)
GlobalLT("Playquality","GLOBAL",10)~ THEN EXTERN ~BDHIGG01~ 124
  IF ~GlobalLT("playquality","GLOBAL",0)~ THEN EXTERN ~BDHIGG01~ 125
END

IF ~~ THEN BEGIN 50 // from:
  SAY #41655 /* ~Grow up, Ketrick! This is the theater... it never goes quite how you'd expect it to, and you can NEVER prepare enough.~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 127
END

IF ~~ THEN BEGIN 51 // from:
  SAY #42056 /* ~Oooh... I wish *sniff* I could have been there... this sickness came on me so suddenly. Thank you, <CHARNAME>, for helping out. *sniff* I just wish I could still play Velden...~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 143
END

IF ~~ THEN BEGIN 52 // from:
  SAY #42068 /* ~*sniff* I wish I could have been there... bloody sickness just... *sniff*... washed over me. It has to be the curse! *sniff* Oh, well... at least I'll get to play Velden still.~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 151
END

IF ~~ THEN BEGIN 53 // from:
  SAY #42093 /* ~I... I wish I could have been part of that success. I was SO looking forward to it. *sniff* But, of course, that damn curse had to inflict me with a bloody illness. At least I will get to play Velden still.~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 162
END

IF WEIGHT #12 ~GlobalGT("PlayQuality","GLOBAL",9)
!Global("BardPlotOn","GLOBAL",2)~ THEN BEGIN 54 // from:
  SAY #42114 /* ~I am very excited about being a part of this play... it is going to be remembered fondly by anyone who sees it if things continue this well!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #13 ~GlobalLT("PlayQuality","GLOBAL",1)
!Global("BardPlotOn","GLOBAL",2)~ THEN BEGIN 55 // from:
  SAY #42115 /* ~Things are not going well. This play is going to be a dark stain on my career... I should have stayed in Scornubel. It's the curse, I know it!~ */
  IF ~~ THEN EXIT
END
