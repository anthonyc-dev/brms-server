<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Controllers\Services\PHPMailService;
use Illuminate\Http\Request;
use App\Models\RequestDocument;
use App\Models\Resident;

class DocumentRequestController extends Controller
{
    protected $mailer;

    public function __construct(PHPMailService $mailer)
    {
        $this->mailer = $mailer;
    }

    public function updateStatus(Request $request, $id)
    {
        $req = RequestDocument::findOrFail($id);
    
        $req->status = $request->status;
        $req->save();
    
        // Extra data from frontend
        $amount = $request->amount; 
        $pickup = $request->pickup_location;
    
        $subject = "Your Document Request";
    
        $body = "
            <h3>Good day, {$req->full_name}</h3>
            <p>Your <strong>{$req->document_type}</strong> request has been 
            <strong>{$req->status}</strong>.</p>
    
            <p><strong>Amount:</strong> ₱{$amount}</p>
            <p><strong>Pickup Location:</strong> {$pickup}</p>
    
            <br>
            <p>Thank you.</p>
        ";
    
        $result = $this->mailer->sendMail($req->email, $req->resident_name, $subject, $body);

        if ($result['success']) {
            return response()->json([
                'message' => 'Status updated and email sent.',
            ]);
        } else {
            return response()->json([
                'message' => 'Status updated but email failed.',
                'error' => $result['error'],
            ], 500);
        }
    
 
    }

    public function reject(Request $request, $id)
    {
        $req = RequestDocument::findOrFail($id);

        $req->status = $request->status;
        // $req->rejection_reason = $request->input('rejection_reason', null); // Allow reason to be passed optionally
        $req->save();

        // $amount = $request->amount;
        // $pickup = $request->pickup_location;

        $subject = "Your Document Request Status";

        $body = "
            <h3>Good day, {$req->full_name}</h3>
            <p>We regret to inform you that your <strong>{$req->document_type}</strong> request has been 
            <strong>Rejected</strong>.</p>
           
            <br>
            <p>If you have questions, please contact the barangay office.</p>
            <p>Thank you.</p>
        ";

        //  " . 
        //     ($req->rejection_reason ? "<p><strong>Reason:</strong> {$req->rejection_reason}</p>" : "") . "

        $result = $this->mailer->sendMail($req->email, $req->full_name, $subject, $body);

        if ($result['success']) {
            return response()->json([
                'message' => 'Request rejected and email notified..',
            ]);
        } else {
            return response()->json([
                'message' => 'Request rejected but email failed.',
                'error' => $result['error'],
            ], 500);
        }
    }

    public function approvePreRegistration(Request $request, $id)
    {
        // Find pre-registration request, or model (update as needed for your app)
        $req = Resident::findOrFail($id);

        $req->status = $request->status;
        $req->save();

        $subject = "Your Pre-Registration Has Been Approved";
        $body = "
            <h3>Good day, {$req->full_name}</h3>
            <p>We are pleased to inform you that your pre-registration has been <strong>Approved</strong>!</p>
            <p>You may now log in the Brangay Record Management System.</p>
            <br>
            <p>If you have questions, please contact the barangay office.</p>
            <p>Thank you.</p>
        ";

        $result = $this->mailer->sendMail($req->email, $req->full_name, $subject, $body);

        if ($result['success']) {
            return response()->json([
                'message' => 'Pre-registration approved and email sent.',
            ]);
        } else {
            return response()->json([
                'message' => 'Pre-registration approved but email failed.',
                'error' => $result['error'],
            ], 500);
        }
    }

    /**
     * Reject a Pre-Registration request and notify the resident via email.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  int  $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function rejectPreRegistration(Request $request, $id)
    {
        // Find the pre-registration request (Resident)
        $req = Resident::findOrFail($id);

        $req->status = $request->status;
        $req->save();


        // Prepare and send rejection email
        $subject = "Your Pre-Registration Has Been Rejected";
        $body = "
            <h3>Good day, {$req->full_name}</h3>
            <p>We regret to inform you that your pre-registration has been <strong>Rejected</strong>.</p>
          
            <br>
            <p>If you have questions, please contact the barangay office.</p>
            <p>Thank you.</p>
        ";

        $result = $this->mailer->sendMail($req->email, $req->full_name, $subject, $body);

        if ($result['success']) {
            return response()->json([
                'message' => 'Pre-registration rejected and email sent.',
            ]);
        } else {
            return response()->json([
                'message' => 'Pre-registration rejected but email failed.',
                'error' => $result['error'],
            ], 500);
        }
    }

    
}

