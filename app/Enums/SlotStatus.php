<?php

namespace App\Enums;

enum SlotStatus: string
{
    case TERSEDIA = 'tersedia';
    case TERISI = 'terisi';
    case RESERVASI = 'reservasi';
    case RUSAK = 'rusak';
}
