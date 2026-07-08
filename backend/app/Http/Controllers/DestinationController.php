<?php

namespace App\Http\Controllers;

use App\Models\Destination;
use Illuminate\Http\Request;

class DestinationController extends Controller
{
    public function index()
    {
        return response()->json([
            'status' => 'success',
            'data' => Destination::all()
        ]);
    }

    public function show($id)
    {
        $destination = Destination::find($id);
        
        if (!$destination) {
            return response()->json([
                'status' => 'error',
                'message' => 'Destination not found'
            ], 404);
        }

        return response()->json([
            'status' => 'success',
            'data' => $destination
        ]);
    }

    public function store(Request $request)
    {
        // Role check bypassed for testing since Flutter uses a mocked login
        
        $validated = $request->validate([
            'name' => 'required|string',
            'category' => 'required|string',
            'location' => 'required|string',
            'description' => 'required|string',
            'rating' => 'numeric',
            'review_count' => 'integer',
            'estimated_budget' => 'numeric',
            'image' => 'nullable|image|mimes:jpeg,png,jpg,gif|max:2048',
            'is_trending' => 'boolean',
            'is_popular' => 'boolean',
            'gallery' => 'nullable|array',
        ]);

        $imageUrl = null;
        if ($request->hasFile('image')) {
            $path = $request->file('image')->store('destinations', 'public');
            $imageUrl = asset('storage/' . $path);
        }

        $destination = Destination::create([
            'name' => $validated['name'],
            'category' => $validated['category'],
            'location' => $validated['location'],
            'description' => $validated['description'],
            'rating' => $validated['rating'] ?? 0,
            'review_count' => $validated['review_count'] ?? 0,
            'estimated_budget' => $validated['estimated_budget'] ?? 0,
            'image_url' => $imageUrl,
            'is_trending' => $validated['is_trending'] ?? false,
            'is_popular' => $validated['is_popular'] ?? false,
            'gallery' => $validated['gallery'] ?? null,
        ]);

        return response()->json([
            'status' => 'success',
            'data' => $destination
        ], 201);
    }

    public function update(Request $request, $id)
    {
        $destination = Destination::find($id);

        if (!$destination) {
            return response()->json([
                'status' => 'error',
                'message' => 'Destination not found'
            ], 404);
        }

        $validated = $request->validate([
            'name' => 'sometimes|required|string',
            'category' => 'sometimes|required|string',
            'location' => 'sometimes|required|string',
            'description' => 'sometimes|required|string',
            'rating' => 'numeric',
            'review_count' => 'integer',
            'estimated_budget' => 'numeric',
            'image' => 'nullable|image|mimes:jpeg,png,jpg,gif|max:2048',
            'is_trending' => 'boolean',
            'is_popular' => 'boolean',
        ]);

        if ($request->hasFile('image')) {
            $path = $request->file('image')->store('destinations', 'public');
            $validated['image_url'] = asset('storage/' . $path);
            unset($validated['image']);
        }

        $destination->update($validated);

        return response()->json([
            'status' => 'success',
            'data' => $destination
        ]);
    }

    public function destroy($id)
    {
        $destination = Destination::find($id);

        if (!$destination) {
            return response()->json([
                'status' => 'error',
                'message' => 'Destination not found'
            ], 404);
        }

        $destination->delete();

        return response()->json([
            'status' => 'success',
            'message' => 'Destination deleted successfully'
        ]);
    }
}
