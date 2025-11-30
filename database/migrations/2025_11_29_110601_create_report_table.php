<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('report', function (Blueprint $table) {
            $table->id();

            // Reference number
            $table->string('reference_no')->unique();

            // Document Type
            $table->string('document_type');

            // Requestor
            $table->string('requestor');

            // Purpose / Tumong / Rason
            $table->text('purpose');

            // Price
            $table->string('price')->nullable();

            // Status (e.g., pending, approved, released)
            $table->string('status')->default('pending');

            // Request date
            $table->date('request_date')->nullable();

            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('report');
    }
};
