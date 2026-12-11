Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958012;
	b=wHdc3uxuNbN+O7JVlySonj3MAkSqfROM0BDgVt9aDJ8bzIiTlNFwpMxhIdzhGliZjNEg
	 JDiUt38SpJBJZfKudu2jsDqHIL9f6wboRKfpjxQ3l+M31kRXw45O8bsnQR4BKuJr9/0K/
	 nSx/jLrexFRWWZrfnJX8BzgUN/mLWvUrA9z87TU9/oL9+znJBj6E8F2KQ4AtUvXhSBDv0
	 bntAQl0tKq24k8BG5VTCbF4iZZQSPP+uGK+GZ5Bk+6iYF3IT7lXTzFs+wEBg3mreP4jqM
	 3wfis+Yy6N24tN024+wGbzXSbnhUzZXINrafMhRqKfWFenUE+CadJz0XnFyVL1IBH0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zhetPx8iSzeGR6oJOw4bYakvhF+9ad6csvbQACEQjDk=;
	b=5ebZ3W4cbO0gwUfueUWpkEuvYpPama7NLyffkjJmmptTol3NxlSdj66ha/kbwFOLOL5h
	 lLl6cFOmicA84JegLpRzHIJVjHjMTqvZxq+wiKtO9qdKZUEHyO1uk+ckPfGfpG3b5/qeM
	 tNfB/L8FRsVM5nNfcH0mTfZDL2u2kFyO21o0qVB1lnVduAD2VKl6vqu4YwL/cXY6nAf9O
	 6btt97m2IBgkrQup3mS4j7H2DHbhsiA/J5RSRXDyoWvv5RNTMSJgJB2M8awqfmiGfuax4
	 hWnWTPSPWsuzCTn65/vDgWTh1pnNzm9zTSB+ptPxWCewpv6LGJ0bnqumbndBiWqEWRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0YdWu0Aq;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC5D606B6E0
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC5D606B6E0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0YdWu0Aq
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c524b13b820so4509466b.1
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958010; x=1797562810; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zhetPx8iSzeGR6oJOw4bYakvhF+9ad6csvbQACEQjDk=;
        b=0YdWu0AqR3tInJent+6FRqEKWPN77DvoaQ86LqjG5YmkFmvpEHDiIOa6gT7yLqs5+c
         DmFZPvJV9GTRBdZFgAYF7xUpbgnrg13UzOBtLTnMerSH3MPlHYJIugU7q72t6r8QDaj2
         0gPn72slddDDgXriuUU9k/nXTNHW2lxB1HbztxIMms4aQEZqtBbM5Iz2owqiNWnl4dqE
         MW8ZkxwzKeswQ5Y0SMM/1/99lbX+BjpsM28qH5gu/HHGrhN2GVc83maHlXunb0xZdEl0
         EMU42nRPtdnDrwc4YKY+UotcPBcWOIPoyIwiZfYuEbwsTJsW+K5PJ0XpuhIlA6sXok/2
         Hf4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958010; x=1797562810;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zhetPx8iSzeGR6oJOw4bYakvhF+9ad6csvbQACEQjDk=;
        b=xbfqmfge5S6DLc+JgnFmhr/hYbd6N/RHjNpUWfrk9/cGKKCGvuasp9Jq2Sk0S6cLTj
         cvT/s77oQimu82sC4DsLwFmflp/es/86vc5Yw2R0x9oIunXE0vJqF0nfv5sWs8Q79aaA
         rWGUfhLj7J0o9FWlVaTb/cYAmX2Aok4/hXvgD+0/Fnpk7G0KiIs0VYhuKqr7tpu7oVbR
         gTaFTQYuepc1hCwq8egMs/jpMH2zqBIswm0vkziZtxjftLmew9UO7UfkMkOmx3fvo4Ih
         2Vf2n+f0Xad3cEyBkdTnuE/iTuDUEJRakAxUV7kpN/snuFUpih43mqYsOMsAPiVhjz3m
         iyIw==
X-Forwarded-Encrypted: i=1; AL+hErGnXZo1+f2QXiaVmyteas3dL3NWclDOqXDH4KZfHQb7E2ngq1w+vxkrjdZlyU+2vT06Uz+GBZ7ELfzmyg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5HShMbgJ9oz7ixtQUZZIHeOxnLVHFLxeu/umha9IpVeMcZshR
	3Puemb5bAJak+tRAV++UxyeLrAPtPUm3d5LY3keXr7l1yqfd130WQbQV
X-Gm-Gg: AZFdTZfw//erZ2+yd0L0bRvQXIad5Lvwlxs+y/Fh0ljuIuTT/Ah5jQwviDJhJ5d+zTQ
	ukPBziBAw8CA6bwTicsT/xJrYZ8GicFhFU8zmpRsqZSGS8mACyaAk4I7OXa7V3h5n40/DE0Z3IZ
	2/RD1RFg+q00X/HptYa2+PqUSj8g6WI+mr8UsJ165mxGJPbovtyt50LblpI0QPbOy7slmBMTGm8
	mr2IGJ2kqRc/Jut2dmwFDr1/8e0gSPvQcaCYtPClu1GVHUCqD5N8H0krryTla6aDMoAtdlzAoha
	VvtI9dVpHZhkdl4mhDuKLnXBIKO8OKPzRnFXHhQxfh8vlg9RoCRi6WMo9QB0w0Z0/TczLhv3Dfb
	CDJvs1NsmscCXT5WQQCdXPt6Dz6Q5gblk9DGAq0Sd4lZiVrScFoFQ630x4RbT1+bVBakbBvW9DX
	F1R++s+jOVWzrctsXWt2XOLd2gr2FuLbsKTZ4fd/QitiabmTRjaAJCyOitUfK+XPTgy4qsDRmth
	Zcqi9ZntwwOjZqUdReVg+1zN2PmBsh++WbWTFkSQbLSxMXChXUTrK++AMl2TCQrOBk95wgEEFTm
	DW+Xt46drg5r7OHpNIgIo9QdooSg2/tI4klZ629phZYDb0n+Tn7dFwu1tIOk1sDM8iPjq65cNtB
	iHm4FWz8=
X-Received: by 2002:a17:907:601d:b0:c55:8a64:d325 with SMTP id a640c23a62f3a-c55d0995a88mr60659766b.0.1796958010372;
        Thu, 10 Dec 2026 19:00:10 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:09 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 39/44] HID: pidff: Refactor check_autocenter
Date: Fri, 11 Dec 2026 03:59:12 +0100
Message-ID: <20261211025917.2662277-40-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use helpers to clean up the code. No functional changes.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index fe14f6c3c0b9..7e6c01e0a1f8 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1688,8 +1688,6 @@ static int pidff_init_fields(struct pidff_device *pidff, struct input_dev *dev)
 static int pidff_check_autocenter(struct pidff_device *pidff,
 				  struct input_dev *dev)
 {
-	int error;
-
 	/*
 	 * Let's find out if autocenter modification is supported
 	 * Specification doesn't specify anything, so we request an
@@ -1698,23 +1696,25 @@ static int pidff_check_autocenter(struct pidff_device *pidff,
 	 * effect id is a built-in spring type effect used for autocenter
 	 */
 
-	error = pidff_request_effect_upload(pidff, 1);
+	int error = pidff_request_effect_upload(pidff, 1);
+
 	if (error) {
 		hid_err(pidff->hid, "upload request failed\n");
 		return error;
 	}
 
-	if (pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0] ==
-	    pidff->block_load[PID_EFFECT_BLOCK_INDEX].field->logical_minimum + 1) {
+	struct pidff_usage *bl_ebi = &pidff->block_load[PID_EFFECT_BLOCK_INDEX];
+	s32 effect_index = pidff_get(bl_ebi);
+
+	if (effect_index == bl_ebi->field->logical_minimum + 1) {
 		pidff_autocenter(pidff, U16_MAX);
 		set_bit(FF_AUTOCENTER, dev->ffbit);
 	} else {
 		hid_notice(pidff->hid,
 			   "device has unknown autocenter control method\n");
 	}
-	pidff_erase_pid(pidff,
-			pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0]);
 
+	pidff_erase_pid(pidff, effect_index);
 	return 0;
 }
 
-- 
2.56.1

