# Level 1 - Ruang Tamu (Living Room)
## State: Dasar Listrik (Basic Electricity)

### FSM Flow
```
Level1_Active → PuzzleKabel → PuzzleTV → Level1_Complete
```

## Puzzle 1: Kabel Listrik (Electrical Wiring Puzzle)

### Objective
Player must correctly connect electrical components to complete the circuit and light up a lamp.

### Components
- Battery (+ and - terminals)
- Switch (Saklar)
- Light bulb (Lampu)
- Wires (Kabel)

### Mechanics
- **Drag & Connect**: Player drags wires to connect components in the correct order
- **Correct Sequence**: (+ Battery) → Switch → Light bulb → (- Battery)
- **Failure State**: If connected incorrectly (e.g., wrong polarity with red wire), transition to Failed state
- **Success State**: When correctly connected:
  - Light bulb illuminates
  - Player receives "Kunci Energi #1" (Energy Key #1)
  - Transition to next puzzle

### Visual Implementation
- Interactive electrical panel on the living room wall
- Color-coded wires (red for positive, black for negative)
- Component icons that can be connected via drag and drop
- Visual feedback for connections (glowing when active)

## Puzzle 2: TV Tua (Old TV Puzzle)

### Objective
Player must correctly power on and operate an old television to receive important information.

### Steps
1. **Plug in the cable** (Colok kabel)
2. **Turn on main switch** (Saklar utama ON)
3. **Press power button** (Tombol Power)
4. **Tune to correct channel** (Atur channel)

### Mechanics
- Sequential interaction with TV components
- Channel tuning mini-game (possibly a rotary dial or button sequence)

### Failure State
- If any step is missed or done out of order, TV remains off
- Transition to Failed state

### Success State
- TV turns on and displays recording from scientist
- Kitchen door unlocks
- Transition to Level1_Complete state

### Visual Implementation
- Old CRT television model in the living room
- Interactive controls:
  - Power cord that can be plugged/unplugged
  - Main power switch
  - Power button
  - Channel tuner
- Screen that displays different visuals based on state

## FSM Transitions

### Level1_Active
- Initial state when player enters the living room
- All interactive elements are available
- Player can explore the environment

### PuzzleKabel
- Triggered when player interacts with electrical panel
- Wire connection mini-game
- Transitions:
  - Success → PuzzleTV
  - Failure → Failed state (retry)

### PuzzleTV
- Triggered after successfully completing PuzzleKabel
- TV operation sequence
- Transitions:
  - Success → Level1_Complete
  - Failure → Failed state (retry)

### Level1_Complete
- Both puzzles successfully completed
- Kitchen door opens automatically
- Player can now proceed to Level 2
- Visual cue: Open kitchen door pathway

### Failed State
- Occurs when either puzzle is incorrectly solved
- Visual/audio feedback for error
- Player must retry the current puzzle
- Reset to previous puzzle state

## Environmental Integration

### Living Room Elements
- Electrical panel on wall for PuzzleKabel
- Old television for PuzzleTV
- Sealed kitchen door that opens upon completion
- Decorative elements that provide atmosphere but no gameplay function

### Exploration Phase
- Before puzzles are activated, player can explore the room
- Visual cues guide player to interactive elements
- Environmental storytelling through room details

## Progression Logic
1. Player enters living room (Level1_Active)
2. Player finds and interacts with electrical panel
3. Solve PuzzleKabel to get Energy Key #1
4. Find and interact with old TV
5. Solve PuzzleTV to unlock kitchen door
6. Level1_Complete state reached automatically
7. Kitchen door opens, pathway to Level 2 revealed