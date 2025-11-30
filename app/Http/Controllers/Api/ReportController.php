<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Report;
use Illuminate\Http\Request;

class ReportController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $data = Report::orderBy('id', 'desc')->get();
        return response()->json($data);
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $validated = $request->validate([
            'reference_no' => 'required|string',
            'document_type' => 'required|string',
            'requestor'     => 'required|string',
            'purpose'       => 'required|string',
            'price'         => 'nullable|string',
            'status'        => 'nullable|string',
            'request_date'  => 'nullable|date',
        ]);

        $data = Report::create($validated);

        return response()->json([
            'response_code' => 201,
            'status' => 'success',
            'message' => 'Request added successfully.',
            'data'    => $data
        ], 201);
    }

    /**
     * Display the specified resource.
     */
    public function show($id)
    {
        $data = Report::findOrFail($id);
        return response()->json($data);
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, $id)
    {
        $data = Report::findOrFail($id);

        $validated = $request->validate([
            'reference_no'  => 'required|unique,reference_no,' . $id,
            'document_type' => 'required|string',
            'requestor'     => 'required|string',
            'purpose'       => 'required|string',
            'price'         => 'nullable|string',
            'status'        => 'nullable|string',
            'request_date'  => 'nullable|date',
        ]);

        $data->update($validated);

        return response()->json([
            'message' => 'Request updated successfully.',
            'data'    => $data
        ]);
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy($id)
    {
        $data = Report::findOrFail($id);
        $data->delete();

        return response()->json([
            'message' => 'Request deleted successfully.'
        ]);
    }

    /**
     * Delete a report by reference number.
     *
     * @param string $reference_no
     * @return \Illuminate\Http\JsonResponse
     */
    public function destroyByReferenceNo($reference_no)
    {
        $report = Report::where('reference_no', $reference_no)->first();

        if (!$report) {
            return response()->json([
                'message' => 'Report not found.'
            ], 404);
        }

        $report->delete();

        return response()->json([
            'response_code' => 200,
            'status' => 'OK',
            'message' => 'Report deleted successfully by reference number.'
        ]);
    }
}
