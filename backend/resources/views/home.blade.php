@extends('layouts.template')

@section('content')
    @php
        $target = $target_2026 ?? 0;
        $realisasi = $total_realisasi_tahun_ini ?? 0;

        $persentaseRealisasi = $target > 0 ? ($realisasi / $target) * 100 : 0;

        $persentaseProgress = min($persentaseRealisasi, 100);
    @endphp

    <div class="container-xxl flex-grow-1 container-p-y">
        <div class="welcome-banner mb-4">
            <div class="welcome-content">
                <span class="welcome-label">
                    SISTEM INFORMASI PENGAJUAN UPDATE APLIKASI OLEH OPD
                </span>

                <h2 class="welcome-title">
                    Selamat Datang, {{ auth()->user()->name }}!
                </h2>

                <p class="welcome-description">
                    Pantau data permintaan update aplikasi OPD melalui AjukanApps
                    (Satu Aplikasi yang Terintegrasi).
                </p>

                @if ($role_id != 4)
                    <a href="{{ url('/permintaan') }}" class="btn btn-primary welcome-button">
                        <i class="bx bx-hard-hat me-1"></i>
                        Kelola Permintaan
                        <i class="bx bx-right-arrow-alt ms-1"></i>
                    </a>
                @endif
            </div>
        </div>

        <div class="row g-4 mb-4">
            {{-- Total Pengguna --}}
            <div class="col-12 col-sm-6 col-xl-3">
                <div class="card dashboard-stat-card h-100">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-start">
                            <div>
                                <span class="stat-label">Total Pengguna</span>
                                <h3 class="stat-value mb-1">
                                    {{ number_format($jumlah_users ?? 0, 0, ',', '.') }}
                                </h3>
                                <small class="text-muted">
                                    Pengguna terdaftar
                                </small>
                            </div>
                            <div class="stat-icon stat-icon-primary">
                                <i class="bx bx-group"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            {{-- Total Permintaan --}}
            <div class="col-12 col-sm-6 col-xl-3">
                <div class="card dashboard-stat-card h-100">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-start">
                            <div>
                                <span class="stat-label">Total Permintaan</span>
                                <h3 class="stat-value mb-1">
                                    {{ number_format($jumlah_permintaan ?? 0, 0, ',', '.') }}
                                </h3>
                                <small class="text-muted">
                                    Permintaan OPD
                                </small>
                            </div>
                            <div class="stat-icon stat-icon-warning">
                                <i class="bx bx-calendar-check"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            {{-- Total Permintaan Diajukan --}}
            <div class="col-12 col-sm-6 col-xl-3">
                <div class="card dashboard-stat-card h-100">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-start">
                            <div>
                                <span class="stat-label">Total Diajukan</span>

                                <h3 class="stat-value mb-1">
                                    {{ number_format($jumlah_diajukan ?? 0, 0, ',', '.') }}
                                </h3>
                                <small class="text-muted">
                                    Status Permintaan Diajukan
                                </small>
                            </div>
                            <div class="stat-icon stat-icon-info">
                                <i class="bx bx-calendar-check"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            {{-- Total Permintaan Diverifikasi --}}
            <div class="col-12 col-sm-6 col-xl-3">
                <div class="card dashboard-stat-card h-100">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-start">
                            <div>
                                <span class="stat-label">Total Diverifikasi</span>
                                <h3 class="stat-value stat-currency mb-1">
                                    {{ number_format($jumlah_diverifikasi ?? 0, 0, ',', '.') }}
                                </h3>
                                <small class="text-muted">
                                    Status Permintaan Diverifikasi
                                </small>
                            </div>
                            <div class="stat-icon stat-icon-success">
                                <i class="bx bx-calendar-check"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            {{-- Total Permintaan Disetujui --}}
            <div class="col-12 col-sm-6 col-xl-3">
                <div class="card dashboard-stat-card h-100">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-start">
                            <div>
                                <span class="stat-label">Total Disetujui</span>
                                <h3 class="stat-value mb-1">
                                    {{ number_format($jumlah_disetujui ?? 0, 0, ',', '.') }}
                                </h3>
                                <small class="text-muted">
                                    Status Permintaan Disetujui
                                </small>
                            </div>
                            <div class="stat-icon stat-icon-primary">
                                <i class="bx bx-calendar-check"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            {{-- Total Permintaan Dikerjakan --}}
            <div class="col-12 col-sm-6 col-xl-3">
                <div class="card dashboard-stat-card h-100">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-start">
                            <div>
                                <span class="stat-label">Total Dikerjakan</span>
                                <h3 class="stat-value mb-1">
                                    {{ number_format($jumlah_dikerjakan ?? 0, 0, ',', '.') }}
                                </h3>
                                <small class="text-muted">
                                    Status Permintaan Dikerjakan
                                </small>
                            </div>
                            <div class="stat-icon stat-icon-warning">
                                <i class="bx bx-calendar-check"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            {{-- Total Permintaan Selesai --}}
            <div class="col-12 col-sm-6 col-xl-3">
                <div class="card dashboard-stat-card h-100">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-start">
                            <div>
                                <span class="stat-label">Total Selesai</span>

                                <h3 class="stat-value mb-1">
                                    {{ number_format($jumlah_selesai ?? 0, 0, ',', '.') }}
                                </h3>
                                <small class="text-muted">
                                    Status Permintaan Selesai
                                </small>
                            </div>
                            <div class="stat-icon stat-icon-info">
                                <i class="bx bx-calendar-check"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            {{-- Total Permintaan Ditolak --}}
            <div class="col-12 col-sm-6 col-xl-3">
                <div class="card dashboard-stat-card h-100">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-start">
                            <div>
                                <span class="stat-label">Total Ditolak</span>
                                <h3 class="stat-value stat-currency mb-1">
                                    {{ number_format($jumlah_ditolak ?? 0, 0, ',', '.') }}
                                </h3>
                                <small class="text-muted">
                                    Status Permintaan Ditolak
                                </small>
                            </div>
                            <div class="stat-icon stat-icon-success">
                                <i class="bx bx-calendar-check"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    @endsection

    <style>
        .welcome-banner {
            position: relative;
            display: flex;
            align-items: center;
            min-height: 195px;
            padding: 25px 32px;
            overflow: hidden;
            isolation: isolate;
            background: linear-gradient(115deg, #fff 0%, #f7f8ff 65%, #edf1ff 100%);
            border: 1px solid #e8edf3;
            border-radius: 14px;
            box-shadow: 0 3px 12px rgba(67, 89, 113, .05);
        }

        .welcome-content {
            position: relative;
            z-index: 2;
            width: 65%;
        }

        .welcome-label {
            display: inline-block;
            margin-bottom: 8px;
            color: #696cff;
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 1.3px;
        }

        .welcome-title {
            max-width: 500px;
            margin-bottom: 8px;
            color: #32475c;
            font-size: 25px;
            font-weight: 700;
            line-height: 1.3;
        }

        .welcome-description {
            margin-bottom: 16px;
            color: #697a8d;
            font-size: 12px;
            line-height: 1.7;
        }

        .welcome-button {
            display: inline-flex;
            align-items: center;
            padding: 8px 15px;
            border-radius: 7px;
            font-size: 12px;
            font-weight: 600;
        }

        .welcome-illustration {
            position: absolute;
            right: 25px;
            bottom: 0;
            z-index: 1;
            display: flex;
            align-items: flex-end;
            justify-content: flex-end;
            width: 35%;
            height: 100%;
            pointer-events: none;
        }

        .welcome-illustration img {
            display: block;
            width: 100%;
            max-width: 290px;
            max-height: 185px;
            object-fit: contain;
            object-position: right bottom;
        }

        /* TABLET */
        @media (max-width: 991.98px) {
            .welcome-banner {
                min-height: 185px;
                padding: 22px 25px;
            }

            .welcome-title {
                font-size: 22px;
            }

            .welcome-illustration {
                width: 33%;
                right: 10px;
            }

            .welcome-illustration img {
                max-height: 165px;
            }
        }

        /* MOBILE */
        @media (max-width: 767.98px) {
            .welcome-banner {
                min-height: 330px;
                padding: 24px 20px 165px;
            }

            .welcome-content {
                width: 100%;
            }

            .welcome-title {
                font-size: 21px;
            }

            .welcome-description {
                font-size: 12px;
            }

            .welcome-illustration {
                width: 100%;
                height: 165px;
                right: 0;
            }

            .welcome-illustration img {
                width: 65%;
                max-height: 160px;
            }
        }

        /* SMALL MOBILE */
        @media (max-width: 400px) {
            .welcome-banner {
                padding-left: 18px;
                padding-right: 18px;
            }

            .welcome-title {
                font-size: 19px;
            }
        }
    </style>
