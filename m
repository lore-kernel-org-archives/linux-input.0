Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060684;
	b=3b7U+UBjzaW/yqa6eZe+PY9IRH+Y/I8XlPRvedsMWBzIZwCFYNB0nVFMC1+chtD2YOyO
	 Tav5TMk9d5jdaKzNHoX4AE32yTl3raAsf10RlpG+TUM+7Kkch5dKyjLT+raRM4+WX9ya+
	 bh3kie16UZkC16zOAg60GfQ0/j4dvLi2BhzfcmXAAaBUvdhd4AKO1QEimF9rgpNPehILh
	 HCYARV338sqxNr6cqliLTpO8OpraMz5CENnxi4U8uV0ABeSkbkbof+3KfYjX+Z41o1UtA
	 1Uu1bWLuMHDzPy8caqc6WT93oZomxOGDVSCD65p6PiWoyWuZQXrifrv3pNHTDssk2SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cn0Po/JA9jZ5/7t6FdDygQMX86yFvqu8fZhItQQpV3M=;
	b=fkmxIVT5376TL+ozAdgBvOaZJetPnteAyApIixnE0K41yxPFZBES2f3KYWez8ehHe1OY
	 Fw8rG8NXSE6U1lcjoy2Clinv5RFyoxo5IKQYbsWE5GCkRQvqcuRH2Z6HX7VxtRuj7mLT2
	 47Tr+OQdbi6LTt3Tb9xBHHUvXut9tvLwRY4qpf6bBA04btQbh4+emSauNb8deMmSNJy2r
	 mdTSIpf0XLDQCQH90NVgEKmmYFsOLKgH2Ab+rV85YES25BqRMJAXx2Bn/Fd8/rw7QSSVU
	 AP7pQU2x+5h+YMTP5RebGWBHhryIiqMyf8JK48GUUdlWdIsEnASOoqWqInVA2zX4RDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TWA8x6Ym;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DBF606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 07:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80DBF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TWA8x6Ym
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38699cf08dfso2366839eec.1
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 23:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797060684; x=1797665484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cn0Po/JA9jZ5/7t6FdDygQMX86yFvqu8fZhItQQpV3M=;
        b=TWA8x6YmzBahqyvaoniBUiIG60aHM14Zrkrbgbj1qm+1vWJRjshYS5gUM1H/vb9p0W
         vKY6OYO71QjCX9arYzcI70fOXqoGNoj6PTsnrvwnAvK9qnz/GWAR1wWzka9HL3xFxJmC
         uV6chWjDkv8HXfArTP69dj9BtrLqTOq85Zv5CFvK19IvIQxqW2YSZbAjMUHcllqPqAdn
         3wlLLP3ZepfLquCi3fGjnINMuhwFkv8pPEVENAYXYOn3PZUE6sDIDU6jsxhvPbG1ObRL
         rM+ATFAAi55+AzMMIybOK1I9orDHyKKo/836mmF/sFiPzAzzFZMLn9YN7oR2KSmOhei6
         9axQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797060684; x=1797665484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cn0Po/JA9jZ5/7t6FdDygQMX86yFvqu8fZhItQQpV3M=;
        b=k9Tf1JPquLixC4QFjK6PWzC782HQI7XjKd/JaedXZKY2Si9G2NrDdXb4KgFdvzRkvP
         NDNlz4yCxc2zCSuoxibxdEpFtGHDNgNE7+ov1SevM8q12O8Ay7+cpBNQ5SzM2K/VMTYV
         tcGO6JvTpKwAgpedjyFpnUXmASaEcYhDiiAQWd9T8bqzXxgDqAJiMh9veBtG4mg7z4Xa
         Q/gAAcHuFFG/BrIoNccV6DwJ/lZLKW2eLpWAWahDat+D7BjgZQM3GtT4tTvpqJwZr4O6
         1WdEx5m7Ffv+EuGDMLYDTwRedS2+Tf5G5q+XOEd15dcYnZDoGYpSyiTEWuRCvEqrvR/P
         ITVw==
X-Forwarded-Encrypted: i=1; AL+hErEYQ0lIAtrsKyjvCrFUfUh+pomGJPBn4pa9xsz+bqwN2DAn8dGqFAQUA0RkSoxY8JlkgiqgCQj1iXFwMA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGGU6JtAPYLG4VsEm4hpQ+rDarI1o5BiWiNy4ER8UFmG8uZKhI2
	kCmiiO5kzYdymnvRHb8/Ho5gRMF/Smg4rIKrUWg2gemRDCWQy9G7FrMJ
X-Gm-Gg: AZFdTZel3r5+m3fzD0JPOlneEvMuGKyxBU8I7ug4Do7hHKd1pkvlV75JGF5v7CMviOt
	U2ENbJ9w2ABt+yQ6M/nSHQWU1Bbhveo39wHTLWjozxqr97tYo4KhVpmJYymdo4+/EryfFnaQHqV
	3zEt9eq4lLWwk/KaGxM/05doONAT/klviCgFPvtEuYmhgXAIRY87Dea3Fw0YioTW/Qg6Jrp1c39
	NKIrl1DG1Lm4HxoLxsO1Y/tNqHWrd8Zca6B+7aD5VSfXRTewcw2HhdKVJAo+WVyhK1trzPAAgix
	ZSsAlEoQmAEWN8zsquNJrv+trx83lB+TAlU4UBYauset1Hm0e0adr9J/AwrhM8ScnIdbctSai0v
	acq2c0uLQwoQKCf4jFU5nx4jTJe6WplaNVrNXEu9PsRezaj4xNI54N7tQxI0w0OaIGHjkg2D5o5
	Pj1BOmRAEyoR6k6Q0LmNOv7TQn034qsO0XPhKrwYUNvnOjTsMljSn5LIE/uu0QyNu3sw0QeeUaM
	sGHPhMpwA6/Fsv/EB7Ew/SwcKeUCv9oXYQl5tUl+SAce/lJQsVT8n6il3YHisYYvQgI7VZ46H2v
	arBjmZmBIPgGZdZcU4jGuCMYW7RsfNrVwElGp4jCMIm24yoO+02K8eLL
X-Received: by 2002:a05:7300:6da4:b0:36e:800a:71fe with SMTP id 5a478bee46e88-389fc805314mr194156eec.1.1797060683505;
        Fri, 11 Dec 2026 23:31:23 -0800 (PST)
Received: from archlinux.tail748631.ts.net ([182.48.213.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm7774401eec.14.2026.12.11.23.31.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 23:31:23 -0800 (PST)
From: Gururaj Naik <gururajnaik166@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Basavaraj Natikar <bnatikar@amd.com>
Cc: Basavaraj Natikar <basavaraj.natikar@amd.com>,
	Sandeep Singh <Sandeep.singh@amd.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] HID: amd_sfh: Restrict DMA to 32 bits
Date: Sat, 12 Dec 2026 13:01:08 +0530
Message-ID: <20261212073109.16992-2-gururajnaik166@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261212073109.16992-1-gururajnaik166@gmail.com>
References: <20261212073109.16992-1-gururajnaik166@gmail.com>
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

Commit c45d2b54cc73 ("HID: amd_sfh: Use dma_set_mask_and_coherent()")
switched from dma_set_mask() to dma_set_mask_and_coherent() with a
64-bit mask, allowing dmam_alloc_coherent() to allocate sensor DMA
buffers above 4 GiB. Previously, the driver left the coherent DMA mask
at its 32-bit default.

On platforms where the SFH PCI function operates in an identity
(passthrough) IOMMU domain (for example when sharing an IOMMU group with
amdgpu, as on the Dell Inspiron 7405 2n1 with Ryzen 7 4700U and PCI ID
1022:15e4) or without an IOMMU, dmam_alloc_coherent() can return physical
addresses above 4 GiB (e.g. 0x110ff9000). MP2 fails to address buffers
above 4 GiB correctly and corrupts memory, triggering MCE hardware
memory corruption faults and bad swap entry panics.

Even in a translated IOMMU domain, a 64-bit mask can still allow IOVA
allocations above 4 GiB (for example with iommu.forcedac). Since the
sensor DMA buffers are small and gain nothing from >4 GiB addressing,
restrict DMA unconditionally to DMA_BIT_MASK(32).

Fixes: c45d2b54cc73 ("HID: amd_sfh: Use dma_set_mask_and_coherent()")
Cc: stable@vger.kernel.org
Signed-off-by: Gururaj Naik <gururajnaik166@gmail.com>
---
 drivers/hid/amd-sfh-hid/amd_sfh_pcie.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
index a0a7cfa..25a5210 100644
--- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
+++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
@@ -484,7 +484,7 @@ static int amd_mp2_pci_probe(struct pci_dev *pdev, const struct pci_device_id *i
 
 	privdata->mmio = pcim_iomap_table(pdev)[2];
 	pci_set_master(pdev);
-	rc = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(64));
+	rc = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
 	if (rc) {
 		dev_err(&pdev->dev, "failed to set DMA mask\n");
 		return rc;
-- 
2.56.0

