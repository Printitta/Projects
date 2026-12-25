package bartendersimulatorgame;

import java.awt.event.*;
import java.util.*;
import java.awt.*;
import javax.swing.*;

public class Result extends JFrame {

    private String theme;
    private String path = MyConstants.PATH;
    private int frameWidth = MyConstants.FRAME_WIDTH;
    private int frameHeight = MyConstants.FRAME_HEIGHT;
    private int buttonwidth = MyConstants.BUTTONWIDTH;
    private int buttonheight = MyConstants.BUTTONHEIGHT;
    private MyImageIcon backgroundImg;
    private JLabel contentpane;
    private JButton ExitButton;
    private JButton ScoreBoard;
    private MySoundEffect themeSound;
    private JTextField scoreText;
    private boolean isHome = false;
    private GameFrame parentFrame;

    public Result() {
    }

    ;
    public Result(String theme, ArrayList<Ingredient> pouredIngredients, GameFrame pf) {

        this.theme = theme;
        parentFrame = pf;

        setTitle("Result");
        setSize(frameWidth, frameHeight);
        setDefaultCloseOperation(WindowConstants.EXIT_ON_CLOSE);
        setLocationRelativeTo(null);
        setLayout(new BorderLayout());

        setContentPane(contentpane = new JLabel());
        contentpane.setLayout(null);

        backgroundImg = new MyImageIcon(path + theme + MyConstants.FILE_RS).resize(frameWidth, frameHeight);
        contentpane.setIcon(backgroundImg);
        setVisible(true);
        requestFocus();
        addKeyListener(new KeyAdapter() {
            @Override
            public void keyPressed(KeyEvent e) {
                switch (e.getKeyCode()) {
                    case 27 -> { // ESC key
                        BackHome();
                    }
                }
            }
        });

        int score = calculateScore(pouredIngredients);

        scoreText = new JTextField(String.valueOf(score));
        scoreText.setFont(new Font("Arial", Font.BOLD, 180));
        scoreText.setForeground(Color.WHITE);
        scoreText.setEditable(false);
        scoreText.setOpaque(false);
        scoreText.setBorder(null);
        scoreText.setHorizontalAlignment(JTextField.CENTER);
        if (score < 100) {
            scoreText.setBounds(310, 180, 200, 200);
        } else if (score < 10) {
            scoreText.setBounds(290, 180, 80, 200);
        } else {
            scoreText.setBounds(310, 180, 300, 200);
        }
        contentpane.add(scoreText);

        ExitButton = new JButton(new MyImageIcon(MyConstants.EXITBUTTON));
        ExitButton.setBounds(325, 350, buttonwidth, buttonheight);
        ExitButton.setOpaque(false);
        ExitButton.setContentAreaFilled(false);
        ExitButton.setBorderPainted(false);
        ExitButton.setFocusPainted(false);
        contentpane.add(ExitButton);
        ExitButton.addActionListener(e -> System.exit(0));

        revalidate();
        repaint();
    }

    public int calculateScore(ArrayList<Ingredient> poured) {
        int score = 30, conditionScore = 0; // default
        score += checkCombination(poured);
        score = checkCondition(poured, score);
        if (score < 0) {
            return 0;
        }
        if (score > 100) {
            return 100;
        }
        return score;
    }

    public int checkCombination(ArrayList<Ingredient> poured) { // for determining score
        Random rand = new Random();
        int comboScore = 0;
        Ingredient first, second;
        ArrayList<Ingredient> ingredients = parentFrame.getAllIngredients();
        for (int i = 0; i < 15; i++) { // random 15 combinations that will +/- score
            first = ingredients.get(rand.nextInt(ingredients.size() - 1));
            while (true) {
                second = ingredients.get(rand.nextInt(ingredients.size() - 1));
                if (second != first) {
                    break;
                }
            }
            for (Ingredient p : poured) { // +/- score if the drink contains combo
                if (p == first) {
                    for (Ingredient q : poured) {
                        if (q == second) {
                            comboScore += rand.nextInt(-5, 15);
                        }
                    }
                }
            }
        }
        return comboScore;
    }

    public int checkCondition(ArrayList<Ingredient> poured, int score) { // for determining score
        int alcoholCount = 0, sweetenerCount = 0, mixerCount = 0, toppingCount = 0, durianCount = 0;
        String category;
        Random rand = new Random();
        for (Ingredient p : poured) {
            if (p.getName().compareToIgnoreCase("Durian") == 0) {
                durianCount++;
            }
            category = p.getCategory();
            switch (category) {
                case "Alcohol" ->
                    alcoholCount++;
                case "Sweetener" ->
                    sweetenerCount++;
                case "Mixer" ->
                    mixerCount++;
                case "Topping" ->
                    toppingCount++;
            }
        }

        if (durianCount >= 1 && alcoholCount >= 1) {
            return -1;
        }
        if (alcoholCount == 0 && sweetenerCount == 0 && mixerCount == 0) { // no liquid
            return -1;
        }
        if (alcoholCount >= 6) {
            return rand.nextInt(score / 2, score);
        }
        if (sweetenerCount == 7) {
            return rand.nextInt(40, 60);
        }
        if (alcoholCount > 2 && alcoholCount < 6) {
            score += rand.nextInt(10, 15);
        }
        if (sweetenerCount > 0 && sweetenerCount < 3) {
            score += rand.nextInt(10, 15);
        }
        return score;

    }

    private void BackHome() {
        parentFrame.dispose(); // Close the game frame
        this.dispose(); // Close the result frame
        new MainApplication().setVisible(true); // Show main menu
    }

    public void StopSound() {
        themeSound.stop();
    }

    public boolean isHome() {
        return isHome;
    }

}
