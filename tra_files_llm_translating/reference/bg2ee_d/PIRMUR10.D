// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRMUR10.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRMUR10~

IF ~~ THEN BEGIN 0 // from:
  SAY #54621 /* ~Please! I have served you for years! Why could you not let me go? *sob*~ */
  IF ~~ THEN EXTERN ~PIRMUR01~ 1
END

IF ~Dead("pirmur01")
Dead("pirmur07")
Global("SavedClaire","GLOBAL",0)~ THEN BEGIN 1 // from:
  SAY #54634 /* ~Oh, thank you! She was going to kill me! Did Sanik send you? I must go and find him!~ */
  IF ~~ THEN REPLY #54635 /* ~I'm sorry to say that Galvena had Sanik killed. I saw the whole thing.~ */ GOTO 3
  IF ~~ THEN REPLY #54636 /* ~I must be brief. Sanik was killed by Galvena's assassin just before he was going to tell me how I might gain access to the asylum.~ */ GOTO 3
  IF ~~ THEN REPLY #54637 /* ~From all accounts, Galvena deserved to die. You are free to go, but I was wondering if you couldn't help me first.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.2
  SAY #54638 /* ~I will do anything that I can, but I must see my husband, Sanik, first.~ */
  IF ~~ THEN REPLY #54639 /* ~I'm sorry to say that Sanik was killed by Galvena's assassin. I saw the whole thing unfold.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 1.0 1.1 2.0
  SAY #54640 /* ~Killed? ...no... *sob*...~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #54641 /* ~...no... why did she have to *sob*?~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #54642 /* ~I'm sorry. *sniff* I suspected that she might have killed him, but I didn't want to believe it. He was going to take me away from all of this. But now...~ */
  IF ~~ THEN REPLY #54643 /* ~I'm very sorry. Do you have anywhere to go to?~ */ GOTO 9
  IF ~~ THEN REPLY #54644 /* ~I must be brief. Sanik was killed by Galvena's assassin just before he was going to tell me how I might gain access to the asylum.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.1
  SAY #54645 /* ~Sanik supplied Spellhold and knew something of its secrets, but I was frightened. I don't know anything about those creepy wizards, and I don't think that I want to.~ */
  IF ~~ THEN REPLY #54646 /* ~Curses! A friend of mine is trapped within, and I must save her. Is there anyone else who would know how to enter?~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #54647 /* ~Well, the captain of Sanik's merchant vessel might know. His name is Golin. He is a good man and may take me away from here now that Sanik is dead.~ */
  IF ~~ THEN REPLY #54648 /* ~Then let us go and see him. Gods willing, you will find safety and I will be able to save my friend. Where is he?~ */ GOTO 8
  IF ~~ THEN REPLY #54649 /* ~Where can Golin be found? I must speak with him!~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1 9.0 9.1
  SAY #54650 /* ~He will be near the docks. I shall take you to him. Come.~ */
  IF ~~ THEN DO ~SetGlobal("SavedClaire","GLOBAL",1)
StartCutSceneMode()
StartCutScene("cut46e")
AddexperienceParty(10000)~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.0
  SAY #54651 /* ~The captain of Sanik's vessel, Golin, is a good man. He would offer me safety.~ */
  IF ~~ THEN REPLY #54652 /* ~Sanik's captain? Mayhaps he will have the information that I seek. Where can we find him?~ */ GOTO 8
  IF ~~ THEN REPLY #54653 /* ~I shall escort you to him and ensure your safety.~ */ GOTO 8
END

IF ~Global("SavedClaire","GLOBAL",1)~ THEN BEGIN 10 // from:
  SAY #54654 /* ~Captain Golin? Is that you?~ */
  IF ~~ THEN DO ~SetGlobal("SavedClaire","GLOBAL",2)~ EXTERN ~PIRMUR09~ 16
END

IF ~~ THEN BEGIN 11 // from:
  SAY #54656 /* ~I'm okay now. Galvena nearly killed me to make an example to the other girls. This is the <PRO_MANWOMAN> who saved me.~ */
  IF ~~ THEN EXTERN ~PIRMUR09~ 17
END

IF ~Global("SavedClaire","GLOBAL",2)~ THEN BEGIN 12 // from:
  SAY #54663 /* ~Hello! Thank you for saving me from Galvena. I only wish that Sanik could have lived.~ */
  IF ~  Global("HasAsylumWardstone","GLOBAL",0)
Global("PPdeshSend","GLOBAL",0)
~ THEN REPLY #54664 /* ~I need information about the asylum. Do you know how I might enter the place?~ */ GOTO 13
  IF ~~ THEN REPLY #54665 /* ~I was happy to help. Farewell.~ */ GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #54666 /* ~I don't know anything about that. You'll have to ask Captain Golin.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.1
  SAY #54667 /* ~Good travels!~ */
  IF ~~ THEN EXIT
END
