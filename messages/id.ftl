no-links =
    .text = Tidak ada tautan
    .tts = Tidak ada tautan
    .morse = TANPA TAUTAN

incoming-text =
    .text = { $source } berkata: { $body }
    .tts = { $kind ->
        [node] Simpul { $source } berkata: { $body }
       *[callsign] { $source } berkata: { $body }
        }
    .morse = { $source } KATA { $body }

peer-connected-local =
    .text = { $peer } tersambung
    .tts = { $peer } tersambung
    .morse = { $peer } TERSAMBUNG

peer-disconnected-local =
    .text = { $peer } terputus
    .tts = { $peer } terputus
    .morse = { $peer } PUTUS

link-status =
    .text = { $count ->
        [1] TAUTAN { $peer } { $mode ->
            [transceive] DUA ARAH
            [monitor] PANTAU
           *[local] LOKAL
        }
       *[other] { $count } TAUTAN { $peer } { $mode ->
            [transceive] DUA ARAH
            [monitor] PANTAU
           *[local] LOKAL
        }
    }
    .tts = { $count ->
        [1] Tautan { $peer } { $mode ->
            [transceive] dua arah
            [monitor] pantau
           *[local] lokal
        }
       *[other] { $count } tautan. { $peer } { $mode ->
            [transceive] dua arah
            [monitor] pantau
           *[local] lokal
        }
    }
    .morse = { $count ->
        [1] TAUTAN { $peer } { $mode ->
            [transceive] KIRIM TERIMA
            [monitor] DENGAR
           *[local] LOKAL
        }
       *[other] { $count } TAUTAN { $peer } { $mode ->
            [transceive] KIRIM TERIMA
            [monitor] DENGAR
           *[local] LOKAL
        }
    }

last-keyed-none =
    .text = BELUM ADA PANCARAN
    .tts = Belum ada stasiun yang memancar
    .morse = BELUM PANCAR

last-keyed =
    .text = PANCARAN TERAKHIR { $peer }
    .tts = Simpul terakhir yang memancar { $peer }
    .morse = PANCAR TERAKHIR { $peer }

peer-connected-third-party =
    .text = { $first } TERSAMBUNG KE { $second }
    .tts = { $first } tersambung ke { $second }
    .morse = { $first } SAMBUNG KE { $second }

peer-disconnected-third-party =
    .text = { $first } TERPUTUS DARI { $second }
    .tts = { $first } terputus dari { $second }
    .morse = { $first } PUTUS DARI { $second }

day-of-week =
    .text = { $day ->
        [sunday] Minggu
        [monday] Senin
        [tuesday] Selasa
        [wednesday] Rabu
        [thursday] Kamis
        [friday] Jumat
        *[saturday] Sabtu
    }
    .tts = { $day ->
        [sunday] Minggu
        [monday] Senin
        [tuesday] Selasa
        [wednesday] Rabu
        [thursday] Kamis
        [friday] Jumat
        *[saturday] Sabtu
    }
    .morse = { $day ->
        [sunday] MINGGU
        [monday] SENIN
        [tuesday] SELASA
        [wednesday] RABU
        [thursday] KAMIS
        [friday] JUMAT
        *[saturday] SABTU
    }

greeting-morning =
    .text = Selamat pagi
    .tts = Selamat pagi
    .morse = SELAMAT PAGI

greeting-afternoon =
    .text = Selamat siang
    .tts = Selamat siang
    .morse = SELAMAT SIANG

greeting-evening =
    .text = Selamat malam
    .tts = Selamat malam
    .morse = SELAMAT MALAM

time-announcement =
    .text = { $greeting_text }. Sekarang pukul { $time }.
    .tts = { $greeting_tts }. Sekarang pukul { $time }.
    .morse = { $time }

# The renderer supplies distinct written and spoken clock components. The join
# argument keeps the locale's component order when the controller assembles PCM.
clock-twelve-hour =
    .text = { $clock }
    .tts = { $hour }{ $exact_hour ->
        [yes] { $join }tepat
       *[no] { " " }lewat{ $join }{ $minute } menit{ $include_seconds ->
            [yes] { " " }dan{ $join }{ $second } { $second_number ->
                [1] detik
               *[other] detik
            }
           *[no] { "" }
        }
    }{ $join }{ $period ->
        [am] A M
       *[pm] P M
    }
    .morse = { $clock }

clock-twenty-four-hour =
    .text = { $clock }
    .tts = { $hour }{ $exact_hour ->
        [yes] { $join }tepat
       *[no] { " " }lewat{ $join }{ $minute } menit{ $include_seconds ->
            [yes] { " " }dan{ $join }{ $second } { $second_number ->
                [1] detik
               *[other] detik
            }
           *[no] { "" }
        }
    }
    .morse = { $clock }

clock-padded =
    .text = { $number }
    .tts = { $join }{ $number ->
        [0] nol
       *[other] { clock-cardinal.tts }
    }
    .morse = { $number }

clock-cardinal =
    .text = { $number }
    .tts = { $number ->
        [0] nol
        [1] satu
        [2] dua
        [3] tiga
        [4] empat
        [5] lima
        [6] enam
        [7] tujuh
        [8] delapan
        [9] sembilan
        [10] sepuluh
        [11] sebelas
        [12] dua belas
        [13] tiga belas
        [14] empat belas
        [15] lima belas
        [16] enam belas
        [17] tujuh belas
        [18] delapan belas
        [19] sembilan belas
        [20] dua puluh
        [21] dua puluh satu
        [22] dua puluh dua
        [23] dua puluh tiga
        [24] dua puluh empat
        [25] dua puluh lima
        [26] dua puluh enam
        [27] dua puluh tujuh
        [28] dua puluh delapan
        [29] dua puluh sembilan
        [30] tiga puluh
        [31] tiga puluh satu
        [32] tiga puluh dua
        [33] tiga puluh tiga
        [34] tiga puluh empat
        [35] tiga puluh lima
        [36] tiga puluh enam
        [37] tiga puluh tujuh
        [38] tiga puluh delapan
        [39] tiga puluh sembilan
        [40] empat puluh
        [41] empat puluh satu
        [42] empat puluh dua
        [43] empat puluh tiga
        [44] empat puluh empat
        [45] empat puluh lima
        [46] empat puluh enam
        [47] empat puluh tujuh
        [48] empat puluh delapan
        [49] empat puluh sembilan
        [50] lima puluh
        [51] lima puluh satu
        [52] lima puluh dua
        [53] lima puluh tiga
        [54] lima puluh empat
        [55] lima puluh lima
        [56] lima puluh enam
        [57] lima puluh tujuh
        [58] lima puluh delapan
        [59] lima puluh sembilan
       *[other] { $number }
    }
    .morse = { $number }

binding-node =
    .text = { $node }
    .tts = simpul,{ $digits }
    .morse = { $node }

binding-date =
    .text = { $date }
    .tts = { $date }
    .morse = { $date }

binding-time =
    .text = { $clock }
    .tts = { $clock }
    .morse = { $clock }

site-time =
    .text = { $time }
    .tts = Sekarang pukul { $time }.
    .morse = { $time }

site-temperature =
    .text = Suhu: { $temperature }
    .tts = Suhu { $temperature }.
    .morse = SUHU { $temperature }

site-link-status =
    .text = { $links }
    .tts = { $links }
    .morse = { $links }

site-value-unavailable =
    .text = { $label } tidak tersedia
    .tts = { $label } tidak tersedia.
    .morse = { $label } TAK TERSEDIA

site-query-unavailable =
    .text = Pembacaan stasiun tidak tersedia
    .tts = Pembacaan stasiun yang diminta tidak tersedia.
    .morse = UKURAN TAK TERSEDIA

site-meter-report =
    .text = { $label }: { $value }{ $unit }
    .tts = { $label } bernilai { $value }{ $unit }.
    .morse = { $label } { $value }{ $unit }

site-input-active =
    .text = { $label } aktif
    .tts = { $label } aktif.
    .morse = { $label } AKTIF

site-input-inactive =
    .text = { $label } tidak aktif
    .tts = { $label } tidak aktif.
    .morse = { $label } NONAKTIF

site-unit-volts =
    .text = volt
    .tts = volt
    .morse = V

site-unit-amps =
    .text = ampere
    .tts = ampere
    .morse = A

site-unit-celsius =
    .text = derajat Celsius
    .tts = derajat Celsius
    .morse = C

site-unit-watts =
    .text = watt
    .tts = watt
    .morse = W

site-unit-joules =
    .text = joule
    .tts = joule
    .morse = J

site-unit-rpm =
    .text = RPM
    .tts = putaran per menit
    .morse = RPM

site-unit-percent =
    .text = persen
    .tts = persen
    .morse = PERSEN

loop-rejected =
    .text = TAUTAN KE SIMPUL { $node } DITOLAK: MENIMBULKAN LOOP
    .tts = Sambungan ke { $node } ditolak karena akan membentuk loop tautan
    .morse = TAUTAN NODE { $node } DITOLAK LOOP

remote-command-unsupported =
    .text = PERINTAH JARAK JAUH TIDAK DIDUKUNG SIMPUL { $node }
    .tts = Perintah jarak jauh tidak didukung oleh { $node }
    .morse = NODE { $node } TANPA PERINTAH JARAK JAUH

echo-peer-identity =
    .text = { $mode ->
        [callsign] { $callsign }
        [both] simpul { $node } { $callsign }
       *[node] simpul { $node }
    }
    .tts = { $mode ->
        [callsign] { $callsign }
        [both] simpul { $node } { $callsign }
       *[node] simpul { $node }
    }
    .morse = { $mode ->
        [callsign] { $callsign }
        [both] NODE { $node } { $callsign }
       *[node] NODE { $node }
    }

priority-group-selected =
    .text = { $group }: SIMPUL { $peer } TERSAMBUNG
    .tts = { $group }. { $peer } tersambung
    .morse = { $group } NODE { $peer } TERSAMBUNG

priority-group-unavailable =
    .text = { $group } TIDAK TERSEDIA
    .tts = { $group } tidak tersedia
    .morse = { $group } TAK TERSEDIA

scheduled-link-change =
    .text = { $direction ->
        [connect] Menyambung ke { $target } dalam { $time_remaining }
       *[disconnect] Memutus sambungan dari { $target } dalam { $time_remaining }
        }
    .tts = { scheduled-link-change.text }
    .morse = { $direction ->
        [connect] SAMBUNG { $target } DALAM { $time_remaining }
       *[disconnect] PUTUS { $target } DALAM { $time_remaining }
        }

repeater-timed-out =
    .text = Batas waktu pancar repeater tercapai setelah { $duration }.
    .tts = Batas waktu pancar repeater tercapai setelah { $duration }.
    .morse = BATAS PANCAR REPEATER HABIS SETELAH { $duration }

repeater-timeout-cleared =
    .text = Batas waktu pancar repeater telah direset.
    .tts = Batas waktu pancar repeater telah direset.
    .morse = BATAS WAKTU PANCAR REPEATER DIPULIHKAN

duration-unit =
    .text = { $unit ->
        [month] { $count ->
            [one] { $count } bulan
           *[other] { $count } bulan
            }
        [week] { $count ->
            [one] { $count } minggu
           *[other] { $count } minggu
            }
        [day] { $count ->
            [one] { $count } hari
           *[other] { $count } hari
            }
        [hour] { $count ->
            [one] { $count } jam
           *[other] { $count } jam
            }
        [minute] { $count ->
            [one] { $count } menit
           *[other] { $count } menit
            }
       *[second] { $count ->
            [one] { $count } detik
           *[other] { $count } detik
            }
        }
    .tts = { duration-unit.text }
    .morse = { $count }{ $unit ->
        [month] M
        [week] W
        [day] D
        [hour] H
        [minute] M
       *[second] S
        }

duration-join =
    .text = { $position ->
        [last] { $head }, dan { $tail }
       *[more] { $head }, { $tail }
        }
    .tts = { duration-join.text }
    .morse = { $head } { $tail }

parrot-levels =
    .text = Level puncak { $peak_dbfs } dBFS. Level RMS { $rms_dbfs } dBFS.
    .tts = Level puncak { $peak_dbfs } dBFS. Level RMS { $rms_dbfs } dBFS.
    .morse = PUNCAK { $peak_dbfs } DBFS RMS { $rms_dbfs } DBFS
pad-test-empty =
    .text = tidak ada digit
    .tts = tidak ada digit
    .morse = TANPA DIGIT
pad-test-overflow =
    .text = terlalu banyak digit
    .tts = terlalu banyak digit
    .morse = DIGIT BERLEBIH
dtmf-symbol =
    .text = { $symbol }
    .tts = { $kind ->
        [star] bintang
        [pound] pagar
       *[other] { $symbol }
        }
    .morse = { $kind ->
        [star] BINTANG
        [pound] PAGAR
       *[other] { $symbol }
        }

# Remote-base results. Selector numbers are stable machine identifiers.
remote-applied =
    .text = { remote-applied.tts }
    .tts = Perintah radio jarak jauh selesai.
    .morse = PERINTAH JARAK JAUH SELESAI
remote-error =
    .text = { remote-error.tts }
    .tts = { $reason ->
        [busy] Radio jarak jauh sedang sibuk. Coba lagi.
        [stopped] Radio jarak jauh tidak tersedia.
        [stale_source] Perintah radio jarak jauh dibatalkan.
       *[rejected] Perintah radio jarak jauh gagal. Galat { $code }.
        }
    .morse = JARAK JAUH { $reason ->
        [busy] SIBUK
        [stopped] TAK TERSEDIA
        [stale_source] BATAL
       *[rejected] GALAT { $code }
        }
remote-unit =
    .text = { remote-unit.tts }
    .tts = { $units ->
        [1] hertz
        [2] miliwatt
        [3] D C S
        [4] desibel
        [5] kata per menit
        [6] rasio
       *[0] { "" }
        }
    .morse = { $units ->
        [1] HZ
        [2] MW
        [3] DCS
        [4] DB
        [5] WPM
        [6] RASIO
       *[0] { "" }
        }
remote-setting-name =
    .text = { remote-setting-name.tts }
    .tts = { $selector ->
        [1] Frekuensi terima
        [2] Frekuensi pancar
        [3] Mode
        [4] Lebar pita lolos
        [5] V F O terima
        [6] V F O pancar
        [7] Frekuensi pisah
        [8] Offset repeater
        [9] Penalaan inkremental terima
        [10] Penalaan inkremental pancar
        [11] Daya pancar
        [12] C T C S S pancar
        [13] C T C S S terima
        [14] D C S pancar
        [15] D C S terima
        [16] Enkode C T C S S
        [17] Dekode C T C S S
        [20] Tekan untuk bicara
        [21] Deteksi pembawa
        [100] Penguatan audio
        [101] Penguatan frekuensi radio
        [102] Penguatan mikrofon
        [103] Squelch
        [104] Kompresi
        [105] Kendali penguatan otomatis
        [106] Pergeseran I F
        [107] Penguat awal
        [108] Peredam
        [109] Pengurangan derau
        [110] Filter takik
        [111] Kecepatan keyer
        [200] Antena
        [300] Penyapu derau impuls
        [301] Pengurangan derau aktif
        [302] Takik otomatis
        [303] Takik manual
        [304] Kompresor aktif
        [305] Penala antena aktif
        [306] Monitor
        [307] Penalaan inkremental terima aktif
        [308] Penalaan inkremental pancar aktif
        [400] Sumber enkode
        [401] Sumber sinyal dekode
        [402] Sumber pemrograman dekode
        [403] D C S pancar terbalik
        [404] D C S terima terbalik
       *[other] Pengaturan { $selector }
        }
    .morse = SET { $selector }
remote-value =
    .text = { remote-value.tts }
    .tts = { remote-setting-name.tts } bernilai { $value } { remote-unit.tts }.
    .morse = { remote-setting-name.morse } { $value } { remote-unit.morse }
remote-state =
    .text = { remote-state.tts }
    .tts = { $state ->
        [requested] Pengaturan yang diminta.
        [applied] Pengaturan yang diterapkan.
        [observed] Pengaturan yang teramati.
       *[memory] Pengaturan memori.
        } { $available ->
        [0] Tidak tersedia.
       *[1] { "" }
        }
    .morse = { $state ->
        [requested] REQ
        [applied] APPL
        [observed] OBS
       *[memory] MEM
        } { $available ->
        [0] N A
       *[1] { "" }
        }
remote-field-name =
    .text = { remote-field-name.tts }
    .tts = { $field ->
        [rx_hz] Hertz terima
        [tx_hz] Hertz pancar
        [mode] Mode
        [bandwidth_hz] Lebar pita lolos dalam hertz
        [rx_vfo] V F O terima
        [tx_vfo] V F O pancar
        [split] Frekuensi pisah aktif
        [offset_hz] Offset dalam hertz
        [rit_hz] Penalaan inkremental terima dalam hertz
        [rit_enabled] Penalaan inkremental terima aktif
        [xit_hz] Penalaan inkremental pancar dalam hertz
        [xit_enabled] Penalaan inkremental pancar aktif
        [power_mw] Daya dalam miliwatt
        [channel] Kanal
        [encode_source] Sumber enkoder
        [encode_control_source] Sumber kendali enkoder
        [encode_enabled] Enkoder aktif
        [encode_ctcss_tenths_hz] Hertz C T C S S enkode
        [encode_dcs_bits] Kode D C S enkode
        [encode_inverted] Enkode terbalik
        [decode_source] Sumber dekoder
        [decode_control_source] Sumber kendali dekoder
        [decode_enabled] Dekoder aktif
        [decode_ctcss_tenths_hz] Hertz C T C S S dekode
        [decode_dcs_bits] Kode D C S dekode
        [decode_inverted] Dekode terbalik
        [tx_inhibited] Pancaran diblokir
        [receive_permitted] Penerimaan diizinkan
        [serviced_ptt] Tekan untuk bicara dilayani
        [running] Pindai berjalan
        [paused] Pindai dijeda
        [list] Daftar pindai
        [activity_hold] Jeda pindai saat aktif
        [direction] Arah pindai
        [priority] Memori prioritas
        [failed_memory] Memori gagal
        [last_error] Galat pindai terakhir
        [deadline_ms] Waktu tindakan berikutnya dalam milidetik
        [skipped] Anggota dilewati
        [dwell_ms] Waktu singgah dalam milidetik
        [resume_delay_ms] Jeda lanjut dalam milidetik
       *[memory] Memori saat ini
        }
    .morse = { $field ->
        [rx_hz] RX HZ
        [tx_hz] TX HZ
        [mode] MODE
        [bandwidth_hz] BW HZ
        [rx_vfo] RX VFO
        [tx_vfo] TX VFO
        [split] SPLIT
        [offset_hz] OFFSET HZ
        [rit_hz] RIT HZ
        [rit_enabled] RIT
        [xit_hz] XIT HZ
        [xit_enabled] XIT
        [power_mw] PWR MW
        [channel] CH
        [encode_source] ENC SRC
        [encode_control_source] ENC CTRL
        [encode_enabled] ENC
        [encode_ctcss_tenths_hz] ENC HZ
        [encode_dcs_bits] ENC DCS
        [encode_inverted] ENC INV
        [decode_source] DEC SRC
        [decode_control_source] DEC CTRL
        [decode_enabled] DEC
        [decode_ctcss_tenths_hz] DEC HZ
        [decode_dcs_bits] DEC DCS
        [decode_inverted] DEC INV
        [tx_inhibited] TX INH
        [receive_permitted] RX OK
        [serviced_ptt] PTT SET
        [running] SCAN
        [paused] PAUSE
        [list] LIST
        [activity_hold] HOLD
        [direction] DIR
        [priority] PRI
        [failed_memory] FAIL MEM
        [last_error] SCAN ERR
        [deadline_ms] NEXT MS
        [skipped] SKIP
        [dwell_ms] DWELL MS
        [resume_delay_ms] RESUME MS
       *[memory] MEM
        }
remote-field-value =
    .text = { remote-field-value.tts }
    .tts = { $field ->
        [mode] { $enum ->
            [1] F M
            [2] A M
            [3] Pita sisi atas
            [4] Pita sisi bawah
           *[other] { $value }
            }
        [encode_source] { $enum ->
            [1] D S P pengendali
            [2] Eksternal
            [3] Radio
           *[other] { $value }
            }
        [decode_source] { $enum ->
            [1] D S P pengendali
            [2] Eksternal
            [3] Radio
           *[other] { $value }
            }
       *[other] { $value }
        }
    .morse = { $field ->
        [mode] { $enum ->
            [1] FM
            [2] AM
            [3] USB
            [4] LSB
           *[other] { $value }
            }
       *[other] { $value }
        }
remote-field =
    .text = { remote-field.tts }
    .tts = { remote-field-name.tts } { $available ->
        [0] tidak tersedia
       *[1] { remote-field-value.tts }
        }.
    .morse = { remote-field-name.morse } { $available ->
        [0] N A
       *[1] { remote-field-value.morse }
        }
remote-entry =
    .text = { remote-entry.tts }
    .tts = { $catalog ->
        [memories] Memori
       *[scans] Daftar pindai
        } { $selector }, { $name }.
    .morse = { $catalog ->
        [memories] MEM
       *[scans] SCAN
        } { $selector } { $name }
remote-capability =
    .text = { remote-capability.tts }
    .tts = { remote-setting-name.tts }, pemilih { $selector }. Baca { $read }, tulis { $write }. { $minimum } hingga { $maximum } { remote-unit.tts }, { $places } angka desimal.
    .morse = SET { $selector } R { $read } W { $write } MIN { $minimum } MAX { $maximum } { remote-unit.morse } DP { $places }
remote-choice =
    .text = { remote-choice.tts }
    .tts = Pemilih { $selector }, pilihan { $value }.
    .morse = SET { $selector } VAL { $value }
remote-empty =
    .text = { remote-empty.tts }
    .tts = Tidak ada lagi { $catalog ->
        [capabilities] pengaturan
        [memories] memori
       *[scans] daftar pindai
        }.
    .morse = HABIS { $catalog ->
        [capabilities] SET
        [memories] MEM
       *[scans] SCAN
        }

dtmf-macro-stopped =
    .text = Makro perintah dihentikan
    .tts = Makro perintah dihentikan
    .morse = MAKRO BERHENTI

phone-authentication =
    .text = { $state ->
        [login] Masukkan nomor kotak suara lalu pagar
        [password] Masukkan kata sandi lalu pagar
        [authenticated] Kotak suara terautentikasi
        [unavailable] Operasi yang diminta tidak tersedia
        [failed] Perintah gagal
       *[retry] Gagal masuk. Masukkan nomor kotak suara lalu pagar
        }
    .tts = { $state ->
        [login] Masukkan nomor kotak suara lalu pagar
        [password] Masukkan kode akses lalu pagar
        [authenticated] Kotak suara terautentikasi
        [unavailable] Operasi yang diminta tidak tersedia
        [failed] Perintah gagal
       *[retry] Gagal masuk. Masukkan nomor kotak suara lalu pagar
        }
    .morse = { $state ->
        [login] NOMOR KOTAK SUARA LALU PAGAR
        [password] SANDI LALU PAGAR
        [authenticated] MASUK BERHASIL
        [unavailable] TIDAK TERSEDIA
        [failed] PERINTAH GAGAL
       *[retry] GAGAL MASUK NOMOR KOTAK SUARA LALU PAGAR
        }

operation-result =
    .text = { operation-result.tts }
    .tts = { $result ->
        [unavailable] Operasi yang diminta tidak tersedia
        [muted] Suara dibisukan
        [unmuted] Suara aktif kembali
        [failed] Perintah gagal
       *[completed] Perintah selesai
        }
    .morse = { $result ->
        [unavailable] TIDAK TERSEDIA
        [muted] BISU
        [unmuted] SUARA AKTIF
        [failed] PERINTAH GAGAL
       *[completed] PERINTAH SELESAI
        }

phone-dial-failure =
    .text = { phone-dial-failure.tts }
    .tts = { $reason ->
        [busy] Saluran sibuk.
        [unanswered] Panggilan tidak dijawab.
        [declined] Panggilan ditolak.
       *[failed] Panggilan tidak dapat diselesaikan.
        }
    .morse = PANGGILAN GAGAL

voice-menu =
    .text = { voice-menu.tts }
    .tts = { $state ->
        [mailbox] Masukkan nomor kotak suara lalu { $terminator }.
        [pin] Masukkan kode akses lalu { $terminator }. { voice-menu-back.tts }
        [retry] Gagal masuk. Masukkan nomor kotak suara lalu { $terminator }.
        [menu] { $voice ->
                [shown] Dengar 1. Tinggalkan pesan 2.
               *[hidden] { "" }
            } { $phone ->
                [shown] Telepon ke radio 3.
               *[hidden] { "" }
            } { $announcement ->
                [shown] Pengumuman 4.
               *[hidden] { "" }
            } Akhiri dengan { $terminator }.
        [folders] 1 pesan masuk, 2 arsip. { voice-menu-back.tts }
        [inbox] 1 putar, 2 lewati, 3 simpan, 4 hapus. { voice-menu-back.tts }
        [empty] Tidak ada pesan lagi. { voice-menu-back.tts }
        [destination] Nomor kotak suara tujuan, lalu { $terminator }. { voice-menu-back.tts }
        [record-rf] Tekan P T T untuk merekam. Lepas untuk selesai. { voice-menu-back.tts }
        [record-phone] Rekam setelah bip. Tekan { $terminator } untuk selesai. { voice-menu-back.tts }
        [review] Rekaman siap. 1 putar, 2 rekam ulang, 3 { $review_action ->
                [send] kirim
               *[save] simpan
            }. { voice-menu-back.tts }
        [saved] Tersimpan.
        [full] Penyimpanan pesan penuh.
        [interval] Masukkan interval dalam menit lalu { $terminator }. { voice-menu-back.tts }
        [announcement] Pengumuman baru 0, pengumuman tersimpan 1. { voice-menu-back.tts }
       *[unavailable] Operasi yang diminta tidak tersedia.
        }
    .morse = { $state ->
        [mailbox] Masukkan nomor kotak suara lalu { $terminator }
        [pin] Masukkan kode akses lalu { $terminator } { voice-menu-back.morse }
        [retry] Gagal masuk Masukkan nomor kotak suara lalu { $terminator }
        [menu] { $voice ->
                [shown] Dengar 1 Tinggalkan pesan 2
               *[hidden] { "" }
            } { $phone ->
                [shown] Telepon ke radio 3
               *[hidden] { "" }
            } { $announcement ->
                [shown] Pengumuman 4
               *[hidden] { "" }
            } Akhiri dengan { $terminator }
        [folders] 1 pesan masuk, 2 arsip { voice-menu-back.morse }
        [inbox] 1 putar, 2 lewati, 3 simpan, 4 hapus { voice-menu-back.morse }
        [empty] Tidak ada pesan lagi { voice-menu-back.morse }
        [destination] Nomor kotak suara tujuan, lalu { $terminator } { voice-menu-back.morse }
        [record-rf] Tekan P T T untuk merekam Lepas untuk selesai { voice-menu-back.morse }
        [record-phone] Rekam setelah bip Tekan { $terminator } untuk selesai { voice-menu-back.morse }
        [review] Rekaman siap 1 putar, 2 rekam ulang, 3 { $review_action ->
                [send] kirim
               *[save] simpan
            } { voice-menu-back.morse }
        [saved] Tersimpan
        [full] Penyimpanan pesan penuh
        [interval] Masukkan interval dalam menit lalu { $terminator } { voice-menu-back.morse }
        [announcement] Pengumuman baru 0, pengumuman tersimpan 1 { voice-menu-back.morse }
       *[unavailable] Operasi yang diminta tidak tersedia
        }

voice-menu-back =
    .text = { voice-menu-back.tts }
    .tts = Kembali: { $back } nol lalu { $terminator }.
    .morse = Kembali: { $back } nol lalu { $terminator }

voice-unread =
    .text = { voice-unread.tts }
    .tts = { $count ->
        [one] { $callsign } punya satu pesan baru.
       *[other] { $callsign } punya { $count } pesan baru.
        }
    .morse = { $count ->
        [one] { $callsign } punya satu pesan baru
       *[other] { $callsign } punya { $count } pesan baru
        }


voice-announcement-choice =
    .text = { voice-announcement-choice.tts }
    .tts = { $name }. 1 berikutnya, 2 interval, 3 ganti rekaman. { voice-menu-back.tts }
    .morse = { $name } 1 berikutnya, 2 interval, 3 ganti rekaman { voice-menu-back.morse }
