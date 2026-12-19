// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WILSON.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WILSON~

IF ~  Global("ohr_wilson_plot","global",0)
AreaCheck("oh4100")
~ THEN BEGIN 0 // from:
  SAY #79174 /* ~Growl?~ */
  IF ~~ THEN REPLY #79175 /* ~And to you, my good bear.~ */ DO ~SetGlobal("ohr_wilson_plot","global",1)
~ GOTO 1
  IF ~~ THEN REPLY #79176 /* ~I am <CHARNAME>. What are you called?~ */ DO ~SetGlobal("ohr_wilson_plot","global",1)
~ GOTO 1
  IF ~~ THEN REPLY #79177 /* ~I'm sorry, I don't treat with bears.~ */ DO ~SetGlobal("ohr_wilson_plot","global",1)
~ EXTERN ~OHRJOLST~ 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #79178 /* ~Growl. Growl growl.~ */
  IF ~~ THEN REPLY #79179 /* ~Wilson? A strange name for a bear.~ */ DO ~SetName(86478)
~ GOTO 2
  IF ~~ THEN REPLY #79180 /* ~Well, I wish you good fortune in whatever the future holds, Wilson.~ */ DO ~SetName(86478)
~ GOTO 8
  IF ~~ THEN REPLY #79181 /* ~You call yourself Wilson? How pedestrian.~ */ DO ~SetName(86478)
~ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.2
  SAY #79182 /* ~Snuffle growl.~ */
  IF ~  !IfValidForPartyDialogue("NEERA")
~ THEN REPLY #79183 /* ~Forgive me. I didn't realize it was so common. To be honest, I've not had the opportunity to speak with many bears.~ */ GOTO 3
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN REPLY #79183 /* ~Forgive me. I didn't realize it was so common. To be honest, I've not had the opportunity to speak with many bears.~ */ EXTERN ~NEERAJ~ 3
  IF ~  !IfValidForPartyDialogue("NEERA")
~ THEN REPLY #79184 /* ~I'm sorry. I'm sure your father was a noble beast, and you do his name honor.~ */ GOTO 4
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN REPLY #79184 /* ~I'm sorry. I'm sure your father was a noble beast, and you do his name honor.~ */ EXTERN ~NEERAJ~ 4
  IF ~  !IfValidForPartyDialogue("NEERA")
~ THEN REPLY #79185 /* ~There's no need to be rude about it.~ */ GOTO 7
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN REPLY #79185 /* ~There's no need to be rude about it.~ */ EXTERN ~NEERAJ~ 5
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #79189 /* ~Grunt growl growl!~ */
  IF ~~ THEN REPLY #79190 /* ~Yes, that certainly is my loss. I shall endeavor to rectify the situation as soon as possible.~ */ GOTO 4
  IF ~~ THEN REPLY #79191 /* ~I just prefer dealing with people that have opposable thumbs.~ */ GOTO 5
  IF ~~ THEN REPLY #79192 /* ~You've given me much to think about.~ */ EXTERN ~OHRJOLST~ 2
END

IF ~~ THEN BEGIN 4 // from: 2.2 3.0
  SAY #79193 /* ~Growl, roar!~ */
  IF ~~ THEN REPLY #79194 /* ~I'd like nothing better. Is that something you'd consider, were you freed?~ */ GOTO 9
  IF ~~ THEN REPLY #79195 /* ~I'm sorry. I really don't think I'm ready to have a wild animal join my party, even one as cultured and well-spoken as you.~ */ GOTO 5
  IF ~~ THEN REPLY #79196 /* ~Join me? You must be joking.~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 3.1 4.1
  SAY #79197 /* ~Snort snuffle snuffle.~ */
  IF ~~ THEN REPLY #79198 /* ~How dare you? I'll have you know some of my best friends are bears.~ */ GOTO 8
  IF ~~ THEN REPLY #79199 /* ~It's nothing personal. I've just had some bad experiences with bears. A pair of them once stole my picnic basket.~ */ GOTO 6
  IF ~~ THEN REPLY #79200 /* ~That may be so, but I'll not sugarcoat the truth. Bears are wild animals suitable only for hunting and eating.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.1
  SAY #79201 /* ~Growl...~ */
  IF ~~ THEN REPLY #79202 /* ~Well, I know I shouldn't generalize, but they stole a fine meal.~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 2.4 4.2 5.2 8.2 9.2
  SAY #79203 /* ~ROAR!~ */
  IF ~~ THEN EXTERN ~OHRJOLST~ 2
END

IF ~~ THEN BEGIN 8 // from: 1.1 5.0
  SAY #79204 /* ~Snuffle snort.~ */
  IF ~~ THEN REPLY #79205 /* ~Really? A horrific fate for so noble a beast.~ */ GOTO 9
  IF ~~ THEN REPLY #79206 /* ~I'll admit, considering what happened to your fellow beasts, things don't look promising for you.~ */ GOTO 9
  IF ~~ THEN REPLY #79207 /* ~I look forward to seeing it, you flea-bitten monstrosity.~ */ GOTO 7
END

IF ~~ THEN BEGIN 9 // from: 4.0 6.0 8.0 8.1
  SAY #79208 /* ~Growl growl snort roar!~ */
  IF ~~ THEN REPLY #79209 /* ~Fear not, gentle monster. I'll not allow such a fate to befall you.~ */ DO ~AddJournalEntry(85050,INFO)
~ EXTERN ~OHRJOLST~ 2
  IF ~~ THEN REPLY #79210 /* ~I'll see what I can do.~ */ DO ~AddJournalEntry(85050,INFO)
~ EXTERN ~OHRJOLST~ 2
  IF ~~ THEN REPLY #79211 /* ~It's unfortunate, but I really don't see what I can do about it.~ */ DO ~AddJournalEntry(85049,INFO)
~ GOTO 7
END

IF ~~ THEN BEGIN 10 // from:
  SAY #79217 /* ~ROAR!~ */
  IF ~~ THEN REPLY #79218 /* ~Oh, be silent, you great furry lummox.~ */ EXTERN ~OHRJOLST~ 3
END

IF ~  Global("ohr_wilson_plot","global",2)
AreaCheck("oh4100")
~ THEN BEGIN 11 // from:
  SAY #80721 /* ~Snuffle, snort.~ */
  IF ~~ THEN REPLY #80722 /* ~Wilson! I thought you had abandoned me.~ */ DO ~SetGlobal("ohr_wilson_plot","global",3)
~ GOTO 12
  IF ~~ THEN REPLY #80723 /* ~Hello, Wilson. You're just in time. There's fresh meat aplenty for you at the temple.~ */ DO ~SetGlobal("ohr_wilson_plot","global",3)
~ GOTO 12
  IF ~~ THEN REPLY #80724 /* ~We meet again, bear.~ */ DO ~SetGlobal("ohr_wilson_plot","global",3)
~ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.1 11.2
  SAY #80725 /* ~Growl, growl, moan.~ */
  IF ~~ THEN REPLY #80726 /* ~The wolf carcass and berries are for me? I appreciate the gesture, but you know I didn't free you expecting a reward.~ */ GOTO 13
  IF ~~ THEN REPLY #80727 /* ~Thanks for that, though I've got to admit I'm not partial to wolf meat.~ */ GOTO 13
  IF ~~ THEN REPLY #80728 /* ~I accept your tribute. Now go, enjoy your freedom.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 12.0 12.1
  SAY #80729 /* ~Snort! Whine.~ */
  IF ~~ THEN REPLY #80730 /* ~Your words humble me, Wilson. I don't know what to say.~ */ GOTO 14
  IF ~~ THEN REPLY #80731 /* ~I feel the same.~ */ GOTO 14
  IF ~~ THEN REPLY #80732 /* ~I am not blind. I see the same nobility within you.~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0 13.1 13.2
  SAY #80733 /* ~Snuffle. Snuffle. Growl.~ */
  IF ~  IfValidForPartyDialogue("EDWIN")
~ THEN REPLY #80734 /* ~You would join me in my adventures?~ */ EXTERN ~EDWINJ~ 193
  IF ~  !IfValidForPartyDialogue("EDWIN")
~ THEN REPLY #80734 /* ~You would join me in my adventures?~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.1
  SAY #80736 /* ~ROAR!~ */
  IF ~  IfValidForPartyDialogue("ANOMEN")
~ THEN REPLY #80737 /* ~I would be delighted and honored to have you walk beside me.~ */ DO ~AddJournalEntry(85094,INFO)
JoinParty()
~ EXTERN ~ANOMENJ~ 317
  IF ~  !IfValidForPartyDialogue("ANOMEN")
~ THEN REPLY #80737 /* ~I would be delighted and honored to have you walk beside me.~ */ DO ~AddJournalEntry(85094,INFO)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #80738 /* ~I'm sorry, Wilson. The places I go will not welcome a creature of your refinement and gentle nature. I would not see you harmed or killed on my account. I beg you, return to your home and live a happy life.~ */ GOTO 16
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN REPLY #80739 /* ~Your place is in the wild with your own kind. Return to the woods.~ */ EXTERN ~NEERAJ~ 7
  IF ~  !IfValidForPartyDialogue("NEERA")
~ THEN REPLY #80739 /* ~Your place is in the wild with your own kind. Return to the woods.~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.2 15.4
  SAY #80745 /* ~Whiiiiiiine.~ */
  IF ~  IfValidForPartyDialogue("ANOMEN")
~ THEN REPLY #80746 /* ~Very well. If that is your wish, then we shall face the future together.~ */ DO ~AddJournalEntry(85094,INFO)
JoinParty()
~ EXTERN ~ANOMENJ~ 317
  IF ~  !IfValidForPartyDialogue("ANOMEN")
~ THEN REPLY #80746 /* ~Very well. If that is your wish, then we shall face the future together.~ */ DO ~AddJournalEntry(85094,INFO)
JoinParty()
~ EXIT
  IF ~  IfValidForPartyDialogue("ANOMEN")
~ THEN REPLY #80747 /* ~You are a silver-tongued devil, bear. All right, you can join us.~ */ DO ~AddJournalEntry(85094,INFO)
JoinParty()
~ EXTERN ~ANOMENJ~ 317
  IF ~  !IfValidForPartyDialogue("ANOMEN")
~ THEN REPLY #80747 /* ~You are a silver-tongued devil, bear. All right, you can join us.~ */ DO ~AddJournalEntry(85094,INFO)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #80748 /* ~I'm sorry, Wilson, but my decision is final. Farewell, my friend.~ */ DO ~PlaySong(37)
EscapeArea()
~ EXIT
END

IF ~  Global("ohr_wilson_plot","global",3)
AreaCheck("oh4100")
~ THEN BEGIN 17 // from:
  SAY #87153 /* ~Growl?~ */
  IF ~~ THEN REPLY #87154 /* ~Of course, Wilson. I'd like nothing more than to have you join me.~ */ DO ~AddJournalEntry(85094,INFO)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #87155 /* ~I'm so sorry, Wilson. Where I am heading, bears will not be welcome. Return to where we met.~ */ DO ~AddJournalEntry(85095,INFO)
~ EXIT
END

IF ~  Global("OHR_WilsonSummoned","GLOBAL",1)
AreaCheck("ar4500")
~ THEN BEGIN 18 // from:
  SAY #87157 /* ~ROAR! Growl! Roar, roar.~ */
  IF ~~ THEN REPLY #87158 /* ~Wilson, my oldest and furriest friend! It is so good to see you again! You seem well—certainly in a better state than when first we met.~ */ DO ~SetGlobal("OHR_WilsonSummoned","GLOBAL",2)
~ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #87163 /* ~Rff? Snufflesnuff.~ */
  IF ~~ THEN REPLY #87164 /* ~Yes, of course.~ */ DO ~JoinParty()
~ EXIT
  IF ~~ THEN REPLY #87165 /* ~I fear not. Not yet, at any rate.~ */ DO ~MoveToPointNoInterrupt([2558.1573])
Face(W)
~ EXIT
END

IF ~  Global("OHR_WilsonSummoned","GLOBAL",2)
AreaCheck("ar4500")
~ THEN BEGIN 20 // from:
  SAY #87163 /* ~Rff? Snufflesnuff.~ */
  IF ~~ THEN REPLY #87164 /* ~Yes, of course.~ */ DO ~JoinParty()
~ EXIT
  IF ~~ THEN REPLY #87165 /* ~I fear not. Not yet, at any rate.~ */ EXIT
END
