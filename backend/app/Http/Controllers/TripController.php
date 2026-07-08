<?php

namespace App\Http\Controllers;

use App\Models\Trip;
use Illuminate\Http\Request;

class TripController extends Controller
{
    public function index(Request $request)
    {
        // Only return trips belonging to the authenticated user
        $trips = $request->user()->trips()->with('expenses')->get();
        return response()->json([
            'status' => 'success',
            'data' => $trips
        ]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => 'required|string',
            'destination' => 'required|string',
            'start_date' => 'required|date',
            'end_date' => 'required|date',
            'budget' => 'numeric',
            'status' => 'string',
            'cover_image' => 'nullable|string',
        ]);

        $trip = $request->user()->trips()->create($validated);

        return response()->json([
            'status' => 'success',
            'data' => $trip
        ], 201);
    }

    public function show(Request $request, $id)
    {
        $trip = $request->user()->trips()->with('expenses')->find($id);

        if (!$trip) {
            return response()->json([
                'status' => 'error',
                'message' => 'Trip not found or unauthorized'
            ], 404);
        }

        return response()->json([
            'status' => 'success',
            'data' => $trip
        ]);
    }

    public function destroy(Request $request, $id)
    {
        $trip = $request->user()->trips()->find($id);

        if (!$trip) {
            return response()->json([
                'status' => 'error',
                'message' => 'Trip not found'
            ], 404);
        }

        $trip->delete();

        return response()->json([
            'status' => 'success',
            'message' => 'Trip deleted'
        ]);
    }
}
