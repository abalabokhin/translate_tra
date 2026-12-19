// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AERIE25J.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AERIE25J~

IF ~~ THEN BEGIN 0 // from:
  SAY #65913 /* ~Wh-what do you mean, inevitable pain? <CHARNAME> has brought me only great joy!~ */
  IF ~~ THEN EXTERN ~HGWRA01~ 24
END

IF ~~ THEN BEGIN 1 // from:
  SAY #65942 /* ~*gasp* M-mother?! Oh, Mother! W-what...? How can it be you? Where are your wings?!~ [AERI2542] */
  IF ~~ THEN EXTERN ~LOVEONE1~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #65945 /* ~You...? I didn't know, Mama, I... I di—~ [AERI2543] */
  IF ~~ THEN EXTERN ~LOVEONE1~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #65948 /* ~No! Mama, don't say that! That didn't happen! Wizards couldn't have murdered you. No!~ [AERI2544] */
  IF ~~ THEN EXTERN ~LOVEONE1~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #65952 /* ~No! NOO! *sob* No, please! Make it stop, <CHARNAME>, make it STOP!~ [AERI2545] */
  IF ~~ THEN REPLY #65957 /* ~Stop it! She's not responsible for what happened to you!~ */ EXTERN ~HGWRA01~ 25
  IF ~~ THEN REPLY #65958 /* ~Stop this, Gorion! Don't do this to her!~ */ EXTERN ~HGWRA01~ 25
  IF ~~ THEN REPLY #65960 /* ~Enough! I won't allow this to continue!~ */ EXTERN ~HGWRA01~ 25
  IF ~  CheckStatGT(Player1,16,WIS)
~ THEN REPLY #65959 /* ~Don't believe it, Aerie! It isn't real!~ */ EXTERN ~HGWRA01~ 25
END

IF ~~ THEN BEGIN 5 // from:
  SAY #67770 /* ~How horrible! You thought he loved you, and he betrayed your trust. I fear I would die from sorrow if my love treated me so callously.~ */
  IF ~~ THEN EXTERN ~SARTEM01~ 3
END

IF ~~ THEN BEGIN 6 // from:
  SAY #67906 /* ~Oh, <CHARNAME>... why do I get the feeling I'm not going to like what she says next?~ */
  IF ~~ THEN EXTERN ~SARMEL01~ 46
END

IF ~~ THEN BEGIN 7 // from:
  SAY #67922 /* ~What a terrible thing to decide! You... you've fought for so long to get to this point... but if you choose to keep all this power, there will be nothing more than more fighting...~ [AERI2533] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #67923 /* ~I... I couldn't do it. I wouldn't want to. What a frightening thing to become. But... you've never taken the easy path, have you, <CHARNAME>?~ */
  IF ~  True()
~ THEN EXTERN ~FINSOL01~ 28
  IF ~  IfValidForPartyDialogue("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)
~ THEN EXTERN ~VALYG25J~ 3
  IF ~  IfValidForPartyDialogue("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~ANOME25J~ 11
  IF ~  IfValidForPartyDialogue("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN EXTERN ~VICON25J~ 8
  IF ~  IfValidForPartyDialogue("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN EXTERN ~JAHEI25J~ 9
  IF ~  IfValidForPartyDialogue("Valygar")
!Global("ValygarRomanceActive","GLOBAL",2)
~ THEN EXTERN ~VALYG25J~ 2
  IF ~  IfValidForPartyDialogue("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~ANOME25J~ 10
  IF ~  IfValidForPartyDialogue("Viconia")
!Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN EXTERN ~VICON25J~ 6
END

IF ~~ THEN BEGIN 9 // from:
  SAY #67948 /* ~Ohh, I knew this was coming. I knew this would happen. I suspected what your success would mean. But to have to face it now... Oh, <CHARNAME>, the very thought of being without you... of raising our child alone...~ [AERI2532] */
  IF ~~ THEN REPLY #67949 /* ~You think I should give up the essence?~ */ GOTO 10
  IF ~~ THEN REPLY #67950 /* ~I'm sorry, Aerie. I feel I have to go forward and accept my birthright.~ */ GOTO 14
  IF ~~ THEN REPLY #67951 /* ~I don't want to be without you either, Aerie. I love you.~ */ GOTO 15
  IF ~~ THEN REPLY #67952 /* ~I'm not sure what I should do.~ */ GOTO 16
  IF ~~ THEN REPLY #67953 /* ~Steady, Aerie. You'll be fine.~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #67954 /* ~Yes. No. I mean... I can't tell you what to do, <CHARNAME>. I could beg you to stay with me and your child, but what kind of future would we have? You don't know, and neither do I.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 9.4 10.0 14.0 15.0 16.0
  SAY #67955 /* ~There was a time I didn't know what love was... I thought that we needed to be apart until I realized that just because you were my first love, that didn't make it any less real. You've done so much for me, I can't even begin to explain. And now you've given me a child.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #67956 /* ~But if you feel that you need to accept this power... and that I have to let you go... then I suppose I can do that. It will... hurt. Just the thought of it makes me want to scream.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #67957 /* ~But I couldn't have you hate me for holding you back from what you deserve. If I were in your position, I don't know if I could do the same. A child, love, our future together... what are these mortal concerns next to the power and responsibilities of an immortal?~ */
  IF ~~ THEN REPLY #67961 /* ~If I had the power of Bhaal, I could make sure you and our child were well looked after, Aerie. I could even restore your wings.~ */ GOTO 17
END

IF ~~ THEN BEGIN 14 // from: 9.1
  SAY #67958 /* ~I know. But knowing doesn't make it any easier. It... it means the end of us, but maybe that's what has to be. Maybe there was never really a future for us... or maybe our future lies in our child's destiny and not in yours. I don't know.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 15 // from: 9.2
  SAY #67959 /* ~And I love you. Oooh, sometimes I love you so much it hurts. I lie awake at night and wonder what kind of future we could have or what will happen to our child. I don't know... and neither do you.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 16 // from: 9.3
  SAY #67960 /* ~I don't blame you. Us... how we feel about each other... even our child... those can't be the only considerations. I lie awake sometimes thinking what kind of future we might have. I don't know... and neither do you.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 17 // from: 13.0
  SAY #67962 /* ~You... could? Yes, I suppose you could do almost anything, couldn't you? Except keep us together.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #67964 /* ~Your love made it possible for me to find who I am. I have strength, <CHARNAME>... enough for both myself and our baby. You taught me that.~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #67965 /* ~I cannot tell you what your destiny is, <CHARNAME>. I can only tell you to do what you feel is right. I can accept what that means, my love... even if it means I must raise our child alone.~ */
  IF ~~ THEN EXTERN ~FINSOL01~ 28
END

IF ~~ THEN BEGIN 20 // from:
  SAY #68081 /* ~Goodbye, my love... I wish you well. I will tell our child about you and... how you had... to go. And why. I understand, <CHARNAME>. I truly do.~ [AERI2535] */
  IF ~~ THEN EXTERN ~FINSOL01~ 33
END

IF ~~ THEN BEGIN 21 // from:
  SAY #68082 /* ~*gasp* You... you stayed, <CHARNAME>! Oh, my love! I'm so happy! We will have a life together... a good life! You, me, and the baby... You won't regret this, you won't, I swear!~ [AERI2534] */
  IF ~~ THEN EXTERN ~FINSOL01~ 33
END

IF ~~ THEN BEGIN 22 // from:
  SAY #70392 /* ~Look at those horrible marks on his body! They've defiled him... even if I wanted to, I don't think I could help this poor man.~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Sarevok")
~ THEN EXTERN ~SAREV25J~ 9
  IF ~  IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~IMOEN25J~ 22
END

IF ~~ THEN BEGIN 23 // from:
  SAY #70414 /* ~What a gruesome fate! It's madmen like Carston that give all us magic-users a bad name.~ */
  IF ~~ THEN EXTERN ~GORAPR~ 11
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN EXTERN ~VALYG25J~ 13
  IF ~  IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~EDWIN25J~ 2
END

IF ~~ THEN BEGIN 24 // from:
  SAY #70480 /* ~So... then you didn't even *know* if this would work! You... you could have killed <CHARNAME>! How *dare* you put <PRO_HIMHER> at that kind of risk!~ */
  IF ~~ THEN EXTERN ~SAREV25A~ 42
END

IF ~~ THEN BEGIN 25 // from:
  SAY #70501 /* ~I sense something here. A... presence. It's so powerful! So powerful, I can't sense anything else about it at all! Baervan preserve us!~ */
  IF ~~ THEN EXTERN ~GORDEMO~ 2
END

IF ~~ THEN BEGIN 26 // from:
  SAY #70508 /* ~People could die because of this, and you joke?!~ */
  IF ~~ THEN EXTERN ~HAERD25J~ 8
END

IF ~~ THEN BEGIN 27 // from:
  SAY #70553 /* ~Oh, you poor, poor man! It's all right... I won't hurt you, I promise. I'm not a demon, honestly.~ */
  IF ~~ THEN EXTERN ~GORMAD1~ 11
END

IF ~~ THEN BEGIN 28 // from:
  SAY #71316 /* ~<CHARNAME>... don't tease this poor girl like that. You are teasing, aren't you?~ */
  IF ~~ THEN REPLY #71317 /* ~Of course... I only have eyes for you, Aerie, my love.~ */ GOTO 30
  IF ~~ THEN REPLY #71318 /* ~I'm not teasing her, Aerie... so butt out, you wingless wonder!~ */ GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.1
  SAY #71319 /* ~I... I... *sob* I thought I knew you, <CHARNAME>! Now I see our love was just a game to you! Well, I won't play your game anymore, you bastard! We're finished!~ */
  IF ~~ THEN DO ~SetGlobal("AerieRomanceActive","GLOBAL",3)
~ EXTERN ~SARPRO01~ 12
END

IF ~~ THEN BEGIN 30 // from: 28.0
  SAY #71320 /* ~I am glad to hear you say that. Run along, young lady. We have no one here interested in your offer.~ */
  IF ~~ THEN EXTERN ~SARPRO01~ 3
END

IF ~~ THEN BEGIN 31 // from:
  SAY #71352 /* ~I would not normally approve of this, <CHARNAME>, but I sense this is not a simple sex for money deal. Perhaps this woman has information she wishes to reveal in private. Go with her... but be careful.~ */
  IF ~~ THEN EXTERN ~SARPROVF~ 1
END

IF ~~ THEN BEGIN 32 // from:
  SAY #71447 /* ~<CHARNAME>! You are not the <PRO_MANWOMAN> I thought you were! I... I cannot stay with someone who would urge the slaughter of these helpless refugees.~ */
  IF ~  True()
~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
  IF ~  IfValidForPartyDialogue("Korgan")
~ THEN DO ~LeaveParty()
EscapeArea()
~ EXTERN ~KORGA25J~ 12
  IF ~  IfValidForPartyDialogue("Viconia")
~ THEN DO ~LeaveParty()
EscapeArea()
~ EXTERN ~VICON25J~ 32
  IF ~  IfValidForPartyDialogue("Edwin")
~ THEN DO ~LeaveParty()
EscapeArea()
~ EXTERN ~EDWIN25J~ 9
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN DO ~LeaveParty()
EscapeArea()
~ EXTERN ~KELDO25J~ 12
  IF ~  IfValidForPartyDialogue("Mazzy")
~ THEN DO ~LeaveParty()
EscapeArea()
~ EXTERN ~MAZZY25J~ 8
  IF ~  IfValidForPartyDialogue("Jaheira")
~ THEN DO ~LeaveParty()
EscapeArea()
~ EXTERN ~JAHEI25J~ 38
  IF ~  IfValidForPartyDialogue("Anomen")
Alignment("Anomen",MASK_GOOD)
~ THEN DO ~LeaveParty()
EscapeArea()
~ EXTERN ~ANOME25J~ 33
END

IF ~~ THEN BEGIN 33 // from:
  SAY #71622 /* ~Oh, I don't think I deserve all of that... there are *so* many opponents we face who seem to have more power than us, no matter how much we all grow. But it *does* sound nice.~ */
  IF ~~ THEN EXTERN ~SARVOLO~ 9
END

IF ~~ THEN BEGIN 34 // from:
  SAY #72576 /* ~So young and eager... *sigh* I can hardly believe that I was ever as naive and innocent as these three.~ */
  IF ~~ THEN EXTERN ~BAZPAT01~ 2
  IF ~  IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEI25J~ 45
END

IF ~  Global("OHR_CHASM","OH4220",1)
~ THEN BEGIN 35 // from:
  SAY #83022 /* ~I could've gotten us across, once.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_CHASM","OH4220",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 110
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~HEXXA25J~ 0
END

IF ~  AreaCheck("OH4230")
Global("OHR_FINALE","GLOBAL",17)
~ THEN BEGIN 36 // from:
  SAY #83161 /* ~Let Alorgoth go, <CHARNAME>! He isn't worth it!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",18)
SetGlobalTimer("OHR_TIMER_ALORFIGHT","OH4230",15)
~ EXIT
  IF ~  IfValidForPartyDialogue("HAERDALIS")
~ THEN EXTERN ~HAERD25J~ 16
  IF ~  IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~KORGA25J~ 17
END

IF ~  Global("OHD_homeagain","OH5400",1)
~ THEN BEGIN 37 // from:
  SAY #92229 /* ~I went to Lunia... I've flown higher with you than I ever could with mere wings, <CHARNAME>.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_homeagain","OH5400",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("jan")
~ THEN EXTERN ~JAN25J~ 22
  IF ~  IfValidForPartyDialogue("valygar")
~ THEN EXTERN ~VALYG25J~ 27
  IF ~  IfValidForPartyDialogue("nalia")
~ THEN EXTERN ~NALIA25J~ 14
  IF ~  IfValidForPartyDialogue("mazzy")
~ THEN EXTERN ~MAZZY25J~ 13
  IF ~  IfValidForPartyDialogue("korgan")
~ THEN EXTERN ~KORGA25J~ 26
  IF ~  IfValidForPartyDialogue("minsc")
~ THEN EXTERN ~MINSC25J~ 18
  IF ~  IfValidForPartyDialogue("jaheira")
~ THEN EXTERN ~JAHEI25J~ 49
  IF ~  IfValidForPartyDialogue("edwin")
~ THEN EXTERN ~EDWIN25J~ 14
  IF ~  IfValidForPartyDialogue("cernd")
~ THEN EXTERN ~CERND25J~ 9
END

IF ~  False()
Dead("OHHDECOY")
AreaCheck("OH7300")
!Global("OHH_decoydead","OH7300",2)
~ THEN BEGIN 38 // from:
  SAY #85676 /* ~The lich is destroyed. We leave now, right?~ */
  IF ~~ THEN DO ~SetGlobal("OHH_decoydead","OH7300",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXA25J~ 226
END
