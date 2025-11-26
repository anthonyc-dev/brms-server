<?php

namespace App\Http\Controllers\Services;

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;
use Illuminate\Support\Facades\Log;

class PHPMailService
{
    public function sendMail($toEmail, $toName, $subject, $body)
    {
        $mail = new PHPMailer(true);

        // These values are hard-coded as per .env (lines 17-24)
        $MAIL_HOST = 'smtp.gmail.com';
        $MAIL_PORT = 587;
        $MAIL_USERNAME = 'anthonycrausus14.ncmc@gmail.com';
        $MAIL_PASSWORD = 'exxcyvqqrzyphlgl';
        $MAIL_ENCRYPTION = 'tls';
        $MAIL_FROM_ADDRESS = 'anthonycrausus14.ncmc@gmail.com';
        $MAIL_FROM_NAME = "Barangay Record Management System";

        try {
            $mail->isSMTP();
            $mail->Host       = $MAIL_HOST;
            $mail->SMTPAuth   = true;
            $mail->Username   = $MAIL_USERNAME;
            $mail->Password   = $MAIL_PASSWORD;
            $mail->SMTPSecure = $MAIL_ENCRYPTION;
            $mail->Port       = $MAIL_PORT;

            $mail->setFrom($MAIL_FROM_ADDRESS, $MAIL_FROM_NAME);
            $mail->addAddress($toEmail, $toName);

            $mail->isHTML(true);
            $mail->Subject = $subject;
            $mail->Body    = $body;

            // Debug output to Laravel log
            $mail->SMTPDebug = 0;
            // $mail->Debugoutput = 'error_log';

            $mail->send();

            return ['success' => true];
        } catch (Exception $e) {
            Log::error('PHPMailer Error: ' . $e->getMessage());

            // Return failure info
            return [
                'success' => false,
                'error' => $e->getMessage(),
            ];
        }
    }
    
}
