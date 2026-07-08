<?php

namespace App\Http\Controllers;

use App\Models\Expense;
use App\Models\Trip;
use Illuminate\Http\Request;

class ExpenseController extends Controller
{
    public function index(Request $request)
    {
        // Require trip_id
        $request->validate(['trip_id' => 'required|integer']);

        $trip = $request->user()->trips()->find($request->trip_id);
        if (!$trip) {
            return response()->json(['status' => 'error', 'message' => 'Unauthorized or Trip not found'], 404);
        }

        return response()->json([
            'status' => 'success',
            'data' => $trip->expenses
        ]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'trip_id' => 'required|integer',
            'amount' => 'required|numeric',
            'category' => 'required|string',
            'date' => 'required|date',
            'location' => 'nullable|string',
            'notes' => 'nullable|string',
        ]);

        $trip = $request->user()->trips()->find($validated['trip_id']);
        if (!$trip) {
            return response()->json(['status' => 'error', 'message' => 'Unauthorized or Trip not found'], 404);
        }

        $expense = $trip->expenses()->create($validated);

        return response()->json([
            'status' => 'success',
            'data' => $expense
        ], 201);
    }
}
