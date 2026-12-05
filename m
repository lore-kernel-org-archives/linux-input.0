Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796509345;
	b=1+5zcMNDSF02LkQd0sXVOSti2garrjoV9XusSm1vLbfe3YCMUKE26guTmEK3bQJTuluL
	 Yc8zuafrO/ERJt7iCqa1+82bQVkKz5cXeh8H33SBMnk+hY5wBAD4N8kDbcle0/VySdk6p
	 WLi9luTRobzFcj078QlR7FircdR8EuUytwHNYZhrD8YPS3OAJk5b+7v+0OezIJHZlkJrK
	 dpdgu3uhgpMVqJdr4Wv2wTTNmNCSminP6kz3AiTWjExXM4wMuYN4uSAKZjpYE2nVZ4kC9
	 tIxqQyRRc1+f7UBgLj/5GasaFOXG8ANWWRL+ZA+XTINIGvV9qDt0ZrfrA83K5WgHWyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=71A33PR6f2Lyk/L/L2XSoFvmYnseMCt3BZSMAT1VpNU=;
	b=jfWrwZD4Sef6WXTE8EwtMFTEKYq5TQTKfL8Mh7R5l2LUuC1LUgk9lfFzZtTVt5KkdREY
	 OqqUAZ/G7sKQSP82IbAbRb7dQGlZI2gj+HjBxp1sTyuSbncwYiAEMqUYvnqf1dmwg5D4r
	 /lIIlSTWErJ6ter+7ybhiAWqhiMC5YkjtpnJvnTN7/UMEMOtMrtui5nv5LWYiz5eXsxyy
	 sR0kowC0lxXFWsApAVldVQzhCT8SffOHKwel7CPpDgWwjc2ZD/BipKs4P6MX7uPmXaO1j
	 UUUN0tLKV80Uzg2z/daeGlxL4qDDKwYIbIr7Z6TgzDuvrPfM/uQFsc8UvV1hHFH5sYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9MaWDSB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B563606A68B
	for <linux-input@vger.kernel.org>; Sat,  5 Dec 2026 22:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B563606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9MaWDSB
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-717080a2d50so1721660eaf.0
        for <linux-input@vger.kernel.org>; Sat, 05 Dec 2026 14:22:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796509343; cv=none;
        d=google.com; s=arc-20260327;
        b=E1v6gTj3JEf5J1FlzAIhD8RKSyTN3pEsum+OEJ0KGVqvhG8x7vP1dMvgQ1qF5Txwfn
         VBub2wuBV2L3OM5R9N7NYFPBQ4kq5vaSWyy4W5DHyOSTkAoqV/5dDywFbs4a/Ewa6ezP
         Llcd7G4vGRWAiKkwgFthu7gIrsY0ObYDdsLW2Jkddo9aI4e4mr0XBgXwP0zuK1oUDbaE
         pZXOsuQB5oMhrAvMtLTXtlpO6lfC39aARoHaUykoq7+s3koFxxCBZ3OQvm9V7P7ps6aE
         IOr09ogOqfaL+X+prq8hX9newGkQ4DbGJXIEMvhPSwDjGBcfImAOrStl1/KcL/+OfjA8
         qR9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=71A33PR6f2Lyk/L/L2XSoFvmYnseMCt3BZSMAT1VpNU=;
        fh=J3bXyRI9h24DkZJgOJUiopIuTOfcXPMXJ7cWpuouRx8=;
        b=dzcAK7bdAuGY38gryu4KBR1Et4nbLx7rxkJ3mFUiaUx5lApz9mRAjTCLT5vsxuuK3t
         fsegFqdFMwZUuno2gZx3mhiO5+ieYSdgZdSv11voeh0cX/hlxDgRjY8tXZ6A2w+R5TJL
         t8sRzJ2N1s9WGPKEcjJIAFlE11SKzCf9nBYz4uoU3LMMAxLi1Bp5WWgWO+HYzn2OZ13I
         adNfz8nh8rLl1fqXAc3uiAcOoCPDHVOvuBJ6x1nEnDbwthvUMas8Yrh7yfa1KzcEA3we
         F70DowSfadxG45KShpW+JShk+jMpf1HZ0S7OY6gQyM22ewEJWPHCQVX4IM1ZofQBx0PP
         GCWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796509343; x=1797114143; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=71A33PR6f2Lyk/L/L2XSoFvmYnseMCt3BZSMAT1VpNU=;
        b=e9MaWDSBr9sUZueuYrLQMnnwbdSbbXrqYPQz7M6eRkXjEJiFOE2kcMSY56K9iPbvQa
         qDRraeLxB59/M5DQ4k/SUCtv9roEts2FRA5KKsau2B7FqwhzwXJEDefh5omkvbBqBkiA
         +XfqtnTNfyc983YdTdxzvm7sO56pyBBCni+Ksxab3M7f3Ec2NgeURrnFHGr9zxs/V0gu
         Ew9FJdQ11YYGt6G+rub1R0sf3NzQ9kaK+nMLSe4sDuavyH1pmvfcSgch276rsFaMiN1b
         Z1COv+Ub29MYczLo3Ra196bKwO1UCdy1gY1IzbZvJXX90zIwK367z4H4DeVKg9MQk8pb
         Rzww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796509343; x=1797114143;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=71A33PR6f2Lyk/L/L2XSoFvmYnseMCt3BZSMAT1VpNU=;
        b=p4Gnnz+mtv+OngHXfRSiPijBMEjy2wWNwiBYmqQW/k04WHzPSyMtDUCrSy1RfpR8x5
         K1VfP7qlNcxhY60UbFeN2NHJg6UrNS/hoP/7pj5qeXbmtElTBk4JWZRg7IPgJ9rKUw0N
         /QRllxrL4jEcEQxrzHINLGj4/TIRmS11CSN8Rvuhrx1QDXL8HWhmaAQuU2C+GJRxvnFt
         OFWjLQKNGG7/9Eqy5rDGVnfvsyd5gk+VdRIvK/EtAPQRquTPMbEMXQrh5AgM2ecDoNDL
         hMDWYq+wReopKaUVesuLjtm0R4zAKGKinN6hN7X0N9GwKfLrYGG7MKKsqA1TKTh4Qo6I
         kSxg==
X-Forwarded-Encrypted: i=1; AL+hErFHPmVcYE84ONfyeVhGIR8bG2Pa+JP2V4csm6slTVO+SRYaF/nDd/yBhFfOic4Wx98DnLCETq/gwJXs3Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+pIOfKNY2u6swbDKJ7A0MG0rvew6uwDZuwEND6W46ms51n9kOO
	GrXEmz4mh1bHtqkzYOC9xTfdygwMM40lgj2O8SRdzxG1+GDSdtMaRuifvCoft4ya6nQuw/hDSoh
	mT7wQD+iTUkCS+2OhVJsBdBoH8tcPPV2L88Vj
X-Gm-Gg: AZFdTZdGnn6BaEidOv6Mm9j56P4DY7Gkxhk7CH+nTEc4ZCV6tRMK/gaHo5fGUBbjGRN
	qAtC8yWRRsDfO2G2d3uiAKKGMwCtVX51uGh9NhS1xGuFiFWICN80gsRSex4TP884BjvZugltywO
	p0cpcgGSznsPf/7FgkD1lf30FI53JH+QAgAaml4A2zJGpzM2pTyWf8POKcT0yWGPkb7UEgYOJus
	a9JX3RmGOV7v8PzbuXuO/BL5K8GFucOEBwCXUo30NGOtzuxCCzOlV1qTJYLj6zh1T+BmZP6qU8d
	BotnEpqTaX15MFVb3cOn2xvVqAri68O1l1GQNpS1ijowxg/MsiJZTFTzLO1RxVCCfTaipg8Hsiz
	1E+NAdBzxIFp7jp/V2iZI2OiSuYO9vimG5XM6Dngq0FhoLSCxxH1174ht6Sgj9N9S42u7aUi2H7
	wgIp8GpZhgQnBS+5c0SlixRNCnPwikdevt9xDpTAhposxiuxLWCJqnpVsNwNJ8+gmwm5vU3VJZW
	fwvXGRzhyPCD4M8laKqj/0NKIRyJpcQLZW1wAEdKPJORNoD9FClIik5
X-Received: by 2002:a05:6820:1518:b0:71a:e0bd:acff with SMTP id
 006d021491bc7-71bf203dfa5mr5520859eaf.30.1796509343322; Sat, 05 Dec 2026
 14:22:23 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Matti Paksula <matti.paksula@gmail.com>
Date: Sat, 5 Dec 2026 22:21:57 +0000
X-Gm-Features: Aa3M54ojKrDj6uwww_wySocrRlL2aiDaHcg2lhWG8JmB4TJYtnp2ri35URFqUV0
Message-ID: <CABE=HBmmH_88d7CVhehXUV-DCCNM=Fepqw_s7i67xtA_AVFm8w@mail.gmail.com>
Subject: i2c: designware: Panther Lake (8086:e451) + Sensel SNSL0035:00 lost
 arbitration / controller timed out and unkillable unbind deadlock on reboot
To: linux-i2c@vger.kernel.org, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I am reporting a set of related issues on a Lenovo ThinkPad X1 Carbon Gen 14
with an Intel Panther Lake LPSS DesignWare I2C controller (8086:e451) hosting
a Sensel haptic touchpad (SNSL0035:00, 2C2F:0035):

1. Back-to-back HID feature reports trigger I2C lost arbitration (-121).
2. The I2C controller can wedge permanently with "controller timed out" (-110).
3. Unbinding i2c_designware.3 while wedged spins at 100% CPU, ignores SIGKILL,
and deadlocks kernel_restart() / device_shutdown() on reboot.

Environment
-----------
- Machine: Lenovo ThinkPad X1 Carbon Gen 14 (21V7CTO1WW)
- BIOS: N4OET56W (1.19 ) 11/11/2026
- OS: Fedora Linux 45 Workstation (GNOME Wayland)
- Kernel: 7.3.6-300.fc45.x86_64 (#1 SMP PREEMPT_DYNAMIC Mon Nov 23
18:24:22 UTC 2026)
- I2C host: 0000:00:19.1 [8086:e451] rev 01 (intel-lpss -> i2c_designware.3,
IRQ 21, ACPI \_SB_.PC00.I2C5, default power/control=auto, d3cold_allowed=1,
autosuspend_delay_ms=1000, no PCI FLR reset)
- I2C device: i2c-SNSL0035:00 (Sensel 2C2F:0035, i2c_hid_acpi + hid-multitouch,
GPIO IRQ 152 intel-gpio 18, ACPI \_SB_.PC00.I2C5.TPD0, power resource PXTC)
- GPU: Intel Panther Lake 0000:00:02.0 [8086:b090] (xe)
- Unaffected sibling bus: 0000:00:19.0 [8086:e450] (i2c_designware.2 ->
i2c-WCOM5435:00 Wacom touchscreen) kept working throughout the hang.

Details & Logs
--------------

1) Boot probe warning (reproduces on every boot):
hid-multitouch 0018:2C2F:0035.0002: Returned feature report did not
match the request

2) Back-to-back HIDIOCSFEATURE / HIDIOCGFEATURE causes lost arbitration (-121):
Sending closely spaced HID feature report requests (vendor report ID 3) to
/dev/hidraw1 reliably triggers:

kernel: i2c_designware i2c_designware.3: i2c_dw_handle_tx_abort: lost
arbitration
kernel: i2c_hid_acpi i2c-SNSL0035:00: failed to get a report from device: -121

Spacing requests by >= 100ms avoids this error.

3) Permanent "controller timed out" lockup:
During normal desktop use (7 seconds after opening GNOME Display Settings to
toggle VRR on eDP-1, with no xe/drm/pci/acpi errors logged beforehand),
i2c_designware.3 entered a permanent timeout state:

Dec 05 23:19:17 x kernel: i2c_designware i2c_designware.3: controller timed out
Dec 05 23:19:18 x kernel: i2c_designware i2c_designware.3: controller timed out
... (repeats every ~1s whenever touchpad GPIO IRQ fires or hidraw is
accessed) ...
Dec 05 23:20:12 x kernel: i2c_hid_acpi i2c-SNSL0035:00: failed to set
a report to device: -110

Both touch input and haptic TrackPoint buttons stopped responding completely.
The PS/2 TrackPoint and Wacom touchscreen on i2c_designware.2 kept working.

4) Unbinding i2c_designware.3 hangs in R+ at 100% CPU and deadlocks reboot:
Attempting recovery via sysfs:
echo "i2c-SNSL0035:00" > /sys/bus/i2c/drivers/i2c_hid_acpi/unbind
echo "i2c_designware.3" > /sys/bus/platform/drivers/i2c_designware/unbind

i2c_hid_acpi unbind finished after logging:
i2c_hid_acpi i2c-SNSL0035:00: failed to change power setting.

Then i2c_designware.3 unbind logged one last "controller timed out" and hung
permanently in kernel space (R+, 2m41.8s CPU over 2m49.2s wall clock time):

Dec 05 23:23:49 x systemd[1]: session-c146.scope: Killing process
1851366 (bash) with signal SIGKILL.
Dec 05 23:24:34 x systemd[1]: session-c146.scope: Still around after
SIGKILL. Ignoring.
Dec 05 23:24:34 x systemd[1]: session-c146.scope: Consumed 2min
41.847s CPU time over 2m49.250s wall clock time
Dec 05 23:24:34 x umount[1855007]: umount: /home: target is busy.
Dec 05 23:24:36 x systemd-shutdown[1]: Syncing filesystems and block devices.
Dec 05 23:24:36 x systemd-journald[914]: Journal stopped

After Journal stopped, the machine hung permanently during reboot and
required holding the power button (hardware watchdog timeout was 10min).
A cold reboot restored the touchpad cleanly.

Happy to provide acpidump, full dmesg, HID report descriptors, or test patches.

Best regards,
Matti Paksula
