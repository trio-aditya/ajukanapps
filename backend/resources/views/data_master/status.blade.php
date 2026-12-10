@extends('layouts.template')

@section('content')
    <div class="container-xxl flex-grow-1 container-p-y">
        <h4 class="fw-bold py-3 mb-4"><span class="text-muted fw-light">Data Master /</span> Status</h4>

        <div class="row">
            <div class="col-md-12">
                <div class="card mb-4">
                    <div class="d-flex align-items-center justify-content-between mb-2">
                        <h5 class="card-header">Data Status Pengajuan</h5>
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
                                        <th>Status</th>
                                        <th class="text-end">Aksi</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    @foreach ($status as $value)
                                        <tr>
                                            <td align="center">{{ $loop->iteration }}</td>
                                            <td>{{ $value->nama_status }}</td>
                                            <td align="center" class="text-end">
                                                <button type="button" class="btn btn-primary btn-sm" data-bs-toggle="modal"
                                                    data-bs-target="#modal-edit{{ $value->id_status }}">
                                                    <i class="ti ti-pencil" aria-hidden="true"></i>
                                                </button>

                                                <form action="{{ route('status.destroy', $value->id_status) }}"
                                                    method="POST" style="display:inline;">
                                                    @csrf
                                                    @method('DELETE')
                                                    <button type="submit" class="btn btn-danger btn-sm tombol-hapus">
                                                        <i class="ti ti-trash"></i>
                                                    </button>
                                                </form>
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
                    <form action="/status" method="post" enctype="multipart/form-data">
                        @csrf
                        <div class="box-body">
                            <div class="form-group">
                                <label for="nama_status">Status</label>
                                <input type="text" class="form-control @error('nama_status') is-invalid @enderror"
                                    id="nama_status" name="nama_status" value="{{ old('nama_status') }}"
                                    placeholder="Masukkan nama status..." autofocus>
                                @error('nama_status')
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
    @foreach ($status as $value)
        <div class="modal fade" id="modal-edit{{ $value->id_status }}" tabindex="-1" aria-labelledby="exampleModalLabel"
            aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h1 class="modal-title fs-5" id="exampleModalLabel">Edit Data</h1>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <form action="/status/{{ $value->id_status }}" method="post">
                            @csrf
                            @method('PUT')
                            <div class="box-body">
                                <div class="form-group">
                                    <label for="nama_status">Status</label>
                                    <input type="text" class="form-control @error('nama_status') is-invalid @enderror"
                                        id="nama_status" name="nama_status"
                                        value="{{ old('nama_status', $value->nama_status) }}"
                                        placeholder="Masukkan nama status..." autofocus>
                                    @error('nama_status')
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
@endsection
