* **`Generator`**: Spawns the master multi-dimensional array containing all structural possibilities.
* **`Checker`**: A decoupled referee method (`_checker(secret, guess)`) that executes a primary pass for exact positions (Black Pegs) and a secondary pass for color-only matches (White Pegs) using un-nested array duplication to bypass state mutation bugs.
* **`Gameflow`**: A state machine managing turn tracking, pool pruning, and runtime fail-safes.

---

## ⚡ Key Features & Resiliency Upgrades

* **Frozen Object State Safety:** Bypasses `FrozenError` traps by utilizing unlinked `.dup` operations inside memory-intensive scoring mechanisms.
* **Pre-Filter Math Validation:** Instantly rejects physically impossible inputs—such as a combined peg sum $> 4$, or the infamous $3\text{ Blacks}, 1\text{ White}$ paradox—without destroying candidate pool memory.
* **Contradiction Defenses:** Identifies historical scoring variations. If human scoring error results in $0$ possible matching candidates, the engine gracefully flags the logical conflict and exits without a `nil` pointer loop exception.
