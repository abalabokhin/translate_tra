// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : JAREVIA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~JAREVIA~

IF ~!Dead("Jaheira")
InParty("Jaheira")
!StateCheck("Jaheira",STATE_SLEEPING)~ THEN BEGIN 0 // from:
  SAY #17706 /* ~Hold! And let justice take its rightful measure! You will know this day that you have suffered Harper justice!~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 146
END

IF ~~ THEN BEGIN 1 // from:
  SAY #17790 /* ~So I can see. It pains me to do this, but a traitor's death is what you deserve!~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 147
END

IF ~~ THEN BEGIN 2 // from:
  SAY #17793 /* ~I know not of what you speak, Jaheira. Explain yourself!~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 148
END

IF ~~ THEN BEGIN 3 // from:
  SAY #17803 /* ~The Harpers know only that there was an attack, and Galvarey is dead. The loss of such a promising person sent waves through the ranks and...~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 149
END

IF ~~ THEN BEGIN 4 // from:
  SAY #17809 /* ~This seems farfetched, Jaheira. You are well known to have hated Galvarey... and why should this <PRO_MANWOMAN> command such value?~ */
  IF ~~ THEN REPLY #17810 /* ~Tell her what I am if it will help your case, Jaheira. I will not keep secrets that can harm you.~ */ EXTERN ~JAHEIRAJ~ 150
  IF ~~ THEN REPLY #17811 /* ~Nosy wench, these are my affairs to keep my own! Tell her nothing!~ */ EXTERN ~JAHEIRAJ~ 151
  IF ~OR(2)
Global("JaheiraRomanceActive","GLOBAL",1)
Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN REPLY #17814 /* ~It is your choice to tell her or not, Jaheira. I would prefer my background kept secret, but I leave it to your discretion.~ */ EXTERN ~JAHEIRAJ~ 151
  IF ~OR(2)
Global("JaheiraRomanceActive","GLOBAL",0)
Global("JaheiraRomanceActive","GLOBAL",3)
~ THEN REPLY #17816 /* ~It is your choice to tell her or not, Jaheira. I would prefer my background kept secret, but I leave it to your discretion.~ */ EXTERN ~JAHEIRAJ~ 150
END

IF ~~ THEN BEGIN 5 // from:
  SAY #17822 /* ~This is a Bhaal child?! And you trust <PRO_HIMHER> over one of your own?~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 153
END

IF ~~ THEN BEGIN 6 // from:
  SAY #17827 /* ~How can I, Jaheira? Your presence at the Harper Hold resulted in the deaths of many. For that, I can but assume you are no longer one with our cause.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 153
END

IF ~~ THEN BEGIN 7 // from:
  SAY #17842 /* ~Harpers do not kill their own either! You will feel my wrath, and if I fall, more will come!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #17850 /* ~I know you to be truthful, Jaheira, and I have heard good things of <CHARNAME>. I will try to sway the others, but passions run high in this matter. ~ */
  IF ~~ THEN DO ~ActionOverride("jarev1",EscapeArea())
ActionOverride("jarev2",EscapeArea())
ActionOverride("jarev3",EscapeArea())
ActionOverride("jarev4",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #17851 /* ~The evidence is obvious, Jaheira. My fellows are dead and you admit to the killing. You travel with <CHARNAME>, who is no saint... I must do this. I am sorry.~ */
  IF ~~ THEN DO ~Enemy()
~ EXTERN ~JAHEIRAJ~ 156
END

IF ~OR(2)
Dead("Jaheira")
!InParty("Jaheira")
~ THEN BEGIN 10 // from:
  SAY #17883 /* ~Hold and stand! I am charged with the removal of your taint from this land! Feel my wrath and know you have suffered Harper justice!~ */
  IF ~~ THEN REPLY #17884 /* ~Again?! I grow tired of these misguided attacks! Can you people not mind your own business?~ */ GOTO 11
  IF ~~ THEN REPLY #17885 /* ~Have I chance to speak before you inflict your justice upon me?~ */ GOTO 12
  IF ~~ THEN REPLY #17886 /* ~Is it not enough that you have driven Jaheira from you? Must you continue this pointless exercise?~ */ GOTO 13
  IF ~~ THEN REPLY #17888 /* ~I will meet your threat, but know that you are misguided!~ */ GOTO 14
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #17889 /* ~It is you that have wronged those who harp! Survivors have placed you at a Harper Hold when all within were killed. Such a crime demands the harshest response!~ */
  IF ~~ THEN REPLY #17900 /* ~And the fact that I fought for my own freedom means nothing? I was given no alternative!~ */ GOTO 15
  IF ~~ THEN REPLY #17901 /* ~Is Jaheira the only one among you that can see clearly? Even she was stunned by the actions of those I killed. ~ */ GOTO 13
  IF ~~ THEN REPLY #17902 /* ~And such a threat demands an equal response! ~ */ GOTO 16
END

IF ~~ THEN BEGIN 12 // from: 10.1
  SAY #18060 /* ~What could you say? Witnesses place you at the Harper Hold in Athkatla when all within were killed. This cannot be justified!~ */
  IF ~~ THEN REPLY #18096 /* ~I do not seek to justify it, but surely I am allowed to defend myself when my rights are threatened?~ */ GOTO 15
  IF ~~ THEN REPLY #18097 /* ~I had no alternative! Even Jaheira was stunned at the behavior of her fellows!~ */ GOTO 13
  IF ~~ THEN REPLY #18099 /* ~Then do as you must, but like the others, you have brought the consequences on yourselves!~ */ GOTO 16
END

IF ~~ THEN BEGIN 13 // from: 10.2 11.1 12.1 14.1
  SAY #18067 /* ~I heard Jaheira was present at the Harper Hold with you. You must have bullied her into submission or she would have ended your life then and there!~ */
  IF ~~ THEN REPLY #18076 /* ~There is no talking to you, is there? Very well, do your worst. I will no longer dignify your actions with attempts at reason. ~ */ GOTO 16
  IF ~~ THEN REPLY #18078 /* ~You sound as if you know her. Does she seem the type to be easily bullied? No, she fought by my side against the violation of my basic rights.~ */ GOTO 17
  IF ~~ THEN REPLY #18079 /* ~She knew I was in the right! I had little other choice in the matter!~ */ GOTO 15
END

IF ~~ THEN BEGIN 14 // from: 10.3
  SAY #18101 /* ~Misguided? Witnesses place you at Harper Hold when all within met their deaths! What answer would you have us make for such a toll?~ */
  IF ~~ THEN REPLY #18109 /* ~I would have you stop meddling in my life! I did not seek this confrontation; it was thrust upon me!~ */ GOTO 15
  IF ~~ THEN REPLY #18110 /* ~I do not deny the act, but it was in my own defense that I acted. Is Jaheira the only one of you that can see this?~ */ GOTO 13
  IF ~~ THEN REPLY #18111 /* ~The only answer you are capable of, apparently. I warn you; raise your weapons and there shall be more senseless death here today.~ */ GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 11.0 12.0 13.2 14.0
  SAY #18205 /* ~There can be no rhyme or reason for this crime. Justice will be served on the end of my blade! There can be no talking with the killer of Harpers!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 11.2 12.2 13.0 14.2
  SAY #18232 /* ~Good! Defend yourself, for it shall make it all the more punishing when you fall!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 13.1
  SAY #18234 /* ~She would not! She would not oppose her own! You will not speak of her as such!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
