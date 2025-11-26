<?php
require 'vendor/autoload.php';
use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

$mail = new PHPMailer(true);
try {
    $mail->isSMTP();
    $mail->Host = 'smtp.gmail.com';
    $mail->SMTPAuth = true;
    $mail->Username = 'anthonycrausus14.ncmc@gmail.com';
    $mail->Password = 'exxcyvqqrzyphlgl';
    $mail->SMTPSecure = 'tls';
    $mail->Port = 587;

    $mail->setFrom('anthonycrausus14.ncmc@gmail.com', 'Test');
    $mail->addAddress('takasukunami76@gmail.com');

    $mail->isHTML(true);
    $mail->Subject = 'Test Email';
    $mail->Body    = 'This is a test email';

    $mail->SMTPDebug = 2;  // verbose output
    $mail->send();
    echo 'Email sent!';
} catch (Exception $e) {
    echo "Mailer Error: " . $mail->ErrorInfo;
}
