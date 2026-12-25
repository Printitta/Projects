# Bartender Simulator Game

An interactive Java Swing game where players choose a setting, mix ingredients, shake a drink, select a glass, and view their score. Developed as University Group Project 3.

## Features

- Four themed settings: Rooftop, Beach, Maid Cafe, and Thai Temple Festival.
- Bartender name entry and a graphical ingredient selection interface.
- Pouring, shaking, serving, and glass selection interactions.
- A results screen that scores the drink's ingredients.
- Theme music and sound effects.

## Technologies

Java, Swing, AWT, event listeners, object-oriented programming, and the Java Sound API. No external libraries are required.

## Files

| File or folder | Purpose |
| --- | --- |
| `MainApplication.java` | Entry point, theme selection, and name entry |
| `GameFrame.java` | Gameplay interface and controls |
| `Element.java` | Ingredient and character classes |
| `Result.java` | Drink scoring and results screen |
| `Utilities.java` | Asset paths, image helpers, and sound playback |
| `resources/` | Images and audio organized by theme |
| `Instruction.mov` | Original demonstration video, stored with Git LFS |
| `readme.txt` | Original group credits |

## Run locally

Use JDK 17 or later and a graphical desktop environment. If you cloned this repository, install Git LFS and run `git lfs pull` to retrieve the full demonstration video.

From this project's folder, run the following in macOS/Linux or Git Bash:

```sh
mkdir -p src/main/java/Project3_6680091/resources out
cp -R resources/. src/main/java/Project3_6680091/resources/
javac -d out *.java
java -cp out Project3_6680091.MainApplication
```

The resource copy matches the original hard-coded asset path. Keep the working directory set to this project's folder.

## Controls

1. Choose a theme, click Start, and enter a bartender name.
2. Select an ingredient with the mouse.
3. Press **Space** to pour; the drink holds up to seven shots.
4. Press **Enter** to shake after adding an ingredient.
5. Press **S** to serve and choose a glass.
6. Press **R** after serving to view the score.
7. Press **Esc** to return to the start screen during gameplay.

## Existing limitations

The original code references `selectGlass.png`, while the supplied file is named `SelectGlass.png`. On case-sensitive filesystems, create a matching copy before launching:

```sh
cp src/main/java/Project3_6680091/resources/baseitem/SelectGlass.png src/main/java/Project3_6680091/resources/baseitem/selectGlass.png
```

The Random theme option passes display names instead of resource folder names in the original code. Choose one of the four named themes for the intended asset paths.

## Coursework credits

This was a group university project. The original team credits are preserved in [readme.txt](readme.txt).
