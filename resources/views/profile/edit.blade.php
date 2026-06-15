@extends('layouts.user')

@section('title', 'Pengaturan Profil')

@section('content')
<div class="max-w-4xl mx-auto">

    <div class="mb-8 flex flex-col sm:flex-row sm:justify-between sm:items-center gap-4">
        <div>
            <h1 class="text-3xl font-black text-[#1e3a5f]">Pengaturan Akun</h1>
            <p class="text-gray-500 text-sm">Kelola informasi pribadi, foto profil, dan keamanan sandi Anda.</p>
        </div>
        <a href="{{ route('user.dashboard') }}" class="inline-flex justify-center items-center bg-gray-200 hover:bg-gray-300 text-gray-800 font-bold py-2.5 px-5 rounded-xl shadow-sm transition duration-200">
    <i class="fas fa-arrow-left mr-2"></i> Kembali
</a>
    </div>

    @if (session('status') === 'profile-updated')
        <div class="mb-6 bg-green-100 border-l-4 border-[#22c55e] text-green-700 p-4 rounded-xl shadow-sm">
            <p class="font-semibold"><i class="fas fa-check-circle mr-2"></i> Profil Anda berhasil diperbarui!</p>
        </div>
    @endif

    @if (session('status') === 'password-updated')
        <div class="mb-6 bg-green-100 border-l-4 border-[#22c55e] text-green-700 p-4 rounded-xl shadow-sm">
            <p class="font-semibold"><i class="fas fa-shield-alt mr-2"></i> Kata sandi Anda berhasil diubah!</p>
        </div>
    @endif

    <div class="space-y-8">
        <div class="bg-white rounded-3xl border border-gray-200 shadow-sm overflow-hidden">
            <div class="bg-[#1e3a5f] px-6 py-4 text-white">
                <h3 class="font-bold text-lg"><i class="fas fa-user-edit mr-2"></i> Data Diri Pengguna</h3>
            </div>

            <form action="{{ route('profile.update') }}" method="POST" enctype="multipart/form-data" class="p-6 sm:p-8 space-y-6">
                @csrf
                @method('patch')

                <div class="flex flex-col sm:flex-row items-center gap-6 pb-6 border-b border-gray-100">
                    <div class="relative">
                        @if($user->profile_photo)
                            <img src="{{ asset('storage/' . $user->profile_photo) }}" alt="Foto Profil" class="w-28 h-28 rounded-full object-cover border-4 border-[#1e3a5f] shadow-md">
                        @else
                            <div class="w-28 h-28 rounded-full bg-blue-50 border-4 border-dashed border-[#1e3a5f]/30 flex items-center justify-center text-gray-400">
                                <i class="fas fa-user fa-3xl"></i>
                            </div>
                        @endif
                    </div>
                    <div class="flex-grow text-center sm:text-left">
                        <label for="profile_photo" class="block text-sm font-semibold text-gray-700 mb-1">Foto Profil Anda</label>
                        <input type="file" id="profile_photo" name="profile_photo" accept="image/*" class="text-sm text-gray-500 file:mr-4 file:py-2 file:px-4 file:rounded-xl file:border-0 file:text-sm file:font-bold file:bg-blue-50 file:text-[#1e3a5f] hover:file:bg-blue-100 cursor-pointer">
                        <p class="text-xs text-gray-400 mt-2">Format yang didukung: JPG, JPEG, atau PNG. Maksimal 2MB.</p>
                        @error('profile_photo') <span class="text-red-500 text-xs block mt-1">{{ $message }}</span> @enderror
                    </div>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div>
                        <label for="name" class="block text-sm font-semibold text-gray-700 mb-1">Nama Lengkap *</label>
                        <input type="text" id="name" name="name" value="{{ old('name', $user->name) }}" required class="w-full rounded-xl border-gray-300 shadow-sm focus:border-[#22c55e] focus:ring focus:ring-[#22c55e] focus:ring-opacity-50">
                        @error('name') <span class="text-red-500 text-xs">{{ $message }}</span> @enderror
                    </div>

                    <div>
                        <label for="email" class="block text-sm font-semibold text-gray-700 mb-1">Alamat Email *</label>
                        <input type="email" id="email" name="email" value="{{ old('email', $user->email) }}" required class="w-full rounded-xl border-gray-300 shadow-sm focus:border-[#22c55e] focus:ring focus:ring-[#22c55e] focus:ring-opacity-50">
                        @error('email') <span class="text-red-500 text-xs">{{ $message }}</span> @enderror
                    </div>

                    <div>
                        <label for="phone" class="block text-sm font-semibold text-gray-700 mb-1">Nomor Telepon / WhatsApp</label>
                        <input type="text" id="phone" name="phone" value="{{ old('phone', $user->phone) }}" placeholder="Contoh: 081234567890" class="w-full rounded-xl border-gray-300 shadow-sm focus:border-[#22c55e] focus:ring focus:ring-[#22c55e] focus:ring-opacity-50">
                        @error('phone') <span class="text-red-500 text-xs">{{ $message }}</span> @enderror
                    </div>

                    <div>
                        <label for="no_kendaraan" class="block text-sm font-semibold text-gray-700 mb-1">Nomor Kendaraan Utama</label>
                        <input type="text" id="no_kendaraan" name="no_kendaraan" value="{{ old('no_kendaraan', $user->no_kendaraan) }}" placeholder="Contoh: R 1234 AB" class="w-full rounded-xl border-gray-300 uppercase shadow-sm focus:border-[#22c55e] focus:ring focus:ring-[#22c55e] focus:ring-opacity-50">
                        @error('no_kendaraan') <span class="text-red-500 text-xs">{{ $message }}</span> @enderror
                    </div>
                </div>

                <div class="flex justify-end pt-4">
                    <button type="submit" class="bg-[#1e3a5f] hover:bg-[#152a45] text-white font-bold py-3 px-6 rounded-xl shadow-md transition transform hover:-translate-y-0.5">
                        <i class="fas fa-save mr-2"></i> Simpan Perubahan
                    </button>
                </div>
            </form>
        </div>

        <div class="bg-white rounded-3xl border border-gray-200 shadow-sm overflow-hidden">
            <div class="bg-gray-800 px-6 py-4 text-white">
                <h3 class="font-bold text-lg"><i class="fas fa-key mr-2"></i> Perbarui Kata Sandi</h3>
            </div>

            <form action="{{ route('profile.password') }}" method="POST" class="p-6 sm:p-8 space-y-6">
                @csrf
                @method('put')

                <div class="space-y-5 max-w-xl">
                    <div>
                        <label for="update_password_current_password" class="block text-sm font-semibold text-gray-700 mb-1">Kata Sandi Saat Ini</label>
                        <input type="password" id="update_password_current_password" name="current_password" autocomplete="current-password" class="w-full rounded-xl border-gray-300 shadow-sm focus:border-[#22c55e] focus:ring focus:ring-[#22c55e] focus:ring-opacity-50" placeholder="••••••••">
                        @error('current_password', 'updatePassword') <span class="text-red-500 text-xs">{{ $message }}</span> @enderror
                    </div>

                    <div>
                        <label for="update_password_password" class="block text-sm font-semibold text-gray-700 mb-1">Kata Sandi Baru</label>
                        <input type="password" id="update_password_password" name="password" autocomplete="new-password" class="w-full rounded-xl border-gray-300 shadow-sm focus:border-[#22c55e] focus:ring focus:ring-[#22c55e] focus:ring-opacity-50" placeholder="Minimal 8 karakter">
                        @error('password', 'updatePassword') <span class="text-red-500 text-xs">{{ $message }}</span> @enderror
                    </div>

                    <div>
                        <label for="update_password_password_confirmation" class="block text-sm font-semibold text-gray-700 mb-1">Konfirmasi Kata Sandi Baru</label>
                        <input type="password" id="update_password_password_confirmation" name="password_confirmation" autocomplete="new-password" class="w-full rounded-xl border-gray-300 shadow-sm focus:border-[#22c55e] focus:ring focus:ring-[#22c55e] focus:ring-opacity-50" placeholder="Ulangi kata sandi baru">
                        @error('password_confirmation', 'updatePassword') <span class="text-red-500 text-xs">{{ $message }}</span> @enderror
                    </div>
                </div>

                <div class="flex justify-end pt-4">
                    <button type="submit" class="bg-[#22c55e] hover:bg-green-600 text-white font-bold py-3 px-6 rounded-xl shadow-md transition transform hover:-translate-y-0.5">
                        <i class="fas fa-lock mr-2"></i> Perbarui Sandi
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>
@endsection
