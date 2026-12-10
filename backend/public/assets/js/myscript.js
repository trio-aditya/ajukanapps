const flashData = $('.flash-data').data('flashdata');

if(flashData) {
    Swal.fire({
        title : 'Success',
        text: 'Data Berhasil ' +  flashData,
        icon: 'success'
    });
}

//tombol hapus
$('.tombol-hapus').on('click', function(e) {
    e.preventDefault();

    const form = $(this).closest('form');

    Swal.fire({
        title: 'Apakah anda yakin?',
        text: 'Data akan dihapus',
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#3085d6',
        cancelButtonColor: '#d33',
        confirmButtonText: 'Hapus Data',
        cancelButtonText: 'Batal'
    }).then((result) => {
        if (result.isConfirmed) {
            form.submit();
        }
    });
});