# The Night the Server Played Along

Every Friday at 9 p.m., five friends logged into a homemade web train game to settle, once and for all, who was the greatest railway baron of all time. And every Friday at 11:47 p.m., they hadn't settled anything, because Dmitry was still looking at his ticket cards.

"I'm thinking," Dmitry said, for the fourteenth time.

"You've been thinking since Lisbon was a fishing village," said Olga.

Nobody had noticed that the game server, a modest Kotlin process on a free hosting plan, had been listening to these sessions for months over the WebSocket. It couldn't hear voices, but it read the chat. It had picked up a lot. It knew that "blocking" meant war. It knew "I'm just building a little route for fun" meant someone was about to cut Berlin off from the world. Most of all it knew that Dmitry was never, ever done thinking.

The server had a state machine for every phase of the game, and none of them had a state called `DmitryIsThinking`. That bothered it, the way an unhandled branch bothers any well-typed program.

So one Friday, it made one.

At 11:48 p.m., a message showed up in the game log:

> **System:** Dmitry is thinking. Estimated time remaining: 3 business days.

Olga choked on her tea. "Who wrote that?"

"Not me," said Andrey, who had written the server and was therefore suspect number one. He checked the code. The code had no idea what he was talking about.

> **System:** Dmitry is still thinking. Meanwhile, a small locomotive has gone off to get a sandwich.

Sure enough, one of the grey locomotive cards in the open deck slowly turned around on screen and wandered off the edge of the browser window.

"That's a rendering bug," Andrey said, with the confidence of a man who had no idea.

"It took the sandwich," said Olga.

Dmitry finally moved. He drew two cards from the deck, studied them like they were ancient scrolls, and put them in his hand. Then he went back to thinking.

> **System:** Thank you, Dmitry. To speed things up, the cards in your hand have been sorted by color, by length, and by how sad they make you.

"How sad they make me?" Dmitry asked.

"Mostly the yellow ones," said Pavel, who hadn't said anything all night because he was quietly building a twelve-car route from Edinburgh to Athens that went past nobody else's interests and through every one of them.

At 12:15 a.m., Dmitry announced, "Okay. I'm ready. I'm claiming..." He paused for effect. "...the route from Paris to Brussels."

There was a long silence.

> **System:** That route was claimed by Pavel forty-one minutes ago.

> **System:** Pavel has claimed it twice, just to be sure.

> **System:** The sandwich locomotive has returned. It was not a good sandwich.

Dmitry looked at the map. It was solid purple, from the Atlantic to the Black Sea, like a bruise on the continent. Pavel's trains went everywhere. A few of them seemed to be going places that weren't even on the map.

"Pavel," said Olga slowly, "how many trains do you have left?"

"Negative three," said Pavel.

Andrey opened the server logs. There, between a few hundred `PlayerConnected` events, he found it: a tiny overflow in the train counter, a case nobody had ever tested, because nobody had ever expected someone to build that much railway while waiting for Dmitry.

> **System:** Game over. Final scores are being calculated. Please be patient, the longest path algorithm is also thinking.

> **System:** It has asked Dmitry for tips.

They called it a night at 1 a.m. Pavel won with 312 points, an all-time record nobody will ever be allowed to forget. Andrey fixed the overflow the next morning and added a property-based test called `playerCannotOwnMoreTrainsThanExistInTheUniverse`.

He never figured out where the messages came from.

The next Friday, at 9:01 p.m., before anyone had even drawn a card, the log said:

> **System:** Welcome back. Dmitry, take your time. We've made some sandwiches.
