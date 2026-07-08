<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Destination extends Model
{
    protected $guarded = [];

    protected $casts = [
        'gallery' => 'array',
        'is_trending' => 'boolean',
        'is_popular' => 'boolean',
    ];
}
