// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDSVIR05.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDSVIR05~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #50811 /* ~Ad gos'l ta stoone? Gos'l? Da rot.~ */
  IF ~Global("RescuedSvirfChild","GLOBAL",1)
!Dead("UDtrap06")~ THEN REPLY #51169 /* ~Forgive my intrusion, but I have news. I found your child and set him free.~ */ GOTO 1
  IF ~Global("RescuedSvirfChild","GLOBAL",1)
Dead("UDtrap06")~ THEN REPLY #51170 /* ~Therndle? I have news of your child. It is yours that was missing, isn't it?~ */ GOTO 16
  IF ~Global("TalkedToSvirfDad","GLOBAL",0)
~ THEN REPLY #51171 /* ~I am interested in seeing what you have for sale.~ */ GOTO 15
  IF ~Global("RescuedSvirfChild","GLOBAL",2)~ THEN REPLY #51199 /* ~May I see what you have for barter?~ */ DO ~StartStore("udsvir05",LastTalkedToBy)~ EXIT
  IF ~~ THEN REPLY #51214 /* ~Nothing. Sorry to have bothered you.~ */ GOTO 14
  IF ~Global("RescuedSvirfChild","GLOBAL",1)
Dead("UDtrap06")
Global("TalkedToSvirfDad","GLOBAL",0)
~ THEN REPLY #51220 /* ~You look saddened, as though you have lost something. What is wrong?~ */ GOTO 16
  IF ~Global("TalkedToSvirfDad","GLOBAL",1)
!Global("RescuedSvirfChild","GLOBAL",2)
~ THEN REPLY #51230 /* ~May I see your inventory again? I must be well supplied if I am to rescue your child.~ */ DO ~StartStore("udsvir05",LastTalkedToBy)~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #51172 /* ~My child? He did return most recently, and had a tale of rescue to tell. I thought him mad from hunger, or worse.~ */
  IF ~Global("PlayerRescuedAsDrow","GLOBAL",1)
Global("PlayerLooksLikeDrow","GLOBAL",0)
~ THEN DO ~SetGlobal("TalkedToSvirfDad","GLOBAL",1)~ GOTO 4
  IF ~Global("PlayerRescuedAsDrow","GLOBAL",1)
Global("PlayerLooksLikeDrow","GLOBAL",1)
~ THEN DO ~SetGlobal("TalkedToSvirfDad","GLOBAL",1)~ GOTO 6
  IF ~Global("PlayerRescuedAsDrow","GLOBAL",0)
Global("PlayerLooksLikeDrow","GLOBAL",0)
~ THEN DO ~SetGlobal("TalkedToSvirfDad","GLOBAL",1)~ GOTO 8
  IF ~Global("PlayerRescuedAsDrow","GLOBAL",0)
Global("PlayerLooksLikeDrow","GLOBAL",1)
~ THEN DO ~SetGlobal("TalkedToSvirfDad","GLOBAL",1)~ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.3
  SAY #51176 /* ~I do not know why you taunt me, though. You are no surfacers; you are drow of Ust Natha. He said surfacers rescued him.~ */
  IF ~~ THEN DO ~EraseJournalEntry(57558)
EraseJournalEntry(57559)~ UNSOLVED_JOURNAL #57566 /* ~Victims of imprisonment: Svirfneblin son

I went to Therndle Daglefodd to tell him of how I rescued his child, but he would not believe me! I had forgotten that I was not under the drow-form illusion when I rescued the boy. Now, with a drow face, Therndle does not trust me. Perhaps I can return when I am no longer under the effects of the spell.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #51178 /* ~Do not play these tricks. I will await those that saved him and reward them as I should. You may see my store, but that is all you will get.~ */
  IF ~~ THEN REPLY #51185 /* ~Very well... for now. What do you have for sale?~ */ DO ~StartStore("udsvir05",LastTalkedToBy)~ EXIT
  IF ~~ THEN REPLY #51186 /* ~Outrageous! You will regret this! Goodbye!~ */ GOTO 5
  IF ~~ THEN REPLY #51187 /* ~I am the surfacer that he saw. I am enspelled to look like a drow. ~ */ GOTO 9
END

IF ~~ THEN BEGIN 4 // from: 1.0
  SAY #51182 /* ~You did not do the rescuing though. My son said drow saved him, and I would believe him over you.~ */
  IF ~~ THEN REPLY #51200 /* ~Just show me what you have for sale then.~ */ DO ~StartStore("udsvir05",LastTalkedToBy)
EraseJournalEntry(57558)
EraseJournalEntry(57559)~ UNSOLVED_JOURNAL #57567 /* ~Victims of imprisonment: Svirfneblin son

I went to Therndle Daglefodd to tell him of how I rescued his child, but he would not believe me! I had forgotten that I was under the drow-form illusion when I rescued the boy. Now, with my normal face, Therndle does not believe me. He might have trusted me if he had thought more of me, but I fear he had a poor reaction to my story.~ */ EXIT
  IF ~~ THEN REPLY #51201 /* ~Outrageous! I deserve a reward! Goodbye!~ */ DO ~EraseJournalEntry(57558)
EraseJournalEntry(57559)~ UNSOLVED_JOURNAL #57567 /* ~Victims of imprisonment: Svirfneblin son

I went to Therndle Daglefodd to tell him of how I rescued his child, but he would not believe me! I had forgotten that I was under the drow-form illusion when I rescued the boy. Now, with my normal face, Therndle does not believe me. He might have trusted me if he had thought more of me, but I fear he had a poor reaction to my story.~ */ GOTO 5
  IF ~ReactionLT(LastTalkedToBy,15)~ THEN REPLY #51202 /* ~But I was the drow that rescued him. I was enspelled to look like a drow!~ */ DO ~EraseJournalEntry(57558)
EraseJournalEntry(57559)~ UNSOLVED_JOURNAL #57567 /* ~Victims of imprisonment: Svirfneblin son

I went to Therndle Daglefodd to tell him of how I rescued his child, but he would not believe me! I had forgotten that I was under the drow-form illusion when I rescued the boy. Now, with my normal face, Therndle does not believe me. He might have trusted me if he had thought more of me, but I fear he had a poor reaction to my story.~ */ GOTO 11
  IF ~ReactionGT(LastTalkedToBy,14)~ THEN REPLY #51204 /* ~But I was the drow that rescued him. I was enspelled to look like a drow!~ */ DO ~EraseJournalEntry(57558)
EraseJournalEntry(57559)
EraseJournalEntry(57567)~ SOLVED_JOURNAL #57568 /* ~Victims of imprisonment: Svirfneblin son

I went to Therndle Daglefodd to tell him of how I rescued his child, and he almost didn't believe me. I forgot that I was under the drow-form illusion when I rescued the boy. Now, with my normal face, I proved quite puzzling. Fortunately, Therndle reacted well, and he believed me in the end.~ */ GOTO 13
END

IF ~~ THEN BEGIN 5 // from: 3.1 4.1 25.1
  SAY #51184 /* ~Good riddance.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.1
  SAY #51189 /* ~I had never thought a drow would come to his aid. Forgive me, but you are not known for your charity, not at all.~ */
  IF ~~ THEN DO ~EraseJournalEntry(57567)
EraseJournalEntry(57558)
EraseJournalEntry(57559)
EraseJournalEntry(57566)~ SOLVED_JOURNAL #57569 /* ~Victims of imprisonment: Svirfneblin son

I went to Therndle Daglefodd to tell him of how I rescued his child, and he was quite amazed. I was still under the drow-form illusion, and he was astounded that drow would come to his aid. He was most generous with his reward. ~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0 8.0
  SAY #51191 /* ~Please, accept this gift on his behalf. I thank you, I do. ~ */
  IF ~~ THEN DO ~AddexperienceParty(10000)
SetGlobal("RescuedSvirfChild","GLOBAL",2)
GiveItemCreate("brac14",LastTalkedToBy,1,1,1)~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 1.2 13.0
  SAY #51193 /* ~I would not have guessed surfacers would come to his aid. Those not of the granite seldom look our way at all.~ */
  IF ~~ THEN DO ~EraseJournalEntry(57567)
EraseJournalEntry(57558)
EraseJournalEntry(57559)
EraseJournalEntry(57566)~ SOLVED_JOURNAL #57570 /* ~Victims of imprisonment: Svirfneblin son

I went to Therndle Daglefodd to tell him of how I rescued his child, and he was surprised that surfacers would come to his aid. He was most generous with his reward. ~ */ GOTO 7
END

IF ~~ THEN BEGIN 9 // from: 3.2
  SAY #51196 /* ~You play games with my heart, you do. Twisted drow games, and I am in no mood. Leave me!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #51198 /* ~My child is freed from whatever prison has kept him from me? I thank you, as I must... but he is not with you?~ */
  IF ~~ THEN REPLY #51208 /* ~~ */ EXIT
  IF ~~ THEN REPLY #51209 /* ~~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 4.2
  SAY #51205 /* ~Stone drop madness! You play foolish games. I might have believed you if your words rang true, but you do not have the presence for such a false lie tale!~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #51206 /* ~I am in no mood for these games. Leave! Ag dano gone!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from: 4.3
  SAY #51210 /* ~Your words ring true... you have a forceful presence, you do. I believe your tale.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 14 // from: 0.4
  SAY #51215 /* ~Bo das gola stoone.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 0.2
  SAY #51216 /* ~The store is closed today, outsider. I must search for my child before I trade a single gem. Bedlen Daglefodd must be found.~ */
  IF ~~ THEN REPLY #51217 /* ~Your child is missing? Perhaps I could help?~ */ DO ~SetGlobal("TalkedToSvirfDad","GLOBAL",1)
~ UNSOLVED_JOURNAL #57563 /* ~Svirfneblin son missing

I have spoken with Therndle Daglefodd, a shopkeep in the svirfneblin city. Apparently, his child, Bedlen Daglefodd, has been missing for some days now. It might be worth it to keep an eye open for the boy, though there are no clues as to where he might be.~ */ GOTO 19
  IF ~~ THEN REPLY #51218 /* ~Is there a reward for his return?~ */ DO ~SetGlobal("TalkedToSvirfDad","GLOBAL",1)
~ UNSOLVED_JOURNAL #57563 /* ~Svirfneblin son missing

I have spoken with Therndle Daglefodd, a shopkeep in the svirfneblin city. Apparently, his child, Bedlen Daglefodd, has been missing for some days now. It might be worth it to keep an eye open for the boy, though there are no clues as to where he might be.~ */ GOTO 19
  IF ~~ THEN REPLY #51219 /* ~Do you damn me too? I need supplies to survive. No one will find him if unprepared.~ */ DO ~SetGlobal("TalkedToSvirfDad","GLOBAL",1)
~ UNSOLVED_JOURNAL #57563 /* ~Svirfneblin son missing

I have spoken with Therndle Daglefodd, a shopkeep in the svirfneblin city. Apparently, his child, Bedlen Daglefodd, has been missing for some days now. It might be worth it to keep an eye open for the boy, though there are no clues as to where he might be.~ */ GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 0.1 0.5
  SAY #51222 /* ~My child, Bedlen Daglefodd, has been missing for a tunnel's worth of digging. I simply cannot work without knowing his fate.~ */
  IF ~~ THEN REPLY #51226 /* ~Ehh, I'll have a look for him. I'm sure he's... fine. Yeah... fine. Can I see your wares?~ */ DO ~SetGlobal("TalkedToSvirfDad","GLOBAL",1)
StartStore("udsvir05",LastTalkedToBy)~ EXIT
  IF ~OR(2)
Global("PlayerLooksLikeDrow","GLOBAL",1)
ReactionLT(LastTalkedToBy,14)~ THEN REPLY #51227 /* ~I know his fate. He's dead. I... found the corpse of a young svirfneblin.~ */ DO ~SetGlobal("TalkedToSvirfDad","GLOBAL",1)
EraseJournalEntry(57559)
EraseJournalEntry(57558)
EraseJournalEntry(57567)
EraseJournalEntry(57566)~ SOLVED_JOURNAL #57579 /* ~Victims of imprisonment: Svirfneblin son

I went to Therndle Daglefodd and told him that I had found the corpse of his son. He seemed to think I had something to do with the young man's death. Imagine that. All the svirfneblin joined in his attack. ~ */ GOTO 22
  IF ~Global("PlayerLooksLikeDrow","GLOBAL",0)
ReactionGT(LastTalkedToBy,13)~ THEN REPLY #51228 /* ~I fear that I know his fate, sir. He is dead. I found his corpse.~ */ DO ~SetGlobal("TalkedToSvirfDad","GLOBAL",1)
EraseJournalEntry(57559)
EraseJournalEntry(57558)
EraseJournalEntry(57567)
EraseJournalEntry(57566)~ GOTO 24
  IF ~~ THEN REPLY #51251 /* ~I killed him. Booyah!~ */ DO ~SetGlobal("TalkedToSvirfDad","GLOBAL",1)
EraseJournalEntry(57559)
EraseJournalEntry(57558)
EraseJournalEntry(57567)
EraseJournalEntry(57566)~ SOLVED_JOURNAL #57579 /* ~Victims of imprisonment: Svirfneblin son

I went to Therndle Daglefodd and told him that I had found the corpse of his son. He seemed to think I had something to do with the young man's death. Imagine that. All the svirfneblin joined in his attack. ~ */ GOTO 21
END

IF ~~ THEN BEGIN 17 // from: 15.2
  SAY #51225 /* ~Fine then, let's get this bloody business over with!~ */
  IF ~~ THEN REPLY #51235 /* ~As it should be. ~ */ DO ~StartStore("udsvir05",LastTalkedToBy)~ EXIT
  IF ~~ THEN REPLY #51236 /* ~Thank you. I will look for your child if I am able.~ */ DO ~StartStore("udsvir05",LastTalkedToBy)~ EXIT
  IF ~~ THEN REPLY #51237 /* ~Easy now. I'll keep an eye out for the brat.~ */ DO ~StartStore("udsvir05",LastTalkedToBy)~ EXIT
END

IF ~~ THEN BEGIN 18 // from:
  SAY #51229 /* ~I expect no help from outside the granitehomes. Good riddance.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from: 15.0 15.1
  SAY #51240 /* ~I expect no help from outside the granitehomes. You may say whatever, but it proves nothing about your true intent. ~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #51241 /* ~Ahh, this griping helps nothing, it don't! Here, let's do the blasted trades and be done with this. I have no time.~ */
  IF ~~ THEN REPLY #51242 /* ~Thank you, I will look for your child when I can.~ */ DO ~StartStore("udsvir05",LastTalkedToBy)~ EXIT
  IF ~~ THEN REPLY #51243 /* ~Perhaps I'll have a look for the boy... if I get around to it.~ */ EXIT
END

IF ~~ THEN BEGIN 21 // from: 16.3 22.0 25.2
  SAY #51253 /* ~You killed my son! I'll have your head! We all will! Got if sallen id! Stoone da willen! ~ */
  IF ~~ THEN DO ~SetGlobal("SvirHostile","GLOBAL",1)
Enemy()~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 16.1
  SAY #51255 /* ~You... found a corpse?! You... your tone lies! I can tell it! I would never trust the likes of you! You killed him!~ */
  IF ~Global("PlayerLooksLikeDrow","GLOBAL",0)~ THEN GOTO 21
  IF ~Global("PlayerLooksLikeDrow","GLOBAL",1)~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.1
  SAY #51256 /* ~I would never believe a drow! Your games are transparent to me, they are! I'll have your head! We all will! Got if sallen id! Stoone da willen! ~ */
  IF ~~ THEN DO ~SetGlobal("SvirHostile","GLOBAL",1)
Enemy()~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 16.2
  SAY #51260 /* ~You found his... I believe you... I felt something was terribly wrong. Thank you for letting me know...~ */
  IF ~~ THEN DO ~SetGlobal("RescuedSvirfChild","GLOBAL",2)~ GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #51267 /* ~The tunnels... are dangerous places... I thank you for being... kind enough to bring me this news.~ */
  IF ~~ THEN REPLY #51268 /* ~My sympathies. May I see what you have for trade now?~ */ DO ~StartStore("udsvir05",LastTalkedToBy)~ SOLVED_JOURNAL #57580 /* ~Victims of imprisonment: Svirfneblin son

I broke the news to Therndle Daglefodd about his son. I told him that I found his body in the tunnels, though I conveniently left out the part where I killed him. Tragic, just tragic. Therndle was glad to know the fate of his boy. It's so sad, it just chokes me up. ~ */ EXIT
  IF ~~ THEN REPLY #51269 /* ~Tough luck, I guess. Farewell.~ */ SOLVED_JOURNAL #57580 /* ~Victims of imprisonment: Svirfneblin son

I broke the news to Therndle Daglefodd about his son. I told him that I found his body in the tunnels, though I conveniently left out the part where I killed him. Tragic, just tragic. Therndle was glad to know the fate of his boy. It's so sad, it just chokes me up. ~ */ GOTO 5
  IF ~~ THEN REPLY #51270 /* ~Actually, I killed him for no reason. Nyuck nyuck.~ */ SOLVED_JOURNAL #57563 /* ~Svirfneblin son missing

I have spoken with Therndle Daglefodd, a shopkeep in the svirfneblin city. Apparently, his child, Bedlen Daglefodd, has been missing for some days now. It might be worth it to keep an eye open for the boy, though there are no clues as to where he might be.~ */ GOTO 21
END
