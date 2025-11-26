<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up()
    {
        Schema::table('complainant_report', function (Blueprint $table) {
            // drop existing FK
            $table->dropForeign(['user_id']);
    
            // make column nullable
            $table->unsignedBigInteger('user_id')->nullable()->change();
    
            // add new FK rule
            $table->foreign('user_id')
                  ->references('id')->on('users')
                  ->nullOnDelete();
        });
    }
    
    public function down()
    {
        Schema::table('complainant_report', function (Blueprint $table) {
            $table->dropForeign(['user_id']);
            $table->unsignedBigInteger('user_id')->nullable(false)->change();
            $table->foreign('user_id')
                  ->references('id')->on('users')
                  ->onDelete('cascade');
        });
    }
};
