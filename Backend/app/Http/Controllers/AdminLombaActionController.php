<?php

namespace App\Http\Controllers;

use App\Models\Lomba;
use App\Services\LombaLifecycleService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class AdminLombaActionController extends Controller
{
    private function authorizeAdmin(Request $request): void
    {
        abort_unless($request->user()?->role === 'Administrator', 403, 'Khusus administrator.');
    }

    /** GET /api/admin/semua-lomba/{id} */
    public function show(Request $request, int $id): JsonResponse
    {
        $this->authorizeAdmin($request);
        app(LombaLifecycleService::class)->sync();
        $lomba = Lomba::query()
            ->with(['pengajuan.penyelenggara', 'pengajuan.kategori'])
            ->withCount([
                'pendaftaran as jumlah_pendaftar',
                'pendaftaran as jumlah_diterima' => fn ($query) => $query->where('status_pendaftaran', 'Diterima'),
            ])
            ->findOrFail($id);

        $p = $lomba->pengajuan;
        return response()->json(['data' => [
            'id_lomba' => $lomba->id_lomba,
            'id_pengajuan' => $lomba->id_pengajuan,
            'nama_lomba' => $p?->nama_lomba,
            'deskripsi' => $p?->deskripsi,
            'persyaratan' => $p?->persyaratan,
            'penyelenggara' => $p?->penyelenggara?->username,
            'kategori' => $p?->kategori?->nama_kategori,
            'poster_lomba' => $p?->poster_lomba,
            'poster_url' => $p?->poster_lomba ? url('/api/poster-lomba/' . rawurlencode(basename($p->poster_lomba))) : null,
            'biaya' => $p?->biaya,
            'hadiah' => $p?->hadiah,
            'kuota_peserta' => $p?->kuota_peserta,
            'lokasi_pendaftaran' => $p?->lokasi_pendaftaran,
            'metode_pelaksanaan' => $p?->metode_pelaksanaan,
            'detail_pelaksanaan' => $p?->detail_pelaksanaan,
            'kontak_penyelenggara' => $p?->kontak_penyelenggara,
            'tanggal_mulai_pendaftaran' => $p?->tanggal_mulai_pendaftaran?->format('Y-m-d'),
            'batas_pendaftaran' => $p?->batas_pendaftaran?->format('Y-m-d'),
            'tanggal_pelaksanaan' => $p?->tanggal_pelaksanaan?->format('Y-m-d'),
            'tanggal_selesai_pelaksanaan' => ($p?->tanggal_selesai_pelaksanaan ?? $p?->tanggal_pelaksanaan)?->format('Y-m-d'),
            'status_lomba' => $lomba->status_lomba,
            'jumlah_pendaftar' => $lomba->jumlah_pendaftar,
            'jumlah_diterima' => $lomba->jumlah_diterima,
        ]]);
    }
}