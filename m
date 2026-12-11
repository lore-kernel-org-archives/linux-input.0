Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958013;
	b=uDnz//kXKpnNjr5STFrotqw3C+0rSaH6mL7I8yDbnnhXsGY1JqSw8+96CIbuC+i6cXnJ
	 HUTm0WGQRvdn+auwbo/L7E/kvWYMHOVEZlfa1nHrmCjDBtWx+MQ2BqgGa9gRjIBYjiJWo
	 rUtXPmG5vv/zkNvOw0NdGEDpdVJrTVBM/DORvnNRTYjypCK7KnD7sL5Lrpg6iNq9BDRv6
	 4gvJLv79DalV3mjWNdcZF81aNqXzMzvTeVHbMHPLW0bMW/GYfVOdosuAYAOW88QJ2oP9/
	 KS3HomrzKOhActxAWhlJwZgDBS4IQHgZqKISSO1Ry3bSfclQeyy5nYEvrzdQ2oXJ9fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4FsUhC2X8/6T+CPH5YLrIXzgrWi/WpOhFjQHy009ogQ=;
	b=bSUlMUHfVFARHL8P3Fq2UK4Ds5mqUn/fkha8TBVHMXqm+rpPnySMeUHjx8/S20yvDtzH
	 q/76WyyWfPagGNO1JxvCL8aUwp/zeNoZjzYavurI137bYAadHf1hp/mAHOqpJabE4ku4i
	 OUopfp/Tw8LB54zAFgd/oRNgdTMsTf37jUfkxUBWBx8bhn6FrwnkcOAy63oZxOqg1QTXi
	 RLe8vDX6SR96HqEyEL9FAMuXAyLoGKJUY1J3MKEwvhRLnPealB6pr5OKVQiwJQ5uTJH1y
	 FDdHM5G82cIxYz1yRBbPt2cVUcnKXHmcpQFmca7e92jkiWlfPgKeH3R5xyqR/UDGbnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qg85LPO;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14FB8606A6B9
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:00:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14FB8606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qg85LPO
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c558d76a3fcso4261066b.2
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958011; x=1797562811; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4FsUhC2X8/6T+CPH5YLrIXzgrWi/WpOhFjQHy009ogQ=;
        b=0qg85LPOw+BYeeiQclvx8RKT1wH5rWSubhIfZ7J6ZsvwdCsKUqRnupI5uVuxxv2yA1
         yps4xya4/qhnnufqHEl4X9se1fXWhY0BdE5GNyY/T+8CcGPh0Zl4AfVvWwOXesVnA4xO
         PrUKasLrhj7xOYBN81AUUCKvROfo4LE0LTvlMVQzka6R5pbqh2t5qtnEm8Vdlvr2yWZr
         naezn+ZLh/Y9mhqok++OgYl8AALUYLHn3L0rRyiRnznqMUnWmoJN0yZp4O1Mgg+Ei7fS
         BOZxcTQSh6QP9X265c52ciw+LYSrJGBS9pUBC0fQUQDFJvQ4LX5VVUhMSqAotMl/04BM
         HVhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958011; x=1797562811;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4FsUhC2X8/6T+CPH5YLrIXzgrWi/WpOhFjQHy009ogQ=;
        b=129Dsur2xRHUci/7Cw54uEM+89/tQ2RjlquxFEePNQ67GTIGBqvb0eLniRwdHqVYaz
         dWqIGe/6oVy1dcGTrO7oMptpZ1Q5VYUXkj/rsZVNcCsbRX7necTHfP3HURFPNiVfmWHZ
         2veCwNpLLBS71O9C6VdxzTh8mz8G+A3EBsn9Dfv9QtvByHmpqywDvnN0xAIp/hTlNkSK
         cCdF3oiGJW2deGAkSQbl0MWM3mXoYqFUkw1JCod4dyNmiTeYPmLELJSnTutjsT5aW7RC
         Jm7FBzbwZY5RAdj8kXPin7jznOKxWIXZ9pt8nz2mXOpXA4xXzC4W1xQvo11WOg4Q7wU0
         vlIQ==
X-Forwarded-Encrypted: i=1; AL+hErGquGg0DKijDUBwubfwB4Mo3wyrMKXcGC5KGgH24TjQe8DFYAAj2qJPnHQMnAyEiuy621M7gu1dTchv3g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGWI90mKmULDVbi7njrKmUCqRTYQ8n8R7dqJ3/TWHVpneMsNA2s
	9PePWDfmgvrBUTXLaNqX4j46s0EkO0REFmcMeGrvAiF10zl2ibE0ihyTzWUlVQ==
X-Gm-Gg: AZFdTZeKnX1wGenKG8y9lkSCixjWpqUyfNLUeAUsEaanLDC86n8iAkr6nHRDQqlnDv2
	e6fecuo5W4Fs4xblp99amQABDlRkLSwKuou7P+GEGazABtw4ZXY4slW0HmUSz/E+9Y3mYnujwY0
	E3xKGFKGYyn9KfCFcJTb/WBmqcXB9GSgdqUxOcmrCLFosl8MjEq90rGF36svCGUbc/h01zQBcrU
	KECtIXzfE7LhBKN/+WcEHYN9PLRbNvzRGQGb3xUUqoi7FMOzyfMmoVx9Mz5NEgbraa4zpF2KyNE
	sv8eH8IqhEEf1NQ4v0g/vgXW10zqA3ybS1oAMnPDQ+GZy9ryteQmbOLNzFHTLyZ9Qt6rcVE0k8+
	fJAUWKN2SJ+FHuankT96MtiwWIzAbiVhzYbIdI+saPNy2iZs3eL0Tj46tI8W0EuusbtTPkNIbg1
	s1UcQR4Wt2DovfWXepbTT3USph1QavyqUVPpKZEXg0tDJV6+hxSYksWge7TKJWXMBLrCMKr0q8Z
	JqO5oNammCiWzyspQpJhL9cwQAolMqFnmFQ5D/RUqWt7KIU1ZZSRdQeeq2sILWcPX5ucujy2rjP
	5As7dSFgvrtqaVbR2TJAsc9gPVQu8+XA7QOOcfR7f35/fJ2amhLsiKaYB9JoFTUX/1YCGSj0z7I
	jc49m3AcK6QFTqLYNvMA1rse1Rw0a
X-Received: by 2002:a17:907:cb87:b0:c55:8120:fe58 with SMTP id a640c23a62f3a-c55d0cd1094mr80784166b.1.1796958011503;
        Thu, 10 Dec 2026 19:00:11 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:11 -0800 (PST)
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
Subject: [PATCH 40/44] HID: pidff: Refactor driver init
Date: Fri, 11 Dec 2026 03:59:13 +0100
Message-ID: <20261211025917.2662277-41-tomasz.pakula.oficjalny@gmail.com>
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

Use helpers to clean up the code.

Always informa about simultaneous effects and device memory size, even
if they are invalid. This is actually useful info during debugging.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 26 +++++++++++---------------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 7e6c01e0a1f8..491dba00e162 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1751,7 +1751,7 @@ int hid_pidff_init_with_quirks(struct hid_device *hid, u32 initial_quirks)
 
 	pidff->hid = hid;
 	pidff->quirks = initial_quirks;
-	pidff->effect_count = 0;
+	pidff_reset_effect_cnt(pidff);
 
 	hid_device_io_start(hid);
 
@@ -1782,19 +1782,15 @@ int hid_pidff_init_with_quirks(struct hid_device *hid, u32 initial_quirks)
 
 	pidff->max_effects = umin(pidff->max_effects, PID_EFFECTS_MAX);
 
-	if (pidff->pool[PID_SIMULTANEOUS_MAX].value)
-		hid_dbg(hid, "max simultaneous effects is %d\n",
-			pidff->pool[PID_SIMULTANEOUS_MAX].value[0]);
+	hid_dbg(hid, "max effects is %d\n", pidff->max_effects);
+	hid_dbg(hid, "max simultaneous effects is %d\n",
+		pidff_get_safe(&pidff->pool[PID_SIMULTANEOUS_MAX], -1));
+	hid_dbg(hid, "device memory size is %d bytes\n",
+		pidff_get_safe(&pidff->pool[PID_RAM_POOL_SIZE], -1));
 
-	if (pidff->pool[PID_RAM_POOL_SIZE].value)
-		hid_dbg(hid, "device memory size is %d bytes\n",
-			pidff->pool[PID_RAM_POOL_SIZE].value[0]);
-
-	if (pidff->pool[PID_DEVICE_MANAGED_POOL].value &&
-	    pidff->pool[PID_DEVICE_MANAGED_POOL].value[0] == 0) {
+	if (!pidff_get_safe(&pidff->pool[PID_DEVICE_MANAGED_POOL], 0)) {
 		error = -EPERM;
-		hid_notice(hid,
-			   "device does not support device managed pool\n");
+		hid_notice(hid, "device does not support device managed pool\n");
 		goto fail;
 	}
 
@@ -1826,9 +1822,9 @@ int hid_pidff_init_with_quirks(struct hid_device *hid, u32 initial_quirks)
 EXPORT_SYMBOL_GPL(hid_pidff_init_with_quirks);
 
 /*
- * Check if the device is PID and initialize it
- * Wrapper made to keep the compatibility with old
- * init function
+ * Check if the device is PID and initialize it.
+ * Wrapper made to keepcompatibility with the old
+ * init function.
  */
 int hid_pidff_init(struct hid_device *hid)
 {
-- 
2.56.1

