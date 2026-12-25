package bartendersimulatorgame;

import javax.swing.*;
import java.util.*;
import java.awt.event.*;
import java.awt.*;

public class MainApplication extends JFrame {

    private JComboBox<String> combo;
    private static final String[] Themes = {"The Rooftop", "The Beach", "Maid Cafe", "Thai Temple Festival", "Random"};
    private Random rand = new Random();
    private JButton StartButton;
    private JList<String> Soundlevel;
    private JLabel SoundIcon;
    private int selectedTheme;
    private MainApplication currentFrame = this;
    private JLabel backgroundLabel;
    private int framewidth = MyConstants.FRAME_WIDTH;
    private int frameheight = MyConstants.FRAME_HEIGHT;
    private int buttonwidth = MyConstants.BUTTONWIDTH;
    private int buttonheight = MyConstants.BUTTONHEIGHT;
    private MyImageIcon background;

    public static void main(String[] args) {
        new MainApplication();
    }

    public MainApplication() {
        setTitle("Bartender");
        setSize(framewidth, frameheight);
        setLocationRelativeTo(null);
        setDefaultCloseOperation(WindowConstants.EXIT_ON_CLOSE);

        JLayeredPane layeredPane = new JLayeredPane();
        setContentPane(layeredPane);
        layeredPane.setLayout(null);

        Background(layeredPane);
        ControlPanel(layeredPane);
        setVisible(true);
    }

    private void Background(JLayeredPane layeredPane) {
        backgroundLabel = new JLabel();
        background = new MyImageIcon(MyConstants.STARTFRAME).resize(framewidth, frameheight);
        backgroundLabel.setIcon(background);
        backgroundLabel.setBounds(0, 0, framewidth, frameheight);
        layeredPane.add(backgroundLabel, Integer.valueOf(1));
    }

    private void ControlPanel(JLayeredPane layeredPane) {
        JPanel control = new JPanel();
        control.setLayout(null);
        control.setOpaque(false);
        control.setBounds(275, 250, 250, 200);

        selectTheme();
        combo.setBounds(50, 20, 150, 30);
        control.add(combo);

        layeredPane.add(control, Integer.valueOf(2));

        StartButton = new JButton(new MyImageIcon(MyConstants.STARTBUTTON));
        StartButton.setBounds(160, 240, buttonwidth, buttonheight);
        StartButton.setOpaque(false);
        StartButton.setContentAreaFilled(false);
        StartButton.setBorderPainted(false);
        StartButton.setFocusPainted(false);
        StartButton.addActionListener(e -> EnterName());

        layeredPane.add(StartButton, Integer.valueOf(2));
    }

    private GameFrame createGameFrame(String theme) {
        switch(theme) {
            case "The Rooftop": return new GameFrame("Rooftop");
            case "The Beach": return new GameFrame("Beach");
            case "Maid Cafe": return new GameFrame("MaidCafe");
            case "Thai Temple Festival": return new GameFrame("ThaiTempleFestival");
            case "Random": 
                return new GameFrame(Themes[rand.nextInt(4)]);
            default: return new GameFrame("Rooftop");
        }
    }

    private void selectTheme() {
        combo = new JComboBox<>(Themes);
        combo.addItemListener(e -> {
            if (e.getStateChange() == ItemEvent.SELECTED) {
                int index = combo.getSelectedIndex();
                if (index == 4) selectedTheme = rand.nextInt(4) ;
                else selectedTheme = index;
            }
        });
    }

    private void startGame(String name) {
        String selectedThemeName = (String)combo.getSelectedItem();
        GameFrame gameFrame = createGameFrame(selectedThemeName);
        
        this.setVisible(false);
        gameFrame.setVisible(true);
        gameFrame.PlaySound();
        gameFrame.SetName(name);
        gameFrame.requestFocus();
        
        gameFrame.addKeyListener(new KeyAdapter() {
            @Override
            public void keyPressed(KeyEvent e) {
                if (e.getKeyCode() == KeyEvent.VK_ESCAPE) {
                    gameFrame.setVisible(false);
                    gameFrame.StopSound();
                    currentFrame.setVisible(true);
                    currentFrame.requestFocus();
                }
            }
        });
    }

    public void EnterName() {
        JDialog nameDialog = new JDialog(this, "Bartender Name", true);
        nameDialog.setLayout(null);
        nameDialog.setSize(300, 150);
        nameDialog.setLocationRelativeTo(this);
        nameDialog.setDefaultCloseOperation(WindowConstants.DISPOSE_ON_CLOSE);

        JLabel instructionLabel = new JLabel("Enter Bartender Name:");
        instructionLabel.setBounds(20, 20, 200, 20);
        nameDialog.add(instructionLabel);

        JTextField nameField = new JTextField();
        nameField.setBounds(20, 50, 260, 25);
        nameField.setFont(new Font("Arial", Font.PLAIN, 12));
        nameDialog.add(nameField);

        JButton confirmButton = new JButton("Confirm");
        confirmButton.setBounds(100, 90, 100, 25);
        nameDialog.add(confirmButton);

        confirmButton.addActionListener(e -> {
            String name = nameField.getText();

            if (name.isEmpty()) {
                JOptionPane.showMessageDialog(nameDialog,
                        "Name cannot be empty!",
                        "Error",
                        JOptionPane.ERROR_MESSAGE);
            } else if (name.length() > 15) {
                JOptionPane.showMessageDialog(nameDialog,
                        "Name cannot exceed 15 characters!",
                        "Error",
                        JOptionPane.ERROR_MESSAGE);
            } else {
                nameDialog.dispose();
                startGame(name);
            }
        });
        
        nameField.addKeyListener(new KeyAdapter() {
            @Override
            public void keyPressed(KeyEvent e) {
                if (e.getKeyCode() == KeyEvent.VK_ENTER) {
                    String name = nameField.getText();

                    if (name.isEmpty()) {
                        JOptionPane.showMessageDialog(nameDialog,
                                "Name cannot be empty!",
                                "Error",
                                JOptionPane.ERROR_MESSAGE);
                    } else if (name.length() > 15) {
                        JOptionPane.showMessageDialog(nameDialog,
                                "Name cannot exceed 15 characters!",
                                "Error",
                                JOptionPane.ERROR_MESSAGE);
                    } else {
                        nameDialog.dispose();
                        startGame(name);
                    }
                }
            }
        });
        nameDialog.setVisible(true);
    }
}