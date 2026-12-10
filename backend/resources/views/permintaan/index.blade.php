@extends('layouts.template')

@section('content')
    <div class="container-xxl flex-grow-1 container-p-y">
        <h4 class="fw-bold py-3 mb-4"><span class="text-muted fw-light">Data Master /</span> Permintaan</h4>

        <div class="row">
            <div class="col-md-12">
                <div class="card mb-4">
                    <div class="d-flex align-items-center justify-content-between mb-2">
                        <h5 class="card-header">Data Permintaan</h5>
                        @if (auth()->user()->role_id == 3)
                            <button type="button" class="btn btn-primary m-2" data-bs-toggle="modal"
                                data-bs-target="#exampleModal">
                                <i class="ti ti-square-plus"></i> Tambah Data
                            </button>
                        @endif
                    </div>
                    <hr class="my-0" />
                    <div class="card-body">
                        <div class="flash-data" data-flashdata="{{ session('flashdata') }}"></div>
                        <div class="table-responsive">
                            <table class="table" id="example1">
                                <thead>
                                    <tr>
                                        <th class="text-center" style="width:5%;">No.</th>
                                        <th>Nomor</th>
                                        <th>Judul</th>
                                        <th>Jenis</th>
                                        <th>Target Tanggal</th>
                                        <th>Deskripsi</th>
                                        <th>Prioritas</th>
                                        <th>Status</th>
                                        <th class="text-end">Aksi</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    @foreach ($permintaan as $value)
                                        <tr>
                                            <td align="center">{{ $loop->iteration }}</td>
                                            <td>{{ $value->nomor }}</td>
                                            <td>{{ $value->judul }}</td>
                                            <td>{{ $value->jenis }}</td>
                                            <td>{{ $value->target_tanggal }}</td>
                                            <td>{{ $value->deskripsi }}</td>
                                            <td>{{ $value->prioritas }}</td>
                                            <td>
                                                @php
                                                    $badgeClass = match ($value->status_id) {
                                                        1 => 'bg-warning', // Diajukan
                                                        2 => 'bg-info', // Diverifikasi
                                                        3 => 'bg-primary', // Disetujui
                                                        4 => 'bg-primary', // Dikerjakan
                                                        5 => 'bg-success', // Selesai
                                                        6 => 'bg-danger', // Ditolak
                                                        default => 'bg-secondary',
                                                    };
                                                @endphp
                                                <span class="badge {{ $badgeClass }}">
                                                    {{ $value->status->nama_status ?? 'Tidak diketahui' }}
                                                </span>
                                            </td>

                                            <td align="center" class="text-end">
                                                {{-- Super admin dan admin --}}
                                                @if (in_array(auth()->user()->role_id, [1, 2]))
                                                    <button type="button" class="btn btn-primary btn-sm"
                                                        data-bs-toggle="modal"
                                                        data-bs-target="#modal-verifikasi{{ $value->id_permintaan }}">
                                                        <i class="ti ti-pencil" aria-hidden="true"></i>
                                                    </button>
                                                @endif
                                                {{-- Developer --}}
                                                @if (auth()->user()->role_id == 4)
                                                    <button type="button" class="btn btn-primary btn-sm"
                                                        data-bs-toggle="modal"
                                                        data-bs-target="#modal-dikerjakan{{ $value->id_permintaan }}">
                                                        <i class="ti ti-pencil" aria-hidden="true"></i>
                                                    </button>
                                                @endif
                                                {{-- Operator dan status Diajukan/Ditolak --}}
                                                @if (auth()->user()->role_id == 3 && in_array($value->status_id, [1, 6]))
                                                    <button type="button" class="btn btn-primary btn-sm"
                                                        data-bs-toggle="modal"
                                                        data-bs-target="#modal-edit{{ $value->id_permintaan }}">
                                                        <i class="ti ti-pencil" aria-hidden="true"></i>
                                                    </button>

                                                    <form action="{{ route('permintaan.destroy', $value->id_permintaan) }}"
                                                        method="POST" style="display:inline;">
                                                        @csrf
                                                        @method('DELETE')
                                                        <button type="submit" class="btn btn-danger btn-sm tombol-hapus">
                                                            <i class="ti ti-trash"></i>
                                                        </button>
                                                    </form>
                                                @endif
                                            </td>
                                        </tr>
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
                    <h1 class="modal-title fs-5" id="exampleModalLabel">Tambah Data</h1>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <form action="/permintaan" method="post" enctype="multipart/form-data">
                        @csrf
                        <div class="box-body">
                            <input type="hidden" class="form-control" id="pemohon_id" name="pemohon_id"
                                value="{{ Auth::user()->id }}">
                            <div class="form-group">
                                <label for="judul">Judul</label>
                                <input type="text" class="form-control @error('judul') is-invalid @enderror"
                                    id="judul" name="judul" value="{{ old('judul') }}"
                                    placeholder="Masukkan judul..." autofocus>
                                @error('judul')
                                    <div class="invalid-feedback">
                                        {{ $message }}
                                    </div>
                                @enderror
                            </div>
                            <div class="form-group mt-2">
                                <label for="jenis">Jenis Permintaan</label>
                                <select class="form-select" aria-label="Default select example" id="jenis"
                                    name="jenis">
                                    <option value="Aplikasi Baru">Aplikasi Baru</option>
                                    <option value="Pengembangan Fitur">Pengembangan Fitur</option>
                                    <option value="Perbaikan Bug">Perbaikan Bug</option>
                                </select>
                                @error('jenis')
                                    <div class="invalid-feedback">
                                        {{ $message }}
                                    </div>
                                @enderror
                            </div>
                            <div class="form-group mt-2">
                                <label for="target_tanggal">Tanggal Target</label>
                                <input type="date" class="form-control @error('target_tanggal') is-invalid @enderror"
                                    id="target_tanggal" name="target_tanggal" value="{{ old('target_tanggal') }}"
                                    placeholder="Masukkan target tanggal...">
                                @error('target_tanggal')
                                    <div class="invalid-feedback">
                                        {{ $message }}
                                    </div>
                                @enderror
                            </div>
                            <div class="form-group mt-2">
                                <label for="deskripsi">Deskripsi</label>
                                <input type="text" class="form-control @error('deskripsi') is-invalid @enderror"
                                    id="deskripsi" name="deskripsi" value="{{ old('deskripsi') }}"
                                    placeholder="Masukkan deskripsi...">
                                @error('deskripsi')
                                    <div class="invalid-feedback">
                                        {{ $message }}
                                    </div>
                                @enderror
                            </div>
                        </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Batal</button>
                    <button type="submit" class="btn btn-primary">Simpan</button>
                </div>
                </form>
            </div>
        </div>
    </div>
    <!-- End Tambah Data -->

    <!-- Start Edit Data -->
    @foreach ($permintaan as $value)
        <div class="modal fade" id="modal-edit{{ $value->id_permintaan }}" tabindex="-1"
            aria-labelledby="exampleModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h1 class="modal-title fs-5" id="exampleModalLabel">Edit Data</h1>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <form action="/permintaan/{{ $value->id_permintaan }}" method="post">
                            @csrf
                            @method('PUT')
                            <div class="box-body">
                                <div class="form-group">
                                    <label for="judul">Judul</label>
                                    <input type="text" class="form-control @error('judul') is-invalid @enderror"
                                        id="judul" name="judul" value="{{ old('judul', $value->judul) }}"
                                        placeholder="Masukkan judul..." autofocus>
                                    @error('judul')
                                        <div class="invalid-feedback">
                                            {{ $message }}
                                        </div>
                                    @enderror
                                </div>
                                <div class="form-group mt-2">
                                    <label for="jenis">Jenis Permintaan</label>
                                    <select class="form-select" aria-label="Default select example" id="jenis"
                                        name="jenis">
                                        <option value="{{ $value->jenis }}">
                                            {{ $value->jenis }}</option>
                                        <option value="Aplikasi Baru">Aplikasi Baru</option>
                                        <option value="Pengembangan Fitur">Pengembangan Fitur</option>
                                        <option value="Perbaikan Bug">Perbaikan Bug</option>
                                    </select>
                                    @error('jenis')
                                        <div class="invalid-feedback">
                                            {{ $message }}
                                        </div>
                                    @enderror
                                </div>
                                <div class="form-group mt-2">
                                    <label for="target_tanggal">Tanggal Target</label>
                                    <input type="date"
                                        class="form-control @error('target_tanggal') is-invalid @enderror"
                                        id="target_tanggal" name="target_tanggal"
                                        value="{{ old('target_tanggal', $value->target_tanggal) }}"
                                        placeholder="Masukkan target_tanggal...">
                                    @error('target_tanggal')
                                        <div class="invalid-feedback">
                                            {{ $message }}
                                        </div>
                                    @enderror
                                </div>
                                <div class="form-group mt-2">
                                    <label for="deskripsi">Deskripsi</label>
                                    <input type="text" class="form-control @error('deskripsi') is-invalid @enderror"
                                        id="deskripsi" name="deskripsi"
                                        value="{{ old('deskripsi', $value->deskripsi) }}"
                                        placeholder="Masukkan deskripsi...">
                                    @error('deskripsi')
                                        <div class="invalid-feedback">
                                            {{ $message }}
                                        </div>
                                    @enderror
                                </div>
                            </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Batal</button>
                        <button type="submit" class="btn btn-primary">Simpan</button>
                    </div>
                    </form>
                </div>
            </div>
        </div>
    @endforeach
    <!-- End Edit Data -->

    <!-- Start Verifikasi Data -->
    @foreach ($permintaan as $value)
        <div class="modal fade" id="modal-verifikasi{{ $value->id_permintaan }}" tabindex="-1"
            aria-labelledby="exampleModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h1 class="modal-title fs-5" id="exampleModalLabel">Verifikasi Data</h1>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <form action="/permintaan/verifikasi/{{ $value->id_permintaan }}" method="post">
                            @csrf
                            @method('PUT')
                            <div class="box-body">
                                <div class="form-group">
                                    <label for="status_id">Status</label>
                                    <select class="form-select" aria-label="Default select example" id="status_id"
                                        name="status_id">
                                        <option value="{{ $value->status_id }}">{{ $value->status->nama_status }}
                                        </option>
                                        @foreach ($status as $s)
                                            <option value="{{ $s->id_status }}">{{ $s->nama_status }}</option>
                                        @endforeach
                                    </select>
                                    @error('status_id')
                                        <div class="invalid-feedback">
                                            {{ $message }}
                                        </div>
                                    @enderror
                                </div>
                                <div class="form-group mt-2">
                                    <label for="developer_id">Developer</label>
                                    <select class="form-select" aria-label="Developer" id="developer_id"
                                        name="developer_id">
                                        @foreach ($developer as $d)
                                            <option value="{{ $d->id }}">{{ $d->name }}</option>
                                        @endforeach
                                    </select>
                                    @error('developer_id')
                                        <div class="invalid-feedback">
                                            {{ $message }}
                                        </div>
                                    @enderror
                                </div>
                                <div class="form-group mt-2">
                                    <label for="prioritas">Prioritas</label>
                                    <select class="form-select" aria-label="Prioritas" id="prioritas" name="prioritas">
                                        <option value="Rendah">Rendah</option>
                                        <option value="Sedang">Sedang</option>
                                        <option value="Tinggi">Tinggi</option>
                                    </select>
                                    @error('prioritas')
                                        <div class="invalid-feedback">
                                            {{ $message }}
                                        </div>
                                    @enderror
                                </div>
                                <div class="form-group mt-2">
                                    <label for="catatan">Catatan</label>
                                    <input type="text" class="form-control @error('catatan') is-invalid @enderror"
                                        id="catatan" name="catatan" value="{{ old('catatan', $value->catatan) }}"
                                        placeholder="Masukkan catatan...">
                                    @error('catatan')
                                        <div class="invalid-feedback">
                                            {{ $message }}
                                        </div>
                                    @enderror
                                </div>
                            </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Batal</button>
                        <button type="submit" class="btn btn-primary">Simpan</button>
                    </div>
                    </form>
                </div>
            </div>
        </div>
    @endforeach
    <!-- End Verifikasi Data -->

    <!-- Start Dikerjakan Data -->
    @foreach ($permintaan as $value)
        <div class="modal fade" id="modal-dikerjakan{{ $value->id_permintaan }}" tabindex="-1"
            aria-labelledby="exampleModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h1 class="modal-title fs-5" id="exampleModalLabel">Update Status</h1>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <form action="/permintaan/dikerjakan/{{ $value->id_permintaan }}" method="post">
                            @csrf
                            @method('PUT')
                            <div class="box-body">
                                <div class="form-group">
                                    <label for="status_id">Status</label>
                                    <select class="form-select" aria-label="Default select example" id="status_id"
                                        name="status_id">
                                        <option value="{{ $value->status_id }}">{{ $value->status->nama_status }}
                                        </option>
                                        @foreach ($status as $s)
                                            <option value="{{ $s->id_status }}">{{ $s->nama_status }}</option>
                                        @endforeach
                                    </select>
                                    @error('status_id')
                                        <div class="invalid-feedback">
                                            {{ $message }}
                                        </div>
                                    @enderror
                                </div>
                            </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Batal</button>
                        <button type="submit" class="btn btn-primary">Simpan</button>
                    </div>
                    </form>
                </div>
            </div>
        </div>
    @endforeach
    <!-- End Dikerjakan Data -->
@endsection
