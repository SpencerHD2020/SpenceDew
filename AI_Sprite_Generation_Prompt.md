# AI Sprite Generation Prompt Template

Use this base prompt when generating sprites for the SpenceDew game. Add specific details about the character, pose, or action after the base requirements.

---

## Base Prompt Template

```
Create a 2D game sprite with the following specifications:

TECHNICAL REQUIREMENTS:
- Style: Pixel art / Hand-drawn 2D game art
- Resolution: 128x128 pixels (or 256x256 for high detail)
- Transparent background (PNG format)
- Centered character in frame with minimal empty space
- Consistent art style with clean, readable silhouette
- Color palette: [vibrant/muted/specific colors if needed]

SPRITE SPECIFICATIONS:
- View: Top-down / Isometric / Side view (choose based on your game camera)
- Character pose: [DESCRIBE SPECIFIC POSE HERE]
- Action/State: [idle/walking/attacking/casting/etc.]
- Direction facing: [front/back/left/right/down/up]
- Equipment visible: [sword/staff/armor/casual clothes/etc.]

STYLE GUIDELINES:
- Similar to Stardew Valley / Celeste / [reference game]
- Lighting: Soft top-down lighting
- No complex backgrounds (transparent or solid color)
- Character should be easily distinguishable at small scale

[ADD YOUR SPECIFIC DETAILS HERE]
```

---

## Example Usage

### Example 1: Player Character Idle
```
Create a 2D game sprite with the following specifications:

TECHNICAL REQUIREMENTS:
- Style: Pixel art
- Resolution: 128x128 pixels
- Transparent background (PNG format)
- Centered character in frame
- Vibrant, fantasy color palette

SPRITE SPECIFICATIONS:
- View: Top-down at 45-degree angle
- Character pose: Standing idle, relaxed posture
- Action/State: Idle/neutral
- Direction facing: Down (toward camera)
- Equipment visible: Simple adventurer outfit, visible sword on hip

Young adventurer character, medium build, brown hair, confident expression, 
ready for adventure but relaxed stance.
```

### Example 2: Attack Animation Frame
```
Create a 2D game sprite with the following specifications:

TECHNICAL REQUIREMENTS:
- Style: Pixel art
- Resolution: 128x128 pixels
- Transparent background (PNG format)
- Centered character in frame
- Match existing character style

SPRITE SPECIFICATIONS:
- View: Top-down at 45-degree angle
- Character pose: Mid-swing with sword
- Action/State: Attacking - frame 2 of 3 (full extension)
- Direction facing: Right
- Equipment visible: Sword fully extended to the right side

Same young adventurer character as idle sprite, dynamic pose with sword 
extended, showing motion and energy, weight shifted into the attack.
```

### Example 3: Enemy Character
```
Create a 2D game sprite with the following specifications:

TECHNICAL REQUIREMENTS:
- Style: Pixel art
- Resolution: 96x96 pixels (smaller than player)
- Transparent background (PNG format)
- Centered character in frame

SPRITE SPECIFICATIONS:
- View: Top-down at 45-degree angle
- Character pose: Menacing stance
- Action/State: Idle/patrol
- Direction facing: Down
- Equipment visible: Basic enemy gear

Small goblin enemy, green skin, crude wooden club, hunched posture,
simple design that's clearly hostile but fits the game's style.
```

---

## Tips for Consistent Sprite Sets

1. **Reference Your First Sprite**: After generating your first character sprite, reference it in future prompts:
   - "Match the art style and proportions of the attached reference image"
   - Include the first generated sprite as reference

2. **Animation Frames**: For multi-frame animations, generate one frame at a time:
   - Frame 1: "Beginning of swing, sword raised"
   - Frame 2: "Mid-swing, sword at peak motion"
   - Frame 3: "Follow-through, sword extended"

3. **Directional Sprites**: Generate all 4 or 8 directions with identical descriptions except direction:
   - "Direction facing: Up/Down/Left/Right"

4. **Batch Generation**: Save all related sprites with clear naming:
   - `player_idle_down.png`
   - `player_attack_right_01.png`
   - `player_attack_right_02.png`
   - `enemy_goblin_idle_down.png`

---

## Godot Import Settings

After generating sprites:

1. **Import as Texture2D** for static sprites
2. **For sprite sheets**: Arrange frames in grid, import with HFrames/VFrames set
3. **Recommended sizes**:
   - Player: 128x128 or 256x256
   - Enemies: 64x64, 96x96, or 128x128 depending on size
   - Props/Items: 32x32 or 64x64

4. **Pixel Art Settings in Godot**:
   - Filter: Nearest (no blur)
   - Compress: Lossless or VRAM Uncompressed
   - Mipmaps: Disabled

---

## AI Tools Recommended

- **DALL-E 3** (via ChatGPT Plus): Good for consistent style
- **Midjourney**: Excellent quality, good with pixel art
- **Stable Diffusion** (local): Full control, free
- **Leonardo.AI**: Game asset focused

Remember to add `--ar 1:1` (Midjourney) or specify "square aspect ratio" to ensure proper framing.
