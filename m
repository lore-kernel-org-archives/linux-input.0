Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060680;
	b=oSGPwIRfFIa3KyHMNXLTUeScL9Xt3WHI1ews6DwifIELan6WsZM8/R54YeDDJVTdQEgE
	 1dIo7B/c3jNkwiFkkrcqQF802ck34qo0wmGaoIjDIWURIgvQO0TTObR5bbDct4gvTc/5C
	 ell1UYfynJCeldoyDBE0w3slLOpAfseErNXvmRTHcSd/3LeOTMYJ+8HWqm8X6rwEbTIr4
	 Z7jYDOxOxCESucYGiSxIB/ojUKDtcyGsHH3Bzm1ZUm8uH2EKJIFR2DONccVK3uoVIchct
	 qtJTVJAi/tOC60pC5EToGwcRI5rFbIdq4Se471I/GmLFAtczueYntSVd7+oKZdrH3Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HQpslgna64kYKDM2vauowcQsBK0INxIcWSZUOT9RaAg=;
	b=RCOXDXERAJ+smlWgjcTcmHpbizSVtUgI3vnnWWuQfD6ndnF5akpzQwtc2S/jklL02+VB
	 EeH5DtUL7uFFsi4eX0RtUlpzuWUqhADFz0ZcGhMyYszOJL8teOSH21MG8OoZtAzEwv2tV
	 uc54mZu0NkvVdSBTPAolU0AyhENp4zc9cNrMdrNXbvL6/X6TNMeS8181qfFMc5N4ZSnPv
	 qXIBSVPtNXBdwGOlZoFOPaz1D2pJBK/xWDymaZALakUhMKYRbaJi1GUrQtyQPclp8bynm
	 xeI+8JijxpPikQ5ei9RPJHTIO5R8guO32lBnwiw6pb1SdEGN24y4CjTTk5cx2Dl6+nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TyZ+waoD;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B447606A31D
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 07:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B447606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TyZ+waoD
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b589050416so2496080c88.0
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 23:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797060679; x=1797665479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HQpslgna64kYKDM2vauowcQsBK0INxIcWSZUOT9RaAg=;
        b=TyZ+waoDSgRiOWBAewITuYo3LDYy93uzWsgqf5JHxiCQYXNW8/DEM3Pbt9RqHj6mnA
         wtKw4IJIfikJ+f0/5P3xE8JwPOK5WgGsmXfK658hqDmrbaHQcdAD4S+yHdqnErUek0xb
         yZ9zH3ANkmRtIvB9rM5ypRjRO7QQGToDWSE8ribsCA8+IY5VudF4iHutVusIB1NKIRqi
         5NzkvSc/7sPxnhH98FsRQ7M7Tpu9MzSNT0pObkxDkX3uNWGhLUEmeOpdkMMxr4Lem+dM
         MPwBwYraz04/Kx2uGpgaMiba83DEBpIlORqxtCLHVwJxsOYUQXmXuuLZWgc2qV095evr
         GbfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797060679; x=1797665479;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HQpslgna64kYKDM2vauowcQsBK0INxIcWSZUOT9RaAg=;
        b=DbzYyPblCR+xaONlegLaYM7fVi+qj35EZfQscT1UKtmWGQKPAqSFl+hiRSAjfklEvw
         pLk+1wSieUlVXeZTON3EQ6c9QxdB3eUY+ZrbcFb4qgyzvUmOsTmZSoeUHoYFqrZkYD74
         GPzFjv+/03Gfqw54t0qR7Fj0lq1QLlwT3jFfyXoxv5w6eexltgfP0V5wfa+2K+0bu1e0
         gkVuSo8Etd7O6XVS2XGi2ud7VRBGQ9NKTt71luFc76g9nOjDZSdEoNBhMYfT3Ue24JEQ
         17cFNyGXcY1S+vz5mgqsumGvwgDw6UxTDEG79jFAUyPlefk8CUJkANY/ccXzskU9yEZ/
         J92g==
X-Forwarded-Encrypted: i=1; AL+hErGg8rW9yfwGet1EDpGKhkriwYVaVe4OG0XdMu6w8yjgYtimEG0dzk7PjZgmBBfLv1w9wTAWoVXGYtb9tQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/PitXdJ34wqZ83wfz9tCnOyKTPCR4IaNsVGjEUviadp/X3e/7x
	GQgi+OJXpuXOk/tiwh+lA+rCiFg4NJ+PAiPkHgngM8DIZeV68PjLNXmf
X-Gm-Gg: AZFdTZcyC1fivDUFxrCyNMVDaVtWWRuu1v3LicvXw/3qXhwZGiOgMovy0Xe1WTC03LF
	4qNvMtW4yHSFmCWoIzILf47vV6x9Hn/+2BMYEar5T2oB12tltAEGCAjxhXzNb8BS21V9JZCBOih
	ZKUsMG8XD4RVXpRPHFsm/f40qeQ3kRMresF7EQ6rYEHyFqF0/HQ15m6JWQicTnfpF2YEKqVaFei
	1g32K1UaGBWmIWjpP0+q5G9zcVo3PtEUr3TLh1Rd30V4r9LKztUyh2POesHxMQaiKrM2pltpEVs
	YRI6M0iII48+P8mp2zOJym5kqdHcvRrfqdh02KXiXjbUwvTF/gjLyLOSMoUqd0NhENOZRmDaSGf
	EUaHH6g/ngwrXq3jD9p9UOWDRYvJPh0LVcKPQJm0gh0pLMl5fq2QUTFcXL7HKe1QvqSpLWTpKQY
	atvU9BiUJo0N013ZC0EeInqIb1xXEDNch2W7FvDPamovj0cPATFRL+p4Qg+maasNvTdOEr8qfTg
	9WeWThvMNWTkwfpXPPzkZelBYpS/WHr52tj0AAi4Qnzn7LG3LFP0/TAR/sRlhby7ZfYRupBaY30
	6wyd/tU8bEC3fWfIGCtlI7pAyw4cSrCikBlZitDH6Nh/wy4khFaGbRrp
X-Received: by 2002:a05:7300:df08:b0:386:964d:45d2 with SMTP id 5a478bee46e88-389fc90bfffmr182976eec.11.1797060679239;
        Fri, 11 Dec 2026 23:31:19 -0800 (PST)
Received: from archlinux.tail748631.ts.net ([182.48.213.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm7774401eec.14.2026.12.11.23.31.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 23:31:18 -0800 (PST)
From: Gururaj Naik <gururajnaik166@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Basavaraj Natikar <bnatikar@amd.com>
Cc: Basavaraj Natikar <basavaraj.natikar@amd.com>,
	Sandeep Singh <Sandeep.singh@amd.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] HID: amd_sfh: Restrict DMA to 32 bits and add Dell Inspiron 7405 quirk
Date: Sat, 12 Dec 2026 13:01:07 +0530
Message-ID: <20261212073109.16992-1-gururajnaik166@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This two-patch series fixes 64-bit DMA corruption in amd_sfh and enables
working sensors on the Dell Inspiron 7405 2-in-1 (AMD Ryzen 7 4700U
Renoir, PCI ID 1022:15e4 rev 00, BIOS 1.20.0):

1. Restrict coherent and streaming DMA unconditionally to 32 bits
   (DMA_BIT_MASK(32)) in amd_mp2_pci_probe(), avoiding >4 GiB allocations
   and memory corruption in identity/no-IOMMU or forcedac configurations.
2. Add a dmi_sfh_table[] quirk for "Dell Inc." / "Inspiron 7405 2n1"
   calling mp2_disable_intr so MP2 firmware acknowledges sensor commands.

Both patches are based on hid.git for-next (commit 563171caffa8).
Validated on Arch Linux kernel 7.2.9 using an out-of-tree build with
these changes: all four advertised sensors (accel_3d, gyro_3d, magn_3d,
and op_idx) enable with DMA addresses below 4 GiB and stream cleanly via
IIO with no MCE or memory corruption faults.

Changes in v3:
- Rebased onto hid.git for-next (commit 563171caffa8).
- Per Basavaraj Natikar's review, changed Patch 1 subject to "Restrict
  DMA to 32 bits", removed the mp2_ver >= MP2_VER_1_1 conditional so
  DMA_BIT_MASK(32) applies unconditionally, and updated the commit
  message to reflect the identity vs. translated IOMMU findings.

Changes in v2:
- Dropped the HID report routing fix already queued via for-7.4/amd_sfh.
- Replaced the global intr_disable = false change with a targeted DMI
  quirk in dmi_sfh_table[].
- Added Fixes tags and corrected patch formatting.

Link: https://lore.kernel.org/linux-input/20261127044717.129941-1-gururajnaik166@gmail.com/ [v2]
Link: https://lore.kernel.org/linux-input/20261113213533.13139-1-gururajnaik166@gmail.com/ [v1]

Gururaj Naik (2):
  HID: amd_sfh: Restrict DMA to 32 bits
  HID: amd_sfh: Add DMI quirk for Dell Inspiron 7405 2-in-1

 drivers/hid/amd-sfh-hid/amd_sfh_pcie.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

-- 
2.56.0

