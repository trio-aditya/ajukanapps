<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class RoleModel extends Model
{
    use HasFactory;

    protected $table = "role";
    protected $primaryKey = 'id_role';
    protected $fillable = ['role'];
    public $timestamps = false;
}
