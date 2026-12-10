<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class StatusModel extends Model
{
    use HasFactory;

    protected $table = "status";
    protected $primaryKey = 'id_status';
    protected $fillable = ['nama_status'];
    public $timestamps = false;
}
