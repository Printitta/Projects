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

Use **JDK 17 or later** and a graphical desktop environment. Open a terminal in this project's folder and run:

```sh
javac -d out *.java
java -cp out bartendersimulatorgame.MainApplication
```

The game reads images and sounds directly from `resources/`. No resource copies or extra source folders are needed. The optional demonstration video uses Git LFS; run `git lfs pull` after cloning to download it.

The Java package is `bartendersimulatorgame`. Package names cannot contain spaces, so it uses the project name in lowercase without spaces. Keep the working directory set to `Bartender Simulator Game` when running from a terminal or IDE.

## Controls

1. Choose a theme, click Start, and enter a bartender name.
2. Select an ingredient with the mouse.
3. Press **Space** to pour; the drink holds up to seven shots.
4. Press **Enter** to shake after adding an ingredient.
5. Press **S** to serve and choose a glass.
6. Press **R** after serving to view the score.
7. Press **Esc** to return to the start screen during gameplay.

## Existing limitations

The Random theme option passes display names instead of resource folder names in the original code. Choose one of the four named themes for the intended asset paths.

## Coursework credits

This was a group university project. The original team credits are preserved in [readme.txt](readme.txt).
