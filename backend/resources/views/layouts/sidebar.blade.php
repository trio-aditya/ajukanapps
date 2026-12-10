<aside id="layout-menu" class="layout-menu menu-vertical menu bg-menu-theme">
    <div class="app-brand demo">
        <a href="#" class="app-brand-link">
            <div class="d-flex align-items-center justify-content-start gap-1">
                <img src="{{ asset('assets/img/icon.png') }}" alt="SIP-ALBER" style="height: 30px; width: auto;">

                <img src="{{ asset('assets/img/logo-text.png') }}" alt="SIP-ALBER" style="height: 24px; width: auto;">
            </div>
        </a>

        <a href="javascript:void(0);" class="layout-menu-toggle menu-link text-large ms-auto d-block d-xl-none">
            <i class="bx bx-chevron-left bx-sm align-middle"></i>
        </a>
    </div>

    <div class="menu-inner-shadow"></div>

    <ul class="menu-inner py-1">
        <!-- Dashboard -->
        <li class="menu-item {{ request()->is('/') ? 'active' : '' }}">
            <a href="/" class="menu-link">
                <i class="menu-icon tf-icons bx bx-home-circle"></i>
                <div data-i18n="Analytics">Dashboard</div>
            </a>
        </li>

        @if (auth()->user()->role_id == 1 || auth()->user()->role_id == 2)
            <!-- Data Master -->
            <li
                class="menu-item {{ (((request()->is('role') ? 'active' : '' || request()->is('perangkat_daerah')) ? 'active' : '' || request()->is('status')) ? 'active' : '' || request()->is('status_transaksi')) ? 'active' : '' }}">
                <a href="javascript:void(0);" class="menu-link menu-toggle">
                    <i class="menu-icon tf-icons bx bx-data"></i>
                    <div data-i18n="Layouts">Data Master</div>
                </a>

                <ul class="menu-sub">
                    <li class="menu-item {{ request()->is('role') ? 'active' : '' }}">
                        <a href="/role" class="menu-link">
                            <div data-i18n="Without menu">Role Users</div>
                        </a>
                    </li>
                    <li class="menu-item {{ request()->is('perangkat_daerah') ? 'active' : '' }}">
                        <a href="/perangkat_daerah" class="menu-link">
                            <div data-i18n="Without menu">Perangkat Daerah</div>
                        </a>
                    </li>
                    <li class="menu-item {{ request()->is('status') ? 'active' : '' }}">
                        <a href="/status" class="menu-link">
                            <div data-i18n="Without menu">Status Permintaan</div>
                        </a>
                    </li>
                </ul>
            </li>

            <li class="menu-item {{ request()->is('users') ? 'active' : '' }}">
                <a href="/users" class="menu-link">
                    <i class="menu-icon tf-icons bx bx-user"></i>
                    <div data-i18n="Basic">Users</div>
                </a>
            </li>

            <li class="menu-header small text-uppercase">
                <span class="menu-header-text">Pages</span>
            </li>
            <li class="menu-item {{ request()->is('permintaan') ? 'active' : '' }}">
                <a href="/permintaan" class="menu-link">
                    <i class="menu-icon tf-icons bx bx-file"></i>
                    <div data-i18n="Basic">Permintaan</div>
                </a>
            </li>

            <!-- Lainnya -->
            <li class="menu-header small text-uppercase"><span class="menu-header-text">Lainnya</span></li>
            <li class="menu-item">
                <a href="#" target="_blank" class="menu-link">
                    <i class="menu-icon tf-icons bx bx-file"></i>
                    <div data-i18n="Documentation">Panduan Sistem</div>
                </a>
            </li>
        @endif

        {{-- Start Operator --}}
        @if (auth()->user()->role_id == 3)
            <li class="menu-header small text-uppercase">
                <span class="menu-header-text">Pages</span>
            </li>
            <li class="menu-item {{ request()->is('permintaan') ? 'active' : '' }}">
                <a href="/permintaan" class="menu-link">
                    <i class="menu-icon tf-icons bx bx-file"></i>
                    <div data-i18n="Basic">Permintaan</div>
                </a>
            </li>

            <li class="menu-header small text-uppercase"><span class="menu-header-text">Lainnya</span></li>
            <li class="menu-item">
                <a href="#" target="_blank" class="menu-link">
                    <i class="menu-icon tf-icons bx bx-file"></i>
                    <div data-i18n="Documentation">Panduan Sistem</div>
                </a>
            </li>
        @endif
        {{-- End Operator --}}

        {{-- Start Developer --}}
        @if (auth()->user()->role_id == 4)
            <li class="menu-header small text-uppercase">
                <span class="menu-header-text">Pages</span>
            </li>
            <li class="menu-item {{ request()->is('permintaan') ? 'active' : '' }}">
                <a href="/permintaan" class="menu-link">
                    <i class="menu-icon tf-icons bx bx-file"></i>
                    <div data-i18n="Basic">Permintaan</div>
                </a>
            </li>

            <li class="menu-header small text-uppercase"><span class="menu-header-text">Lainnya</span></li>
            <li class="menu-item">
                <a href="#" target="_blank" class="menu-link">
                    <i class="menu-icon tf-icons bx bx-file"></i>
                    <div data-i18n="Documentation">Panduan Sistem</div>
                </a>
            </li>
        @endif
        {{-- End Developer --}}

    </ul>
</aside>
