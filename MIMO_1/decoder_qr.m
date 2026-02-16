import javax.imageio.ImageIO;
import java.io.File;
import com.google.zxing.*;
import com.google.zxing.common.*;
import com.google.zxing.client.j2se.*;

try
    file = File('C:\Users\admin\Desktop\zxing_generated_qr.png');
    bufferedImage = ImageIO.read(file);

    source = BufferedImageLuminanceSource(bufferedImage);  % Now it will work
    bitmap = BinaryBitmap(HybridBinarizer(source));

    reader = MultiFormatReader();
    result = reader.decode(bitmap);

    decodedText = char(result.getText());
    disp(['✅ Decoded QR content: ', decodedText]);

catch e
    if contains(e.message, 'NotFoundException')
        disp('⚠️ QR code not found in the image. Check image clarity and content.');
    else
        rethrow(e);
    end
end