# ChaloMay

An _AI Supreme_ Simulation.

Building a non-visual, text-based simulation of a ping-pong match where the outcome is determined by skill, strategy, and probability rather than arcade reflexes.

## Core Mechanics:

1.  Dynamic Agents (The Players):
    - Instead of coding individual bots, we have one generic "Player Agent" script.
    - Identity via Database: The agent downloads its personality and stats (e.g., "The Wall", Agility: 9, Power: 3) from a SQLite database at the start of its turn.
    - Action: The agent receives a text description of the incoming ball and chooses a move (e.g., "Defensive Slice") based on its specific stats.
2.  The Referee (The Physics Engine):
    - A distinct AI agent acting as the impartial judge.
    - Input: Receives the current game state, the player's move, and their stats.
    - Logic: Calculates the probability of success (e.g., "High difficulty shot + Low Technique = Error").
    - Output: Updates the score and generates narrative commentary (e.g., "Ball hits the net!").
3.  The Orchestrator (The Loop):
    - A central Agent that passes the "ball" (the prompt) back and forth.
    - Flow: DB -> Player A -> Referee -> Database Update -> Player B -> Referee -> ...

## Example:

Match Summary: The Wall vs. Ace

### Turn 1

**The Wall (Player 1) Serves**

- **Action:** Crouches low and delivers a delicate, heavy backspin serve.
- **Result:** Valid Serve. The ball floats just over the net, landing softly short on the opponent's forehand side with vicious backspin.
- **Score:** 0-0

### Turn 2

**Ace (Player 2) Returns**

- **Action:** Lunges awkwardly at the short ball, attempting a risky "forehand kill" flick to overpower the backspin with brute force.
- **Result:** Fault (Out). Ace's massive power connects, but without a stable base (low agility), the ball rockets off the paddle and sails well past the end line.
- **Score:** 1-0 (The Wall leads)
