<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class PermintaanModel extends Model
{
    use HasFactory;

    protected $table = "permintaan";
    protected $primaryKey = 'id_permintaan';
    protected $fillable = [
        'nomor',
        'judul',
        'jenis',
        'deskripsi',
        'target_tanggal',
        'prioritas',
        'status_id',
        'pemohon_id',
        'developer_id',
        'catatan',
    ];
    public $timestamps = true;

    //Join dengan tabel status
    public function status()
    {
        return $this->belongsTo(StatusModel::class, 'status_id', 'id_status');
    }

    //Join dengan tabel user untuk data pemohon
    public function pemohon()
    {
        return $this->belongsTo(User::class, 'pemohon_id', 'id');
    }

    //Join dengan tabel user untuk data developer
    public function developer()
    {
        return $this->belongsTo(User::class, 'developer_id', 'id');
    }
}
