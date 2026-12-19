// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GAYLAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GAYLAN~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #20855 /* ~Coo! You'd be the one I be looking for if I not be mistaken. <CHARNAME> be yer name, aye?~ [GAELEN02] */
  IF ~~ THEN REPLY #20856 /* ~Well, I'm afraid you are mistaken.~ */ GOTO 1
  IF ~~ THEN REPLY #20857 /* ~Yes, I am <PRO_HESHE>. What is it that you want?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #20858 /* ~That so? I was thinkin' me sources of information infallible. Well, I suppose ye won't be wantin' any information on the young woman arrested by the Cowled Wizards when ye first came to Athkatla... ah?~ [GAELEN08] */
  IF ~~ THEN REPLY #20859 /* ~That's correct. I've no interest in that.~ */ GOTO 3
  IF ~~ THEN REPLY #20860 /* ~You're speaking of Imoen? What do you know of her?~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #20861 /* ~ 'Tis not what I want, but what I can be doin' for ye. You might be wanting information about a young lass arrested by the wizards on your arrival here, aye?~ [GAELEN07] */
  IF ~~ THEN REPLY #20862 /* ~You're talking about Imoen? What do you know about her?~ */ GOTO 5
  IF ~~ THEN REPLY #20863 /* ~But they can be doin' far better than the tellin', my friend. They can also effect the rescue of your lass to boot.~ [GAELEN28] */ GOTO 6
  IF ~~ THEN REPLY #20864 /* ~I'd rather know who you are first before I deal with you.~ */ GOTO 7
  IF ~~ THEN REPLY #20865 /* ~Excuse me, I don't have time to deal with you right now.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #20866 /* ~Well now, that be right amazing. I thought you'd at least want to know about the wizard that kept you prisoner. I have the wrong person completely?~ [GAELEN10] */
  IF ~~ THEN REPLY #20868 /* ~I have already said that you have the wrong person. Why pester me?~ */ GOTO 9
  IF ~~ THEN REPLY #20869 /* ~You know something about that wizard? Well, now you've piqued my interest.~ */ GOTO 10
END

IF ~~ THEN BEGIN 4 // from: 1.1 19.0
  SAY #20870 /* ~Aha! So I does have you correctly! Cooo! An' here I thought I be talkin' to a complete stranger. Ah, wipin' me brow, I am. Heh!~ [GAELEN11] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 2.0 4.0
  SAY #20871 /* ~Now... Imoen, aye, that be her name. Young lass made the misfortune o' castin' a spell or two in a city that frowns on such business. Bad timin', it was. You be thinking you wants to find her, then?~ [GAELEN12] */
  IF ~~ THEN REPLY #20872 /* ~Of course I want to find her! What do you know?~ */ GOTO 11
  IF ~~ THEN REPLY #20873 /* ~I'm not really all that interested. I was just curious, is all.~ */ GOTO 6
  IF ~~ THEN REPLY #20874 /* ~I'd rather know who I'm dealing with first.~ */ GOTO 7
  IF ~~ THEN REPLY #20875 /* ~Rapture of the Father~ */ GOTO 14
END

IF ~~ THEN BEGIN 6 // from: 2.1 2.3 5.1
  SAY #20876 /* ~Well then, so be it. The wizard who was arrested with her, though... ye were kept in his dungeon like a rat, eh? Maybe ye's have a question or two. Maybe ye wants to find 'im?~ [GAELEN13] */
  IF ~~ THEN REPLY #20877 /* ~Actually, yes, I would very much like to find that wizard.~ */ GOTO 10
  IF ~~ THEN REPLY #20878 /* ~I would rather know who I am dealing with first.~ */ GOTO 7
  IF ~~ THEN REPLY #20879 /* ~No, I've no interest in the wizard either. Why pester me?~ */ GOTO 14
END

IF ~~ THEN BEGIN 7 // from: 2.2 5.2 6.1 10.1 19.1
  SAY #20880 /* ~Well, bless me for bein' an idiot if I haven't gone and forgotten me manners. My name be Gaelan Bayle. Ye needn't stretch your brain thinkin'—I be sure it's a name ye haven't heard.~ [GAELEN14] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #20888 /* ~You be a different matter... You be renown enough that someone might be willin' to find this Imoen for ye, or maybe this wizard who held ye. Either way, they both went to the same place.~ [GAELEN15] */
  IF ~~ THEN REPLY #20889 /* ~How do you know all of this?~ */ GOTO 11
  IF ~~ THEN REPLY #20890 /* ~Very well. Tell me what you know.~ */ GOTO 11
  IF ~~ THEN REPLY #20891 /* ~Why pester me with this? I don't know you, and I'm sure I don't want to.~ */ GOTO 14
END

IF ~~ THEN BEGIN 9 // from: 3.0 19.2
  SAY #20892 /* ~As ye wishes. If'n ye be happening to turn into the right person, eh, do be dropping by here and speak to me once again. I be the friendly sort.~ [GAELEN16] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 3.1 6.0
  SAY #20893 /* ~Ah, yes! The fellow who was bein' such a problem for the Cowled Wizards to apprehend, eh? Ye'd be interested in findin' this man, then?~ [GAELEN17] */
  IF ~~ THEN REPLY #20894 /* ~Yes, of course I would. Tell me what you know of him.~ */ GOTO 11
  IF ~~ THEN REPLY #20896 /* ~I'd rather know who I'm dealing with first.~ */ GOTO 7
  IF ~~ THEN REPLY #20895 /* ~My interests are none of your business. Why are you pestering me?~ */ GOTO 14
END

IF ~~ THEN BEGIN 11 // from: 5.0 8.0 8.1 10.0
  SAY #20897 /* ~Coo! I knows very little meself, me <PRO_LADYLORD>. I can, however, link ye up with a group that knows. Or can be findin' out.~ [GAELEN18] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #20900 /* ~But this be not the best place to hold such a dialogue. I be having a place that would suit far better. It be just a short walk from here.~ [GAELEN19] */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #20902 /* ~Why don't I take you there right now? Unless you have some reason for not wantin' to come along?~ [GAELEN20] */
  IF ~~ THEN REPLY #20903 /* ~How do I know that this isn't some kind of trap?~ */ GOTO 15
  IF ~~ THEN REPLY #20906 /* ~Yes, show me to your home.~ */ GOTO 16
  IF ~~ THEN REPLY #20907 /* ~I don't have much time for this right now.~ */ GOTO 17
  IF ~~ THEN REPLY #20909 /* ~I have more questions for you.~ */ GOTO 18
END

IF ~~ THEN BEGIN 14 // from: 5.3 6.2 8.2 10.2
  SAY #20913 /* ~That's a bleedin' shame, it is. I'd be interested in it, were I you. But I shan't hold it against ye. If ye change your mind, I'll be here waitin'.~ [GAELEN21] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 13.0
  SAY #20914 /* ~Hah! I have no interest in settin' up a trap. It be more profitable to serve. I will speak no more... Come with me, and you can decide whether to enter me house.~ [GAELEN22] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from: 13.1
  SAY #20915 /* ~Coo! Come with me then!~ [GAELEN23] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 13.2
  SAY #20917 /* ~Well, I'll show you where the house is, and you can come back when you have the time.~ [GAELEN24] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from: 13.3
  SAY #20919 /* ~I canna answer more questions here, me <PRO_LADYLORD>. Follow me and I will be answerin' all ye pleases at my place.~ [GAELEN25] */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 19 // from:
  SAY #20922 /* ~Well, if'n it ain't <CHARNAME>, come an' changed <PRO_HISHER> mind. Or 'ave I got the name right?~ */
  IF ~~ THEN REPLY #20923 /* ~Yes, you've got it right.~ */ GOTO 4
  IF ~~ THEN REPLY #20925 /* ~Yes, but I'd like to know who you are.~ */ GOTO 7
  IF ~~ THEN REPLY #20924 /* ~No. Excuse me.~ */ GOTO 9
END
