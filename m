Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958017;
	b=OvBNhC6IzDhSLHjQ/rATPQSOlEsIzFS1888h++a95HrpbNkydvy2dPIFEOCS+UOBaJH2
	 Bv3GX13+oSNetRsYjwmUSU9MYwLPTmZ6WsFx45rHiOSNtm6YMqHDqJhOo+hpBGro52+Eg
	 T+DmqShhe+GaZOXHf1rHz8aUX7b7UxDdxTa7uLQnlcFi4fPCwimitqryHUdnygGgUWgWi
	 rFpxsBa5jY7zH/gM3Jf32Gx573mOMQqx5X/6bQ1cLeZ2GIYP9MYNKsZ489Oabp4PJHqmN
	 5l4Kqb7DGVfeQoD/kgPkLE0ix0nfGCkKFKjGHld9/1z7SuLLFQ9Ofzop2wTtkwq+nhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zPeOD46LWl3esrOSspsNp8jv7pNKm6i3hxxZWxThvOg=;
	b=AZpNOGkDdHo5T3fpHUITFk+0yQQN4TPz1J8Ld/vKbEPDQwvP639DDbr9jAMCV08T0dKt
	 /axf+2OD+vd2390mv/wRI5OVsyLI5fcKRhoUbJdiQcO9IX0Hoq5qjaXAQqEhSWKa74vBQ
	 5/eFVr2+uoJP1f3nmVE3EsaffqnzNaknMjj5dofhNccuKZ44wKrV1dzTcCvCU1soN4bPu
	 KHYL9iPtuQiCtUuWvRzBFmBQUU+p0LOwCJHxqdXw6Gfyxd/tVUVpmsZuFMDBtuGZcTwJG
	 puueEYLEmxkocZ9jnD9+WX4dMiTlKt9xrRcEJBGatyFwCyDM7krWwCSvqzXybv6lgZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bhni6t74;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA7160A3838
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EA7160A3838
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bhni6t74
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c558d76a3fcso4262066b.2
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958016; x=1797562816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zPeOD46LWl3esrOSspsNp8jv7pNKm6i3hxxZWxThvOg=;
        b=Bhni6t74K5VofKp055iLe2ojqkzE8qruuGsNK+Oi3vekgGTU8wqtHv58/bg6jwYPuB
         5FTz39y0aUOv/EmvWggi1LQSREAPmi+l/J5Gf88YoO+x5WI4xraQ89VlWaF7xpzWLD/P
         gaTg4GmOBexn5iCjGRcLE5P9V+1Clg8m9AVz0jH8GXzib2xwdmSl59s6ILAMUGJYbxU/
         09j4Nm6XtkR2N7i/EJ+/YUMTky1mp9gKOD9QFNhMsrJA+n0IyBGpnHKPdE70+sV8EpIp
         yN6Iae/Aygjg0kjnDo5Lw9SOXXlOZIGsXghPH9BprkZsuh+HrHobnJ/BkEQQWze2xXBy
         w4rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958016; x=1797562816;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPeOD46LWl3esrOSspsNp8jv7pNKm6i3hxxZWxThvOg=;
        b=A+xLWG/Ix0AlK49HQEfYkoRH/DhwP8+VgqRmch43c/wL9b1nfrJENrWQZ4Kix0gVkN
         ZGaEY6AZmxuQoJ13GEbEbHwxf3mXWc24u8xwlYTMLhlrc8nXFPH0RrSujdg0+WIv5TEs
         tl2yguKd5Ooz0uyx+igdTYeqnMPVyUImW0SBZq7cAgIV5ykASaJHdT6l/Hy8RvEtvoH0
         BNamHzOg9SULtCuUXvxmu1S3pgaFrCfBgutuq/ygwXFo+EyJLkWh8q7Hr8fZzUAh1b4T
         Qd2cTwCqSI5rI20/u+IplOTW3vYdQ+9776MKOatO5/MUHVOybuxbxuvQpgeyA63nG6ow
         b0wg==
X-Forwarded-Encrypted: i=1; AL+hErG2VQ8ZfYQMGDyspIZMq66EUhFBw9vzVC1FGPwIr1IWE+8REVfPipS3MtUm5zkvqSll29/MxzksbzBiDg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHWPRzwWilSi84or7bYl77u7Tvz8kdUQGk2fUDBuDSzZzZLDvPr
	UmR54TnmXu4VhQFBPLUk99I02kNr2TPl+ZrS4sxxPI8l6trZaMhlfXWMtFvSbA==
X-Gm-Gg: AZFdTZe8ou11IkOuA1Y8zNKyXXWBaJ9XprKhwHrFqJVCqavb/7Zmh3cC9w74W+2X0Y+
	bL6u+y3RJ4QwZf5R2AWfXNNMK0C9rFaB5TwZFahYsQN0yJbrtCXXYsawex1YZznVtyApJgC8Xfj
	hQP5bi4uiZAp+bonVfBUJ6WhkZP2iL2yvRl75dGRNfZdUw3GJ4OCCif1UDcgWCtzepcRwhrFalH
	jAXleD2ogkI5nR0P5bi7fibUUPzixZtPc/i1fvEQ2i/KIMTZYDhcw+PRO+23Kbwj1QG1/m8woc1
	ZRYRs6C16aQ2HEXO6PiGm/ZhIKQF/pJuqrQTYmBx6FCvfdy00n2fXJcIvEghHCRNUAlC4CqIrMi
	4q+M1U0zUCKTBqGKRSsJsrTxa/mmvWSgr67yFS5NGE7GgAUUw40p/ddjdD7FLTBJQf4LVVMs/xK
	+FSkxbaDtqgO5Jgyoiom+z3c41W7CNWOygVMDWiUBvkye+eydOhXC63bhHY/JIKM6bqC6xJqv0E
	afk77I1xwYcvypVXAwza15LilJPT5x4Pi1WdPUcNlJGmKwLll0dXGsiHBrmPyn96EiHotTD0o/y
	pHAOG+U8LtohIUAIWsKbDUWOVSjRlB+NEtvXUe4J9k/daz9/1Xbcm73sGVIKiZyLkRycyqaWaXX
	3MR+yZOU=
X-Received: by 2002:a17:907:601d:b0:c55:8a64:d325 with SMTP id a640c23a62f3a-c55d0995a88mr60677766b.0.1796958015900;
        Thu, 10 Dec 2026 19:00:15 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:15 -0800 (PST)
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
Subject: [PATCH 43/44] HID: universal-pidff: Add support for PXN dd wheelbases
Date: Fri, 11 Dec 2026 03:59:16 +0100
Message-ID: <20261211025917.2662277-44-tomasz.pakula.oficjalny@gmail.com>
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

Adds supoport for PXN VD6, VD10, V10 PRO, V10 Ultra

Tested and reported to work without issues, like other Chinese
wheelbases that use PID like Moza, Cammus

These wheelbases are Direct Drive and based on a completely different
controller thus they don't need the SINE_ONLY quirk.

Co-developed-by: Alessandro Turnaturi <alessandroturnaturi@libero.it>
Signed-off-by: Alessandro Turnaturi <alessandroturnaturi@libero.it>
Co-developed-by: Ryno Kotzé <lemon.xah@gmail.com>
Signed-off-by: Ryno Kotzé <lemon.xah@gmail.com>
Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/hid-ids.h             | 6 ++++++
 drivers/hid/hid-universal-pidff.c | 4 ++++
 2 files changed, 10 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 62f6003e8152..d6af14cc1160 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -1247,6 +1247,12 @@
 #define USB_DEVICE_ID_PULSAR_1KHZ	0xf508
 #define USB_DEVICE_ID_PULSAR_4KHZ	0xf509
 
+#define USB_VENDOR_ID_PXN		0x36e6
+#define USB_DEVICE_ID_PXN_VD10		0x4003
+#define USB_DEVICE_ID_PXN_V10_PRO	0x400b
+#define USB_DEVICE_ID_PXN_VD6		0x400f
+#define USB_DEVICE_ID_PXN_V10_ULTRA	0x410b
+
 #define I2C_VENDOR_ID_QTEC              0x6243
 
 #define USB_VENDOR_ID_QUANTA		0x0408
diff --git a/drivers/hid/hid-universal-pidff.c b/drivers/hid/hid-universal-pidff.c
index a829de6cac05..9f2582eaee5f 100644
--- a/drivers/hid/hid-universal-pidff.c
+++ b/drivers/hid/hid-universal-pidff.c
@@ -173,6 +173,10 @@ static const struct hid_device_id universal_pidff_devices[] = {
 	  .driver_data = HID_PIDFF_QUIRK_PERIODIC_SINE_ONLY },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_LITE_STAR, USB_DEVICE_ID_LITE_STAR_GT987),
 	  .driver_data = HID_PIDFF_QUIRK_PERIODIC_SINE_ONLY },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_PXN, USB_DEVICE_ID_PXN_VD6) },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_PXN, USB_DEVICE_ID_PXN_VD10) },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_PXN, USB_DEVICE_ID_PXN_V10_PRO) },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_PXN, USB_DEVICE_ID_PXN_V10_ULTRA) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASETEK, USB_DEVICE_ID_ASETEK_INVICTA) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASETEK, USB_DEVICE_ID_ASETEK_FORTE) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASETEK, USB_DEVICE_ID_ASETEK_LA_PRIMA) },
-- 
2.56.1

