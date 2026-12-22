BEGIN L#ORRAJ

//1 (Hrothgar's home)

CHAIN IF ~Global("L#OrraTalkHrothgar","GLOBAL",1)~ THEN L#ORRAJ 1.00
@0 /* To be honest, I haven't expected to meet someone like you in Easthaven. It's a beautifully simple place, with quite some charm, do not misunderstand me, <PLAYER1>, but it's that simplicity that called me here, not the hope of finding someone new to work with. */
END
IF~~THEN REPLY @1 /* There are times when you go on a walk by the sea, but you meet a friend, buy wine and talk in a pub instead. */ EXTERN L#ORRAJ 1.01
IF~~THEN REPLY @2 /* I too hadn't expected to meet any real associates in Easthaven, but... you might be a real deal, not some fisherman with a wooden sword. */ EXTERN L#ORRAJ 1.02
IF~~THEN REPLY @3 /* We don't have time for this right now. We should move on, there's work to do. */ EXTERN L#ORRAJ 1.03

CHAIN L#ORRAJ 1.01
@4 /* That's true. */
EXTERN L#ORRAJ 1.04

CHAIN L#ORRAJ 1.02
@5 /* That's... harsh. Even men and women such as them can accomplish much if you teach them a trick or two. */
EXTERN L#ORRAJ 1.04

CHAIN L#ORRAJ 1.04
@6 /* There are many places like Easthaven and they are quite often ignored by the most significant trade routes, but that can be a good thing. That assures the precious tranquility many seek. */
==L#ORRAJ @7 /* I just hope that nothing shatters that peace, but there are rumors that something unusual is happening. That some storm is gathering. */
END
IF~~THEN REPLY @8 /* No wonder Hrothgar approached me in the pub. The coming of powerful storms requires people who will be ready to help those in the eye of the cyclone. */ EXTERN L#ORRAJ 1.05
IF~~THEN REPLY @9 /* There are always troubles somewhere. Even in the most boring holes. */ EXTERN L#ORRAJ 1.06
IF~~THEN REPLY @10 /* Maybe I just don't care that much. I'm sorry, but I think we have better things to do than talk about such things. We could go investigate something, rather than talk about the odds of something big happening. */ EXTERN L#ORRAJ 1.03

CHAIN L#ORRAJ 1.05
@11 /* I just wonder how big the cyclone may be. It usually depends on the winds, and those here can be really strong. */
==L#ORRAJ @12 /* Come now. I suppose some things may require our attention. */
DO ~SetGlobal("L#OrraTalkHrothgar","GLOBAL",2)~ EXIT

CHAIN L#ORRAJ 1.06
@13 /* It seems you're not someone who appreciates tranquil places. Believe me, they have their value. They can help you gather your thoughts. */
==L#ORRAJ @14 /* Anyway, I suppose we should move on. Some things may require our attention, right? */
DO ~SetGlobal("L#OrraTalkHrothgar","GLOBAL",2)~ EXIT

CHAIN L#ORRAJ 1.03
@15 /* Of course. I am sorry for causing such a delay. */
DO ~SetGlobal("L#OrraTalkHrothgar","GLOBAL",2)~ EXIT

//2 (After avalanche)

CHAIN IF ~Global("L#OrraTalkPass","GLOBAL",3)~ THEN L#ORRAJ 2.00
@16 /* Gods... Kowakatta... Did you get any bruises...? I hope you didn't break any bones, did you? */
END
IF~~THEN REPLY @17 /* I think I was luckier than most... */ EXTERN L#ORRAJ 2.01
IF~~THEN REPLY @18 /* No. What about you? Are you feeling fine? */ EXTERN L#ORRAJ 2.02
IF~~THEN REPLY @19 /* That's none of your business, Orra. */ EXTERN L#ORRAJ 2.03

CHAIN L#ORRAJ 2.01
@20 /* I... I think you're right. We've made it, but they were less fortunate. */
EXTERN L#ORRAJ 2.04

CHAIN L#ORRAJ 2.02
@21 /* Physically, yes. Mentally... Let's just say I still can't believe what just happened... */
EXTERN L#ORRAJ 2.04

CHAIN L#ORRAJ 2.04
@22 /* ... */
==L#ORRAJ @23 /* I can't believe what just happened. We were there... and... everything got... wrong. */
==L#ORRAJ @24 /* I... */
==L#ORRAJ @25 /* I'm sorry, I think I'm still in shock. Let's... let's go. We'll talk again soon. */
DO ~SetGlobal("L#OrraTalkPass","GLOBAL",4)~ EXIT 

CHAIN L#ORRAJ 2.03
@26 /* Of course. I think I'm in shock, too... Let's just go. Let's leave this place... */
DO ~SetGlobal("L#OrraTalkPass","GLOBAL",4)~ EXIT

//3 (15 minutes after #2)

CHAIN IF ~Global("L#OrraTalks","GLOBAL",2)~ THEN L#ORRAJ 3.00
@27 /* I'm still thinking about Hrothgar. He... had this aura every hero has. I thought it would be his story. A tale of Hrothgar and his expedition. */
END
IF~~THEN REPLY @28 /* I know. I had the same feeling until... all of this happened. */ EXTERN L#ORRAJ 3.01
IF~~THEN REPLY @29 /* Stop remind me about Hrothgar. Maybe it was supposed to be his story, but... it's not. It's my story now. */ EXTERN L#ORRAJ 3.02

CHAIN L#ORRAJ 3.01
@30 /* Mhm... I... */
==L#ORRAJ @31 /* I must admit I've been asking myself if I heard him mentioning any family. They should know what happened. Maybe there was someone close to him, his heart... */
==L#ORRAJ @32 /* If there is someone, that person deserves to know. It's her or his right. */
END
IF~~THEN REPLY @33 /* Everyone will know what happened. Perhaps they've already heard about everything. */ EXTERN L#ORRAJ 3.03
IF~~THEN REPLY @34 /* I'm sorry Orra, but our job isn't looking for his friends or family to pass the news onto. That can be handled by someone else, we have a greater task that most can't handle. */ EXTERN L#ORRAJ 3.03
IF~~THEN REPLY @35 /* Orra, everyone dies at some point. It's just another day. */ EXTERN L#ORRAJ 3.04
IF~~THEN REPLY @36 /* What can I say, it's no longer his story. It's mine now. */ EXTERN L#ORRAJ 3.02

CHAIN L#ORRAJ 3.03
@37 /* Maybe you're right. I'll try to think less about this. There is much we can still do. We can investigate this unusual avalanche. Help people of Kuldahar. Find more information. */
EXTERN L#ORRAJ 3.05

CHAIN L#ORRAJ 3.04
@38 /* That's blunt, <PLAYER1>. */
EXTERN L#ORRAJ 3.05

CHAIN L#ORRAJ 3.02
@39 /* Maybe it's yours, but it doesn't mean you can ignore every other person that takes part in it, <PLAYER1>. */
EXTERN L#ORRAJ 3.05

CHAIN L#ORRAJ 3.05
@40 /* Anyway, there is something more. I've witnessed a similar situation before. People tend to forget about some sacrifices and I'd like you to remember that Hrothgar was there. Doing his best. */
END
IF~~THEN REPLY @41 /* Fine. */ EXTERN L#ORRAJ 3.06
IF~~THEN REPLY @42 /* People - not just me - will remember. I wouldn't be surprised if they named something after him. Perhaps that very route we took, once the snow is gone. */ EXTERN L#ORRAJ 3.07
IF~~THEN REPLY @43 /* I can't promise such things, Orra. */ EXTERN L#ORRAJ 3.08
IF~~THEN REPLY @44 /* I'd rather not discuss such things with you. */ EXTERN L#ORRAJ 3.08

CHAIN L#ORRAJ 3.06
@45 /* Thank you. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",3)~ EXIT

CHAIN L#ORRAJ 3.07
@46 /* That would be nice, indeed. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",3)~ EXIT

CHAIN L#ORRAJ 3.08
@47 /* Fine. Just forget we had this conversation, then. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",3)~ EXIT

//4 (30 minutes after #3)

CHAIN IF ~Global("L#OrraTalks","GLOBAL",5)~ THEN L#ORRAJ 4.00
@48 /* My father once told me: if you want to know someone better, start simple - with knowing that person's favorite food. Son'na kantan'na koto. */
==L#ORRAJ @49 /* What's yours, <PLAYER1>? */
END
IF~~THEN REPLY @50 /* Fish. I love eating fish. */ EXTERN L#ORRAJ 4.01
IF~~THEN REPLY @51 /* I love meat. Roasted. Smoked. Mmm. */ EXTERN L#ORRAJ 4.01
IF~~THEN REPLY @52 /* I have a sweet tooth. Cocoa. Marmelade. All kinds of pies. */ EXTERN L#ORRAJ 4.01
IF~~THEN REPLY @53 /* Soups. They can warm me up even on the coldest of days! */ EXTERN L#ORRAJ 4.01
IF~~THEN REPLY @54 /* Fruits. I would kill for some fresh fruits. */ EXTERN L#ORRAJ 4.01
IF~~THEN REPLY @55 /* You may laugh at me, but I love dumplings. */ EXTERN L#ORRAJ 4.01
IF~~THEN REPLY @56 /* Seriously? We don't have time to talk about favorite food, Orra. */ EXTERN L#ORRAJ 4.02

CHAIN L#ORRAJ 4.01
@57 /* Well, good to know! */
==L#ORRAJ @58 /* I miss this special onigiri my father would make me. It's like a... rice ball wrapped in nori, usually with something special in the very center of it. My father would fill it with umeboshi, a really tasty pickled plum. */
==L#ORRAJ @59 /* I suppose if someone asked me how my childhood was, I would say it tasted like that onigiri. */
==L#ORRAJ @60 /* And sometimes I miss it. You miss your home? */
END
IF~~THEN REPLY @61 /* Sometimes, but I always wanted to see different places, distant lands. */ EXTERN L#ORRAJ 4.03
IF~~THEN REPLY @62 /* No, not really. I always felt different from my family and everyone else. I just had to leave. */ EXTERN L#ORRAJ 4.03
IF~~THEN REPLY @63 /* Very much. I visit it once in a while. To catch up. See how it changes. And to see all the faces from my past. */ EXTERN L#ORRAJ 4.03
IF~~THEN REPLY @64 /* I try not to think about it. */ EXTERN L#ORRAJ 4.04
IF~~THEN REPLY @65 /* That's none of your business. */ EXTERN L#ORRAJ 4.02

CHAIN L#ORRAJ 4.03
@66 /* I hear you. Home is always associated with... all kinds of memories. Good ones. Bad ones. I suppose that's just how it is. */ 
EXTERN L#ORRAJ 4.05

CHAIN L#ORRAJ 4.04
@67 /* I'm sorry, I suppose that was a quite personal question. */
EXTERN L#ORRAJ 4.05

CHAIN L#ORRAJ 4.05
@68 /* Anyway, thank you for talking with me. Now I can say I learned something about you. Something that's not just about work. */
==L#ORRAJ @69 /* Perhaps we'll talk again soon. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",6)~ EXIT

CHAIN L#ORRAJ 4.02
@70 /* I see. Well, I'm sorry I bothered you then. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",6)~ EXIT

//5 (30 minutes after #3)

CHAIN IF ~Global("L#OrraTalks","GLOBAL",8)~ THEN L#ORRAJ 5.00
@71 /* Have you run from something before? Or maybe you're running from something right now? */
END
IF~~THEN REPLY @72 /* Well, sometimes I run from wolves. They have sharp teeth, you know. */ EXTERN L#ORRAJ 5.01
IF~~THEN REPLY @73 /* You mean like past? Well, I suppose everyone runs from something, right? To make his or her life better. */ EXTERN L#ORRAJ 5.02
IF~~THEN REPLY @74 /* No. No matter what, I always face things. Even if they are big and scary, it's better than playing cat and mouse with your problems. */ EXTERN L#ORRAJ 5.03
IF~~THEN REPLY @75 /* That's none of your business! */ EXTERN L#ORRAJ 5.04

CHAIN L#ORRAJ 5.01
@76 /* Heh, well, that's not exactly what I meant, but... I'm glad you're able to outrun them! That must be quite an achievement. */
EXTERN L#ORRAJ 5.05

CHAIN L#ORRAJ 5.02
@77 /* I never thought about it that way, but maybe that's true. */
EXTERN L#ORRAJ 5.05

CHAIN L#ORRAJ 5.03
@78 /* You must be brave and strong, then. I always thought I was brave myself, but maybe that's not always true. */
EXTERN L#ORRAJ 5.05

CHAIN L#ORRAJ 5.05
@79 /* You see, I'm running from something. And I am aware of that. It was something that made me think of my home differently. It made me feel... I just don't want to be part of it anymore. And I'm not going to lie to myself that it's not running away, that it's just writing my own book or anything like that. I know what I am doing and why I'm doing this. */
==L#ORRAJ @80 /* I was wondering if others go through a similar experience. That's why I asked. I hope it wasn't too intrusive. */
END
IF~~THEN REPLY @81 /* No, it's fine. */ EXTERN L#ORRAJ 5.06
IF~~THEN REPLY @82 /* Perhaps a bit. */ EXTERN L#ORRAJ 5.07

CHAIN L#ORRAJ 5.06
@83 /* I'm glad to hear that. */
END
IF~~THEN REPLY @84 /* Do you want to tell me what exactly are you running from, then? */ EXTERN L#ORRAJ 5.08
IF~~THEN REPLY @85 /* ...but you should know I'm not a fan of having such personal discussions. Your past is yours only. Just like my past is something that I would prefer to keep for myself. */ EXTERN L#ORRAJ 5.09

CHAIN L#ORRAJ 5.07
@86 /* I see. I'm sorry if I made you feel uncomfortable. */
END
IF~~THEN REPLY @87 /* It's fine. Do you want to tell me exactly what you are running from? */ EXTERN L#ORRAJ 5.08
IF~~THEN REPLY @88 /*  Mhm. You should know I'm not a fan of having such personal discussions. Your past is your only. Just like my past is something that I would prefer to keep for myself. */ EXTERN L#ORRAJ 5.09

CHAIN L#ORRAJ 5.08
@89 /* I'm not sure if I'm ready to tell you yet. The fact I know what I'm doing... doesn't make it easier to talk about these matters. */
==L#ORRAJ @90 /* I think I do trust you, but it's about me and memories that don't make me happier. But I'll tell you when I'm ready. I can tell you that. Does that sound fair? */
END
IF~~THEN REPLY @91 /* It does. */ EXTERN L#ORRAJ 5.10
IF~~THEN REPLY @92 /* On second thought, those are your personal issues. I want nothing to do with them. It would be best. */ EXTERN L#ORRAJ 5.09
IF~~THEN REPLY @93 /* Somehow it doesn't. You mentioned something, asked some... cryptic questions. And now you expect me to stay calm and wait. */ EXTERN L#ORRAJ 5.11

CHAIN L#ORRAJ 5.10
@94 /* Good. That's... good. */
EXTERN L#ORRAJ 5.12

CHAIN L#ORRAJ 5.11
@95 /* I am sorry, but you will need to wait anyway. I understand your point of view, but I'm not ready to tell you everything. */
EXTERN L#ORRAJ 5.12

CHAIN L#ORRAJ 5.12
@96 /* Talking to you was quite refreshing, but I suppose we should get back to work. */
==L#ORRAJ @97 /* Come. Let's get going. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",9)~ EXIT

CHAIN L#ORRAJ 5.09
@98 /* Perhaps your right and that will be best. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",9)~ EXIT

CHAIN L#ORRAJ 5.04
@99 /* I suppose I shouldn't have bothered you. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",9) SetGlobal("L#OrraFriendshipActive","GLOBAL",3)~ EXIT

//6 (45 minutes after #5)

CHAIN IF ~Global("L#OrraTalks","GLOBAL",11)~ THEN L#ORRAJ 6.00
@100 /* Excuse me, <PLAYER1>. Could you please share some of your water with me? One of the beasts torn my waterskin. Watashi wa totemo nodo ga kawaite imasu... */
END
IF~~THEN REPLY @101 /* Of course. Here, I have a spare one. It's smaller, but luckily for us, we're not on the Anauroch desert. */ EXTERN L#ORRAJ 6.01
IF~~THEN REPLY @102 /* Eh, fine. Just don't drink everything, I'm thirsty as well. */ EXTERN L#ORRAJ 6.01
IF~~THEN REPLY @103 /* Sorry, but no. */ EXTERN L#ORRAJ 6.02
IF~~THEN REPLY @104 /* No. I don't share my water with anyone. It's disgusting. */ EXTERN L#ORRAJ 6.02

CHAIN L#ORRAJ 6.01
@45 /* Thank you. */
==L#ORRAJ @105 /* The more I work with you, <PLAYER1>, the more I am convinced that this was a good idea to join forces. You aren't someone who would stay in one place and wait. You take an active role in reshaping these lands. While I feel being calm and cool-headed is a must in this kind of work, change is just as needed. Somehow, when I'm working with you, I feel comfortable. Surprisingly tranquil. */
END
IF~~THEN REPLY @106 /* Changes can be... very dynamic. Sometimes even chaotic. */ EXTERN L#ORRAJ 6.03
IF~~THEN REPLY @107 /* Sometimes changes can also be calm. It's not always about a revolution, Orra. */ EXTERN L#ORRAJ 6.03
IF~~THEN REPLY @108 /* I don't care. We need to go. Really. */ EXTERN L#ORRAJ 6.02
IF~~THEN REPLY @109 /* Whatever... */ EXTERN L#ORRAJ 6.02

CHAIN L#ORRAJ 6.03
@110 /* True. */
==L#ORRAJ @111 /* Change can make life better. Healthier. */
==L#ORRAJ @112 /* Anyway, I suppose we should move on. */
END
IF~~THEN REPLY @113 /* Of course. Let's go. */ EXTERN L#ORRAJ 6.04
IF~~THEN REPLY @114 /* If everything fine, Orra? */ EXTERN L#ORRAJ 6.05

CHAIN L#ORRAJ 6.02
@115 /* I suppose you'd rather walk in silence, hmm? Fine. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",12)  SetGlobal("L#OrraFriendshipActive","GLOBAL",3)~ EXIT

CHAIN L#ORRAJ 6.04
@116 /* Yes. Thank you. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",12)~ EXIT

CHAIN L#ORRAJ 6.05
@117 /* Yes, everything is fine. Let's just move on. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",12)~ EXIT

//7 (30 minutes after #6)

CHAIN IF ~Global("L#OrraTalks","GLOBAL",14)~ THEN L#ORRAJ 7.00
@118 /* I think I'm ready to tell you what I'm running from. You deserve to know. */
END
IF~~THEN REPLY @119 /* Only if you feel you're ready. */ EXTERN L#ORRAJ 7.01
IF~~THEN REPLY @120 /* You need to decide if sharing your past is what you want to do. I'm not going to tell you what to do. */ EXTERN L#ORRAJ 7.01
IF~~THEN REPLY @121 /* That is your personal thing and I'm not really comfortable with listening about it. */ EXTERN L#ORRAJ 7.02
IF~~THEN REPLY @122 /* Maybe, but I don't want to hear it. Stop causing all those delays, Orra. */ EXTERN L#ORRAJ 7.02

CHAIN L#ORRAJ 7.01
@123 /* I trust you and I feel we've known each other for a while already and the more we know about each other, the better we can understand our motivations. Besides, I consider you a friend. */
==L#ORRAJ @124 /* You see... My parents loved each other. They also loved me and my older brother. But love is not always enough. Mother and father fought over those little things like cooking, providing food, work, or even ways they talked to each other. On one hand, they loved each other, but on the other... they wouldn't always understand their needs or rules they set for themselves. */
==L#ORRAJ @125 /* My mother... she got so angry over some silly thing... and she pushed my father. He broke his wrist. My mother would apologize, but then... it would happen again. They would fight. They would talk and try to be nice to each other... but somehow that wasn't working. */
==L#ORRAJ @126 /* It was too damn hard to see them loving and hating each other at the same time. So I left. Sometimes I wonder if they are doing fine, but on the other hand, I believe it's something between them and I shouldn't torture myself over their problems. */
END
IF~~THEN REPLY @127 /* So it's the family problem you're running from? */ EXTERN L#ORRAJ 7.03
IF~~THEN REPLY @128 /* That's your personal problem, I don't want to know anything more about it. */ EXTERN L#ORRAJ 7.02
IF~~THEN REPLY @129 /* I thought someone is looking for you, but it looks like... it's something quite different. */ EXTERN L#ORRAJ 7.03

CHAIN L#ORRAJ 7.03
@130 /* Mhm. */
==L#ORRAJ @131 /* This whole situation made me want peace. That's why I picked Easthaven. It's not a busy place, there are people, but it's not a huge city with lots of tangled biographies, complicated families. Things may get tangled in places like Easthaven, Targos, Kuldahar, but... there are fewer of those stories because there are fewer people. */
==L#ORRAJ @132 /* Eh, you must think I'm somehow... troubled. */
END
IF~~THEN REPLY @133 /* Nah. It's not like it's something unique. I think it's good you chose to live your own life, take a new perspective, and focus on your goals. */ EXTERN L#ORRAJ 7.04
IF~~THEN REPLY @134 /* Well, I'm just surprised you left your family like that, hoping they will solve those issues on their own. Family members should help each other. */ EXTERN L#ORRAJ 7.05
IF~~THEN REPLY @135 /* Do you think I had a normal life. I've seen many things. And my family - it was never easy. That's how families are. Hard. Complex. Tangled. And quite often annoying. */ EXTERN L#ORRAJ 7.06
IF~~THEN REPLY @136 /* Whatever. It's not something I want to discuss. This whole situation is making me feel uncomfortable. */ EXTERN L#ORRAJ 7.02

CHAIN L#ORRAJ 7.04
@137 /* Mhm. It wasn't easy. And it's not like I left without talking to them, but... it was just hard, you know. */
EXTERN L#ORRAJ 7.07

CHAIN L#ORRAJ 7.05
@138 /* I tried to help! But no matter what I tried, my effort would make no difference. That's why I decided it's beyond me. I hoped I could make it all work, but... it was their relationship. It was hard to look as it was fading, but... it was they who should try and make it better. */
EXTERN L#ORRAJ 7.07

CHAIN L#ORRAJ 7.06
@139 /* Really? It's... somehow comforting. Not because you had your own dose of a hard time, but... it's good to know there are more people like me. Like us. Being alone in the dark isn't really easy. */
EXTERN L#ORRAJ 7.07

CHAIN L#ORRAJ 7.07
@140 /* Thank you for listening, <PLAYER1>. It means a lot to me. */ 
==L#ORRAJ @141 /* Perhaps we'll continue next time, though. I think I need a moment to take a breath. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",15)~ EXIT

CHAIN L#ORRAJ 7.02
@142 /* I never meant to make you feel uncomfortable. Come then, let's go. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",15) SetGlobal("L#OrraFriendshipActive","GLOBAL",3)~ EXIT

//8 (30 minutes after #7)

CHAIN IF ~Global("L#OrraTalks","GLOBAL",17)~ THEN L#ORRAJ 8.00
@143 /* ...mizu to iki o arigatou. */
END
IF~~THEN REPLY @144 /* Excuse me? */ EXTERN L#ORRAJ 8.01
IF~~THEN REPLY @145 /* I'm not sure what are you saying, Orra, but be quiet. I can't focus. */ EXTERN L#ORRAJ 8.02

CHAIN L#ORRAJ 8.01
@146 /* You heard that? I was thanking spirits for water and calm breath. */
==L#ORRAJ @147 /* I suppose we never talked about my faith. */
END
IF~~THEN REPLY @148 /* What god do you serve? */ EXTERN L#ORRAJ 8.03
IF~~THEN REPLY @149 /* I don't care. Pray, if you must, but quietly, please! */ EXTERN L#ORRAJ 8.02

CHAIN L#ORRAJ 8.03
@150 /* None of the gods known to these lands and people. I serve Hanshakami, one of The Eight Million Gods, a powerful deity of reflections. Hanshakami was praised by most men and women in the region I come from. We would organize these beautiful festivals to show our devotion. We would make all kinds of mirrors. Big and smalls. We would reflect the world using them. */
==L#ORRAJ @151 /* My friend Hanami would make these hard candies that would look like small red, round mirrors. They would taste of cherry and tea. I can still remember how much joy those festivals would bring to the community, to all men, women, children, and the elders. */
==L#ORRAJ @152 /* It would be divine. Even my mother would join the festivity and while it was all unusual to her, as she served Sehanine Moonbow, I think she enjoyed it and she was always welcome. People liked her and treated her well. They wanted her to feel at home. */
==L#ORRAJ @153 /* I must say I miss Hanami and I miss those festivals. */
END
IF~~THEN REPLY @154 /* Do you think you will visit your friend at some point? */ EXTERN L#ORRAJ 8.04
IF~~THEN REPLY @155 /* Do you think you will visit your family at some point? */ EXTERN L#ORRAJ 8.05
IF~~THEN REPLY @156 /* At least you can cherish those memories. They are a treasure even Shadow Thieves won't be able to steal. */ EXTERN L#ORRAJ 8.06
IF~~THEN REPLY @157 /* You know, I think I'm done talking about this. We should move on. */ EXTERN L#ORRAJ 8.02

CHAIN L#ORRAJ 8.04
@158 /* Maybe. I really miss her. */
EXTERN L#ORRAJ 8.07

CHAIN L#ORRAJ 8.05
@159 /* It's... a hard question. I'm not sure. I'd like to see them, but I'm not sure What reality I would need to witness. A picture of my parents, together, happy. Or perhaps I would see them apart. Perhaps they're opposite sides of a river. */
==L#ORRAJ @160 /* I don't know... */
EXTERN L#ORRAJ 8.07

CHAIN L#ORRAJ 8.06
@4 /* That's true. */
EXTERN L#ORRAJ 8.07

CHAIN L#ORRAJ 8.07
@161 /* Well, it was really nice to have this chat with you, but... I think we should move on now, right? Come! We should be going. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",18)~ EXIT

CHAIN L#ORRAJ 8.02
@162 /* I suppose I shouldn't take any more of your time. Excuse me. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",18) SetGlobal("L#OrraFriendshipActive","GLOBAL",3)~ EXIT

//9 (30 minutes after #8; Hanshakami and mother being fine with her praising spirit)

CHAIN IF ~Global("L#OrraTalks","GLOBAL",20)~ THEN L#ORRAJ 9.00
@163 /* I must admit I was quite surprised by my mother's reaction when she found out that I attend the Hanshakami shrine regularly. */
END
IF~~THEN REPLY @164 /* Was she somehow disappointed? */ EXTERN L#ORRAJ 9.01
IF~~THEN REPLY @165 /* Was she supportive in that matter? Did she encourage you to take the path of a priestess? */ EXTERN L#ORRAJ 9.02
IF~~THEN REPLY @166 /* I don't really care about this, you know. */ EXTERN L#ORRAJ 9.03

CHAIN L#ORRAJ 9.01
@167 /* No. It was the other way round. */
EXTERN L#ORRAJ 9.04

CHAIN L#ORRAJ 9.02
@168 /* In a way, yes. */
EXTERN L#ORRAJ 9.04

CHAIN L#ORRAJ 9.04
@169 /* I wasn't sure if that's the path I'd like to take and... she served Sehanine, so I thought she would prefer me to follow her footsteps and learn more about the elven pantheon. And while she told me about it, she encouraged me to keep loyal to Hanshakami and it wasn't exactly what I thought would happen. */
==L#ORRAJ @170 /* She was happy that there was something I believed and someone I was devoted to. She told me that sometime later when I was older. */
END
IF~~THEN REPLY @171 /* What about your father? */ EXTERN L#ORRAJ 9.05
IF~~THEN REPLY @172 /* It's weird listening to your personal stories. I think it would be best if we move on. */ EXTERN L#ORRAJ 9.03

CHAIN L#ORRAJ 9.05
@173 /* He always wanted me to try things out, find my own accent in this world, that's how he would call it. That's why I could not understand how people with similar opinions and... */
==L#ORRAJ @22 /* ... */
==L#ORRAJ @174 /* ...nevermind. I wasn't supposed to talk about this today. I don't feel like it. Sorry. */
==L#ORRAJ @175 /* Anyway, I am grateful that I would keep going there. Those visits to the shrine shaped me. Made me a strong woman. Not someone easy to ignore. I think of myself as someone persistent. */
==L#ORRAJ @22 /* ... */
==L#ORRAJ @176 /* It's nice to think of Hanshakami, Hanami, and the road to the shrine. Good old days. */
==L#ORRAJ @177 /* But I suppose we can't spend our whole life on remembering things! We need to make some new memories to cherish in a year or two. Should we move on? */
END
IF~~THEN REPLY @178 /* Yes, let's go. */ EXTERN L#ORRAJ 9.06
IF~~THEN REPLY @179 /* Mmm. If that's what you want, then yes. We can move on. */ EXTERN L#ORRAJ 9.06

CHAIN L#ORRAJ 9.06
@180 /* Yes. My foot is getting numb! I may need to walk it off. Come! */
DO ~SetGlobal("L#OrraTalks","GLOBAL",21)~ EXIT

CHAIN L#ORRAJ 9.03
@181 /* I understand the allusion you just made. I won't trouble you anymore. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",21) SetGlobal("L#OrraFriendshipActive","GLOBAL",3)~ EXIT 

//10 (30 minutes after #9; I expected them to be worse parents since they weren't good for each other)

CHAIN IF ~Global("L#OrraTalks","GLOBAL",23)~ THEN L#ORRAJ 10.00
@182 /* You know what was the hardest part of my parents' problems? */
END
IF~~THEN REPLY @183 /* Tell me. */ EXTERN L#ORRAJ 10.01
IF~~THEN REPLY @184 /* That's none of my business. */ EXTERN L#ORRAJ 10.02

CHAIN L#ORRAJ 10.01
@185 /* On one hand, they would scream and hurt each other. On the second hand, they were really supportive and they both loved me, encouraged me to try new things. That made it... weird! I was both angry and thankful and I just couldn't deal with that. */
END
IF~~THEN REPLY @186 /* I can imagine. It must have been like living in two different worlds at the same time. */ EXTERN L#ORRAJ 10.03
IF~~THEN REPLY @187 /* I'm not sure I can even imagine that. It sounds really unhealthy. And you were still a kid. */ EXTERN L#ORRAJ 10.03
IF~~THEN REPLY @188 /* I don't want to hear another thing about all of this, really. It's just sick. Keep such stories for yourself, Orra. */ EXTERN L#ORRAJ 10.02
IF~~THEN REPLY @189 /* It doesn't sound really hard. Perhaps you are too serious about it. */ EXTERN L#ORRAJ 10.03

CHAIN L#ORRAJ 10.03
@190 /* It was all... complicated. */
==L#ORRAJ @191 /* Too complicated for a growing person. */
==L#ORRAJ @192 /* Enought about me. Tell me, do you think of your childhood with fondness or...? */
END
IF~~THEN REPLY @193 /* Yes, it was pretty nice. I think it was a good childhood. */ EXTERN L#ORRAJ 10.04
IF~~THEN REPLY @194 /* It was a bit boring, to be honest. */ EXTERN L#ORRAJ 10.05
IF~~THEN REPLY @195 /* I had to pretend to be someone I wasn't so... not really. */ EXTERN L#ORRAJ 10.05
IF~~THEN REPLY @196 /* Hah, sometimes I wish I were still a kid. Everything was so much easier back then! */ EXTERN L#ORRAJ 10.04
IF~~THEN REPLY @197 /* I'm not sure. I would say it was quite... neutral. Normal. */ EXTERN L#ORRAJ 10.06
IF~~THEN REPLY @65 /* That's none of your business. */ EXTERN L#ORRAJ 10.02

CHAIN L#ORRAJ 10.04
@198 /* I'm happy for you! I truly am. */
EXTERN L#ORRAJ 10.07

CHAIN L#ORRAJ 10.05
@199 /* I'm... sorry to hear that. */
EXTERN L#ORRAJ 10.07

CHAIN L#ORRAJ 10.06
@200 /* I see. Well, I suppose it could be worse, right? */
EXTERN L#ORRAJ 10.07

CHAIN L#ORRAJ 10.07
@201 /* It was nice to talk, <PLAYER1>. I appreciate these chit-chats of ours. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",24)~ EXIT

CHAIN L#ORRAJ 10.02
@130 /* Mhm. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",24) SetGlobal("L#OrraFriendshipActive","GLOBAL",3)~ EXIT

//11 (30 minutes after #10; is it ok not to feel the need of becoming a parent?)

CHAIN IF ~Global("L#OrraTalks","GLOBAL",26)~ THEN L#ORRAJ 11.00
@202 /* I have a weird question, <PLAYER1>. Do you think everyone has to become a parent? Watashi wa kangaete ita... */
END
IF~~THEN REPLY @203 /* No, I don't think everyone has to feel that calling. */ EXTERN L#ORRAJ 11.01
IF~~THEN REPLY @204 /* Isn't that natural, that at some point you'd want to have kids? */ EXTERN L#ORRAJ 11.02
IF~~THEN REPLY @205 /* I'm not sure if I should be the one to tell people what they should or shouldn't want. */ EXTERN L#ORRAJ 11.03
IF~~THEN REPLY @206 /* Please, just... give me a break, will you? */ EXTERN L#ORRAJ 11.04

CHAIN L#ORRAJ 11.01
@207 /* Mhm. I'm happy to hear that. */
EXTERN L#ORRAJ 11.05

CHAIN L#ORRAJ 11.02
@208 /* I'm no longer sure. */
EXTERN L#ORRAJ 11.05

CHAIN L#ORRAJ 11.03
@209 /* That's... not exactly what I meant, I was wondering if... not having children is... fine for others. But now, when I said it... it sounds kinda stupid. It's ME who should decide what I want. */
EXTERN L#ORRAJ 11.05

CHAIN L#ORRAJ 11.05
@210 /* We've been talking about childhood and parents and other matters and that made me want to admit to someone that I don't want to become a parent. I just don't feel it. I'm not afraid to be one, don't get me wrong. Challenges are thrilling and interesting, it's something else, though. */
==L#ORRAJ @211 /* I don't feel I need what most consider natural. I want to change this world differently, not by being a wife or a mother. I'm not even sure if I ever loved anyone that way. I had friends, I cared about them, maybe I loved them, but not... in a romantic sense. I care about our goals, about you and I don't want anything bad to happen to anyone who's trying to be a good person. */
==L#ORRAJ @212 /* But romantic love, parenthood... even sex. Sorry, to mention it, but... I don't feel it. */
==L#ORRAJ @213 /* I... once even hears a sage that mentioned I am... hiseiai. One does not feel this... need. I said that he was wrong, but... he wasn't. */
END
IF~~THEN REPLY @214 /* You said it's not about what you saw before, so maybe it's just the way you are. I don't think there's anything wrong with it. We all have all kinds of needs. Why should it be different with closeness, love, and sex? You don't want it, so don't do it. You are a skilled woman, so you focus on your true calling. */ EXTERN L#ORRAJ 11.06
IF~~THEN REPLY @215 /* I'm not sure I believe it has nothing to do with what you've seen... but I don't want to analyze you. What I can advise you: be who you feel you are. You change your mind at some point? Good. You don't? Also good. No one should be bothered by what you do with your own life. */ EXTERN L#ORRAJ 11.07
IF~~THEN REPLY @216 /* I'm not sure I can relate to that in any way. Sex is nice. Love and parenthood... many think it's our ultimate goal. And... I may be one of those people. */ EXTERN L#ORRAJ 11.08
IF~~THEN REPLY @217 /* Look, none of this is my business, so... let's just keep walking. */ EXTERN L#ORRAJ 11.04

CHAIN L#ORRAJ 11.06
@218 /* Thank you. That's what I thought but I wanted to know if you agree. That makes me feel even better. */
EXTERN L#ORRAJ 11.09

CHAIN L#ORRAJ 11.07
@219 /* My parents hurt each other, but not me. They were a good mother and a caring father, so it's not them. I think... I was like that even before their major fight. I was always interested in other things. But you're right - people shouldn't be bothered by who I am and what I feel. */
EXTERN L#ORRAJ 11.09

CHAIN L#ORRAJ 11.08
@220 /* I see. Well... I suppose we are different, then, but... that's good, isn't it? I don't think love and kids are my ultimate goal. Those are personal things, I just wanted to tell someone how I feel. And you felt like the right person. */
EXTERN L#ORRAJ 11.09

CHAIN L#ORRAJ 11.09
@22 /* ... */
==L#ORRAJ @221 /* You know, I don't expect you to agree or disagree with things I say, but... externalizing those thoughts feels refreshing. And I consider you a friend. A good one. Trustworthy. That's why I feel I can talk to you about such things. */
==L#ORRAJ @222 /* And for that I thank you. */
END
IF~~THEN REPLY @223 /* Hey, I like you. And there's nothing to thank me for. I'm just being myself when I talk to you. */ EXTERN L#ORRAJ 11.10
IF~~THEN REPLY @224 /* Heh. You're welcome, Orra. You can talk to me whenever you want to. */ EXTERN L#ORRAJ 11.10
IF~~THEN REPLY @225 /* To be honest, it's all making me quite uncomfortable, Orra. I believe we should limit the time we spend on talking. */ EXTERN L#ORRAJ 11.04
IF~~THEN REPLY @226 /* This is ridiculous. Ugh, you're way too... sentimental. I'm not even sure if that's the word, it's just... ugh. */ EXTERN L#ORRAJ 11.04

CHAIN L#ORRAJ 11.10
@227 /* That's a really nice thing to say. */
==L#ORRAJ @228 /* Anyway, I suppose we should move on, right? Thank you for listening to me. Again. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",27)~ EXIT

CHAIN L#ORRAJ 11.04
@229 /* ...I won't bother you again. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",27) SetGlobal("L#OrraFriendshipActive","GLOBAL",3)~ EXIT

//12 (30 minutes after #11; more than #11 - I think I have other goals than most: I want to build something with my own hands - home or a shrine)

CHAIN IF ~Global("L#OrraTalks","GLOBAL",29)~ THEN L#ORRAJ 12.00
@230 /* Hey! I think I realized what my calling may be. Our last talk made me think about this and... */
==L#ORRAJ @231 /* I think I would build something when all of this is over. Perhaps a shrine of Hanshakami. I want to create something... a place where people can hide from the rain or where they can contemplate. */
==L#ORRAJ @232 /* And I've always been good with nails and hammers. */
END
IF~~THEN REPLY @233 /* Sounds like a nice idea. */ EXTERN L#ORRAJ 12.01
IF~~THEN REPLY @234 /* Why would you build such a shrine here, that far away from Kozakura? */ EXTERN L#ORRAJ 12.02
IF~~THEN REPLY @235 /* Whatever. Don't slow us down now. We don't have time for this. */ EXTERN L#ORRAJ 12.03

CHAIN L#ORRAJ 12.01
@236 /* Mhm. That's what I thought. */
EXTERN L#ORRAJ 12.04

CHAIN L#ORRAJ 12.02
@237 /* To show people elements of my own culture and a place for people to hide from whatever they running from. Rain. Goblins. Too much attention. This shrine can be many things. */
EXTERN L#ORRAJ 12.04

CHAIN L#ORRAJ 12.04
@238 /* Anyway, I feel that's what I should do. That can give me a purpose and a chance to feel that I'm doing the right thing. */
==L#ORRAJ @239 /* And perhaps it's going to be a building I can be proud of. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",30)~ EXIT

CHAIN L#ORRAJ 12.03
@41 /* Fine. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",30) SetGlobal("L#OrraFriendshipActive","GLOBAL",3)~ EXIT

//13 (30 minutes after #12; PLAYER1 thanked for being fine with who Orra is)

CHAIN IF ~Global("L#OrraTalks","GLOBAL",32)~ THEN L#ORRAJ 13.00
@240 /* I'd like to say that I appreciate every talk we had. You inspired me to see things in a different light, <PLAYER1>. Watashi wa kansha shite imasu. */
END
IF~~THEN REPLY @241 /* Isn't that what friends do? */ EXTERN L#ORRAJ 13.01
IF~~THEN REPLY @242 /* That was my duty as a leader of this group. */ EXTERN L#ORRAJ 13.02
IF~~THEN REPLY @243 /* Eh, don't make it even weirder and uncomfortable than it already is, hmm, Orra? */ EXTERN L#ORRAJ 13.03

CHAIN L#ORRAJ 13.01
@244 /* I suppose so, yes. */
==L#ORRAJ @245 /* And I can call myself your friend, <PLAYER1>. It's an honor. */
END
IF~~THEN REPLY @246 /* Hah! Well... yeah, it is! */ EXTERN L#ORRAJ 13.04
IF~~THEN REPLY @247 /* I would say it's not unusual for people to bond over time, appreciate those we worth with. */ EXTERN L#ORRAJ 13.05
IF~~THEN REPLY @248 /* Eh, you're making me feel uncomfortable. You know, I think we should limit our talks. It's getting too weird. */ EXTERN L#ORRAJ 13.03

CHAIN L#ORRAJ 13.04
@249 /* Haha! Well, your highness, you are a fair <PRO_MANWOMAN> after all! And a splendid companion. */
EXTERN L#ORRAJ 13.06

CHAIN L#ORRAJ 13.05
@250 /* You're right again. */
EXTERN L#ORRAJ 13.06

CHAIN L#ORRAJ 13.06
@251 /* You know what? I can't wait to overcome more obstacles with you next to me. Even if we were to face some lich-king, I believe we could do it. Together. */
END
IF~~THEN REPLY @252 /* Oh, that would be epic. And yes, you're right. We can get through anything. We're not new to this kind of work. */ EXTERN L#ORRAJ 13.07
IF~~THEN REPLY @253 /* Heh, well, enough of that sweet time and let's do some actual work! Come. */ EXTERN L#ORRAJ 13.08
IF~~THEN REPLY @254 /* You know what, you're making it too weird. I'm not sure I need another friend. I need someone I can depend on. */ EXTERN L#ORRAJ 13.03

CHAIN L#ORRAJ 13.07
@110 /* True. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",33)~ EXIT

CHAIN L#ORRAJ 13.08
@255 /* I'm right behind you. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",33)~ EXIT

CHAIN L#ORRAJ 13.03
@256 /* Of course... I understand. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",33) SetGlobal("L#OrraFriendshipActive","GLOBAL",3)~ EXIT

CHAIN L#ORRAJ 13.02
@257 /* I thought it was something more than leader-underling relation. Perhaps I was wrong. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",33) SetGlobal("L#OrraFriendshipActive","GLOBAL",3)~ EXIT

//14 (30 minutes after #13; Perhaps I will visit my parents, without feeling that I am responsible for anything between them, no need to fix things anymore)

CHAIN IF ~Global("L#OrraTalks","GLOBAL",35)~ THEN L#ORRAJ 14.00
@258 /* I've decided that once that all of this is finished, I will visit my parents. But not feeling responsible for what I will see or without a will to fix things for them. Not anymore. */
END
IF~~THEN REPLY @259 /* How you made that choice? */ EXTERN L#ORRAJ 14.01
IF~~THEN REPLY @260 /* It's not my business what you do once our adventure is over. */ EXTERN L#ORRAJ 14.02

CHAIN L#ORRAJ 14.01
@261 /* As I told you, I want to build a shrine. And perhaps something more. A house, maybe. We'll see. But I can't do that without a solid base. That's why I need to clear the space of some rocks, obstacles, and old memories. */
==L#ORRAJ @262 /* I can't build a fine constructions on a terrain that's not prepared for it. */
END
IF~~THEN REPLY @263 /* I understand. */ EXTERN L#ORRAJ 14.03
IF~~THEN REPLY @264 /* That's smart of you. */ EXTERN L#ORRAJ 14.04
IF~~THEN REPLY @265 /* Don't you think it will be mostly like opening old wounds? */ EXTERN L#ORRAJ 14.05

CHAIN L#ORRAJ 14.03
@266 /* What else can I do but smile at you and those words? */
EXTERN L#ORRAJ 14.06

CHAIN L#ORRAJ 14.04
@45 /* Thank you. */
EXTERN L#ORRAJ 14.06

CHAIN L#ORRAJ 14.05
@267 /* No, I don't think so. I really need to end that chapter of my life. And I need to do it peacefully. And with dignity and understanding of different perspectives. */
==L#ORRAJ @268 /* I understood that thanks to our talks. I wanted you to know. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",36) SetGlobal("L#OrraFriendshipActive","GLOBAL",2)~ EXIT

CHAIN L#ORRAJ 14.06
@269 /* (nods) If I became more understanding, then it's also because of the talks we had. */
DO ~SetGlobal("L#OrraTalks","GLOBAL",36) SetGlobal("L#OrraFriendshipActive","GLOBAL",2)~ EXIT

CHAIN L#ORRAJ 14.02
@270 /* Mhm... */
DO ~SetGlobal("L#OrraTalks","GLOBAL",36) SetGlobal("L#OrraFriendshipActive","GLOBAL",3)~ EXIT

//POMAB

CHAIN IF ~Global("L#OrraPomab","GLOBAL",1)~ THEN L#ORRAJ POMAB.00
@271 /* Oh... it's this place. The owner of this place is a pompous doofus. If you need my shield, you're welcome to use it. Perhaps to fence him off when he starts his egoic speech. */
DO ~SetGlobal("L#OrraPomab","GLOBAL",2)~ EXIT

//Kuldahar temple

CHAIN IF ~Global("L#OrraKulTemple","GLOBAL",1)~ THEN L#ORRAJ KULTEM.00
@272 /* I like how this temple joins human architecture and natural stone and roots. It feels as if they embraced this place. */
==L#ORRAJ @273 /* I like it more than the monumental temple in Easthaven. This one feels more humble yet still... divine. In its unique way. */
END
IF~~THEN REPLY @274 /* They are different and I believe they also have culturally different purposes. */ EXTERN L#ORRAJ KULTEM.01
IF~~THEN REPLY @275 /* I actually prefer the one in Easthaven. This one here smells of mud and... I wouldn't be surprised if this one had fungus on the walls. */ EXTERN L#ORRAJ KULTEM.02
IF~~THEN REPLY @276 /* I think I like this one better, yes. I'm not yet sure if for the same reasons, but this one feels nicer. */ EXTERN L#ORRAJ KULTEM.02
IF~~THEN REPLY @277 /* We don't have time for this. Let's move on. */ EXTERN L#ORRAJ KULTEM.03

CHAIN L#ORRAJ KULTEM.01
@278 /* You're right. I remember the one in Easthaven holds some interesting history inside. */
EXTERN L#ORRAJ KULTEM.04

CHAIN L#ORRAJ KULTEM.02
@279 /* Well, it may be a matter of taste or... what we find architecturally appealing. */
EXTERN L#ORRAJ KULTEM.04

CHAIN L#ORRAJ KULTEM.04
@280 /* Perhaps this one reminds me of a place I've seen back in Kozakura. */
==L#ORRAJ @281 /* It's not unusual to like places that feel familiar, right? */
END
IF~~THEN REPLY @282 /* I suppose it depends on the memories associated with those places. */ EXTERN L#ORRAJ KULTEM.05
IF~~THEN REPLY @283 /* It's quite normal and I'm not sure what there is to ponder, Orra. */ EXTERN L#ORRAJ KULTEM.06
IF~~THEN REPLY @284 /* Whatever. We should be going. */ EXTERN L#ORRAJ KULTEM.03

CHAIN L#ORRAJ KULTEM.05
@285 /* I guess you're right. */
==L#ORRAJ @286 /* Come now. Let's get going. */ 
DO ~SetGlobal("L#OrraKulTemple","GLOBAL",2)~ EXIT

CHAIN L#ORRAJ KULTEM.06
@287 /* Perhaps you're right. */
==L#ORRAJ @288 /* Let's go. I'm right behind you. */
DO ~SetGlobal("L#OrraKulTemple","GLOBAL",2)~ EXIT

CHAIN L#ORRAJ KULTEM.03
@289 /* Right. */
DO ~SetGlobal("L#OrraKulTemple","GLOBAL",2)~ EXIT

//Lysan Dead

CHAIN IF ~Global("L#OrraLysan","GLOBAL",1)~ THEN L#ORRAJ LYSAN.00
@290 /* She's was so cold. She felt as if she was carved from ice. */
==L#ORRAJ @291 /* ...but even though I am unsure if she deserved to die. But I suppose we had no other choice. */
DO ~SetGlobal("L#OrraLysan","GLOBAL",2)~ EXIT

//Transition Area

CHAIN IF ~Global("L#OrraTransitionArea","GLOBAL",1)~ THEN L#ORRAJ TRANSITIONAR.00
@292 /* That may be the exit. It would be nice to leave this place. We should end our work here as soon as possible and finally leave this cold place for good. */
END
IF~~THEN REPLY @293 /* You're right. I'm surprised the blood in our veins is still running, heh. */ EXTERN L#ORRAJ TRANSITIONAR.01
IF~~THEN REPLY @294 /* I'm afraid we can't leave just yet, but we will. Soon. I promise. */ EXTERN L#ORRAJ TRANSITIONAR.02
IF~~THEN REPLY @295 /* We don't have time to talk. Let's move on. */ EXTERN L#ORRAJ TRANSITIONAR.03

CHAIN L#ORRAJ TRANSITIONAR.01
@296 /* Heh, right. */
EXTERN L#ORRAJ TRANSITIONAR.04

CHAIN L#ORRAJ TRANSITIONAR.02
@297 /* I know. */
EXTERN L#ORRAJ TRANSITIONAR.04

CHAIN L#ORRAJ TRANSITIONAR.04
@298 /* We should also consider the possibility of leaving to get food rations and other equipment and then getting back to fishing things. */
==L#ORRAJ @299 /* That's also an option. */
DO ~SetGlobal("L#OrraTransitionArea","GLOBAL",2)~ EXIT

CHAIN L#ORRAJ TRANSITIONAR.03
@300 /* Fine. Let's go. */
DO ~SetGlobal("L#OrraTransitionArea","GLOBAL",2)~ EXIT

//AR4005 / KITCHEN TABLE

CHAIN IF ~Global("L#OrraKitchen","GLOBAL",1)~ THEN L#ORRAJ KITCHEN.00
@301 /* I'm not sure I want to know what they cook here. If we could, I would destroy this place to make sure it won't be used again... */
DO ~SetGlobal("L#OrraKitchen","GLOBAL",2)~ EXIT



////BRIDGE AREA

CHAIN IF ~Global("L#OrraAR5502","GLOBAL",1)~ THEN L#ORRAJ BRIDGEOR.00
@302 /* This bridge... it almost feels like a path joining two different worlds. */
==L#ORRAJ @303 /* Kirei na keshiki. I know it may sound strange but just look at this. That wonderful view. And towers joined by a narrow path. */
==L#ORRAJ @304 /* It made me remember this story about a man named Karasu. */
END
IF~~THEN REPLY @305 /* What story? */ EXTERN L#ORRAJ BRIDGEOR.01
IF~~THEN REPLY @277 /* We don't have time for this. Let's move on. */ EXTERN L#ORRAJ BRIDGEOR.02

CHAIN L#ORRAJ BRIDGEOR.01
@306 /* You see, there was this lake - you'd need to walk for five days from my home to reach it, but... it was worth it. I found it worth all that time and effort. People believed it was sacred and there was a torii on the edge of that lake. Torii is... like a gate. It is believed to be a passage to a sacred place. */
==L#ORRAJ @307 /* When I was there, I heard about Karasu, a young man that fell in love with a local potter. But that love wasn't mutual. */
==L#ORRAJ @308 /* He would visit the Torii every single day, trying to forget about his love, hoping that the Torii will show him an escape from his feelings. One day, he would see an isle on the lake, right behind the gate. He came closer, not believing his own eyes. He wanted to go there. He wanted to see if the isle is real. */
==L#ORRAJ @309 /* He took one step. Then another one. And then again... but suddenly, he fell into this... hole that was hiding in the water and he started to drown. */
==L#ORRAJ @310 /* Luckily, the potter heard him and run and run and... he saved him. They were never together in a romantic way, but... they become even closer friends. Karasu fell in love with a person that actually returned his feelings and they lived for many many years. They say, that once he died, the potter - even though he was old himself - made an urn for his ashes. */
==L#ORRAJ @311 /* It's a sad story, but... This view. It reminded me of Karasu. */
END
IF~~THEN REPLY @312 /* I'm not sure I understand why. */ EXTERN L#ORRAJ BRIDGEOR.03
IF~~THEN REPLY @313 /* Uhm... I don't want to sound rude, Orra, but why on Nine Hells does this view remind you or Karasu and that... Torii thing? */ EXTERN L#ORRAJ BRIDGEOR.03
IF~~THEN REPLY @314 /* We don't have time for this, Orra. Let's just move on. */ EXTERN L#ORRAJ BRIDGEOR.02

CHAIN L#ORRAJ BRIDGEOR.03
@315 /* Well... I too wish we could see answers to our questions on the other side of this bridge... or on the horizon. But that's no all. */
==L#ORRAJ @316 /* This work of ours... It's not easy. It is a struggle. A complicated one. The story I told is about love. Our story is about it too. And about hatred. And many other things. Even now - we are standing on a huge gravestone. A monument of the past. Of lost battles. Of lost lives. */
==L#ORRAJ @317 /* I'm sorry if that sounds strange, <PLAYER1>. It wasn't my intention to confuse you. */
END
IF~~THEN REPLY @318 /* No, it's not like that. I'm not confused. I'm just a bit surprised. On the other hand, this view can indeed make people contemplate their lives. Their experience. */ EXTERN L#ORRAJ BRIDGEOR.04
IF~~THEN REPLY @319 /* Well... I indeed wasn't expecting to hear a story like that, but hey - who am I to judge sudden waves of memories and... thought... and stuff like that... */ EXTERN L#ORRAJ BRIDGEOR.05
IF~~THEN REPLY @320 /* I think that you just wasted our time with some pointless stories that have nothing to do with our work here. So, to avoid further loss, let's just move on before I throw myself from this bridge. */ EXTERN L#ORRAJ BRIDGEOR.02
IF~~THEN REPLY @321 /* I actually enjoyed that story. Heh. I'm happy to know I'm not the only one that can get sentimental. */ EXTERN L#ORRAJ BRIDGEOR.04

CHAIN L#ORRAJ BRIDGEOR.04
@322 /* (Smiles.) */
==L#ORRAJ @323 /* I think I'll remember this view for a very long time. But... I suppose we can't stay here forever. */
==L#ORRAJ @324 /* It was nice to talk for a while though. Thank you for listening. */
DO ~SetGlobal("L#OrraAR5502","GLOBAL",2)~ EXIT

CHAIN L#ORRAJ BRIDGEOR.05
@325 /* Heh... I am sorry, I may have indeed got into thoughts that... may feel alien to you. */
==L#ORRAJ @326 /* Yet know it was nice to stop for a moment, look at all these lands and talk. */
==L#ORRAJ @327 /* But we should continue, right? I'll be right behind you. */
DO ~SetGlobal("L#OrraAR5502","GLOBAL",2)~ EXIT

CHAIN L#ORRAJ BRIDGEOR.02
@328 /* I didn't know I was distracting you from work. I won't trouble you. Now, show me the way. */
DO ~SetGlobal("L#OrraAR5502","GLOBAL",2)~ EXIT

////HEAT // AR6001

CHAIN IF ~Global("L#OrraHeatTalk","GLOBAL",1)~ THEN L#ORRAJ DHEAT.00
@329 /* You feel that heat...? I think it's coming out of this... building? Why would it be here? How...? Kimyona. Does it mean someone's inside? */
END
IF~~THEN REPLY @330 /* We should check it out. */ EXTERN L#ORRAJ DHEAT.01
IF~~THEN REPLY @331 /* I think it's quite obvious. Skeletons and myconids wouldn't start a fire to warm themselves up. */ EXTERN L#ORRAJ DHEAT.02
IF~~THEN REPLY @332 /* We would know already if you let me do my job and did not stop me to have a pointless chat. */ EXTERN L#ORRAJ DHEAT.03

CHAIN L#ORRAJ DHEAT.01
@333 /* Mhm. We should. */
EXTERN L#ORRAJ DHEAT.04

CHAIN L#ORRAJ DHEAT.02
@334 /* That's quite obvious... and... */
EXTERN L#ORRAJ DHEAT.04

CHAIN L#ORRAJ DHEAT.04
@335 /* It's definitely not a kappa. */
END
IF~~THEN REPLY @336 /* A... what? */ EXTERN L#ORRAJ DHEAT.05
IF~~THEN REPLY @337 /* Right. Anyway, let's just move on. */ EXTERN L#ORRAJ DHEAT.03

CHAIN L#ORRAJ DHEAT.05
@338 /* Kappa. I thought they were also known outside Kara-Tur. */
==L#ORRAJ @339 /* They are these... small creatures. They have a hard shell that covers their back and... Their heads are a bit... flat and pudgy, with a wide mouth filled with several rows of sharp hook-shaped teeth. */
==L#ORRAJ @340 /* They also have webbed hands and feet, as they are... what is the word...? Semi-aquatic? Ah, and they're quite... selfish beings. */
==L#ORRAJ @341 /* The part it's quite sure it's not kappas what's inside is because they would hate warmth while being away from water. But... I suppose it would be funnier if you were from Kara-Tur. Sorry. */
END
IF~~THEN REPLY @342 /* Well, at least I could learn something interesting. */ EXTERN L#ORRAJ DHEAT.06
IF~~THEN REPLY @343 /* Rigth... anyway, we should move on. */ EXTERN L#ORRAJ DHEAT.03

CHAIN L#ORRAJ DHEAT.06
@344 /* It's good you think of it that way. */
==L#ORRAJ @345 /* Anyway, I think we should end our conversation here. Let's prepare ourselves and see who's inside. */
DO ~SetGlobal("L#OrraHeatTalk","GLOBAL",2)~ EXIT

CHAIN L#ORRAJ DHEAT.03
@22 /* ... */
DO ~SetGlobal("L#OrraHeatTalk","GLOBAL",2)~ EXIT


////DEAD THINGS - AR6005

CHAIN IF ~Global("L#OrraDeadThingsTalk","GLOBAL",1)~ THEN L#ORRAJ DSTAUESGRAVES.00
@346 /* All those statues... those rocks. Tombs. Everything. Everything... feels so... dead. Osoroshi. */
END
IF~~THEN REPLY @347 /* Almost every place we investigate is somehow bound with death. I'm starting to wonder if that's some kind of rule, perhaps, that those places cause problems. */ EXTERN L#ORRAJ DSTAUESGRAVES.01
IF~~THEN REPLY @348 /* We don't have time for discussions. We should move on. */ EXTERN L#ORRAJ DSTAUESGRAVES.02

CHAIN L#ORRAJ DSTAUESGRAVES.01
@349 /* Living can create just as much trouble. Well, most of the time. And sometimes it is them who wake up the sleeping dead. */
==L#ORRAJ @350 /* Even though I prefer to believe that most people are of good nature and they are never born evil, I must admit that I... didn't know these lands would be troubled by so many problems and struggles. */
END
IF~~THEN REPLY @351 /* Does it make you feel disappointed? */ EXTERN L#ORRAJ DSTAUESGRAVES.03
IF~~THEN REPLY @352 /* The longer you stay at one place, the more local struggles you'll start to notice. */ EXTERN L#ORRAJ DSTAUESGRAVES.04
IF~~THEN REPLY @353 /* I'm sorry, Orra, but we need to go. Now. */ EXTERN L#ORRAJ DSTAUESGRAVES.02

CHAIN L#ORRAJ DSTAUESGRAVES.03
@354 /* Hmm? No. It's not that. I think it's sad. */
==L#ORRAJ @355 /* But that's why we're here. To help. Or at least to make a difference. */
DO ~SetGlobal("L#OrraDeadThingsTalk","GLOBAL",2)~ EXIT

CHAIN L#ORRAJ DSTAUESGRAVES.04
@356 /* That's true, yes. */
==L#ORRAJ @357 /* But I also want to believe that each place has people like us. People that want to make a difference. That want things to change. */
==L#ORRAJ @358 /* Come now. We should move on. We're here for a reason. */
DO ~SetGlobal("L#OrraDeadThingsTalk","GLOBAL",2)~ EXIT

CHAIN L#ORRAJ DSTAUESGRAVES.02
@130 /* Mhm. */
DO ~SetGlobal("L#OrraDeadThingsTalk","GLOBAL",2)~ EXIT


////DRAGON SKULL - AR7004

CHAIN IF ~Global("L#OrraDragonSkullTalk","GLOBAL",1)~ THEN L#ORRAJ DSKULL.00
@359 /* This skull...! Gods, it's... huge. */
==L#ORRAJ @360 /* I can only imagine how bug that... wyrm must have been when it was still in... one piece. */
END
IF~~THEN REPLY @361 /* True. It must have been as big as the temple of Tempus in Easthaven! */ EXTERN L#ORRAJ DSKULL.01
IF~~THEN REPLY @362 /* That's not the right time for a chat, Orra. Shush and let's go. */ EXTERN L#ORRAJ DSKULL.02

CHAIN L#ORRAJ DSKULL.01
@363 /* Mhm. It would probably destroy boats with one move of its wing. */
==L#ORRAJ @364 /* Perhaps it was just as powerful as Pao Hu Jen. */
END
IF~~THEN REPLY @365 /* Was that Pao Hu Jen also a dragon? Or some kind of wyrm? */ EXTERN L#ORRAJ DSKULL.03
IF~~THEN REPLY @366 /* We don't have time for stories. We should move on, Orra. Please. */ EXTERN L#ORRAJ DSKULL.02

CHAIN L#ORRAJ DSKULL.03
@367 /* Yes. A sea dragon. The creature's spirit inhabited the wall, making Dragonwall invulnerable to anything but magical siege weaponry. Oh, and to make it a bit clearer - the construction I mentioned is this... giant wall on the eastern edge of the Quoya Desert along the border with Shou Lung. */
==L#ORRAJ @368 /* I always imagined Pao Hu Jen as a huge being. A giant eel-like dragon... It must have been huge, right? */
==L#ORRAJ @369 /* That's not a real question. I... I was just expressing how I imagined that creature to be. Well, before its spirit was taken and used in... in my opinion - a bit doubtful way. */
==L#ORRAJ @370 /* Anyway, I suppose we can't stay here forever. Let's take one more look at this skull and... move on. */
DO ~SetGlobal("L#OrraDragonSkullTalk","GLOBAL",2)~ EXIT

CHAIN L#ORRAJ DSKULL.02
@371 /* Mhm. I suppose you're right, we should go. */
DO ~SetGlobal("L#OrraDragonSkullTalk","GLOBAL",2)~ EXIT


////EYE AR8009

CHAIN IF ~Global("L#OrraEyeTrapTalk","GLOBAL",1)~ THEN L#ORRAJ DEYE.00
@372 /* This eye. Over there. There's something morbid about it. It feels as if... death was looking at us. Shi no me. */
END
IF~~THEN REPLY @373 /* Indeed, it gives me goosebumps. */ EXTERN L#ORRAJ DEYE.01
IF~~THEN REPLY @374 /* I think we'll just try to stands as far away from it as possible. */ EXTERN L#ORRAJ DEYE.01
IF~~THEN REPLY @375 /* Oh, just stow it, Orra, and let us move on, will you? */ EXTERN L#ORRAJ DEYE.02

CHAIN L#ORRAJ DEYE.01
@376 /* I think it will be best to keep some distance and... perhaps take a different path. Just in case. */
==L#ORRAJ @377 /* But... since we're talking, I hope you're feeling fine? We've been through a lot. Experience, work, expectations - all of this can be a burden and none of those are unfamiliar to you. */
END
IF~~THEN REPLY @378 /* I'm fine. As fine as I can be. */ EXTERN L#ORRAJ DEYE.03
IF~~THEN REPLY @379 /* I'm feeling great. Many would consider those a burden, but I find those things quite motivating. */ EXTERN L#ORRAJ DEYE.03
IF~~THEN REPLY @380 /* I feel really tired, to be honest. */ EXTERN L#ORRAJ DEYE.04
IF~~THEN REPLY @381 /* I wish we could just leave and run away from everything. Gods, it would be so much easier! */ EXTERN L#ORRAJ DEYE.04
IF~~THEN REPLY @382 /* It's none of your business, Orra. Let us move on, will you? */ EXTERN L#ORRAJ DEYE.02

CHAIN L#ORRAJ DEYE.03
@383 /* I'm glad to hear it. */
==L#ORRAJ @384 /* I know it's all hard, it truly is, but... we succeeded on so many levels. We won so many battles. */
==L#ORRAJ @385 /* The point is I want you to know I'm not leaving you now. Even if we are to stand eye to eye with death itself, we went too far to give up now. */
DO ~SetGlobal("L#OrraEyeTrapTalk","GLOBAL",2)~ EXIT

CHAIN L#ORRAJ DEYE.04
@386 /* I'm sorry to hear that... */
==L#ORRAJ @387 /* I know it's all hard, it truly is, but please, remember - we succeeded on so many levels. We won so many battles. */
==L#ORRAJ @388 /* I want you to know I'm not leaving you now. Even if we are to stand eye to eye with death itself, we went too far to give up now. */
DO ~SetGlobal("L#OrraEyeTrapTalk","GLOBAL",2)~ EXIT

CHAIN L#ORRAJ DEYE.02
@389 /* Of course. I'm sorry for slowing you down. */
DO ~SetGlobal("L#OrraEyeTrapTalk","GLOBAL",2)~ EXIT


////LANTHORNS //WELL //AR8004

CHAIN IF ~Global("L#OrraLanthTalk","GLOBAL",1)~ THEN L#ORRAJ ORLANTHO.00
@390 /* All those shadows... and beautiful lights. Wonderful and colorful lights. It's like two different worlds were merged together. Hantai to toi. A dark one, and one blessed with all kinds of lights. */
END
IF~~THEN REPLY @391 /* It's quite a... poetic comparison. Is there a reason why those lights caught your attention? */ EXTERN L#ORRAJ ORLANTHO.01
IF~~THEN REPLY @392 /* It's all very nice, but we don't have time to waste on contemplating things like that, Orra. */ EXTERN L#ORRAJ ORLANTHO.02

CHAIN L#ORRAJ ORLANTHO.01
@393 /* They reminded me of festivals that took place near the temple, back in Kozakura. Making those paper lanterns was always considered a work of art. */
==L#ORRAJ @394 /* Here, when I see them, I feel hope. And I hope that's how these gnomes feel. They deserve hope. Just as they deserve freedom. */
DO ~SetGlobal("L#OrraLanthTalk","GLOBAL",2)~ EXIT

CHAIN L#ORRAJ ORLANTHO.02
@113 /* Of course. Let's go. */
DO ~SetGlobal("L#OrraLanthTalk","GLOBAL",2)~ EXIT



//RETURN TO EASTHAVEN

CHAIN IF ~Global("L#OrraReturn","GLOBAL",2)~ THEN L#ORRAJ RETURN.00
@395 /* This is Easthaven...? Everything is ruined. And... it feels as if this place's heart was violated by evil and furious energies. */
END
IF~~THEN REPLY @396 /* It's a sad view, indeed. */ EXTERN L#ORRAJ RETURN.01
IF~~THEN REPLY @397 /* Everything may be fixed. Rebuilt. We just need to get rid of the evil at play. */ EXTERN L#ORRAJ RETURN.02
IF~~THEN REPLY @398 /* We don't have time for having this conversation. Let's move on. */ EXTERN L#ORRAJ RETURN.03

CHAIN L#ORRAJ RETURN.01
@399 /* I would certainly say it's more than sad. It's wrong. It's... infuriating. */
EXTERN L#ORRAJ RETURN.04

CHAIN L#ORRAJ RETURN.02
@400 /* It's good to know you believe this can be fixed. */
EXTERN L#ORRAJ RETURN.04

CHAIN L#ORRAJ RETURN.04
@401 /* We will need some belief. Some hope. And probably some luck. But we can stop our foe. There is no such thing as unstoppable evil. */
END
IF~~THEN REPLY @402 /* ...but there is unstoppable <PLAYER1> and <PRO_HISHER> band! */ EXTERN L#ORRAJ RETURN.05
IF~~THEN REPLY @403 /* But some energies can't be stopped. All we can do is hope to win and perhaps rebuild and forget about tragedies that cannot be reversed. */ EXTERN L#ORRAJ RETURN.06
IF~~THEN REPLY @404 /* Whatever. Let's just get going. We don't have time for this. */ EXTERN L#ORRAJ RETURN.03

CHAIN L#ORRAJ RETURN.05
@405 /* True! Hah! */
EXTERN L#ORRAJ RETURN.07

CHAIN L#ORRAJ RETURN.06
@406 /* That's still something. */
EXTERN L#ORRAJ RETURN.07

CHAIN L#ORRAJ RETURN.07
@407 /* Come. Before we run out of hope. We can still win this war. */
DO ~SetGlobal("L#OrraReturn","GLOBAL",3)~ EXIT

CHAIN L#ORRAJ RETURN.03
@289 /* Right. */
DO ~SetGlobal("L#OrraReturn","GLOBAL",10)~ EXIT

//RETURN TO EASTHAVEN 2 - FRIENDSHIP SUCCESFUL

CHAIN IF ~Global("L#OrraReturn","GLOBAL",5)~ THEN L#ORRAJ RETURN2.00
@408 /* There's one more thing, <PLAYER1>. I suppose I should have told you a few minutes ago when we talked... no matter what we see here, I'm not leaving you. */
==L#ORRAJ @409 /* You are my friend and you have always treated me well. Leaving you now would be a true and ultimate betrayal, so if you're afraid of what's going to come, know that I'll be there. With you. Fighting your enemies. */
END
IF~~THEN REPLY @410 /* Thank you, Orra. */ EXTERN L#ORRAJ RETURN2.01
IF~~THEN REPLY @411 /* You are a true friend. */ EXTERN L#ORRAJ RETURN2.01
IF~~THEN REPLY @412 /* I am honored to call myself your friend. */ EXTERN L#ORRAJ RETURN2.01
IF~~THEN REPLY @413 /* I think you misunderstood our relations. I am your leader. */ EXTERN L#ORRAJ RETURN2.02

CHAIN L#ORRAJ RETURN2.01
@414 /* (smiles) You know what's funny...? */
==L#ORRAJ @415 /* I am not afraid of what's to come. */
DO ~SetGlobal("L#OrraReturn","GLOBAL",6)~ EXIT

CHAIN L#ORRAJ RETURN2.02
@416 /* I... I see. Nevertheless, I'm not leaving you now. */
DO ~SetGlobal("L#OrraReturn","GLOBAL",6)~ EXIT

//Lonelywood [HoW; 1 minute after arrival]

CHAIN IF ~Global("L#OrraLonelywood","GLOBAL",2)~ THEN L#ORRAJ LONELYWOOD.00
@417 /* This place is wonderful. It reminds me of home. Well, perhaps there's more snow and the wind is... spiced with that bitter frost, but still - it has this familiar atmosphere. */
END
IF~~THEN REPLY @418 /* I'm not sure if you ever told me what's the name of the village you come from. */ EXTERN L#ORRAJ LONELYWOOD.01
IF~~THEN REPLY @419 /* It's all very nice, but we really need to go, Orra. Let's just move on, mmm? */ EXTERN L#ORRAJ LONELYWOOD.02

CHAIN L#ORRAJ LONELYWOOD.01
@420 /* Kesshouhitsuji. It can be translated into Crystal Ram. I know it may sound a bit... unusual, but there is a legend behind that name. */
==L#ORRAJ @421 /* There was a blacksmith that would go for a walk every morning. He had this spot on the edge of the lake where he would contemplate, think about his daily task. One night, he saw this white ram reflected in the water. He looked around, tried to look for the animal, but it wasn't there. Just the reflection. */
==L#ORRAJ @422 /* He decided to jump into the water and investigate the strange vision. When he jumped into the water, he found this beautiful statue of a ram hidden in the depth of the water. */
==L#ORRAJ @423 /* You see, it was an unusually sunny morning and that weather helped to reveal the statue. The man managed to pull it out of the water and placed it next to his home. */
==L#ORRAJ @424 /* Ten days later, it was gone. The only thing that remained was the tip of his horn. The same day, the man found out that his beloved wife is pregnant. He and his friends believed that ram brought the man luck as he was trying to sire a child for over two years. */
==L#ORRAJ @425 /* I always liked that story. And I chose to believe it. Perhaps that was one of the Eight Million Gods saying: thank you. */
END
IF~~THEN REPLY @426 /* Perhaps it was. Thank you for this story. I like it. */ EXTERN L#ORRAJ LONELYWOOD.03
IF~~THEN REPLY @427 /* You seriously believe that? Huh... */ EXTERN L#ORRAJ LONELYWOOD.02

CHAIN L#ORRAJ LONELYWOOD.03
@428 /* Thank you for listening. (smiles) */
DO ~SetGlobal("L#OrraLonelywood","GLOBAL",3)~ EXIT

CHAIN L#ORRAJ LONELYWOOD.02
@22 /* ... */
DO ~SetGlobal("L#OrraLonelywood","GLOBAL",3)~ EXIT

//AR9602 / Ring [HoW]

CHAIN IF ~Global("L#OrraRing","GLOBAL",1)~ THEN L#ORRAJ RING.00
@429 /* This ring is... beautiful! It reminds me of the one my father got from his father. */
==L#ORRAJ @430 /* I know it's a lot to ask, but... I would be honored if you let me wear it. I know we found it together, but... I would really appreciate having your permission, leader. */
END
IF~~THEN REPLY @431 /* Of course. You can wear it. Let me identify it first and then you can have it. */ EXTERN L#ORRAJ RING.01
IF~~THEN REPLY @432 /* We'll see. It depends on the magic it holds. I'll make my decision once it's clear. */ EXTERN L#ORRAJ RING.02
IF~~THEN REPLY @433 /* I'm the leader and I should have it. */ EXTERN L#ORRAJ RING.03

CHAIN L#ORRAJ RING.01
@434 /* Thank you! */
EXTERN L#ORRAJ RING.04

CHAIN L#ORRAJ RING.02
@435 /* Of course. */
EXTERN L#ORRAJ RING.04

CHAIN L#ORRAJ RING.04
@436 /* Don't get me wrong, I won't just take it from your hands before you can even take a look. What I mean is that I would be honored to wear it, but I'll accept your decision whatever it's going to be. */
DO ~SetGlobal("L#OrraRing","GLOBAL",2)~ EXIT

CHAIN L#ORRAJ RING.03
@437 /* Of course. I... am sorry if I suggested something else. */
DO ~SetGlobal("L#OrraRing","GLOBAL",2)~ EXIT

//AR9713 / Ruined Temple [TotLM]

CHAIN IF ~Global("L#OrraAR9713","GLOBAL",1)~ THEN L#ORRAJ RUTEM.00
@438 /* I think it was a temple, once. It's a pity it became... this. A ruin. A distant memory. */
END
IF~~THEN REPLY @439 /* It's not the first time we witness such a thing. Places... change. */ EXTERN L#ORRAJ RUTEM.01
IF~~THEN REPLY @440 /* We don't have time for this. Let's just go. */ EXTERN L#ORRAJ RUTEM.02

CHAIN L#ORRAJ RUTEM.01
@441 /* Mhm. I know. But it's not making it easier. */
==L#ORRAJ @442 /* Such places remind me how a place of hope and dignity can fall from grace and become... pitful. */
==L#ORRAJ @443 /* Because that's how this place feels today. It's pitiful. */
DO ~SetGlobal("L#OrraAR9713","GLOBAL",2)~ EXIT

CHAIN L#ORRAJ RUTEM.02
@444 /* Mhm. Right. */
DO ~SetGlobal("L#OrraAR9713","GLOBAL",2)~ EXIT

//SKINEATER /Letter PartyHasItem("L#TSLETT")

CHAIN IF ~Global("L#OrraSkineater","GLOBAL",1)~ THEN L#ORRAJ SKIN.00
@445 /* This letter... it mentions the men that sent us here. I think you should take a look at it. This whole matter may be quite different than what it seems. */
DO ~SetGlobal("L#OrraSkineater","GLOBAL",2)~ EXIT

//SKINEATER /Good Enging Global("L#TSStart","GLOBAL",5)

CHAIN IF ~Global("L#OrraSkinEnd","GLOBAL",2)~ THEN L#ORRAJ SKIN2.00
@446 /* So it was him, after all. He and his siblings did this. */
END
IF~~THEN REPLY @447 /* Sometimes true monsters wear the skin of a normal man or woman. It's not always about swamp-things or blood-sucking monstrosities. Sometimes they look like normal people and they are born as ones. */ EXTERN  L#ORRAJ SKIN2.01
IF~~THEN REPLY @448 /* I don't really care much about what started all of this. What I care about is that my work is done. */ EXTERN  L#ORRAJ SKIN2.02
IF~~THEN REPLY @449 /* Does it really matter? Let's just move on. */ EXTERN  L#ORRAJ SKIN2.03

CHAIN L#ORRAJ SKIN2.01
@130 /* Mhm. */
==L#ORRAJ @450 /* We all can do both good and evil. That means we all can become beasts. */
EXTERN L#ORRAJ SKIN2.04

CHAIN L#ORRAJ SKIN2.02
@451 /* Well, this particular job is done, but I wouldn't say the work is finished. There is still much we can do. Monsters to be found. People to be saved. */
EXTERN L#ORRAJ SKIN2.04

CHAIN L#ORRAJ SKIN2.04
@452 /* I wonder what this world is going o bring us next. Another monster wearing human skin or something quite opposite. I suppose there's just one way to find out, right? */
DO ~SetGlobal("L#OrraSkinEnd","GLOBAL",3)~ EXIT

CHAIN L#ORRAJ SKIN2.03
@453 /* Mhm. Fine. I'm right behind you. */
DO ~SetGlobal("L#OrraSkinEnd","GLOBAL",3)~ EXIT

//2nd time to blinking mountains

CHAIN IF ~Global("L#OrraZombieBeh","GLOBAL",3)~ THEN L#ORRAJ BLINK.00
@454 /* I know we're here because of our quest, but... the view from these mountains is breathtaking. Amazing. It's hard not to think of it as something divine. */
END
IF~~THEN REPLY @455 /* Nature can truly design wonders and build them using only some rocks and snow. */ EXTERN L#ORRAJ BLINK.01
IF~~THEN REPLY @456 /* We don't have time for this. Let's just move on, Orra. */ EXTERN L#ORRAJ BLINK.02

CHAIN L#ORRAJ BLINK.01
@457 /* True and wise words, <PLAYER1>. */
==L#ORRAJ @458 /* When I see such views, I feel reassured that this world is worth saving. */
==L#ORRAJ @459 /* Let's do our best, hmm? */
DO ~SetGlobal("L#OrraZombieBeh","GLOBAL",4)~ EXIT

CHAIN L#ORRAJ BLINK.02
@460 /* Fine... */
DO ~SetGlobal("L#OrraZombieBeh","GLOBAL",4)~ EXIT

//KIMONO

CHAIN IF ~Global("L#OrraKimono","GLOBAL",2)~ THEN L#ORRAJ KIMONO.00
@461 /* I have some good news, <PLAYER1>. */
END
IF~~THEN REPLY @462 /* Yes? */ EXTERN L#ORRAJ KIMONO.01
IF~~THEN REPLY @463 /* I need no introductions, Orra. Just say it already. */ EXTERN L#ORRAJ KIMONO.01

CHAIN L#ORRAJ KIMONO.01
@464 /* I finished the kimono. The wonderful material you gave me was a true wonder. Making this was nothing else but pleasure. */
==L#ORRAJ @465 /* When I worked on it, I realized that there are certain magical patterns sewn into the silk. I did my best to enhance the pattern and... I think it worked. */
END
IF~~THEN REPLY @466 /* Does it mean this clothing has some magical properties? */ EXTERN L#ORRAJ KIMONO.02
IF~~THEN REPLY @467 /* I'm not sure I understand Orra. Could you be at least be a tiny bit more clear? */ EXTERN L#ORRAJ KIMONO.02

CHAIN L#ORRAJ KIMONO.02
@468 /* Let me use different words: whoever is going to wear this kimono, will be able to use its enchantments. That person will become faster. More dexterous. */
==L#ORRAJ @469 /* ...and not just that. And it's still quite comfortable. */
END
IF~~THEN REPLY @470 /* That's quite some news! */ EXTERN L#ORRAJ KIMONO.03
IF~~THEN REPLY @471 /* Don't you think you should be the one to wear it? */ EXTERN L#ORRAJ KIMONO.04
IF~~THEN REPLY @472 /* Give me that. I should check it myself. */ EXTERN L#ORRAJ KIMONO.05

CHAIN L#ORRAJ KIMONO.03
@473 /* I agree. I must say I'm quite proud of it. */
==L#ORRAJ @474 /* Here. See it with your own eyes. And... thank you for letting me work with that wonderful material. */
DO ~SetGlobal("L#OrraKimono","GLOBAL",3) GiveItemCreate("L#ORKIM",Player1,1,1,0)~ EXIT

CHAIN L#ORRAJ KIMONO.04
@475 /* I... don't know. Perhaps. But it's your decision to make. */
==L#ORRAJ @476 /* Here. Take it. See if you like it. If you decide that I should be the one to wear it, I'll do that. But I think you should check my work first. */
DO ~SetGlobal("L#OrraKimono","GLOBAL",3) GiveItemCreate("L#ORKIM",Player1,1,1,0)~ EXIT

CHAIN L#ORRAJ KIMONO.05
@477 /* Of course. Here it is. */
DO ~SetGlobal("L#OrraKimono","GLOBAL",3) GiveItemCreate("L#ORKIM",Player1,1,1,0)~ EXIT 


/////////////////////////////////
//////// INTERJECTIONS //////////
/////////////////////////////////

INTERJECT_COPY_TRANS DPOMAB 10 L#ORRAPOMAB1
== L#ORRAJ IF ~InParty("L#ORRA") !StateCheck("L#ORRA",CD_STATE_NOTVALID)~ THEN
@478 /* Your manners are unbelievable. Not in a good way, merchant. */
==DPOMAB @479 /* Pff! As if you knew anything about manners yourself. */ END

INTERJECT_COPY_TRANS DPOMAB 0 L#ORRAPOMAB2
== L#ORRAJ IF ~InParty("L#ORRA") !StateCheck("L#ORRA",CD_STATE_NOTVALID)~ THEN
@478 /* Your manners are unbelievable. Not in a good way, merchant. */
==DPOMAB @479 /* Pff! As if you knew anything about manners yourself. */ END

INTERJECT_COPY_TRANS DPOMAB 10 L#ORRAPOMAB3
== L#ORRAJ IF ~InParty("L#ORRA") !StateCheck("L#ORRA",CD_STATE_NOTVALID)~ THEN
@480 /* I am surprised you can smell anything through the stench of your rotten ego. */ END

INTERJECT_COPY_TRANS DPOMEND 1 L#ORRAPOMAB4
== L#ORRAJ IF ~InParty("L#ORRA") !StateCheck("L#ORRA",CD_STATE_NOTVALID)~ THEN
@481 /* I bet you were the very first one to betray your own town, Pomab. */ END

INTERJECT_COPY_TRANS DACCALIA 0 L#ORRAACCALIA1
== L#ORRAJ IF ~InParty("L#ORRA") !StateCheck("L#ORRA",CD_STATE_NOTVALID)~ THEN
@482 /* You must be a busy woman, then. */ END

INTERJECT_COPY_TRANS DALDWIN 0 L#ORRAALDWIN1
== L#ORRAJ IF ~InParty("L#ORRA") !StateCheck("L#ORRA",CD_STATE_NOTVALID)~ THEN
@483 /* Mind your tone, please. */ END

INTERJECT_COPY_TRANS DAPSEL 0 L#ORRAAPSEL1
== L#ORRAJ IF ~InParty("L#ORRA") !StateCheck("L#ORRA",CD_STATE_NOTVALID)~ THEN
@484 /* Perhaps we should listen to him? */ END

INTERJECT_COPY_TRANS DARUNDEL 1 L#ORRAARUN1
== L#ORRAJ IF ~InParty("L#ORRA") !StateCheck("L#ORRA",CD_STATE_NOTVALID)~ THEN
@485 /* <PLAYER1>, perhaps we'll find out more about what's exactly going on. Some explanation would be nice. */ END

INTERJECT_COPY_TRANS DBELHIFE 11 L#ORRABELHI1
== L#ORRAJ IF ~InParty("L#ORRA") !StateCheck("L#ORRA",CD_STATE_NOTVALID)~ THEN
@486 /* And maybe that's exactly what we needed. */ END

INTERJECT_COPY_TRANS DEGENIA 1 L#ORRAEGENIA1
== L#ORRAJ IF ~InParty("L#ORRA") !StateCheck("L#ORRA",CD_STATE_NOTVALID)~ THEN
@487 /* You're clearly someone who's not afraid to risk your life. */ END

INTERJECT_COPY_TRANS DGINAFAE 27 L#ORRAGINA1
== L#ORRAJ IF ~InParty("L#ORRA") !StateCheck("L#ORRA",CD_STATE_NOTVALID)~ THEN
@488 /* She clearly can't see how abused she was, <PLAYER1>. */ END

INTERJECT_COPY_TRANS DJORIL 19 L#ORRRAJORIL1
== L#ORRAJ IF ~InParty("L#ORRA") !StateCheck("L#ORRA",CD_STATE_NOTVALID)~ THEN
@489 /* (Whispers) And perhaps none of them should ever have it. */ END

/////////////////////////////////
////////////// PID //////////////
/////////////////////////////////

CHAIN IF ~IsGabber(Player1)~ THEN L#ORRAJ PID.00.00.00
@490 /* Is there anything you need? */
END
IF~PartyHasItem("L#ORCLO") Global("L#OrraKimono","GLOBAL",0)~THEN REPLY @491 /* I found this fine silk. Maybe you have some idea how can we use it? */ EXTERN L#ORRAJ PID.KI.00.01
IF~RandomNum(2,1)~THEN REPLY @492 /* How are you feeling, Orra? */ EXTERN L#ORRAJ PID.01.01.00
IF~RandomNum(2,2)~THEN REPLY @492 /* How are you feeling, Orra? */ EXTERN L#ORRAJ PID.01.02.00
IF~RandomNum(1,1)~THEN REPLY @493 /* How come you learned so many talents? Aren't you afraid you won't master all of them? */ EXTERN L#ORRAJ PID.02.01.00
IF~RandomNum(1,1)~THEN REPLY @494 /* You mentioned Kozakura... Could you tell me more about it? */ EXTERN L#ORRAJ PID.03.01.00
IF~RandomNum(2,1)~THEN REPLY @495 /* Have you got used to the Icewind Dale's freezing winds already? */ EXTERN L#ORRAJ PID.04.01.00
IF~RandomNum(2,2)~THEN REPLY @495 /* Have you got used to the Icewind Dale's freezing winds already? */ EXTERN L#ORRAJ PID.04.02.00
IF~RandomNum(1,1)~THEN REPLY @496 /* Do you have a favorite animal? */ EXTERN L#ORRAJ PID.05.01.00
IF~RandomNum(1,1)~THEN REPLY @497 /* Do you have any hobby? */ EXTERN L#ORRAJ PID.06.01.00
IF~RandomNum(1,1)~THEN REPLY @498 /* What is your greatest fear? */ EXTERN L#ORRAJ PID.07.01.00
IF~RandomNum(1,1)~THEN REPLY @499 /* Are there any specific rules you follow? */ EXTERN L#ORRAJ PID.08.01.00
IF~RandomNum(3,1)~THEN REPLY @500 /* Tell me something interesting. */ EXTERN L#ORRAJ PID.09.01.00
IF~RandomNum(3,2)~THEN REPLY @500 /* Tell me something interesting. */ EXTERN L#ORRAJ PID.09.02.00
IF~RandomNum(3,3)~THEN REPLY @500 /* Tell me something interesting. */ EXTERN L#ORRAJ PID.09.03.00
IF~RandomNum(2,1) Global("L#OrraFriendshipActive","GLOBAL",2)~THEN REPLY @501 /* You are a really good friend, Orra. */ EXTERN L#ORRAJ PID.10.01.00
IF~RandomNum(2,2) Global("L#OrraFriendshipActive","GLOBAL",2)~THEN REPLY @501 /* You are a really good friend, Orra. */ EXTERN L#ORRAJ PID.10.02.00
IF~RandomNum(2,1) Global("L#OrraFriendshipActive","GLOBAL",2)~THEN REPLY @502 /* I think you changed when compared to Orra I met in Easthaven. */ EXTERN L#ORRAJ PID.11.01.00
IF~RandomNum(2,2) Global("L#OrraFriendshipActive","GLOBAL",2)~THEN REPLY @502 /* I think you changed when compared to Orra I met in Easthaven. */ EXTERN L#ORRAJ PID.11.02.00
IF~Global("L#OrraSpecialPidHis","GLOBAL",0) GlobalGT("L#OrraTalks","GLOBAL",26) OR(2) Global("L#OrraFriendshipActive","GLOBAL",1) Global("L#OrraFriendshipActive","GLOBAL",2)~ THEN REPLY @503 /* I was thinking about what you told me... about not feeling the need for physical love or the romantic one. About being... hiseiai? I thought I would make sure you're feeling fine after talking to me about it. */ EXTERN L#ORRAJ PID.HIS.00.00
IF~~THEN REPLY @504 /* Something's wrong with your voice, Orra. */ EXTERN L#ORRAJ PID.FIX.FIX.00
IF~~THEN REPLY @505 /* Nothing. Let's just move on. */ EXIT 

CHAIN L#ORRAJ PID.HIS.00.00
@506 /* Yes. Talking to you about it was actually quite... freeing. */
==L#ORRAJ @507 /* The sage I mentioned was the only one I talked to about it. I suggested it to my friend, back home, but... it was too soon to say everything. But with you, I become stronger. And I realized I can talk about this. */
==L#ORRAJ @508 /* Thank you for that, <CHARNAME>. And thank you for asking how I feel about this. */
DO ~SetGlobal("L#OrraSpecialPidHis","GLOBAL",1)~ EXIT

CHAIN L#ORRAJ PID.FIX.FIX.00
@509 /* Hmmm... */
DO ~ClearAllActions() 
      StartCutSceneMode() 
      StartCutScene("L#ORRFIX")~ EXIT

CHAIN L#ORRAJ PID.KI.00.01
@510 /* Hmm, I once saw how my father would use similar material to make a fine kimono for Ninjin-sama... or rather for his wife. He ordered it, though. */
==L#ORRAJ @511 /* Anyway, I helped him so... perhaps I could use it to make a similar kimono. What do you think? Do you like the idea? */
END
IF~~THEN REPLY @512 /* Yes. Here, take the silk. I hope you'll make something beautiful of it. */ EXTERN L#ORRAJ PID.KI.00.02
IF~~THEN REPLY @513 /* That's not exactly what I hoped for. Nevermind. */ EXTERN L#ORRAJ PID.KI.00.03

CHAIN L#ORRAJ PID.KI.00.02
@514 /* I'll do my best. */
DO ~TakePartyItem("L#ORCLO") DestroyItem("L#ORCLO") SetGlobal("L#OrraKimono","GLOBAL",1) RealSetGlobalTimer("L#OrraKimonoRT","GLOBAL",3600) SetGlobalTimer("L#OrraKimonoGT","GLOBAL",TWELVE_DAYS)~ EXIT

CHAIN L#ORRAJ PID.KI.00.03
@515 /* Let me know if you change your mind. */
EXIT

CHAIN L#ORRAJ PID.01.01.00
@516 /* Well, there are times I wonder why on all the dishonored lives I would try to make this world better... but then I realize that I want any other way to live my life. */
==L#ORRAJ @517 /* That said, I may feel a bit tired, but fine. I suppose boredom isn't a threat to this group and our lives. */
EXIT

CHAIN L#ORRAJ PID.01.02.00
@518 /* I'm fine, I suppose. I could use a proper bath and maybe one lazy day, but I suppose I would need to ignore the circumstances, and... that's not going to happen. */
==L#ORRAJ @519 /* Perhaps once we're done with our work... if that ever happens. */
EXIT

CHAIN L#ORRAJ PID.02.01.00
@520 /* There were many important people in my life. My mother. My father. My best friend. They all had an influence on my and would always feed my curiosity with all kind of lessons and I would never ignore any chance of getting a better person. */
==L#ORRAJ @521 /* So I would learn. Train. Listen. That made me who I am today. A woman of many skills and... someone who can rarely take a break. And that's not always a good thing. */
==L#ORRAJ @522 /* That said, shouldn't we move on? */
EXIT

CHAIN L#ORRAJ PID.03.01.00
@435 /* Of course. */
==L#ORRAJ @523 /* Kozakura, as you probably know, is one of the regions in Kara-Tur. It's... quite different from what we see here. Actually, this place feels like an entirely different world, with different people and flora and everything. */
==L#ORRAJ @524 /* I suppose that's also because Kozakura is an archipelago and the climate is different, it's much warmer. It's heavily forested. */
==L#ORRAJ @525 /* People I met, my neighbors, friends - they would all care greatly for the culture, our history. Some would also call them reserved, I suppose, but... that's how they were. And hopefully still are. I want to believe they are all fine, alive, and happy. */
==L#ORRAJ @526 /* Perhaps you should visit Kozakura or Wa once we're done here. I think there is a chance you'd enjoy such a journey and cultural excursion. */
EXIT

CHAIN L#ORRAJ PID.04.01.00
@527 /* I wouldn't say I am used to it, but... it surprises me less often. And I am more aware that I need to protect myself from it if I don't want to suffer from all those frostbites. */
EXIT

CHAIN L#ORRAJ PID.04.02.00
@528 /* Is it even possible to get used to it completely? Well, I would say I learned to live with it and respect its power. */
EXIT

CHAIN L#ORRAJ PID.05.01.00
@529 /* Hah! I'm not sure when was the last time someone asked me such a question. Hmm, let me think... */
==L#ORRAJ @530 /* I suppose I would always feel amazed by the look of a fox. They are swift, crafty, but also quite beautiful. If I were to chose a different life, perhaps I would like to be one. Things would be easier and I could roam the forest, uncover its mysteries. */
==L#ORRAJ @531 /* And still, I wouldn't be defenseless. I would have my teeth and paws, right? */
EXIT

CHAIN L#ORRAJ PID.06.01.00
@532 /* I have two, to be honest. One is building. I never built a big thing, but I know how to use carpenter's tools. I stuck to little things - birdhouses, tabled, benches... I once built a simple shed. I know it may be unusual, but I like that kind of work. It's tiresome for a body but helps my mind find some peace. */
==L#ORRAJ @533 /* The other thing is pottery. I didn't like it at first, but then it grew on me. I made some posts with my friends, put flowers in them, decorated the shrine and her home. */
==L#ORRAJ @534 /* Those hobbies were a blessing when the rest of my life was getting a bit too tense and stressful. And... to be honest, I speak about them with an honest smile on my face. */
EXIT

CHAIN L#ORRAJ PID.07.01.00
@535 /* Hmm... let me think. */
==L#ORRAJ @536 /* If you mean this kind of fear, that kicks in when we see something - like spiders, dogs, weird oozy things, or objects with holes - I would say I'm most afraid of leeches. The way they stick to you and suck your blood... ugh! I already have goosebumps! */
==L#ORRAJ @537 /* But if you mean more... existential fear, I would say that I'm afraid of being forgotten the moment I die. That would mean I lived an insignificant life and made no difference at all. */
==L#ORRAJ @538 /* Luckily for me, I'll never find out if my life had no impact, as the proof would probably come after I'm gone. Unless I became some kind of undead, but I doubt that's ever going to happen. */
EXIT

CHAIN L#ORRAJ PID.08.01.00
@539 /* Just one: always care for this world. */
==L#ORRAJ @540 /* If I become insensitive to what this world is, I would become worse than the monsters we fight. */
EXIT

CHAIN L#ORRAJ PID.09.01.00
@541 /* I'm not sure if you'll find that interesting, but where I live, there is this special ritual called Yamayaki. */
==L#ORRAJ @542 /* During the ritual, people would burn an actual mount. People say this ritual was started many years ago, by two fighting temples. They wouldn't find any solution to end the dispute and... because of the conflict, the mount was ignited. */
==L#ORRAJ @543 /* Since then, the mount is set on fire every year. It may sound strange, but the sight is breathtaking. */
EXIT

CHAIN L#ORRAJ PID.09.02.00
@544 /* Hmm, you know, I heard that there is this man in Luskan, who can control wool. I am unsure how or why and what the circumstances were that resulted in him learning about this ability, but it sounds like something you would find amusing. */
==L#ORRAJ @545 /* I have no idea how I would use such an unusual power. But I suppose I would find a way or two to make proper use of it. */
EXIT

CHAIN L#ORRAJ PID.09.03.00
@546 /* I once heard that there are those Maztican leeches that live on the trees and jump onto their prey like ticks. */
==L#ORRAJ @547 /* As someone who is afraid of leeches, I must admit that sounds like my worst nightmare. I'd rather fight demons than live in a place with leeches waiting to get you from above. */
EXIT

CHAIN L#ORRAJ PID.10.01.00
@548 /* You're a good friend, too, <PLAYER1>. */
==L#ORRAJ @549 /* I was really lucky to meet you in Easthaven. It all feels better with you around. */
EXIT

CHAIN L#ORRAJ PID.10.02.00
@550 /* ...and that's why I've decided that when we have some time to take a break and rest, I will make you my famous dashimaki tamago. It's delicious. */
EXIT

CHAIN L#ORRAJ PID.11.01.00
@551 /* I believe that's because of the talks we had. They really helped me grow, <PLAYER1>. */
EXIT

CHAIN L#ORRAJ PID.11.02.00
@552 /* Yes, I suppose you're right. But it's not just because of what we do, but also because of whom I work with, <PLAYER1>. */
EXIT
