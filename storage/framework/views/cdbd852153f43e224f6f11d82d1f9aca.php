<!-- resources/views/auth/email_verified.blade.php -->
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Email Verified</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f9fafb;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .card {
            background: white;
            padding: 50px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            text-align: center;
        }
        h1 { color: #10b981; }
        p { color: #374151; margin-top: 10px; }
        a.button {
            margin-top: 20px;
            display: inline-block;
            padding: 12px 24px;
            background: #3b82f6;
            color: white;
            text-decoration: none;
            border-radius: 8px;
        }
    </style>
</head>
<body>
    <div class="card">
        <h1>Thank You!</h1>
        <p>Your email has been successfully verified.</p>
        <a href="<?php echo e(url('/')); ?>" class="button">Go to Home</a>
    </div>
</body>
</html>
<?php /**PATH C:\Users\Hp\Desktop\Developer Files\Personal Project\brms\brms-api-main\brms-api-main\resources\views/auth/email_verified.blade.php ENDPATH**/ ?>