package Project3_6680091;

import java.awt.Image;
import javax.sound.sampled.AudioInputStream;
import javax.sound.sampled.AudioSystem;
import javax.sound.sampled.Clip;
import javax.sound.sampled.FloatControl;
import javax.swing.ImageIcon;

interface MyConstants {
    static final String PATH           = "src/main/java/Project3_6680091/resources/";
    static final String BASEPATH       = PATH + "baseitem/";
    static final String FILE_BG        = "/bg.png";
    static final String FILE_RS        = "/rs.png";
    
       //----- Sizes and locations
    static final int FRAME_WIDTH   = 800;
    static final int FRAME_HEIGHT  = 500;
    static final int BUTTONWIDTH    = 150;
    static final int BUTTONHEIGHT   = 100;
    
    //shot level
    static final String SHOT0 = BASEPATH + "shot0.png";
    static final String SHOT1 = BASEPATH + "shot1.png";
    static final String SHOT2 = BASEPATH + "shot2.png";
    static final String SHOT3 = BASEPATH + "shot3.png";
    static final String SHOT4 = BASEPATH + "shot4.png";
    static final String SHOT5 = BASEPATH + "shot5.png";
    static final String SHOT6 = BASEPATH + "shot6.png";
    static final String SHOT7 = BASEPATH + "shot7.png";

    static final String GIN = BASEPATH + "ginAlcohol.png";
    static final String MILK = BASEPATH +"milk.png";
    static final String ORANGE = BASEPATH +"orangeJuice.png";
    static final String PASSION = BASEPATH +"passionfruitJuice.png";
    static final String POMEGRANATE = BASEPATH +"pomegranateJuice.png";
    static final String RUM = BASEPATH +"rumAlcohol.png";
    static final String SODA = BASEPATH +"soda.png";
    static final String TEQUILA = BASEPATH +"tequilaAlcohol.png";
    static final String VODKA = BASEPATH +"vodkaAlcohol.png";
    static final String MARTINI = BASEPATH +"martiniAlcohol.png";
    static final String ICE = BASEPATH + "icebucket.png";
    static final String LEMON = BASEPATH + "lemon.png";
    static final String SOUND = "/song.wav";
    static final String POURSOUND ="Pour.wav";
    static final String SHAKESOUND ="Shake.wav";
    static final String HOLD = "/Hold.png";
    static final String SHAKE1 = "/Shake1.png";
    static final String SHAKE2 = "/Shake2.png";
    static final String POUR = "/pour.png";
    static final String DRINK = "/Drink.png"; 
    static final String WHISKEY = "/whiskeyAlcohol.png";
    static final String CHAMPAGNE = "/champagneSpe.png";
    static final String BLUE = "/bluehawaiiSpe.png";
    static final String COCONUT = "/coconutjuiceSpe.png";
    static final String LOVE = "/lovepotionSpe.png";
    static final String SAKE = "/sakeSpe.png";
    static final String YADONG = "/yadongSpe.png";
    static final String RICE = "/ricewhiskeySpe.png";
    static final String CHERRY = "/cherrySpe.png";
    static final String OLIVE = "/oliveSpe.png";
    static final String SEAWEED = "/seaweedSpe.png";
    static final String FRUIT = "/fruitsaladSpe.png";
    static final String ICECREAM = "/icecreamSpe.png";
    static final String WASABI = "/wasabiSpe.png";
    static final String DURIAN = "/durianSpe.png";
    static final String CHILLI = "/chillisaltSpe.png";
    static final String ON = BASEPATH + "soundOn.png";
    static final String OFF = BASEPATH + "soundOff.png";
    static final String EXITBUTTON = BASEPATH + "ExitButton.png";
    static final String STARTFRAME = BASEPATH + "StartFrame.png";
    static final String STARTBUTTON = BASEPATH + "StartButton.png";
    static final String SELECTGLASS = BASEPATH + "selectGlass.png";

    
}
class MyImageIcon extends ImageIcon
{
    public MyImageIcon(String fname)  { super(fname); }
    public MyImageIcon(Image image)   { super(image); }

    public MyImageIcon resize(int width, int height)
    {
	Image oldimg = this.getImage();
	Image newimg = oldimg.getScaledInstance(width, height, java.awt.Image.SCALE_SMOOTH);
        return new MyImageIcon(newimg);
    }
}

class MySoundEffect {

    private Clip clip;
    private FloatControl gainControl;

    public MySoundEffect(String filename) {
        try {
            java.io.File file = new java.io.File(filename);
            AudioInputStream audioStream = AudioSystem.getAudioInputStream(file);
            clip = AudioSystem.getClip();
            clip.open(audioStream);
            if (clip.isControlSupported(FloatControl.Type.MASTER_GAIN)) {
                gainControl = (FloatControl) clip.getControl(FloatControl.Type.MASTER_GAIN);
            } else {
                //System.out.println("Master Gain control is not supported by this audio system.");
                gainControl = null;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void playOnce() {
        if (clip != null) {
            clip.setMicrosecondPosition(0);
            clip.start();
        }
    }

    public void playLoop() {
        if (clip != null) {
            clip.loop(Clip.LOOP_CONTINUOUSLY);
        }
    }

    public void stop() {
        if (clip != null) {
            clip.stop();
        }
    }

    public void setVolume(float gain) {
        if (gainControl != null){
        if (gain < 0.0f) {
            gain = 0.0f;
        }
        if (gain > 1.0f) {
            gain = 1.0f;
        }
        float dB = (float) (Math.log(gain) / Math.log(10.0) * 20.0);
        gainControl.setValue(dB);
        }
    }
}



