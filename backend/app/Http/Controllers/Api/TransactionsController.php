<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\EpaymentsModel;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Auth;
use App\Models\TargetModel;
use App\Models\OpdModel;
use App\Models\TransactionsModel;
use SimpleSoftwareIO\QrCode\Facades\QrCode;
use Illuminate\Support\Str;

class TransactionsController extends Controller
{
    public function index()
    {
        $data = EpaymentsModel::orderBy('id_epayments', 'asc')->get();

        return response()->json([
            'status' => true,
            'message' => 'Data found.',
            'data' => $data
        ], 200);
    }

    //Tambah Data
    public function store(Request $request)
    {
        $opd_id = Auth::user()->opd_id;

        $data = new EpaymentsModel();

        $rules = [
            'transaction_date' => 'required|date',
            'full_name' => 'required',
            'address' => 'required',
            'regency_id' => 'required',
            'district_id' => 'required',
            'village_id' => 'required',
            'amount' => 'required|numeric|min:1',
            'payment_method' => 'required|in:qris,va',
        ];

        $validator = Validator::make($request->all(), $rules);

        $opd = OpdModel::findOrFail($opd_id);
        $target = TargetModel::with('jenis_penerimaan')
            ->findOrFail($request->target_id_epayments);

        $kode_penerimaan = $target->jenis_penerimaan->kode_penerimaan;

        // Kode transaksi
        $date = date('Ymd', strtotime($request->transaction_date));

        $lastTransaction = EpaymentsModel::whereDate(
            'transaction_date',
            $request->transaction_date
        )->orderBy('id_epayments', 'desc')->first();

        $number = $lastTransaction
            ? ((int) substr($lastTransaction->transaction_code, -4)) + 1
            : 1;

        $transactionCode = 'TR-' . $date . '-' .
            str_pad($number, 4, '0', STR_PAD_LEFT);

        // Kode pembayaran
        $kodeLampungTengah = 1811;
        $paymentCode = $kodeLampungTengah . date('ymd', strtotime($request->transaction_date)) . str_pad($number, 2, '0', STR_PAD_LEFT) . $kode_penerimaan . $opd->kode_opd;

        // $paymentCode =
        //     $opd->kode_opd . $id_penerimaan .
        //     date('ymd', strtotime($request->transaction_date)) .
        //     str_pad($number, 4, '0', STR_PAD_LEFT);

        //Jika validasi gagal
        if ($validator->fails()) {
            return response()->json([
                'status' => false,
                'message' => 'Unable to insert data.',
                'data' => $validator->errors()
            ], 401);
        }

        //Jika validasi berhasil
        $data->user_id_epayments = $request->user_id_epayments;
        $data->target_id_epayments = $request->target_id_epayments;
        $data->transaction_date = $request->transaction_date;
        $data->transaction_code = $transactionCode;
        $data->payment_code = $paymentCode;

        $data->full_name = $request->full_name;
        $data->address = $request->address;

        $data->regency_id = $request->regency_id;
        $data->district_id = $request->district_id;
        $data->village_id = $request->village_id;

        $data->amount = $request->amount;
        $data->payment_method = $request->payment_method;
        $data->note = $request->note;

        $data->payment_status = 'pending';

        $post = $data->save();

        return response()->json([
            'status' => true,
            'message' => 'Data inserted successfully.',
            'data' => [
                'id_epayments' => $data->id_epayments,
                'transaction_data' => $data->transaction_date,
                'transaction_code' => $data->transaction_code,
                'payment_code' => $data->payment_code,
                'amount' => $data->amount,
                'payment_method' => $data->payment_method,
                'payment_status' => $data->payment_status,
            ]
        ], 200);
    }

    //Generate QRIS
    public function generateQris(Request $request)
    {

        $request->validate([
            'payment_code' => 'required',
        ]);

        $data = EpaymentsModel::where('payment_code', $request->payment_code)
            ->first();

        //Jika data tidak ditemukan
        if (!$data) {
            return response()->json([
                'status' => false,
                'message' => 'Payment code not found.'
            ], 404);
        }

        //Jika payment method bukan QRIS
        if ($data->payment_method !== 'qris') {
            return response()->json([
                'status' => false,
                'message' => 'Payment method is not QRIS.'
            ], 400);
        }

        //Data QRIS
        //Contoh QRIS string
        //Ini sementara nanti akan diambil dari data API Bank Lampung
        $qr_string = '00020101021226670016COM.NOBUBANK.WWW...';

        //Generate gambar QR
        $qr_image_name = $data->transaction_code . '.svg';

        QrCode::format('svg')
            ->size(400)
            ->margin(2)
            ->generate(
                $qr_string,
                storage_path('app/public/qr/' . $qr_image_name)
            );

        // Update ke database
        $data->reference_number = 'REF-' . Str::upper(Str::random(10));
        $data->qr_string = $qr_string;
        $data->qr_image = 'qr/' . $qr_image_name;
        $data->bank_code = 'BANK_LAMPUNG';
        $data->bank_name = 'Bank Lampung';
        $data->payment_status = 'pending';
        $data->expired_at = now()->addMinutes(15);
        $data->save();

        return response()->json([
            'status' => true,
            'message' => 'QRIS generate successfully.',
            'data' => [
                'reference_number' => $data->reference_number,
                'payment_code' => $data->payment_code,
                'transaction_code' => $data->transaction_code,
                'amount' => $data->amount,
                'payment_method' => $data->payment_method,
                'payment_status' => $data->payment_status,
                'qr_string' => $data->qr_string,
                'expired_at' => $data->expired_at,
                'qr_image' => asset(
                    'storage/' . $data->qr_image
                ),
            ]
        ], 200);
    }

    //Menampilkan status pembayaran
    public function paymentStatus($payment_code)
    {
        $data = EpaymentsModel::where(
            'payment_code',
            $payment_code
        )->first();

        // Jika data tidak ditemukan
        if (!$data) {
            return response()->json([
                'status' => false,
                'message' => 'Payment code not found.'
            ], 404);
        }

        return response()->json([
            'status' => true,
            'message' => 'Payment status retrieved successfully.',
            'data' => [
                'payment_code' => $data->payment_code,
                'transaction_code' => $data->transaction_code,
                'reference_number' => $data->reference_number,
                'amount' => $data->amount,
                'payment_method' => $data->payment_method,
                'payment_status' => $data->payment_status,
                // 'expired_at' => $data->expired_at,
                'paid_at' => $data->paid_at,
            ]
        ], 200);
    }

    //Fungsi Callback ketika user melakukan pembayaran
    public function paymentCallback(Request $request)
    {
        $request->validate([
            'payment_code' => 'required|string',
        ]);

        $data = EpaymentsModel::where(
            'payment_code',
            $request->payment_code
        )->first();

        //Jika data tidak ditemukan
        if (!$data) {
            return response()->json([
                'status' => false,
                'message' => 'Payment code not found.'
            ], 404);
        }

        //jangan update ulang jika transaksi sudah dibayar
        if ($data->payment_status === 'paid') {
            return response()->json([
                'status' => false,
                'message' => 'Payment has already been paid.',
                'data' => [
                    'payment_code' => $data->payment_code,
                    'payment_status' => $data->payment_status,
                    'paid_at' => $data->paid_at,
                ]
            ], 200);
        }

        //update status pembayaran
        $data->payment_status = 'paid';
        $data->paid_at = $request->paid_at ?? now();
        $data->save();

        return response()->json([
            'status' => true,
            'message' => 'Payment status updated successfully.',
            'data' => [
                'payment_code' => $data->payment_code,
                'transaction_code' => $data->transaction_code,
                'amount' => $data->amount,
                'payment_status' => $data->payment_status,
                'paid_at' => $data->paid_at,
            ]
        ], 200);
    }

    //Menampilkan data berdasarkan id
    public function show(string $id)
    {
        $data = EpaymentsModel::find($id);

        if ($data) {
            return response()->json([
                'status' => true,
                'message' => 'Data found.',
                'data' => $data
            ], 200);
        } else {
            return response()->json([
                'status' => true,
                'message' => 'Data not found.'
            ]);
        }
    }

    //Update data
    public function update(Request $request, string $id)
    {
        $data = EpaymentsModel::find($id);

        //jika data tidak ditemukan
        if (empty($data)) {
            return response()->json([
                'status' => false,
                'message' => 'Data not found.',
            ], 404);
        }

        //jika data ditemukan
        $rules = [
            'role' => 'required'
        ];

        $validator = Validator::make($request->all(), $rules);

        //jika validasi gagal
        if ($validator->fails()) {
            return response()->json([
                'status' => false,
                'message' => 'Failed to update data.',
                'data' => $validator->errors()
            ], 401);
        }

        //jika validasi berhasil
        $data->role = $request->role;

        $post = $data->save();

        return response()->json([
            'status' => true,
            'message' => 'Data updated successfully.',
            'data' => $data
        ], 200);
    }

    //Delete Data
    public function destroy(string $id)
    {
        $data = EpaymentsModel::find($id);

        //jika data tidak ditemukan
        if (empty($data)) {
            return response()->json([
                'status' => false,
                'message' => 'Data not found.'
            ], 404);
        }

        $post = $data->delete();

        return response()->json([
            'status' => true,
            'message' => 'Data deleted successfully.'
        ], 200);
    }

    //Permintaan integrasi bank lampung
    // 1. Inquiry data retribusi
    // GET
    public function inquiry(Request $request)
    {

        $payment_code = $request->query('kdbill');

        // Validasi kdbill
        if (!$payment_code) {
            return response()->json([
                'code' => '01',
                'description' => 'Payment code is required.'
            ], 400);
        }

        $data = TransactionsModel::with(
            'regency',
            'district',
            'village',
        )
            ->where(
                'payment_code',
                $payment_code
            )->first();

        // Jika data tidak ditemukan
        if (!$data) {
            return response()->json([
                'code' => '03',
                'description' => 'Payment code not found.',
                'data' => null
            ], 404);
        }

        return response()->json([
            'code' => '00',
            // 'description' => 'Payment code found.',
            'data' => [
                'kode_billing' => $data->payment_code,
                'npwpd' => "-",
                'no_objek_pajak' => $data->transaction_code,
                'nama_wajib_pajak' => $data->full_name,
                'alamat_wajib_pajak' => implode(', ', array_filter([
                    $data->address,
                    $data->village?->name,
                    $data->district?->name,
                    $data->regency?->name,
                ])),
                'nilai' => '0',
                'denda' => '0',
                'total' => $data->amount,
                'status_bayar' => $data->payment_status,
                'details_op' => [
                    [
                        'no_objek_pajak' => $data->transaction_code,
                        'nama_objek_pajak' => $data->full_name,
                        'alamat_objek_pajak' => implode(', ', array_filter([
                            $data->address,
                            $data->village?->name,
                            $data->district?->name,
                            $data->regency?->name,
                        ])),
                    ],
                ]
            ]
        ], 200);
    }

    // 2. Payment data retribusi
    // POST
    public function payment(Request $request)
    {
        $paymentCode = $request->input('kdbill');

        if ($paymentCode === null || trim($paymentCode) === '') {
            return response()->json([
                'code' => '01',
                'description' => 'Payment code is required.'
            ], 422);
        }

        //Jika payment_code kosong
        if (!$request->filled('kdbill')) {
            return response()->json([
                'code' => '01',
                'description' => 'Payment code is required.'
            ], 422);
        }

        $data = TransactionsModel::where(
            'payment_code',
            $request->kdbill
        )->first();

        //Jika data tidak ditemukan
        if (!$data) {
            return response()->json([
                'code' => '03',
                'description' => 'Payment code not found.'
            ], 404);
        }

        //jangan update ulang jika transaksi sudah dibayar
        if ($data->payment_status === 'LUNAS') {
            return response()->json([
                'code' => '99',
                'description' => 'Payment has already been paid.',
                'data' => [
                    'payment_code' => $data->payment_code,
                    'payment_status' => $data->payment_status,
                    'paid_at' => $data->paid_at,
                ]
            ], 200);
        }

        //update status pembayaran
        $data->payment_ref_number = $request->payement_ref_number;
        $data->bank_code = 'BANK_LAMPUNG';
        $data->bank_name = 'Bank Lampung';
        $data->channel = $request->channel;
        $data->payment_status = 'LUNAS';
        $data->status_transactions_id = 3;
        $data->paid_at = $request->tanggal_bayar ?? now();
        $data->transmission_date_time = $request->transmission_date_time ?? now();
        $data->save();

        return response()->json([
            'code' => '06',
            'description' => 'Payment successfully processed.',
            // 'data' => [
            //     'payment_ref_number' => $data->payment_ref_number,
            //     'kode_billing' => $data->payment_code,
            //     'no_objek_pajak' => $data->transaction_code,
            //     'total' => $data->amount,
            //     'status_bayar' => $data->payment_status,
            //     'tanggal_bayar' => $data->paid_at,
            //     'transmission_date_time' => $data->transmission_date_time,
            //     'channel' => $data->channel
            // ]
        ], 200);
    }
}
