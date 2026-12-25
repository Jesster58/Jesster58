# Jesster58

I build data pipelines and small games. My favorite way to learn a new language is to take one feature apart until I can explain every step.

## One game, two engines

I started with a terminal shooter in Blood, then rebuilt it in Godot with a Rust simulation. Both games have a single-step mode so you can watch the same shot travel through two different implementations.

[![Drift II paused mid-flight, with a squad entering and a missile aimed at the player](https://raw.githubusercontent.com/Jesster58/drift-godot/main/docs/flight.png)](https://github.com/Jesster58/drift-godot)

| Project | What to look for |
| --- | --- |
| [Drift](https://github.com/Jesster58/drift) · Blood | A terminal game with fixed-size object pools, a 20 Hz simulation and a [test pilot that clears all five waves](https://github.com/Jesster58/drift/blob/main/drift_tests.blood). |
| [Drift II](https://github.com/Jesster58/drift-godot) · Godot, Rust, Blood | GDScript handles input and rendering. Rust owns combat. Blood generates formations through a [small C interface](https://github.com/Jesster58/drift-godot/blob/main/rust/src/patterns.rs). |

**Play on Linux x86-64** · [Download Drift](https://github.com/Jesster58/drift/releases/latest) · [Download Drift II](https://github.com/Jesster58/drift-godot/releases/latest)

### Follow one shot

Press **N** on either title screen, fire once with **Space**, then tap **N** thirteen times. On tick 14 the center drone explodes. Stay in that lane until tick 54 and its power cell becomes your shield.

[Read the terminal walkthrough](https://github.com/Jesster58/drift/blob/main/WALKTHROUGH.md) · [Trace the same shot across three languages](https://github.com/Jesster58/drift-godot/blob/main/WALKTHROUGH.md)
