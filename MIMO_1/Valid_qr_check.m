try
    file = java.io.File('C:\Users\admin\Desktop\zxing_generated_qr.png');
    bufferedImage = javax.imageio.ImageIO.read(file);

    source = BufferedImageLuminanceSource(bufferedImage);
    bitmap = BinaryBitmap(HybridBinarizer(source));

    reader = MultiFormatReader();
    result = reader.decode(bitmap);

    decodedText = char(result.getText());
    disp(['Decoded QR content: ', decodedText]);

catch e
    if contains(e.message, 'NotFoundException')
        disp('⚠️ QR code not found in the image. Check image clarity and format.');
    else
        rethrow(e);
    end
end