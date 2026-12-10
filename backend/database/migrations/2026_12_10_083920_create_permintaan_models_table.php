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
        Schema::create('permintaan', function (Blueprint $table) {
            $table->id('id_permintaan');

            // $table->unsignedBigInteger('perangkat_daerah_id');
            $table->unsignedBigInteger('pemohon_id');
            $table->unsignedBigInteger('developer_id');
            $table->unsignedBigInteger('status_id');

            $table->string('nomor', 50);
            $table->string('judul');
            $table->string('jenis', 50)->nullable();
            $table->date('target_tanggal');
            $table->text('deskripsi')->nullable();
            $table->string('prioritas', 50)->nullable();
            $table->text('catatan')->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('permintaan');
    }
};
