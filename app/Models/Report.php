<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class Report extends Model
{
    use HasFactory;

    protected $table = 'report';

    protected $fillable = [
        'reference_no',
        'document_type',
        'requestor',
        'purpose',
        'price',
        'status',
        'request_date',
    ];

    protected $casts = [
        'request_date' => 'date',
    ];
}
