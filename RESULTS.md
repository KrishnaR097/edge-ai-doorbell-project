

\---



\### 2. Results \& Discussion Draft (for Your Report)



> \*\*System Performance and Optimization:\*\* The integrated smart doorbell pipeline was validated over 300-second real-time streams (`10,170,013` bytes into the ESP32-S3 with zero lost frames). Moving both `qat8` models (word: `43,416` bytes; gesture: `41,048` bytes) from `flash + c` to internal `sram + simd` (ESP-NN) reduced word-model CPU time from \*\*6,463.9 ms (2.15%)\*\* to \*\*1,039.5 ms (0.35%)\*\* (\~6.2× faster) and gesture-model CPU time from \*\*6,082.7 ms (2.03%)\*\* to \*\*963.5 ms (0.32%)\*\* (\~6.3× faster). Total board utilization dropped from \*\*16.30%\*\* to \*\*12.78%\*\* with identical Day 1 detection scores (\*\*0.82 action recall\*\*, \*\*0.89 precision\*\*, \*\*0.726 s\*\* avg delay, \*\*36.0\*\* false wake-ups/hr). On the held-out Day 2 scene, the system maintained comparable end-to-end performance (\*\*0.83 action recall\*\*, \*\*0.91 precision\*\*, \*\*0.669 s\*\* avg delay) while lowering false wake-ups to \*\*24.0/hr\*\*.

>

> \*\*End-to-End Bottlenecks and Fixes:\*\* Initial hub tests using `http://localhost:8000` exhibited \*\*1,035 ms\*\* average reply latency (max \*\*2,142 ms\*\*) due to Windows IPv6 fallback resolution. Switching to `\[http://127.0.0.1:8000](http://127.0.0.1:8000)` reduced round-trip hub + Assignment 1 battery prediction latency to \*\*28 ms average\*\* on Day 1 (max \*\*61 ms\*\*) and \*\*27 ms average\*\* on Day 2 (max \*\*56 ms\*\*). After neural-network acceleration, inference accounted for less than \*\*0.7%\*\* of the 300 s stream; the primary remaining compute cost was \*\*MFCC feature extraction (8.89%)\*\* followed by \*\*UART framing, CRC, and buffering (3.22%)\*\*. The main accuracy limitation was `urgent` action recall (`1/4` on Day 1, `1/2` on Day 2) under the default gesture threshold (`0.800`).



\---



\### 3. Short Presentation Talking Points (60–90 Seconds)



\* \*\*Architecture:\*\* All four assignments run together—the ESP32-S3 handles live audio streaming/CRC/MFCC (A2), `qat8` gesture \& word inference (A3), and `sram + simd` acceleration (A4), while the laptop runs the Home Hub (`8000`) and A1 PyTorch battery API (`8001`).

\* \*\*Optimization Win:\*\* Placing both `qat8` models in SRAM with SIMD kernels gave a \*\*\~6.2–6.3× inference speedup\*\*, leaving `250,892` bytes of SRAM free and dropping total CPU load from \*\*16.30% to 12.78%\*\*.

\* \*\*Engineering Fix:\*\* Switching `localhost` → `127.0.0.1` cut hub reply latency from \*\*>1 second\*\* down to \*\*27–28 ms\*\*, and keeping the USB cable direct resolved UART CRC dropouts.

\* \*\*Key Takeaway:\*\* Once models are accelerated with ESP-NN, \*\*audio feature extraction (8.89%)\*\*—not the neural networks (\*\*0.67%\*\* combined)—is the real bottleneck on the microcontroller.

\* \*\*Reproducibility:\*\* One-click \*\*`start\_demo.bat`\*\* launches both servers, applies `sram + simd`, and verifies the board automatically.



If you want to commit that `README.md` to GitHub, just drop it in `C:\\Users\\Krishna\\Desktop\\edge\_ai\_project\\README.md` and run `git add README.md \&\& git commit -m "Add README with verified results" \&\& git push`.



