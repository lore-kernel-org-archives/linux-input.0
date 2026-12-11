Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958020;
	b=wfcG9cuiainVePKK13MTBDFI0eNeusInreGuu0CCBkQy2oRRE/wZVDJYQrHIAy4WNDOr
	 +J3NaDMPwt61Z0kRjCwgxo8eBjku0qE/V6AoAZrR0hvQHreZM4wOi/jfCKq0aNiAuTMMD
	 Hk7KzYOVJHXa/lkkiX3x6m3ywY5az6hVWxLqjVSVEO29fNOPZrQBsW6VIwCwsmZ4AusmZ
	 0pDZjePnozEmnXFS2AqloyCkN54v6LcbF+ao3j/8I9cupPlpNCiGi3re0/7z5GWLCt0Zn
	 n4uii7wByBxZIsQxldCa6oIozjhQTCdm5eatJ/nVwg6H/uKNhTPPGoJ+4prBq13FLVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VStiZVx/9tjMt/Fk7CrZ1YyrvrjWyKFt4i7mbTCK/ZI=;
	b=l4op1gHX3gPB1TMoBOtlx7X819vexsGW398CIuf/RR0Sfa3RmGjjjEfGq2PJIjIvjYvs
	 6PwuEgqh/IDti9Ug7FwsMNDj9xL4Hg4mApRl2dtLISrUa0UqVRgodqqkAcRDIff8yBEA5
	 76Nmd3VwNgSjDQnc42stWxzqO1WCZAXkP766Gh/w7VyC7alb3S51Ntcem7T/kv6AArZbt
	 ripn/ThLtvb+v9ngLOppTGsl80KKopuU/yMmnYT0Hhtk37XhfgGsVfZc5uk4libF0HJpD
	 rfow7UFtBHiFKGMAPGw1orZKPuzabF1ce7ROnRqI8wD2rNsqH5kT9H20fj+Ci1ZOkRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMe+Lrzi;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70EC9606C294
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70EC9606C294
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMe+Lrzi
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5571d448b2so5822666b.1
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958018; x=1797562818; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VStiZVx/9tjMt/Fk7CrZ1YyrvrjWyKFt4i7mbTCK/ZI=;
        b=DMe+LrziwTcG/H3X47izyWrjIF/7M150OcAK2Hl/F4ScjlHFq0B4pogQw7wtH4F1IL
         a1sqOw+WwFijRaPGhHxwaTethb2+ynq22NVpipbhGtqKXOWy2Pm27KiiSCzQJO0kTeL3
         5ARCgxrG4lBqeGg3TPTU2R3cLsqhm11rICYO0/jpl7+dsYXHKR1h5ji2Q3HB1xAZeP3X
         VXdJruu5FNg4ytmvl+f6OU96+ZvkWXBPQwNN2UMY7e8baBpq/zR1U0ns8jW3l+NkhMF6
         fA8a0zEUrO/HHZV9aHicemM6atn57zz0fmrgnNtOugr7Q4sLDefSMzoiVewmaRnrIn5o
         jc5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958018; x=1797562818;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VStiZVx/9tjMt/Fk7CrZ1YyrvrjWyKFt4i7mbTCK/ZI=;
        b=WtKWONg5oi57SsYHly0fYrjB6UcNg+8ohzthdUtEEcrUr8Yz+KPls/PeZpfuQPPqC/
         XHOQ9rAP8TJvgG+dpGn5jvQCJ1OE3llwtJltxzTJBq78bLcmJ2mnsb5/fnWN3P4XCdKu
         wDYRQ0tmwP6BIavJ0smgHbvmDpGlPHC9gq4NeuBAM0Rh6kxRo04OOnqvj6nMHBQlHLPr
         sPjUKVmV2lKBa3rl+0xJ+Ws2dXcBchqiTZb4o6i5/YPMY2H7yOoYnK0wwW3HwRdBWJRG
         k7667Q/c6jihb051RkIEHR5bQiWwKTPipRrJcAlVKU6BEEhtm1EuAn0Fxsle9bC0vdEk
         +CAA==
X-Forwarded-Encrypted: i=1; AL+hErF1I8v2cO9TjmrN4jdctkNia2I/E55dPJVwIZoG0FdaQGWj4GYD9NkC1MDMh15x1egLFNltBTSMdiw47g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGWHK1AiLMOXceqfwEhWZEJn3tnP3xzr6Gsaq874nzmJC8TdTsK
	0tDbHNb4OXEkKT/HoaIYANde+/T8rR8UAXxh7Ii/gh78DHu3JEIFTUwh
X-Gm-Gg: AZFdTZcZMjlTZ9Su40vCIqA29g15J2ayVXSuGFfg6z1UyS2sFFsUKeUPxS5Ds1j+Kpo
	B+8UowTwF7kuWfHeR3bgftyH4oUPDupoM/snfpLA+/Yewjl3mEzF+QINAxyUvUTsI8Z06yBw5g2
	dywHynutIIzI+KvYXJzEu8EYhCaHoy9IamxQ2yuqId7YhHrAgIYhllZGPxlfl+IrJ+lykUvYB5O
	qUYM8Lcj/OS2d/oLt2eyEOMaHXwIWkvT59838rhh1rcgFtUg7up8wWukW7Shq2Ll6W+nK8Sgrnu
	dc4Sd/QZ3fcIvcHRpoPeljfY576qdgu+vCCkaYrFI8SF8925RPFiJzbw12akveXIO7i5jEl/tN9
	yYPUE2mvOGHUDf2QR/0w2GZmmL1bhX8GKwljZn7fZHPiavWtL6Y9/irqnGSkqo4TN2nlbKgmgtX
	oI3o3b3/4s2nXJqYLBhblSKIdlxxVx1u/7luDcBNSF3wkzmW50i4i+WqUUKVnAakPhEpHsURW2B
	XstsQIOcdc8Fo53cjvQhpdwlla2HA2U7S9iJ8kRD+6DsdZLNfdHceuPcO5hPCXqD1t6NO1YjguY
	vF6YZzHws/y1r8XeUrriBqb3j5DG1Bi3YTBGStdnYfjc7jLFUF9IWbrCe3HcMK0uYT+eL6uA07x
	xoIxKhYcSfxo4cw6GQGyjto80OuXK
X-Received: by 2002:a17:907:7e66:b0:c51:356c:2657 with SMTP id a640c23a62f3a-c55d21e489bmr65093866b.3.1796958017758;
        Thu, 10 Dec 2026 19:00:17 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:17 -0800 (PST)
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
Subject: [PATCH 44/44] HID: universal-pidff: Add Turtle Beach VelocityOne Race KD3
Date: Fri, 11 Dec 2026 03:59:17 +0100
Message-ID: <20261211025917.2662277-45-tomasz.pakula.oficjalny@gmail.com>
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

Works like the bigger Turtle Beach brother.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/hid-ids.h             | 1 +
 drivers/hid/hid-universal-pidff.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index d6af14cc1160..7b23be14c11f 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -1544,6 +1544,7 @@
 
 #define USB_VENDOR_ID_TURTLE_BEACH	0x10f5
 #define USB_DEVICE_ID_TB_VELOCITYONE_RACE	0x7077
+#define USB_DEVICE_ID_TB_VELOCITYONE_RACE_KD3	0x7130
 
 #define USB_VENDOR_ID_TWINHAN		0x6253
 #define USB_DEVICE_ID_TWINHAN_IR_REMOTE	0x0100
diff --git a/drivers/hid/hid-universal-pidff.c b/drivers/hid/hid-universal-pidff.c
index 9f2582eaee5f..c6fa953c9b69 100644
--- a/drivers/hid/hid-universal-pidff.c
+++ b/drivers/hid/hid-universal-pidff.c
@@ -182,6 +182,7 @@ static const struct hid_device_id universal_pidff_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASETEK, USB_DEVICE_ID_ASETEK_LA_PRIMA) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASETEK, USB_DEVICE_ID_ASETEK_TONY_KANAAN) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_TURTLE_BEACH, USB_DEVICE_ID_TB_VELOCITYONE_RACE)},
+	{ HID_USB_DEVICE(USB_VENDOR_ID_TURTLE_BEACH, USB_DEVICE_ID_TB_VELOCITYONE_RACE_KD3)},
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STM_0, USB_DEVICE_ID_VNM_ELITE),
 	  .driver_data = HID_PIDFF_QUIRK_FIX_BLOCK_LOAD_ID | HID_PIDFF_QUIRK_MISSING_PBO },
 	{}
-- 
2.56.1

