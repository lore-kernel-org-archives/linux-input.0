Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024180;
	b=A9BPulV/YQQv84SiELvnsaLzLShn9DT7E7Qsnfy+7R/MzVTCvqNAWIbWi2odS+xwQwSP
	 NTZJQAHkfkF3eVsLDVxtN2y/dnbKkl43qH8kdki19vuti01OGVjKtI1NAmyYgjgBdF9J3
	 YFcrSdycPU5gh/53y7KHNd5T8r8u/44CQUkXErG2hlarIIOupHX/9fIzuPJNKvkqxbuYP
	 UgtKNBGcsvwcjV42oAeThM8VnwqP7af/UmIGaJbtvRtErFZDyIsiKr5CX9vbGJFlHM38G
	 QpIdaAQvwTTq8BLPdYJKCzUWPbfIPafJ1eFWcIH/ZIqGiqU+XxtaWzA/h/FVP+0ZqcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2V2O1N4wzMCA78P81xyuPjuB8D1heMXbgHsRit/EXdw=;
	b=gncvymdXD7rLLAW6gj9vSdeCpSxn2pKWUCf4rDRqn4miLQTjT4MBLRkiCg1sEuHMLB02
	 kUjoHWQ49GWicAZkYfmE0hw74JvVzghXY8DXDuvcpYskvFs030PL8TpYfVxhCVEovGYwC
	 MmntNQrP1DDNiDc1LyIOjIMYfN+Eal9Re3ejF0Eutt7Tjxk2KeeNPKE/FxcYdGk4SFjsO
	 n58Fh5F2DubwGtc/3266V9dIkgya/IMrnU9tm2tbBDOhk9UfANeWppGEC1a10ey27ZWqT
	 vwWjUo6H3Pj7AmqrABmi5ttB74ycnS8GcF3bUL2BkfzubErV3lHMoeNEPWcYau9Tndw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YmlTcrB6;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CADB606A320
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 07:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CADB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YmlTcrB6
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5bcdae234ecso5464934e87.3
        for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 23:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796024178; x=1796628978; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2V2O1N4wzMCA78P81xyuPjuB8D1heMXbgHsRit/EXdw=;
        b=YmlTcrB6Eq3Hm8eW8V1j83FyYZNOqEou0S3hfZnXPUUB213lfbNGZ6NZbVmZMlAwrl
         dIOvTBUY99bZDHCfYkbc99k4x3G/3o9xu7q1ZvWRqgsNRO9PiZ46kQ+OMEFKqOqbVPUL
         AcN4hvl4XSkhs2afrTPb2AeOH3PDFWITR1A60W8cvC8bMJS2/FhjQ+LsGYk9sc+6LN1r
         2zWnMJusB8mdx0T/dIrDom3Zw8cOlU7GpMeTTThNaAV7twDYChHEjKWOanIfZIiinDqC
         Bv+7WsR7+jOgzZcTjVe/ymAadMILCZWEaMTb9r8EGwDkibb8Tg/NYm/ni62RAtLVYvAV
         A1VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024178; x=1796628978;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2V2O1N4wzMCA78P81xyuPjuB8D1heMXbgHsRit/EXdw=;
        b=qRCESt7CE5V0Ywcau3x7WL9MNo7d1REhNJ29dVRKDUeJ8d/4MV9Hrd5C0YZUAJ+lqd
         xSh7nn2X+TMUGm1VLtQULOTCi/0DbjZmDs9kMyCqZqJ+WZLDYNa2WFiPoHcokq3XSLtr
         RSBiuGUiPaDKj0TBlj4oCsQ5N9CAZmC6mkhq2djHjTxAbb+rfG+LMyajfSGEzUAmC0VR
         L1CbibPJJGzDUOBeA5EgUT1mmcg65e2YlIqjQUpQ0UzzaU7/A7NKcOHdC4ukhDKlutwG
         iS6RCTl0+woewtqMuuqUIu8vYmId3jWDSn0BfLSqka3/+ddnW0lqUbIi/fuAMyqtmNzp
         EFIw==
X-Gm-Message-State: APuU4Z9Db8YLlqw0gupqZKchinjuyXfxCYPnnOWrvwIOYH8t1qEEijBX
	4S2wpqbpQyYeBGON8qhcgIgNEGYhmqXkYQZqety+4MPKBqUX4LmCYfOL
X-Gm-Gg: AZFdTZckWxKPm3XPuaHkERe/7xHj6ZofhkRzp9+dx2D9Gbrb8G/6opd81Yhdz9jtlq3
	NZGXVszCj0fKC9b0U/BVBptEOVp1rcHqTYdEcJNe0LIOuelVs2lh+rkCCEdsUsxlWK4HVuC6GCe
	VqY4UN8ARgxr6MfYoXIhBKzgTeQ3eFkHIRBjtzDMTMh4OoCtPK4Fstl6i1D6iYYIIXRtkzkWulE
	TUYhoF5235+bLTT4zCEilntWIi7MzrFEDtl+Zwd8cgBIsirUjjlBwMlyL3fo3uawUM2xipqMqRM
	p2y2ZHlaaISiNCG/G+XkaSKgyggmf/cqZ8CluneWRWbYkCnER+9nNg4qZi3KUG1GEG2Xept7vPT
	OTrZXzgGBRE/pSjkv/nl/z4UhDscRr9l82MuiGfx69p1YgsD8UYvE1GftJW+pSnyIklHjInhe56
	3XRbiHJmgnoALw0zlqLHWXaYdon/bxbBiDX8ksegFzXVClDmcr+BSfkDDtLqxvMSs9pHSEnVVmi
	nRglR1IY+YlJGdcsffHZ9t687if2xZ9GcPGNEaEqh+uph7GdIF9MWMrt7h0IBDN0agzWBcha2TA
	x+aOB9aXdAdHiGoI0ZoIZi5QV2WnRYrF5zybXjqLjOdgaeyVIiIk/NQZyCdrVXEzmVkHHFf2FUP
	5c3aOXw==
X-Received: by 2002:a05:6512:31c3:b0:5c0:a57:2cc5 with SMTP id 2adb3069b0e04-5c1bc67e930mr8231547e87.3.1796024178378;
        Sun, 29 Nov 2026 23:36:18 -0800 (PST)
Received: from DESKTOP-H31NV6.corp.uxvtechnologies.com ([83.94.96.179])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd06432asm8447405e87.69.2026.11.29.23.36.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:36:17 -0800 (PST)
From: Sander Ventrup <sander.ventrup@gmail.com>
X-Google-Original-From: Sander Ventrup <svp@uxvtechnologies.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sander Ventrup <svp@uxvtechnologies.com>
Subject: [PATCH] HID: quirks: Add HID_QUIRK_MULTI_INPUT for UXV Technologies SROC X1
Date: Mon, 30 Nov 2026 08:36:13 +0100
Message-ID: <20261130073613.2706-1-svp@uxvtechnologies.com>
X-Mailer: git-send-email 2.56.0.windows.4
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

The UXV Technologies SROC X1 exposes both a touchscreen and an ambient
light sensor on the same USB HID endpoint. Without HID_QUIRK_MULTI_INPUT,
their report collections are merged into a single input device, preventing
proper separation and handling of the touch and sensor interfaces.

Add HID_QUIRK_MULTI_INPUT so each collection is registered independently.

Signed-off-by: Sander Ventrup <svp@uxvtechnologies.com>
---
 drivers/hid/hid-ids.h    | 3 +++
 drivers/hid/hid-quirks.c | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index c40d818417a2..b97a4a54dbfe 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -1586,6 +1586,9 @@
 #define USB_DEVICE_ID_UNITEC_USB_TOUCH_0709	0x0709
 #define USB_DEVICE_ID_UNITEC_USB_TOUCH_0A19	0x0a19
 
+#define USB_VENDOR_ID_UXVTECHNOLOGIES	0x372c
+#define USB_DEVICE_ID_UXVTECHNOLOGIES_SROC_X1	0x0113
+
 #define USB_VENDOR_ID_VELLEMAN		0x10cf
 #define USB_DEVICE_ID_VELLEMAN_K8055_FIRST	0x5500
 #define USB_DEVICE_ID_VELLEMAN_K8055_LAST	0x5503
diff --git a/drivers/hid/hid-quirks.c b/drivers/hid/hid-quirks.c
index 39e93b1383b1..301ad4895a9b 100644
--- a/drivers/hid/hid-quirks.c
+++ b/drivers/hid/hid-quirks.c
@@ -220,6 +220,7 @@ static const struct hid_device_id hid_quirks[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_UCLOGIC, USB_DEVICE_ID_UCLOGIC_TABLET_KNA5), HID_QUIRK_MULTI_INPUT },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_UCLOGIC, USB_DEVICE_ID_UCLOGIC_TABLET_TWA60), HID_QUIRK_MULTI_INPUT },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_UGTIZER, USB_DEVICE_ID_UGTIZER_TABLET_WP5540), HID_QUIRK_MULTI_INPUT },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_UXVTECHNOLOGIES, USB_DEVICE_ID_UXVTECHNOLOGIES_SROC_X1), HID_QUIRK_MULTI_INPUT },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_VRS, USB_DEVICE_ID_VRS_R295), HID_QUIRK_ALWAYS_POLL },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_WALTOP, USB_DEVICE_ID_WALTOP_MEDIA_TABLET_10_6_INCH), HID_QUIRK_MULTI_INPUT },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_WALTOP, USB_DEVICE_ID_WALTOP_MEDIA_TABLET_14_1_INCH), HID_QUIRK_MULTI_INPUT },
-- 
2.56.0.windows.4

