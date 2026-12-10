<!DOCTYPE html>

<html lang="en" class="light-style layout-menu-fixed" dir="ltr" data-theme="theme-default"
    data-assets-path="../assets/" data-template="vertical-menu-template-free">

<!-- Start Header -->
@include('layouts.header')
<!-- End Header -->

<body>
    <!-- Layout wrapper -->
    <div class="layout-wrapper layout-content-navbar">
        <div class="layout-container">
            <!-- Start Sidebar -->
            @include('layouts.sidebar')
            <!-- End Sidebar -->

            <!-- Layout container -->
            <div class="layout-page">
                <!-- Start Navbar -->
                @include('layouts.navbar')
                <!-- End Navbar -->

                <!-- Content wrapper -->
                <div class="content-wrapper">
                    <!-- Start Content -->
                    @yield('content')
                    <!-- End Content -->

                    <!-- Start Footer -->
                    @include('layouts.footer')
                    <!-- End Footer -->

                    <div class="content-backdrop fade"></div>
                </div>
                <!-- Content wrapper -->
            </div>
            <!-- / Layout page -->
        </div>

        <!-- Overlay -->
        <div class="layout-overlay layout-menu-toggle"></div>
    </div>
    <!-- / Layout wrapper -->


    <!-- Core JS -->
    <!-- build:js assets/vendor/js/core.js -->
    <script src="{{ asset('assets/vendor/libs/jquery/jquery.js') }}"></script>
    <script src="{{ asset('assets/vendor/libs/popper/popper.js') }}"></script>
    <script src="{{ asset('assets/vendor/js/bootstrap.js') }}"></script>
    <script src="{{ asset('assets/vendor/libs/perfect-scrollbar/perfect-scrollbar.js') }}"></script>

    <script src="{{ asset('assets/vendor/js/menu.js') }}"></script>
    <!-- endbuild -->

    <!-- Vendors JS -->
    <script src="{{ asset('assets/vendor/libs/apex-charts/apexcharts.js') }}"></script>

    <!-- Main JS -->
    <script src="{{ asset('assets/js/main.js') }}"></script>

    <!-- Page JS -->
    <script src="{{ asset('assets/js/dashboards-analytics.js') }}"></script>

    <!-- Place this tag in your head or just before your close body tag. -->
    <script async defer src="https://buttons.github.io/buttons.js"></script>

    <!-- jQuery 3 -->
    <script src="{{ asset('assets/js/jquery/dist/jquery.min.js') }}"></script>

    <!-- DataTables -->
    <script src="{{ asset('assets/vendor/DataTables/datatables.min.js') }}"></script>
    <!-- SweetAlert2 -->
    <script src="{{ asset('assets/vendor/sweetalert/sweetalert2.all.min.js') }}"></script>
    <script src="{{ asset('assets/js/myscript.js') }}"></script>

    <script>
        $(function() {
            $('#example1').DataTable()
            $('#example3').DataTable()
            $('#table_verifikasi').DataTable()
            $('#example2').DataTable({
                'paging': true,
                'lengthChange': false,
                'searching': true,
                'ordering': true,
                'info': true,
                'autoWidth': false,
                'responsive': true
            })
        })
    </script>
</body>

</html>
