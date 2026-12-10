@extends('layouts.template')

@section('content')
    <div class="container-xxl flex-grow-1 container-p-y">
        <h4 class="fw-bold py-3 mb-4"><span class="text-muted fw-light">Data Master /</span> Users</h4>

        <div class="row">
            <div class="col-md-12">
                <div class="card mb-4">
                    <div class="d-flex align-items-center justify-content-between mb-2">
                        <h5 class="card-header">Data Users</h5>
                        <button type="button" class="btn btn-primary m-2" data-bs-toggle="modal"
                            data-bs-target="#exampleModal">
                            <i class="ti ti-square-plus"></i> Tambah Data
                        </button>
                    </div>
                    <hr class="my-0" />
                    <div class="card-body">
                        <div class="flash-data" data-flashdata="{{ session('flashdata') }}"></div>
                        <div class="table-responsive">
                            <table class="table" id="example1">
                                <thead>
                                    <tr>
                                        <th class="text-center" style="width:5%;">No.</th>
                                        <th>Nama Lengkap</th>
                                        <th>Username</th>
                                        <th>Email</th>
                                        <th>Telepon</th>
                                        <th>Nama OPD</th>
                                        <th>Role</th>
                                        <th class="text-end" style="width:10%;">Aksi</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    @php $no = 1; @endphp
                                    @foreach ($users as $value)
                                        @if (!(auth()->user()->role_id == 2 && in_array($value->id, [1, 3, 4])))
                                            <tr>
                                                <td align="center">{{ $no++ }}</td>
                                                <td>{{ $value->name }}</td>
                                                <td>{{ $value->username }}</td>
                                                <td>{{ $value->email }}</td>
                                                <td>{{ $value->nomor_telepon }}</td>
                                                <td>{{ $value->opd->nama_perangkat_daerah }}</td>
                                                <td>{{ $value->role->role }}</td>
                                                <td align="center" class="text-end">
                                                    <button type="button" class="btn btn-primary btn-sm"
                                                        data-bs-toggle="modal"
                                                        data-bs-target="#modal-edit{{ $value->id }}">
                                                        <i class="ti ti-pencil" aria-hidden="true"></i>
                                                    </button>

                                                    <form action="{{ route('users.destroy', $value->id) }}" method="POST"
                                                        style="display:inline;">
                                                        @csrf
                                                        @method('DELETE')
                                                        <button type="submit" class="btn btn-danger btn-sm tombol-hapus">
                                                            <i class="ti ti-trash"></i>
                                                        </button>
                                                    </form>
                                                </td>
                                            </tr>
                                        @endif
                                    @endforeach
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Start Tambah Data -->
    <div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h1 class="modal-title fs-5" id="exampleModalLabel">Edit Data</h1>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <form action="/users" method="post" enctype="multipart/form-data">
                        @csrf
                        <div class="box-body">
                            <div class="form-group">
                                <label for="name">Nama Lengkap</label>
                                <input type="text" class="form-control @error('name') is-invalid @enderror"
                                    id="name" name="name" value="{{ old('name') }}"
                                    placeholder="Masukkan nama lengkap..." autofocus>
                                @error('name')
                                    <div class="invalid-feedback">
                                        {{ $message }}
                                    </div>
                                @enderror
                            </div>
                            <div class="form-group mt-2">
                                <label for="email">Email</label>
                                <input type="email" class="form-control @error('email') is-invalid @enderror"
                                    id="email" name="email" value="{{ old('email') }}"
                                    placeholder="Masukkan email...">
                                @error('email')
                                    <div class="invalid-feedback">
                                        {{ $message }}
                                    </div>
                                @enderror
                            </div>
                            <div class="form-group mt-2">
                                <label for="nomor_telepon">Nomor Telepon</label>
                                <input type="text" class="form-control" id="nomor_telepon" name="nomor_telepon"
                                    value="{{ old('nomor_telepon') }}" placeholder="Masukkan nomor telepon...">
                            </div>
                            <div class="form-group mt-2">
                                <label for="username">Username</label>
                                <input type="text" class="form-control @error('username') is-invalid @enderror"
                                    id="username" name="username" value="{{ old('username') }}"
                                    placeholder="Masukkan username...">
                                @error('username')
                                    <div class="invalid-feedback">
                                        {{ $message }}
                                    </div>
                                @enderror
                            </div>
                            <div class="form-group mt-2">
                                <label for="password">Password</label>
                                <input type="password" class="form-control @error('password') is-invalid @enderror"
                                    id="password" name="password" placeholder="Masukkan password...">
                                @error('password')
                                    <div class="invalid-feedback">
                                        {{ $message }}
                                    </div>
                                @enderror
                            </div>
                            <div class="form-group mt-2">
                                <label for="opd_id">Nama OPD</label>
                                <select class="form-select" aria-label="Default select example" id="opd_id"
                                    name="opd_id">
                                    @foreach ($opd as $o)
                                        <option value="{{ $o->id_perangkat_daerah }}">{{ $o->nama_perangkat_daerah }}
                                        </option>
                                    @endforeach
                                </select>
                            </div>
                            <div class="form-group mt-2">
                                <label for="role_id">Role</label>
                                <select class="form-select" aria-label="Default select example" id="role_id"
                                    name="role_id">
                                    @foreach ($role as $r)
                                        <option value="{{ $r->id_role }}">{{ $r->role }}</option>
                                    @endforeach
                                </select>
                            </div>
                        </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Batal</button>
                    <button type="submit" class="btn btn-warning">Simpan</button>
                </div>
                </form>
            </div>
        </div>
    </div>
    <!-- End Tambah Data -->

    <!-- Start Edit Data -->
    @foreach ($users as $value)
        <div class="modal fade" id="modal-edit{{ $value->id }}" tabindex="-1" aria-labelledby="exampleModalLabel"
            aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h1 class="modal-title fs-5" id="exampleModalLabel">Edit Data</h1>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <form action="/users/{{ $value->id }}" method="post">
                            @csrf
                            @method('PUT')
                            <div class="box-body">
                                <div class="form-group">
                                    <label for="name">Nama Lengkap</label>
                                    <input type="text" class="form-control @error('name') is-invalid @enderror"
                                        id="name" name="name" value="{{ old('name', $value->name) }}"
                                        placeholder="Masukkan nama lengkap..." autofocus>
                                    @error('name')
                                        <div class="invalid-feedback">
                                            {{ $message }}
                                        </div>
                                    @enderror
                                </div>
                                <div class="form-group mt-2">
                                    <label for="email">Email</label>
                                    <input type="email" class="form-control @error('email') is-invalid @enderror"
                                        id="email" name="email" value="{{ old('email', $value->email) }}"
                                        placeholder="Masukkan email...">
                                    @error('email')
                                        <div class="invalid-feedback">
                                            {{ $message }}
                                        </div>
                                    @enderror
                                </div>
                                <div class="form-group mt-2">
                                    <label for="nomor_telepon">Nomor Telepon</label>
                                    <input type="text" class="form-control" id="nomor_telepon" name="nomor_telepon"
                                        value="{{ old('nomor_telepon', $value->nomor_telepon) }}"
                                        placeholder="Masukkan nomor telepon...">
                                </div>
                                <div class="form-group mt-2">
                                    <label for="username">Username</label>
                                    <input type="text" class="form-control @error('username') is-invalid @enderror"
                                        id="username" name="username" value="{{ old('username', $value->username) }}"
                                        placeholder="Masukkan username...">
                                    @error('username')
                                        <div class="invalid-feedback">
                                            {{ $message }}
                                        </div>
                                    @enderror
                                </div>
                                <div class="form-group mt-2">
                                    <label for="password">
                                        Password <small>(Kosongkan jika tidak ingin mengubah password)</small>
                                    </label>
                                    <input type="password" class="form-control" id="password" name="password"
                                        placeholder="Masukkan password baru">
                                </div>
                                <div class="form-group mt-2">
                                    <label for="opd_id">Nama OPD</label>
                                    <select class="form-select" aria-label="Default select example" id="opd_id"
                                        name="opd_id">
                                        <option value="{{ $value->opd_id }}">{{ $value->opd->nama_perangkat_daerah }}
                                        </option>
                                        @foreach ($opd as $o)
                                            <option value="{{ $o->id_perangkat_daerah }}">{{ $o->nama_perangkat_daerah }}
                                            </option>
                                        @endforeach
                                    </select>
                                </div>
                                <div class="form-group mt-2">
                                    <label for="role_id">Role</label>
                                    <select class="form-select" aria-label="Default select example" id="role_id"
                                        name="role_id">
                                        <option value="{{ $value->role_id }}">{{ $value->role->role }}</option>
                                        @foreach ($role as $r)
                                            <option value="{{ $r->id_role }}">{{ $r->role }}</option>
                                        @endforeach
                                    </select>
                                </div>
                            </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Batal</button>
                        <button type="submit" class="btn btn-warning">Simpan</button>
                    </div>
                    </form>
                </div>
            </div>
        </div>
    @endforeach
    <!-- End Edit Data -->
@endsection
