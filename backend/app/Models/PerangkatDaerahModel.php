<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class PerangkatDaerahModel extends Model
{

    use HasFactory;

    protected $table = "perangkat_daerah";
    protected $primaryKey = 'id_perangkat_daerah';
    protected $fillable =
    [
        'nama_perangkat_daerah',
        'kode_perangkat_daerah',
        'jenis_perangkat_daerah'
    ];
    public $timestamps = false;
}
