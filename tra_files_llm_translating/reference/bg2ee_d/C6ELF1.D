// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : C6ELF1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~C6ELF1~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #52992 /* ~I speak the common tongue that you might hear and be warned! All that breach the surface will be fought back! Wait, you... you are no drow!~ */
  IF ~!Dead("Viconia")
InParty("Viconia")
See("Viconia")
!StateCheck("Viconia",STATE_SLEEPING)
~ THEN GOTO 1
  IF ~OR(4)
Dead("Viconia")
!InParty("Viconia")
!See("Viconia")
StateCheck("Viconia",STATE_SLEEPING)
~ THEN GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #53064 /* ~But you travel with one among you! Are you collaborators? Have you betrayed us all to the darkness below?~ */
  IF ~Race(Player1,ELF)
~ THEN GOTO 3
  IF ~!Race(Player1,ELF)
~ THEN REPLY #53089 /* ~My name is <CHARNAME>. I have fought through the drow to find Irenicus!~ */ GOTO 4
  IF ~!Race(Player1,ELF)
~ THEN REPLY #53090 /* ~Viconia is a rogue drow and has fought as hard as I. Now we seek Irenicus.~ */ GOTO 4
  IF ~!Race(Player1,ELF)
~ THEN REPLY #53091 /* ~I am no collaborator, but I do not judge allies on their skin alone.~ */ GOTO 5
  IF ~!Race(Player1,ELF)
~ THEN REPLY #53092 /* ~I do not answer to you or anyone else. I've been through hell, and I'm in a foul mood.~ */ GOTO 7
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #53070 /* ~You should not be in this area! Are you a collaborator? Have you betrayed the surface world to the devils below?~ */
  IF ~~ THEN REPLY #53081 /* ~My name is <CHARNAME>. I have fought through the drow to find Irenicus!~ */ GOTO 4
  IF ~~ THEN REPLY #53082 /* ~I've not come this far to be accused by you. Attack if you will; my task will not wait.~ */ GOTO 7
  IF ~~ THEN REPLY #53083 /* ~I do not answer to you or anyone else. I've been through hell, and I'm in a foul mood.~ */ GOTO 7
  IF ~~ THEN REPLY #53084 /* ~Your conflict with the drow is no concern of mine. I seek Irenicus for my own goal.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #53075 /* ~It would not be the first time we have found traitors among our own kind. Explain how you come here, elven <PRO_BROTHERSISTER>, but choose your words well.~ */
  IF ~~ THEN REPLY #53085 /* ~My name is <CHARNAME>. I have fought through the drow to find Irenicus!~ */ GOTO 4
  IF ~~ THEN REPLY #53086 /* ~Viconia is a rogue drow and has fought as hard as I. Now we seek Irenicus.~ */ GOTO 4
  IF ~~ THEN REPLY #53087 /* ~I am no collaborator, but I do not judge allies on their skin alone.~ */ GOTO 5
  IF ~~ THEN REPLY #53088 /* ~I do not answer to you or anyone else. I've been through hell, and I'm in a foul mood.~ */ GOTO 7
END

IF ~~ THEN BEGIN 4 // from: 1.1 1.2 2.0 2.3 3.0 3.1
  SAY #53077 /* ~You know of Irenicus? You will speak with Elhan immediately. He will determine your relationship with the fiend!~ */
  IF ~~ THEN REPLY #53125 /* ~By all means. If this Elhan can tell me of Irenicus, I am very eager to meet him.~ */ GOTO 8
  IF ~~ THEN REPLY #53127 /* ~I have my own concerns that I must act on quickly. This meeting must be brief.~ */ GOTO 8
  IF ~~ THEN REPLY #53129 /* ~I will be watching my back through this. You will regret it if this is a trap.~ */ GOTO 8
END

IF ~~ THEN BEGIN 5 // from: 1.3 3.2
  SAY #53079 /* ~A brave statement in time of battle. Your sentiments are true enough, but I will NOT trust you when you walk with the enemy.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 7.0
  SAY #53080 /* ~My commander shall decide your worth. You will be taken to him. Do not resist; I will not waste time when the deeds of Irenicus grow more foul each day.~ */
  IF ~~ THEN REPLY #53130 /* ~Then lead on. I am in need of allies for the coming battle. ~ */ GOTO 8
  IF ~~ THEN REPLY #53131 /* ~I have my own concerns that I must act on quickly. This meeting must be brief.~ */ GOTO 8
  IF ~~ THEN REPLY #53132 /* ~Irenicus! I know that name well. Lead on and tell me what you know.~ */ GOTO 8
  IF ~~ THEN REPLY #53133 /* ~I will be watching my back through this. You will regret it if this is a trap.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 1.4 2.1 2.2 3.3
  SAY #53119 /* ~You will cooperate if you have a brain in your head. You are in a bad position, having just emerged from the very lair of the enemy.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 8 // from: 4.0 4.1 4.2 6.0 6.1 6.2 6.3
  SAY #53136 /* ~Your fate will be decided shortly. You will remain under guard until Elhan sees you. Make no move; you will be watched closely.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("cut47a")~ EXIT
END
