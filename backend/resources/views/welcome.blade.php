<!--home page-->
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- Bootstrap -->
    <link href="{{ asset('assets/css/bootstrap.min.css') }}" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Custom CSS -->
    <link rel="stylesheet" href="{{ asset('assets/css/style.css') }}">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" />

    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet" />
    <!--Aos -->
    <link rel="stylesheet" href="https://unpkg.com/aos@2.3.1/dist/aos.css" />

    <!-- <link rel="shortcut icon" href="img/download (35).png"
            type="image/x-icon"> -->
    <title>Relatepay</title>
</head>

<body>
    <!--header section -->
    <header>
        <!-- Navbar -->
        <nav class="navbar main-nav fixed-top py-3 navbar-expand-lg">
            <div class="container d-flex justify-content-between align-items-center">

                <!-- Logo -->
                <div class="d-flex align-items-center gap-2 brand-logo">
                    <i class="fa-solid fa-registered"></i>
                    <h4 class="fw-bold m-0 Logo">Relatepay</h4>
                </div>

                <!-- Desktop Menu (visible on large screens only) -->
                <ul class="nav d-none d-lg-flex">
                    <li><a class="nav-link" href="#">Beranda</a></li>
                    <li><a class="nav-link" href="#">Layanan</a></li>
                    <li><a class="nav-link" href="#">Cara Pembayaran</a></li>
                    <li><a class="nav-link" href="#">Cek Pembayaran</a></li>
                    <li><a class="nav-link" href="#">Informasi</a></li>
                    <li><a class="nav-link" href="#">Bantuan</a></li>
                </ul>

                <a href="#" class="btn px-4 d-none d-lg-block">Login</a>

                <!-- Burger Button (Mobile Only) -->
                <button class="navbar-toggler d-lg-none" type="button" data-bs-toggle="offcanvas"
                    data-bs-target="#mobileMenu">

                    <i class="bi bi-list fs-1"></i>
                </button>

            </div>
        </nav>

        <!-- Offcanvas Mobile Menu -->
        <div class="offcanvas offcanvas-end" id="mobileMenu" style="background-color: #8a7aff;">

            <div class="offcanvas-header">
                <div class="d-flex align-items-center gap-2 brand-logo">
                    <i class="fa-solid fa-tooth"></i>
                    <h4 class="fw-bold m-0">Relatepay</h4>
                </div>

                <button class="btn-close" data-bs-dismiss="offcanvas"></button>
            </div>

            <div class="offcanvas-body">
                <ul class="navbar-nav gap-2">
                    <li><a class="nav-link" href="#">Beranda</a></li>
                    <li><a class="nav-link" href="#">Layanan</a></li>
                    <li><a class="nav-link" href="#">Cara Pembayaran</a></li>
                    <li><a class="nav-link" href="#">Cek Pembayaran</a></li>
                    <li><a class="nav-link" href="#">Informasi</a></li>
                    <li><a class="nav-link" href="#">Bantuan</a></li>
                </ul>
            </div>
        </div>
    </header>
    <!-- Hero Section -->
    <section class="hero-modern">
        <div class="container">
            <div class="row align-items-center">
                <!-- LEFT TEXT -->
                <div class="col-md-6">
                    <span class="hero-label">
                        <i class="bi bi-lightning-charge-fill"></i>
                        Pembayaran Digital Kabupaten Lampung Tengah
                    </span>
                    <h1 class="hero-title">
                        Pembayaran Pajak <br>
                        dan <span>Retribusi Daerah</span>
                    </h1>
                    <p class="hero-desc">
                        Satu platform untuk melakukan pembayaran Pajak dan Retribusi Daerah
                        secara mudah, cepat, dan aman melalui QRIS.
                    </p>
                    <!-- CTA -->
                    <div class="hero-action">
                        <a href="#payment-form" class="hero-btn">
                            <span>Generate QRIS</span>
                            <i class="bi bi-arrow-right"></i>
                        </a>
                        <div class="hero-trust">
                            <div class="trust-icon">
                                <i class="bi bi-shield-check"></i>
                            </div>
                            <div>
                                <strong>QRIS</strong>
                                <span>Cepat & Aman</span>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- RIGHT IMAGE -->
                <!-- <div class="col-md-6 position-relative">
                        <img src="img/header.png"
                            class="hero-img" />
                    </div> -->
                <div class="col-md-6 position-relative hero-image-wrapper">
                    <!-- Decorative shapes -->
                    <div class="hero-circle circle-1"></div>
                    <div class="hero-circle circle-2"></div>

                    <!-- Main Image -->
                    <div class="hero-image-container">
                        <img src="{{ asset('assets/img/header.png') }}" class="hero-img" alt="Pembayaran Digital">
                    </div>

                    <!-- Floating Payment Card -->
                    <div class="floating-card floating-card-1">
                        <i class="bi bi-qr-code-scan"></i>
                        <div>
                            <small>Pembayaran</small>
                            <strong>QRIS</strong>
                        </div>
                    </div>

                    <!-- Floating Rupiah Card -->
                    <div class="floating-card floating-card-2">
                        <i class="bi bi-wallet2"></i>
                        <div>
                            <small>Pembayaran</small>
                            <strong>Rp 250.000</strong>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- Appointment Bar Section -->
    <section class="container appointment-bar">

        <div class="row g-4 align-items-end">

            <div class="col-md-3">
                <label class="form-label fw-semibold">Jenis Pajak atau Retribusi</label>
                <select class="form-select form-field">
                    <option>Pilih Jenis Pajak / Retribusi</option>
                    <option>PBB</option>
                    <option>BPHTB atau Pajak Lainnya</option>
                    <option>Retribusi</option>
                </select>
            </div>

            <div class="col-md-3">
                <label class="form-label fw-semibold">Kabupaten/Kota</label>
                <select class="form-select form-field">
                    <option>Lampung Tengah</option>
                </select>
            </div>

            <div class="col-md-3">
                <label class="form-label fw-semibold">Kode Billing</label>
                <input type="text" class="form-control form-field">
            </div>

            <div class="col-md-3 d-flex align-items-end">
                <button class="btn make-btn w-100">
                    Generate Kode QR
                </button>
            </div>

        </div>

    </section>

    <!-- Features Section -->
    <section class="container py-5 features-grid" data-aos="fade-up">
        <div class="row g-4">
            <div class="col-md-4 feature-col" data-aos="fade-up" data-aos-delay="200">
                <div class="feature-item">
                    <i class="bi bi-lightning-charge-fill feature-icon"></i>
                    <h5>Proses Cepat</h5>
                    <p>Pilih jenis pembayaran dan kode billing untuk mendapatkan QRIS secara instan.</p>
                </div>
            </div>

            <div class="col-md-4 feature-col" data-aos="fade-up" data-aos-delay="300">
                <div class="feature-item">
                    <i class="bi bi-shield-check feature-icon"></i>
                    <h5>Aman & Terintegrasi</h5>
                    <p>Pembayaran terintegrasi dengan sistem pembayaran daerah dan perbankan.</p>
                </div>
            </div>

            <div class="col-md-4 feature-col " data-aos="fade-up" data-aos-delay="400">
                <div class="feature-item">
                    <i class="bi bi-qr-code-scan feature-icon"></i>
                    <h5>QRIS Mudah Digunakan</h5>
                    <p>Lakukan pembayaran menggunakan berbagai aplikasi yang mendukung QRIS.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- start blog -->
    <section class="container my-5" data-aos="fade-up">
        <div class="text-center mb-4">
            <h2 class="fw-bold">Informasi & Artikel</h2>
            <p class="text-muted">
                Informasi terbaru untuk membantu masyarakat memahami layanan dan pembayaran pajak serta retribusi
                daerah.
            </p>
        </div>

        <div class="row g-4">
            <!-- Blog Item -->
            <div class="col-md-6">
                <div class="blog-card d-flex">

                    <img src="{{ asset('assets/img/blog1.jpg') }}" class="blog-img">
                    <div class="blog-content">
                        <h5 class="fw-bold">
                            Cara Membayar Pajak Daerah Menggunakan QRIS
                        </h5>
                        <small class="text-muted">March 28, 2026</small>
                        <p>
                            Panduan mudah melakukan pembayaran pajak daerah secara digital menggunakan QRIS.
                        </p>

                        <a href="#" class="read-link">Read More →</a>
                    </div>

                </div>
            </div>

            <!-- Blog Item -->
            <div class="col-md-6">
                <div class="blog-card d-flex">
                    <img src="{{ asset('assets/img/blog2.jpg') }}" class="blog-img">

                    <div class="blog-content">
                        <h5 class="fw-bold">Mengenal Kode Billing dalam Pembayaran Daerah</h5>
                        <small class="text-muted">March 28, 2026</small>
                        <p>
                            Pelajari fungsi kode billing dan cara menggunakannya untuk melakukan pembayaran.
                        </p>
                        <a href="#" class="read-link">Read More →</a>
                    </div>
                </div>
            </div>

            <!-- Blog Item -->
            <div class="col-md-6">
                <div class="blog-card d-flex">
                    <img src="{{ asset('assets/img/blog3.jpg') }}" class="blog-img">
                    <div class="blog-content">
                        <h5 class="fw-bold">
                            Keuntungan Pembayaran Pajak Secara Digital
                        </h5>

                        <small class="text-muted">March 28, 2026</small>
                        <p>Pembayaran lebih cepat, praktis, dan dapat dilakukan melalui berbagai aplikasi pendukung
                            QRIS.</p>

                        <a href="#" class="read-link">Read More →</a>
                    </div>
                </div>
            </div>

            <!-- Blog Item -->
            <div class="col-md-6">
                <div class="blog-card d-flex">
                    <img src="{{ asset('assets/img/blog4.jpg') }}" class="blog-img">

                    <div class="blog-content">
                        <h5 class="fw-bold">
                            Cara Memastikan Pembayaran Berhasil
                        </h5>

                        <small class="text-muted">March 27, 2026</small>

                        <p>
                            Kenali proses dan status transaksi setelah melakukan pembayaran pajak atau retribusi.
                        </p>

                        <a href="#" class="read-link">Read More →</a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Proses Pembayaran -->
    <section class="stats-section py-5">
        <div class="container stats-box">

            <div class="row text-center">
                <!-- Langkah 1 -->
                <div class="col-md-3 mb-4 mb-md-0">
                    <div class="step-number">01</div>
                    <i class="bi bi-ui-checks-grid stats-icon"></i>
                    <h5 class="stats-title">
                        Pilih Pembayaran
                    </h5>
                    <p class="stats-label">
                        Pilih jenis pajak atau retribusi yang akan dibayarkan.
                    </p>
                </div>

                <!-- Langkah 2 -->
                <div class="col-md-3 mb-4 mb-md-0">
                    <div class="step-number">02</div>
                    <i class="bi bi-receipt stats-icon"></i>
                    <h5 class="stats-title">
                        Masukkan Kode Billing
                    </h5>
                    <p class="stats-label">
                        Masukkan kode billing untuk menampilkan informasi tagihan.
                    </p>
                </div>

                <!-- Langkah 3 -->
                <div class="col-md-3 mb-4 mb-md-0">
                    <div class="step-number">03</div>
                    <i class="bi bi-qr-code stats-icon"></i>
                    <h5 class="stats-title">
                        Generate QRIS
                    </h5>
                    <p class="stats-label">
                        Sistem akan memproses tagihan dan menghasilkan kode QRIS.
                    </p>
                </div>

                <!-- Langkah 4 -->
                <div class="col-md-3">
                    <div class="step-number">04</div>
                    <i class="bi bi-check-circle stats-icon"></i>
                    <h5 class="stats-title">
                        Pembayaran Berhasil
                    </h5>
                    <p class="stats-label">
                        Scan QRIS menggunakan aplikasi pembayaran dan selesaikan transaksi.
                    </p>
                </div>
            </div>
        </div>
    </section>

    <!--FAQ Section-->
    <section class="container my-5">

        <div class="text-center mb-4">
            <!-- <span class="faq-tag">FAQ</span> -->
            <h2 class="fw-bold">Pertanyaan yang Sering Diajukan</h2>
            <p class="text-muted">
                Relatepay adalah platform pembayaran digital untuk membantu proses pembayaran pajak dan retribusi daerah
                secara mudah, cepat, dan terintegrasi.
            </p>
        </div>

        <div class="accordion" id="faqAccordion">

            <!-- Question 1 -->
            <div class="accordion-item">
                <h2 class="accordion-header">
                    <button class="accordion-button" data-bs-toggle="collapse" data-bs-target="#q1">
                        Bagaimana cara melakukan pembayaran?
                    </button>
                </h2>
                <div id="q1" class="accordion-collapse collapse show" data-bs-parent="#faqAccordion">
                    <div class="accordion-body">
                        Pilih jenis pembayaran, masukkan kode billing, kemudian sistem akan menampilkan detail tagihan
                        dan QRIS untuk melakukan pembayaran.
                    </div>
                </div>
            </div>

            <!-- Question 2 -->
            <div class="accordion-item">
                <h2 class="accordion-header">
                    <button class="accordion-button collapsed" data-bs-toggle="collapse" data-bs-target="#q2">
                        Apa itu kode billing?
                    </button>
                </h2>
                <div id="q2" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                    <div class="accordion-body">
                        Kode billing merupakan kode atau nomor identifikasi yang digunakan untuk mengambil informasi
                        tagihan pembayaran.
                    </div>
                </div>
            </div>

            <!-- Question 3 -->
            <div class="accordion-item">
                <h2 class="accordion-header">
                    <button class="accordion-button collapsed" data-bs-toggle="collapse" data-bs-target="#q3">
                        Apakah saya dapat membayar menggunakan semua aplikasi QRIS?
                    </button>
                </h2>
                <div id="q3" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                    <div class="accordion-body">
                        Pembayaran dapat dilakukan menggunakan aplikasi pembayaran yang mendukung transaksi QRIS.
                    </div>
                </div>
            </div>

            <!-- Question 4 -->
            <div class="accordion-item">
                <h2 class="accordion-header">
                    <button class="accordion-button collapsed" data-bs-toggle="collapse" data-bs-target="#q4">
                        Bagaimana jika pembayaran sudah berhasil?
                    </button>
                </h2>
                <div id="q4" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                    <div class="accordion-body">
                        Setelah transaksi berhasil, status pembayaran akan diproses dan diperbarui pada sistem sesuai
                        mekanisme integrasi yang tersedia.
                    </div>
                </div>
            </div>

            <!-- Question 5 -->
            <div class="accordion-item">
                <h2 class="accordion-header">
                    <button class="accordion-button collapsed" data-bs-toggle="collapse" data-bs-target="#q4">
                        Apakah saya perlu datang ke kantor?
                    </button>
                </h2>
                <div id="q4" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                    <div class="accordion-body">
                        Tidak perlu. Proses pembayaran dapat dilakukan secara digital sesuai layanan yang tersedia pada
                        Relatepay.
                    </div>
                </div>
            </div>

        </div>

    </section>
    <!-- Call to Action Section -->
    <section class="cta-section container my-5">

        <div class="cta-box">

            <div>
                <h3 class="fw-bold">Pembayaran Pajak dan Retribusi, Kini Lebih Mudah</h3>
                <p class="text-light">
                    Gunakan Relatepay untuk melakukan pembayaran digital melalui sistem yang terintegrasi dengan layanan
                    perbankan daerah.
                </p>
            </div>

            <a href="#" class="btn cta-btn">
                Bayar Sekarang
            </a>

        </div>

    </section>

    <!-- Footer Section -->
    <footer class="footer-section py-5 mt-5">
        <div class="container">
            <div class="row g-4">
                <!-- Newsletter -->
                <div class="col-lg-3">
                    <h6 class="fw-bold">Tentang Relatepay</h6>
                    <p class="text-muted small">
                        Platform pembayaran digital untuk mendukung kemudahan pembayaran Pajak dan Retribusi Daerah.
                    </p>
                </div>

                <!-- Menu -->
                <div class="col-lg-2">
                    <h6 class="fw-bold mb-3">Menu</h6>

                    <ul class="footer-links">
                        <li><a href="#">Beranda</a></li>
                        <li><a href="#">Tentang Kami</a></li>
                        <li><a href="#">Layanan</a></li>
                        <li><a href="#">Cara Pembayaran</a></li>
                        <li><a href="#">FAQ</a></li>
                    </ul>
                </div>

                <!-- Layanan -->
                <div class="col-lg-2">
                    <h6 class="fw-bold mb-3">Layanan</h6>

                    <ul class="footer-links">
                        <li><a href="#">Pajak Daerah</a></li>
                        <li><a href="#">Retribusi Daerah</a></li>
                        <li><a href="#">Kode Billing</a></li>
                        <li><a href="#">Pembayaran QRIS</a></li>
                    </ul>
                </div>

                <!-- Layanan -->
                <div class="col-lg-2">
                    <h6 class="fw-bold mb-3">Bantuan</h6>

                    <ul class="footer-links">
                        <li><a href="#">Panduan Pembayaran</a></li>
                        <li><a href="#">Status Transaksi</a></li>
                        <li><a href="#">FAQ</a></li>
                        <li><a href="#">Hubungi Kami</a></li>
                    </ul>
                </div>

                <!-- Kontak -->
                <div class="col-lg-3">
                    <h6 class="fw-bold mb-3">Kontak</h6>
                    <ul class="footer-contact">
                        <li>
                            <i class="bi bi-envelope"></i>
                            bpprd.lampungtengah@gmail.com
                        </li>

                        <li>
                            <i class="bi bi-telephone"></i>
                            0811723986
                        </li>

                        <li>
                            <i class="bi bi-geo-alt"></i>
                            Komering Agung, Gn. Sugih, Kabupaten Lampung Tengah, Lampung 34161
                        </li>
                    </ul>
                </div>
            </div>

            <hr class="my-4">

            <!-- Bottom Bar -->
            <div class="d-flex justify-content-between align-items-center flex-wrap">

                <div class="d-flex align-items-center gap-2 logo">
                    <i class="fa-solid fa-registered"></i>
                    <strong> Relatepay</strong>
                </div>

                <small class="text-muted">
                    Copyright © 2026 <a target="_blank" href="https://bapenda.lampungtengahkab.go.id/">Bapenda Kab.
                        Lampung Tengah.</a> All rights reserved.</small>

                <small class="social-icons text-muted  d-flex gap-2">
                    <p class="text-right"> Developed by <a target="_blank" href="https://portfolio.tigao.id/">Trio
                            Aditya</a></p>
                </small>
            </div>

        </div>

    </footer>

    <!-- Bootstrap JS && custom js-->
    <script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
    <script src="{{ asset('assets/js/bootstrap.bundle.min.js') }}"></script>
    <script src="{{ asset('assets/js/main.js') }}"></script>
</body>

</html>
