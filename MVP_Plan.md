# SpenceDew - Game Design & Development Plan

## 1. Tech Stack Recommendation
Since you plan to rely heavily on AI to assist with coding and development, your tech stack should prioritize engines and languages that have a massive amount of training data and robust community support.

*   **Game Engine:** **Godot 4 (GDScript or C#)**
    *   *Why Godot:* Godot is the premier engine for 2D indie development. It has incredible built-in 2D tools (tilemaps, 2D physics) and a node-based architecture that is extremely intuitive for Stardew-like games. It features a fast, built-in code editor, meaning no bulky external IDE is strictly required (though VS Code works wonderfully with it). AI models are highly proficient at both GDScript (its Python-like native language) and C#.
*   **Dialogue & Narrative:** **Ink** or **Dialogic**
    *   *Why:* AI can easily write branching narrative scripts. While Ink is an industry standard, **Dialogic** is a massively popular native Godot plugin that allows you to visually build conversations, branching choices, and timelines directly in the Godot engine.
*   **Version Control:** **Git + GitHub**
    *   *Why:* Essential to back up your project as AI generates chunks of code that might need easy reverting.

## 2. Base Architecture Plan
For a game with deep combat and complex RPG-like relationships, maintaining a decoupled architecture is crucial so AI doesn't tangle your codebase.

*   **Finite State Machines (FSM):** 
    *   Used for both the Player and Enemies. States like `Idle`, `Run`, `Attack`, `Dodge`, `Cast_Magic`, and `Stunned`.
    *   AI writes FSMs extremely well. You can easily prompt: *"Write a player GDScript state machine node that includes a dodge roll with I-frames."*
*   **Event-Driven Architecture (Godot Signals):**
    *   Decouple UI from Logic. For example, when an enemy dies, it `emits` an `on_death` Signal. The UI module listens for it to update XP, rather than the enemy needing direct access to the UI script.
*   **Relationship & Flag Manager (Autoloads/Singletons):**
    *   A global script (Autoload in Godot) that tracks dictionaries of NPCs.
    *   Tracks: Affection Level, Gifts Given Today (Boolean), Dialogue Progression Node, and Event Triggers.
*   **Combat System (Hitbox / Hurtbox Pattern):**
    *   Separate logic using specific `Area2D` nodes for dealing damage (Hitbox) and taking damage (Hurtbox). Weapons spawn Temporary Hitboxes. Actors (Player/NPCs) have Hurtboxes with stats.
    *   Allows complex things like magic AOE (Area of Effect) simply by instantiating a large `CollisionShape2D`.

## 3. The Minimum Viable Product (MVP) Schedule
An MVP should prove the "fun" of the core loops: Combat and Romance. Farming can wait.

### Phase 1: Foundation (Weeks 1 - 2)
*   Setup project repository.
*   Initialize base character controller (Top-down 8-way or 4-way movement).
*   Setup camera follow and basic environment collisions.
*   *AI prompt focus:* Basic 2D kinematics, physics layers.

### Phase 2: Deep Combat Prototyping (Weeks 3 - 5)
*   Implement State Machine for Player.
*   Implement Dodge roll mechanics (with I-frames / invulnerability windows).
*   Create Melee Attack (Hitbox/Hurtbox system) and 1 Magic Attack (Projectile).
*   Create 1 basic Enemy with simple AI (Chase, Attack, Die).
*   *AI prompt focus:* Hitbox/Hurtbox logic, AI pathfinding (NavMesh).

### Phase 3: The Social & Romance Core (Weeks 6 - 8)
*   Integrate Ink/Yarn Spinner.
*   Create UI for dialogue textbox.
*   Setup Node/NPC interaction area. When the player presses 'Interact', dialogue pops up.
*   Create 1 "Romanceable" NPC. Implement affection tracking (gift-giving or dialogue choices raising a hidden score).
*   *AI prompt focus:* Raycast interactables, Singleton dictionary management, JSON saving/loading.

### Phase 4: Tying the Loop & Polish (Weeks 9 - 10)
*   Create a small scenario: Talk to the NPC, they ask you to retrieve an item from a combat zone.
*   Fight the enemy, get the item, return it to the NPC to see relationship points increase.
*   Implement standard UI (Health bar, basic inventory slots for equipable weapon/armor).

## 4. How to Utilize AI for this Pipeline
1.  **Code Generation:** Focus on one component at a time. Ask me to generated "just the inventory script" or "just the player movement script."
2.  **Asset Placeholders:** Use AI image generators temporarily for sprite sheets (e.g., Midjourney), or grab free assets on Itch.io while building the code prototype.
3.  **Dialogue Generation:** Provide your NPC persona rules to ChatGPT/Claude and ask it to generate 10 branching dialogues matching Ink syntax.
