# The Train That Refused to Compile

It was the third week of lockdown when Dmitri, Olga, Pasha and Ksenia decided to play
a board game about trains. Since none of them were allowed to leave the house, the
developer among them did the obvious thing: he spent eleven days building a web version
in Kotlin, so they could spend forty minutes playing it.

"It's multiplatform," he announced on the video call. "The same code runs on the JVM
and in the browser."

"Does that mean it'll work?" asked Olga.

"It means it'll fail the same way in both places. That's called consistency."

---

The first game started well. Pasha drew three locomotive cards in a row and shouted
"WILD!" so loudly that his cat fell off the bookshelf. Ksenia quietly claimed a route
from one end of the map to the other and said nothing, as Ksenias do.

Then Dmitri tried to build a route between two cities and got this message:

> `IllegalStateException: Player is in state AwaitingTurn but attempted ClaimRoute`

"Ah," he said. "The state machine thinks it's not my turn."

"It isn't your turn," said Olga. "It's been my turn for six minutes. I'm thinking."

"The state machine is right, then. Functional programming wins again."

---

On turn twelve, the websocket connection dropped. When it came back, Pasha had
somehow received every card in the deck.

"I didn't do anything," Pasha said, holding up a hand of forty-seven train cards like
a very colorful fan.

"It's a race condition," Dmitri explained.

"It's a race *I'm winning*," said Pasha.

The server was restarted. Pasha's hand was restored to a modest four cards. He has not
forgiven the server, and still refers to that moment as "the Great Confiscation."

---

The game ended at 2 a.m. Dmitri ran the final score calculation, which uses a graph
algorithm to find the longest continuous route. He had covered it with property-based
tests: ten thousand randomly generated maps, all passing.

The algorithm thought about it for a moment and declared Ksenia the winner by
ninety-three points.

"That can't be right," said Pasha. "Run it again."

Dmitri ran it again. Ksenia won by ninety-three points.

"The tests passed ten thousand times," Dmitri said. "The algorithm is correct."

Everyone turned to look at Ksenia, who had said perhaps nine words all evening.

"I just connected things," she said, and logged off.

---

## Epilogue

The game is still online. The friends still play it every Friday. Pasha still checks
the size of his hand after every reconnect, just in case.

And somewhere deep in the server logs, between the routine `INFO` lines, there is a
single entry nobody has ever been able to explain:

> `WARN: Ksenia is thinking.`
