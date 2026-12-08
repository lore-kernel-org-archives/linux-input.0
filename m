Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726142;
	b=eVbMBdDhJJ4nLBsMrT34vxMllGsEnyxZR4IULjIxSjVPuE6xLKRSILFrUEYepYR9oZOl
	 lV31zay0KDCbkSQIKDpP4ooIoo4h/vFA8PFgpmiU0sXiTbIBEamkr4Agg2mUwab+TyPHb
	 0zazQfXyWOC+T86K1tOqCpAdLaRfrp+SFcXuPcRlWVfG7I2JWI+2Jfp3plXew5j977Yc6
	 T/HG+A9qSmyVE6ddwff0gLdYSMHzSzJ3G5GA/Kd2HQ8fiD6BS4GiqB6DS2RaJBV013wjW
	 eTemEqXMaI1XbZx0WxjngxJ4Vkqvojwv+2QeAWpNLkfmc9eMtZPFjw1VTQvjiOH1lEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lNlDC4ijNrX3DGy7JNfhkQ1ZCGeibgFUg8Ox28cEjd0=;
	b=i1clDmlADpnuTAAOcQ9i1r2kzegE2Q9lzi14UAoMOdvhsFhABhdOx/cf9VGe2QtUSfAk
	 By5R39zjmyUQUNuKxrI3OhrbA4cg+6uYWQZ33Ti1T2oSmzV8nZz0vl9jiV873MjODZMT6
	 7viMuaSGeaTO6lK6a1evyEMmP2K0T5/HOR0tiap+CHNPkn9AEKOugCN9iNPuU/JvK09nA
	 YE+wL6kpP5bvThA8pKZbXblS2RK8Tzi8uonOOOBg8CKNplsGEQwsegpMTToFPK4qOxI0s
	 x76+rgKRKFDxYRaJj3Kzhi26DL++MCv9O8gS2JrIbyibbDEc8QBRcmdrmAySiez4bVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ah3xLpz1;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E46606A333
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 10:35:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92E46606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ah3xLpz1
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so27377685e9.0
        for <linux-input@vger.kernel.org>; Tue, 08 Dec 2026 02:35:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796726141; x=1797330941; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lNlDC4ijNrX3DGy7JNfhkQ1ZCGeibgFUg8Ox28cEjd0=;
        b=ah3xLpz1NC3W7GhPP9kVeFSt32YjsAE0a4MSNWmnhcqIZ/ZUKd0Svhysoz/NXV51Ud
         oHjXAh9YxPFT1yU/GYRHwhYYAq2CONJbyrHrcH6Q2QmziCTcGoYR71EIya2hUZDSlBLU
         F5m+L9CSVtJlnMZcM9RI+XH0CyTkTzwBEGMHUOgpiOvmMMCTMWV8AEQNh54XMzC4nqQo
         e4kYurbygTAH938dmlTRBgLLR98C+qLyMdbUrDq4JSkLwF0forVnzSkcl5WjRKX7cs2Y
         wSLCfcmkrYnHD3QdpNKrjX1ug0eCxhmizAXS8hgYn4Oss+DnLJl+P/oMsCn1uNUjBzve
         TgcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726141; x=1797330941;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lNlDC4ijNrX3DGy7JNfhkQ1ZCGeibgFUg8Ox28cEjd0=;
        b=QRm59YZuBlxGMVO5iVla7UVF3TDzIyuFF6FiZEhYTPu3wdErXmEtYFqoZcSyKPqtb9
         TqVQLv38w8lanlst36ShX7w06u0MlqrYHLZ9RVBFf6dYoRiFb+ui8L2flTEbugr0FW1n
         IzfkOHTFhBEDhFKbBfw+JKz8b0pOPymmQU4So3SNtMjHNXo/WQWkRLoijvorJixBEloe
         7ifijAL5flmdFNnpITh+nGOkC2uAFzzuItA5uE9ykWGMLV/e+uuzegSS7L7KPB6bwsfL
         CGAvYDeFSGHn1LoT2HNaVW/55FQCz5vOPFK4Xe5D58HhfkG5P/x52pwOzDzdqH7HP82Z
         pUVA==
X-Forwarded-Encrypted: i=1; AL+hErFbYLtbt7PKL5ViwIghHQvLntAwVgLhD4GWkaFvkODWetWkqOAe1bSZQMBwunExuvxziGnneEnARFdY8g==@vger.kernel.org
X-Gm-Message-State: APuU4Z8lYYxit9UyRLalIyOiojjP8qJzK24EsWRdRki+QIZAux6+OpbJ
	5qlRjtlz7atKIBf4FKueVc3Op/40rycJ+SA4Tf1PCEvezM5M+08cQ3GV
X-Gm-Gg: AZFdTZf5dTSyKRLdqHHQgcFBoQiLs7qljoQD0P9jBECGF3Xnpl2ycW8VmJCFYJWD0Bo
	W3N1Y7fu31hyDVQrGxes0w/0apl4aMOAWPmJkTBZ1hpRPbUlddk1VEwrW7Izvs4QANHGEvFN057
	VkMXFos1yneuJiWTVwAeBsCZWkcDgEy3Jk/aDI6egaXkF45Q9ruA6cd9vDX0MyNoOal3FcbYK9i
	1lqMEgiuPAexerYYpZzviflrxxH7rHf7xPg5HW85TfkpAEVcGgSEe7H8WxU+rF1qM+80pZd6Qx6
	c8ZvYCDKQ6Zu8H08vLwzsgw5n7iKt0lIXpToOBmicCxe0plMNAHNMzA2TE2JnO5Pi2jSf6lYf8x
	aSVhyRHw/L5m811kWWm7gCbYVLx2F9JZt+aFQExki3Yiv8/x0xvx1ShVJPvBJJoQ3ihwkrXFH08
	YsomBGR/QE9PzkqRVlOCxNIunv2BrfgB45g7wknW2lbkv5dk4a9citiKhacafZhLTvkPQyDtLu5
	XhrglpDMB6g58HRA1Z2l+oOY87E80c7STVtrmFFCoTrSI0lrDGYTeecc7uCIKNdJenNf9eW3QR5
	pK5OfOSu5knqlfsdjCKsApI9
X-Received: by 2002:a05:600c:3b91:b0:4b5:d95c:2378 with SMTP id 5b1f17b1804b1-4bbeb8c93fbmr295096185e9.34.1796726140803;
        Tue, 08 Dec 2026 02:35:40 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm28994317f8f.28.2026.12.08.02.35.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:35:40 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	dmitry.torokhov@gmail.com,
	linux-input@vger.kernel.org,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: [PATCH 6.1.y] Input: elan_i2c - release firmware on the too-small error path
Date: Tue,  8 Dec 2026 11:35:24 +0100
Message-ID: <20261208103526.781787-3-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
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

The 6.1.y backport of upstream 76b0d0baa9ae, commit 331d49b4e1c9
("Input: elan_i2c - validate firmware size before use"), returns
-EBADF when the firmware file is too small. Upstream that is fine: fw
is declared with __free(firmware), so it is released on every exit.
On 6.1.y fw is a plain pointer, released only at out_release_fw, so
each write to update_fw with a too-small firmware file leaks the
struct firmware and its data buffer:

  __kmem_cache_alloc_node+0x367/0x5e0
  kmalloc_trace+0x36/0xa0
  _request_firmware+0x2ad/0xa90
  request_firmware+0x41/0x70
  elan_sysfs_update_fw.cold+0x35/0xbf8 [elan_i2c]
  dev_attr_store+0x42/0x90
  sysfs_kf_write+0x114/0x180
  kernfs_fop_write_iter+0x337/0x530
  vfs_write+0x54e/0xbe0
  ksys_write+0x116/0x270
  do_syscall_64+0x88/0x160
  entry_SYSCALL_64_after_hwframe+0x6e/0xd8

Go to out_release_fw, like the other error paths after
request_firmware().

Fixes: 331d49b4e1c9 ("Input: elan_i2c - validate firmware size before use")
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
---
Stable-only: mainline and 6.18.y+ use __free(firmware) and are not
affected. The same fix goes separately to each of 5.10.y, 5.15.y,
6.1.y, 6.6.y and 6.12.y.

Reproduced on a 6.1.123 kernel with elan_i2c built with 331d49b4e1c9
applied (elan_sysfs_update_fw() then matches v6.1.194), a fake
SMBus adapter answering the elan_i2c probe, a 100-byte
elan_i2c_8.0.bin and kmemleak. Before: 20 writes, 14 objects
reported, all with the trace above. After: 170 writes, none.

 drivers/input/mouse/elan_i2c_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/input/mouse/elan_i2c_core.c b/drivers/input/mouse/elan_i2c_core.c
--- a/drivers/input/mouse/elan_i2c_core.c
+++ b/drivers/input/mouse/elan_i2c_core.c
@@ -665,7 +665,8 @@ static ssize_t elan_sysfs_update_fw(struct device *dev,
 
 	if (fw->size < data->fw_signature_address + sizeof(signature)) {
 		dev_err(dev, "firmware file too small\n");
-		return -EBADF;
+		error = -EBADF;
+		goto out_release_fw;
 	}
 
 	/* Firmware file must match signature data */
