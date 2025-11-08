# Level 1 - Ruang Tamu (Living Room) FSM Implementation

## FSM State Transitions

```mermaid
graph TD
    Level1_Active -->|Interact with Electrical Panel| PuzzleKabel
    PuzzleKabel -->|Incorrect Connection| Failed[Kabel Failed]
    Failed -->|Retry| PuzzleKabel
    PuzzleKabel -->|Correct Connection| PuzzleTV
    PuzzleTV -->|Incorrect Sequence| TVFailed[TV Failed]
    TVFailed -->|Retry| PuzzleTV
    PuzzleTV -->|Correct Sequence| Level1_Complete
    Level1_Complete -->|Automatic Transition| Level2_Entry
```

## Detailed FSM Implementation

### Level1_Active State
- Player enters the living room with the Vivi Manga character
- Character can move freely using WASD/Arrow keys or mobile joystick
- Camera follows the character in third-person view
- Interactive objects are highlighted with pulsing green emissive effect:
  - Electrical panel (Box043) - near the wall
  - Old TV/Record player - in the entertainment area
- Kitchen door is visually sealed/closed
- Energy keys counter shows 0/2

### PuzzleKabel State
**Trigger:** Player presses 'E' key when near the electrical panel

**Implementation:**
1. UI overlay appears with circuit diagram
2. Player must drag wires to connect components in correct sequence:
   - Battery positive → Switch positive
   - Switch positive → Bulb positive
   - Bulb positive → Bulb negative
   - Bulb negative → Switch negative
   - Switch negative → Battery negative

**Failure State:**
- If incorrect connection is made, red wire appears and error message shows
- Player must press "Reset" button to try again
- No state change, remains in PuzzleKabel

**Success State:**
- All connections glow with correct colors
- Success message appears
- Energy key counter increments to 1/2
- UI overlay closes automatically
- Game state updates: `gameState.puzzlesSolved.cable = true`
- Player can now interact with TV

### PuzzleTV State
**Trigger:** Player presses 'E' key when near the TV AND cable puzzle is solved

**Implementation:**
1. UI overlay appears with TV control panel
2. Player must follow correct sequence:
   - Plug in power cable (drag connection)
   - Turn on main switch
   - Press power button
   - Tune to correct channel (channel 5)

**Failure State:**
- If sequence is incorrect or skipped, TV remains off
- Error message appears
- Player must press "Reset" to try again
- No state change, remains in PuzzleTV

**Success State:**
- TV screen lights up and shows scientist's recording
- Success message appears
- Kitchen door begins to open animation
- Game state updates: `gameState.puzzlesSolved.tv = true`
- UI overlay closes automatically

### Level1_Complete State
**Trigger:** Both puzzles successfully solved

**Implementation:**
1. Kitchen door automatically begins opening animation in the 3D scene
2. Visual cue: Door slides or swings open revealing pathway to kitchen
3. Audio cue: Door opening sound effect
4. Message appears: "Pintu dapur terbuka! Anda dapat melanjutkan ke Level 2."
5. Pathway to kitchen is now navigable

## Automatic Transition to Level 2

### Real 3D Object Interaction Process:

1. **Kitchen Door Unlocking:**
   - When TV puzzle is solved, a script triggers the kitchen door animation
   - The door model (part of the living room GLTF scene) receives a signal
   - Door rotates/slides open over 2-3 seconds with easing animation
   - Sound effect plays (creaking or mechanical door opening)

2. **Pathway Revelation:**
   - As door opens, the pathway to kitchen becomes visible
   - Lighting may adjust to highlight the new pathway
   - Particle effects or subtle glow to draw attention

3. **Character Navigation:**
   - Player controls the Vivi Manga character using:
     - WASD/Arrow keys (desktop)
     - Mobile joystick (touch devices)
   - Character walks naturally with walking animation
   - Camera continues to follow in third-person perspective

4. **Level Transition Trigger:**
   - Invisible trigger volume placed at kitchen doorway
   - When character enters this volume:
     - Game automatically loads Level 2 (kitchen.html)
     - Smooth transition effect (fade or wipe)
     - Level 2 begins with character positioned at kitchen entrance

### Technical Implementation Details:

**Door Animation:**
```javascript
// When TV puzzle is solved
if (puzzleType === 'tv' && isCorrect) {
    // Unlock kitchen door
    gameState.doorUnlocked = true;
    
    // Trigger door animation in 3D scene
    animateDoorOpening();
    
    // After door fully opens, enable transition
    setTimeout(() => {
        gameState.canTransition = true;
    }, 3000);
}

// In animation loop, check for door transition
function checkLevelTransition() {
    if (gameState.canTransition && isCharacterNearDoor()) {
        // Fade out
        fadeToBlack();
        setTimeout(() => {
            // Load next level
            window.location.href = 'kitchen.html';
        }, 1000);
    }
}
```

**Collision and Navigation:**
- Character collision detection prevents walking through walls/furniture
- Door area becomes navigable only after unlocking
- Pathfinding ensures character can reach the transition point

## Visual and Audio Feedback

### During Puzzles:
- Pulsing green highlight on interactive objects
- Emissive glow on correct connections
- Color-coded wires (red for positive, black for negative)
- Visual feedback for each step completed

### During Transition:
- Door opening animation with sound
- Particle effects or lighting changes
- On-screen message about progression
- Smooth level loading transition

### Character Animation:
- Walking animation plays when moving
- Idle pose when stationary
- Smooth turning animations
- Proper scaling to environment (0.5 for Vivi Manga model)

## Mobile Responsiveness

- Joystick controls for character movement on touch devices
- UI elements sized appropriately for touch interaction
- Puzzle interfaces adapted for touch dragging
- Visual indicators optimized for mobile screens

This implementation ensures that the transition from Level 1 to Level 2 is seamless and based on real 3D object interactions rather than UI elements, providing an immersive experience consistent with the 3D game environment.