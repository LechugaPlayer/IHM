# I Hate Mosquitoes — Art direction

## The summer night

You're eight. There's no school tomorrow. The sheets are too hot, the fan clicks every time it turns, and somewhere in the room a mosquito has just gone quiet.

Keep the bedroom comforting even when the hunt gets ridiculous. The child takes every swing seriously. Let the comedy come from the effort involved in fighting something so small.

Use The Wind Waker as a reference for graphic shapes, expressive poses and cel shading, and Boku no Natsuyasumi for the rhythms of childhood summers. Design original characters, props and textures.

## Ten rules for every asset

1. Make the silhouette readable at gameplay size.
2. Establish the material through color before adding texture.
3. Let personality guide proportions and poses.
4. Exaggerate the feature that makes an object recognizable.
5. Give every shadow a deliberate hue.
6. Use movement to reveal character.
7. Make effects look hand-drawn.
8. Give bedroom details a connection to the child who lives here.
9. Keep the child, mosquito and reach of the racket easy to read.
10. See the world from a child's perspective. The wardrobe towers overhead and the racket feels like a legendary weapon.

## First-person framing

Use a child's eye height (1.28 m standing) and start with 76 degrees vertical FOV. Keep the central sight line clear and frame the racket on the right. Check all four walls, crawling height, jumps and the view from the pillow. Show reach on the crosshair.

## Build the room

Working setting — an early-2000s summer without a named country. Show the heat through an open window, a glass of water and sheets kicked aside. Pair the view outside with the [summer soundscape](design/audio.md). Use ceramic tiles, window bars, a plastic chair, wooden furniture and an oscillating fan. A CRT, wired controller and scattered discs suggest the period. Pick a few personal details such as a family drawing, a cardboard sword or a schoolbag abandoned for vacation.

Use broad shapes, soft corners, gentle curves and selective asymmetry. Exaggerate one defining feature per prop. Give the wardrobe big handles, the CRT a convex screen, the fan a thin neck under a wide cage and the blanket a few deep folds. Keep contact surfaces visually clear wherever the child can climb.

## Characters

- Child — 3–3.5 heads tall, large expressive eyes, minimal nose, flexible mouth, chunky locks of hair, short tapered limbs, oversized hands and rounded bare feet. Use a faded oversized shirt and loose shorts.
- Racket — oversized head and short, thick grip. Keep its silhouette separate from the body during anticipation.
- Mosquito — prominent eyes, long legs and an exaggerated proboscis. Keep the body legible when the thin parts disappear at distance.

## Palette and light

Use saturated midtones, warm pools of lamplight and cool moonlit shadows. Avoid pure black and white. Limit most props to two to four dominant colors. Reserve strong local contrast for the child, targets and interactive objects.

| Color | Hex | Role |
|---|---|---|
| Midnight blue | #293B69 | Exterior night |
| Periwinkle | #708CC5 | Moonlight |
| Butter yellow | #FFDB83 | Lamp |
| Tangerine | #EF9451 | Warm accents |
| Mint green | #78BD98 | Household objects |
| Coral red | #DD6254 | Clothing and toys |
| Vanilla | #F5E4BA | Walls and fabric |
| Chestnut | #A85D42 | Wood |

Let window bars cast broad shapes across the tiles. Use a bedside lamp to frame the bed and a restrained CRT flicker near the desk. Keep local colors recognizable at night. Use soft baked light, simple cast shadows and subtle contact darkening for the room. Keep moving characters crisp against it.

### Cel shading

Start with three discrete bands on characters and mosquitoes. For normalized surface normal N and direction toward the light L, use shadow below dot(N,L) = 0.15, base from 0.15 to below 0.75 and highlight from 0.75 upward. Tune under the actual room lighting. Author each band so the hue changes with brightness.

| Material | Shadow | Base | Highlight |
|---|---|---|---|
| Wood | #934F43 | #D68B54 | #FFBA72 |
| Skin example | #C57656 | #F2AB72 | #FFD398 |
| Blue fabric | #354E89 | #548BD0 | #83BDEA |
| Green plastic | #39716B | #64AB83 | #A0D78D |
| White fabric | #A6B3CF | #E7E5D5 | #FFF6D9 |

Use thin, dark, hue-matched outlines on the child and stronger ones on mosquitoes. Separate furniture with color. Paint internal details into textures. Leave lighting transitions unoutlined.

## Surface detail

Paint broad color changes, simple grain, patterns, folds and seams. A handful of curved strokes can describe wood. Avoid photographic surfaces, noisy wear, detailed normal maps and realistic reflections. Keep bloom subtle and skip heavy retro filters, motion blur and depth of field.

| Asset | Starting texture size |
|---|---|
| Small prop | 64 × 64 |
| Medium prop | 128 × 128 |
| Large furniture | 256 × 256 |
| Child | 512 × 512 |
| Room atlas | 1024 × 1024 |

## Motion and effects

Use limited animation deliberately. Test one waist-high swing from eye level. Hold the windup long enough to read the silhouette, sweep quickly through contact, then let the racket drag the child into a lopsided recovery on a miss. On a hit, briefly hold the contact pose. Keep movement and crosshair feedback responsive during pose holds.

If aiming at different heights looks awkward, try low, middle and overhead poses before adding continuous arm tracking. Let the eyes lead each change. Check that the visible racket path agrees with the hit test at each height.

Use clear key poses, anticipation, arcs, squash and stretch, follow-through and secondary motion. Let the kid scratch a bite, wipe sweat away, yawn or freeze when the buzzing stops. A miss can pull the whole body off balance.

| Swing phase | Starting duration | Pose |
|---|---|---|
| Anticipation | 80 ms | Pull racket back |
| Swing | 50 ms visual trial | Sweep through a painted arc |
| Hit stop | 35 ms | Hold contact on successful hits only |
| Follow-through | 120 ms | Carry rotation through the torso |
| Recovery | 150 ms | Regain balance |

These are visual trials. The [active collision window](design/core-loop.md) governs gameplay. Compare contact at both ends of the window before adopting a shorter visible sweep.

Use tapered streaks for swings and speed, a starburst for impact, angular yellow sparks for electricity, curling puffs for dust, blue droplets for sweat and sparse translucent curves for airflow. Keep effects short enough to see the next target. Let curtains and the fan move quietly in the background.

## Review before accepting an asset

- View it at actual gameplay resolution under both lamp and moonlight.
- Check its silhouette and value contrast in a grayscale screenshot.
- Move the child and a mosquito past it. Check for occlusion, false targets and confusing depth.
- Watch one hit and one miss at normal speed. Can you tell why each happened?
- Remove detail that disappears at gameplay size or competes with the hunt.
