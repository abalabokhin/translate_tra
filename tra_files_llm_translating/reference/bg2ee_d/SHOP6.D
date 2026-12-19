// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SHOP6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SHOP6~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #16032 /* ~A good business to you, my <LADYLORD>! I do not recognize you, I think. Would it be impertinent for Hes to inquire as to your name?~ */
  IF ~~ THEN REPLY #16033 /* ~Not at all. I am <GABBER>.~ */ GOTO 4
  IF ~~ THEN REPLY #16034 /* ~I'm not interested in divulging my name. One cannot be too careful.~ */ GOTO 3
  IF ~~ THEN REPLY #16035 /* ~Just show me what you have to sell and let's leave it at that, shall we?~ */ GOTO 2
  IF ~~ THEN REPLY #16036 /* ~Excuse me, I'm afraid I must be going.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.3 3.1 4.4 6.3 7.3 8.3 9.2 10.4
  SAY #16037 /* ~Foreclosing on me so soon? Ah, very well. You are welcome to my humble shop at any time, however.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #16038 /* ~Oh, of course! Hes is never too curious not to sense an impatient dragon. Come, I shall sell you on my goods.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #16039 /* ~As you wish, good customer. I meant no disrespect. Do you want to see what Hes has in his stocks? I can assure you that it is all of platinum quality!~ */
  IF ~~ THEN REPLY #16045 /* ~Yes, show me what you have.~ */ GOTO 5
  IF ~~ THEN REPLY #16046 /* ~No, I'm not interested.~ */ GOTO 1
END

IF ~~ THEN BEGIN 4 // from: 0.0
  SAY #16044 /* ~Well met, <GABBER>, and a pearl to you. Feel free to peruse my goods and ask questions, naturally.~ */
  IF ~~ THEN REPLY #16048 /* ~Yes, show me what services you have.~ */ GOTO 5
  IF ~~ THEN REPLY #16049 /* ~Perhaps you could tell me where I could find a suitable inn.~ */ GOTO 6
  IF ~~ THEN REPLY #16051 /* ~I'm looking for quality goods, perhaps magical items and the like?~ */ GOTO 7
  IF ~~ THEN REPLY #16053 /* ~Could you direct me to a temple or such where I might receive healing?~ */ GOTO 8
  IF ~~ THEN REPLY #16054 /* ~Thank you, but I'll be on my way.~ */ GOTO 1
END

IF ~~ THEN BEGIN 5 // from: 3.0 4.0 6.0 7.0 8.0 9.0 10.3
  SAY #16047 /* ~As you wish. Unfortunately, my stock is not what it once was, with the troubles of late, but it is still a good selection.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1 7.1 8.1 10.0
  SAY #16055 /* ~I do not know if I would call it "suitable," but you could certainly look to the Copper Coronet in the slums. It is better than ore on credit, as they say.~ */
  IF ~~ THEN REPLY #16060 /* ~Thank you. Let me see what you have in stock now.~ */ GOTO 5
  IF ~~ THEN REPLY #16061 /* ~I'm looking for quality goods, perhaps magical items and such.~ */ GOTO 7
  IF ~~ THEN REPLY #16062 /* ~Could you perhaps direct me to a temple or such where I might receive healing?~ */ GOTO 8
  IF ~~ THEN REPLY #16063 /* ~Thank you, but I'll be on my way.~ */ GOTO 1
END

IF ~~ THEN BEGIN 7 // from: 4.2 6.1 8.2 10.2
  SAY #16056 /* ~I have little taste for magic, but sometimes an item of that nature comes into my possession. You could try the Adventure Mart for such things.~ */
  IF ~~ THEN REPLY #16064 /* ~I see. Well, let me see what services you have.~ */ GOTO 5
  IF ~~ THEN REPLY #16065 /* ~Perhaps you could tell me where I could find a suitable inn.~ */ GOTO 6
  IF ~~ THEN REPLY #16066 /* ~Could you perhaps direct me to a temple or such where I might receive healing?~ */ GOTO 8
  IF ~~ THEN REPLY #16067 /* ~Thank you. I'll be on my way.~ */ GOTO 1
END

IF ~~ THEN BEGIN 8 // from: 4.3 6.2 7.2 10.1
  SAY #16057 /* ~There are several places of worship that could assist you in the Temple District, my friend. A shrine to Ilmater is also close by, if you wish.~ */
  IF ~~ THEN REPLY #16068 /* ~I see. Well, let me see what services you have.~ */ GOTO 5
  IF ~~ THEN REPLY #16069 /* ~Perhaps you could tell me where I could find a suitable inn.~ */ GOTO 6
  IF ~~ THEN REPLY #16070 /* ~I'm looking for quality goods, perhaps magical items and such.~ */ GOTO 7
  IF ~~ THEN REPLY #16071 /* ~Thank you. I'll be on my way.~ */ GOTO 1
END

IF ~True()
~ THEN BEGIN 9 // from:
  SAY #16072 /* ~Ah, good business to you once again, my friend! You wish to peruse Hes's goods, do you?~ */
  IF ~~ THEN REPLY #16073 /* ~Yes, let's see what services you have.~ */ GOTO 5
  IF ~~ THEN REPLY #16076 /* ~I'd actually like to ask you a few questions, if I could.~ */ EXIT
  IF ~~ THEN REPLY #16077 /* ~No, I'll be on my way.~ */ GOTO 1
END

IF ~~ THEN BEGIN 10 // from:
  SAY #16078 /* ~Questions? Why, certainly, ask away, my friend.~ */
  IF ~~ THEN REPLY #16081 /* ~Perhaps you could tell me where I could find a suitable inn.~ */ GOTO 6
  IF ~~ THEN REPLY #16082 /* ~Could you perhaps direct me to a temple or such where I might receive healing?~ */ GOTO 8
  IF ~~ THEN REPLY #16083 /* ~I'm looking for quality goods, perhaps magical items and such.~ */ GOTO 7
  IF ~~ THEN REPLY #16084 /* ~Never mind, actually. Just show me what services you have.~ */ GOTO 5
  IF ~~ THEN REPLY #16085 /* ~Actually, I'll be on my way.~ */ GOTO 1
END
