Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019765;
	b=g/oLt1tlbeF7WcejoiZvNrlPeeMWYltHla/trnM7brzhEXPZ/02hr5icD+iN0U9SgVnD
	 PqXFzuAo5hFzz3/xn+E+xlECW0nQsZduxHfnoyC2rCsymFhXLDpjZQ5t20QBJddhUeLa0
	 Xma71uKIikX/4I6zPsSGKGFqtrxT7fz8EwMkQWHyq4pOLNkozJb2vk2ByDR1/nAQNFBje
	 tB/dSmAWEispUfMv6TNn8IsrRyQuBRU4XAfRyow25Pz/0kifz55mV5MmOrdgU2ir4hzTh
	 OQrgw/ee6IFfRRtc0LE1deQ6ZLQ82mWJpUj177iZoXV2zyueB1YWKHcmE6JWDyZTNug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yR7FebbHrkXDf4WIFR4oFvDUn2J6n44s7jWk7zIxaFk=;
	b=06d9C9571FbzlfZiWw1isvUJNgmF5cBAQ6KrWuwRU46tOBPUSREc/kslqQlBT0GOnvhX
	 /rXNif4xFz7/QA2ei6TtZEkt1v6ZWEC5PJfDt67OL7xoE5WFmgihYYUtUFOUVDWvcnuqq
	 3HXrcuw8kDR8e6gWudMsQzI8ieWnwkZbyA0uyeMBMkSF5cEgLoWZDg8QWb4GsB1izy/c7
	 hYdgdQm9m11+DnRSDRtTNCRjRq8rz6JrqSOK9f6RGQhoRqWQW99UF5n83Fw9ewYeQcIN8
	 Rdy/YPq+iM+I8tbSGrcs7so9sojxFaCawCIk2/1ZOBYHBTjZrJ5bEjVGjunP25vi0mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vO7F+Jsx;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5462606A335
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 06:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5462606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vO7F+Jsx
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1156634a91.1
        for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 22:22:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796019764; x=1796624564; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yR7FebbHrkXDf4WIFR4oFvDUn2J6n44s7jWk7zIxaFk=;
        b=vO7F+Jsx0JhYFf5RFvzDy0xqfuI1mVfxBMuC0hyxxxYXhlOT3oNdU/iCUgBsnuTNWC
         +ijCBPwKUjzH6OIZ7G54cdSgzRHt+RjnrKAOpgekaeCz5oOhgFhwDZgF7oYrsE5M7w+4
         xRIRW/NnrQJh3hwEoHo88YfxpXCba+tOCAl6hpbH4i35EeAH5C44RI0B5I2Dk8bZeqmQ
         emgK5YTIpBgEhL5xxsK5J6i5auunabm5QUHiIEfj5AHRTh+KVa977QpkaY0qc6OhP1TM
         KE/ck/IEhsR26SJmwyFJfGHSV3bUtMJYqZIJDtmVBwFQv8cQ+J/yGfid9NW6mFkBSBSl
         GpFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019764; x=1796624564;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yR7FebbHrkXDf4WIFR4oFvDUn2J6n44s7jWk7zIxaFk=;
        b=f46H+4xiU5DkmIVbrAszIOIdVxJ6dp7Y3QM8xpTiy5BICd84YOM/m4toAYIXzxyf3W
         VSXuRxoM8GOjEJdAOqXkYHT6VW1be4ArICYV1LNed5kXRZYjR1DGSswm2eKSLkwSVfZj
         NCbVrUro0VLIYwLCaVCFNedzSmz9PXZGZamcmog/Dy1rCEn3UDh1xJWoA5lgtDZEd+/p
         5/6EHBI9sHJMUfNbNCZpi2OKvfUU8plj5igtoJ/Tb0qZPKzYkTZyvaT9NJ4qYE6spVF1
         R3QiIrFz4a3GBwnWkeh+PiyHx3JSncKZyqRNkb48kZHtBGQbTDvIm/Uaz3v0CrB3+KlR
         aSAA==
X-Gm-Message-State: APuU4Z965Z4BT4fXIQ14jllM4VilGriP6aYrY2wLzZ1dq6FIS/9nlbG8
	hhZbmY9NUo3gIzmfXZCqSabxvlNshMWsZX03Rq/JOqZGA0gYJk/Q9WA4
X-Gm-Gg: AZFdTZcybWTIb2c7pLFkGX2IQ4z9iAYeQUpH2krUMsjnfXoC2TzyQftAHGadpJ/y1mK
	mAfXnAGkLS5lMQZYEW41V27xebmCQLaLqEJj9wkP3BxgINvYZKXIKW9IB5RySgFrx+LS5wutOt0
	b/XE5Xr6r7WgS53egpG9nQwbFpLkz5XXLogjVQvaZw2/fQlyz5lbYr9mvbl3bfGOXdTY0NDHUf4
	Y2HR99sMsyRcLuY1V3WtGsYGVqj6gmqLxEdL6cg/osz4J2OHRy2SmR+iscPWxgbGbIA0h3WFVWm
	GNL4gTUlCFX7/PlemSgAv7a9Qny3Agvkt1XOfOCMXXzUPQ7DMVtdfn8bcQUqWsCGZ1SEWSBAkzU
	VpEWmaRnBgD4M8tk1BocTEyZLe4AVCLPLzYlfV1LSHNrYZaSCNb5J4ZI3vdFzCg94T26/gKIqgx
	MgR/sZOLPkUFmLfjwRZ+SWuUsQDFCCJtWpNVCFT22mAZ6xQfla17yyMu9lbLVMha56TZvS3GZ2a
	1Zz+u6EcuDELL4IRUQD+8UbAwHW6OgCawe64n1fk2D8MEpMkWq17Dc80kZNcvLi93A2Bp17RFAb
	EIaEZncCjx98jrN6vZ6wKVZbmk9ptRKNF+uN4qzTRZBF2OSB+vSbDPYQgrHICfbYsnHAnNfekVB
	TeNhlk14=
X-Received: by 2002:a17:90b:2d8a:b0:3ab:413:49b6 with SMTP id 98e67ed59e1d1-3b41c952eefmr32691240a91.41.1796019763921;
        Sun, 29 Nov 2026 22:22:43 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad48786sm50524640a91.9.2026.11.29.22.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:22:43 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] HID: multitouch: Add report ID mismatch quirk for Hotlotus touchscreen
Date: Mon, 30 Nov 2026 14:22:40 +0800
Message-ID: <20261130062240.830426-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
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

The Hotlotus touchscreen (0712:0010, sold with some small HDMI displays)
answers a GET_REPORT for its Win8 certification blob, feature report 3,
with report ID 5 as the first byte. The rest of the buffer is the usual
blob. The driver then logs on every probe:

  hid-multitouch 0003:0712:0010.0001: Returned feature report did not match the request

The device works otherwise. Use the quirk added for the ASUS ROG Z13
Folio, in a Win8 class that keeps the quirks this device gets today.
Add the class to the MT_CLS_WIN_8 checks for Confidence and haptic
touchpads too, so it behaves like MT_CLS_WIN_8 apart from the quirk.

Tested on a Raspberry Pi 5 by rebinding the device: the message is gone,
the quirks only gain MT_QUIRK_IGNORE_FEATURE_ID_MISMATCH and the input
device has the same capabilities.

This patch was written with the help of an AI coding assistant (Claude).
I tested it on hardware and reviewed the change.

Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
---
Changes in v2:
- Add the new class to the MT_CLS_WIN_8 checks in
  mt_touch_input_mapping() and mt_input_configured(), as the Sashiko
  review bot pointed out. This device has no Confidence usage and is
  not a touchpad, so it behaves the same as with v1; retested on the
  Pi with the same results.
- Use my full name.

v1: https://lore.kernel.org/all/20261130030838.822718-1-rongh7426@gmail.com/

 drivers/hid/hid-ids.h        |  3 +++
 drivers/hid/hid-multitouch.c | 22 ++++++++++++++++++++--
 2 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 91319aa..ec03df9 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -700,6 +700,9 @@
 #define USB_VENDOR_ID_HORI			0x0f0d
 #define USB_DEVICE_ID_HORI_WIRELESS_SWITCH_PAD	0x00f6
 
+#define USB_VENDOR_ID_HOTLOTUS		0x0712
+#define USB_DEVICE_ID_HOTLOTUS_TOUCHSCREEN	0x0010
+
 #define USB_VENDOR_ID_HP		0x03f0
 #define USB_PRODUCT_ID_HP_HYPERX_QUADCAST_2			0x07b4
 #define USB_PRODUCT_ID_HP_ELITE_PRESENTER_MOUSE_464A		0x464a
diff --git a/drivers/hid/hid-multitouch.c b/drivers/hid/hid-multitouch.c
index 3afca07..495f1e3 100644
--- a/drivers/hid/hid-multitouch.c
+++ b/drivers/hid/hid-multitouch.c
@@ -216,6 +216,7 @@ static void mt_post_parse(struct mt_device *td, struct mt_application *app);
 #define MT_CLS_WIN_8_NO_STICKY_FINGERS		0x0017
 #define MT_CLS_WIN_8_FORCE_MULTI_INPUT_NSMU	0x0018
 #define MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE	0x0019
+#define MT_CLS_WIN_8_IGNORE_FEATURE_ID_MISMATCH	0x001a
 
 /* vendor specific classes */
 #define MT_CLS_3M				0x0101
@@ -347,6 +348,15 @@ static const struct mt_class mt_classes[] = {
 			MT_QUIRK_WIN8_PTP_BUTTONS |
 			MT_QUIRK_KEEP_LATENCY_ON_CLOSE,
 		.export_all_inputs = true },
+	{ .name = MT_CLS_WIN_8_IGNORE_FEATURE_ID_MISMATCH,
+		.quirks = MT_QUIRK_ALWAYS_VALID |
+			MT_QUIRK_IGNORE_DUPLICATES |
+			MT_QUIRK_HOVERING |
+			MT_QUIRK_CONTACT_CNT_ACCURATE |
+			MT_QUIRK_STICKY_FINGERS |
+			MT_QUIRK_WIN8_PTP_BUTTONS |
+			MT_QUIRK_IGNORE_FEATURE_ID_MISMATCH,
+		.export_all_inputs = true },
 
 	/*
 	 * vendor specific classes
@@ -894,7 +904,8 @@ static int mt_touch_input_mapping(struct hid_device *hdev, struct hid_input *hi,
 			     cls->name == MT_CLS_WIN_8_FORCE_MULTI_INPUT ||
 			     cls->name == MT_CLS_WIN_8_FORCE_MULTI_INPUT_NSMU ||
 			     cls->name == MT_CLS_WIN_8_DISABLE_WAKEUP ||
-			     cls->name == MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE) &&
+			     cls->name == MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE ||
+			     cls->name == MT_CLS_WIN_8_IGNORE_FEATURE_ID_MISMATCH) &&
 				(field->application == HID_DG_TOUCHPAD ||
 				 field->application == HID_DG_TOUCHSCREEN))
 				app->quirks |= MT_QUIRK_CONFIDENCE;
@@ -1956,7 +1967,8 @@ static int mt_input_configured(struct hid_device *hdev, struct hid_input *hi)
 
 	if (td->is_haptic_touchpad && (td->mtclass.name == MT_CLS_WIN_8 ||
 	    td->mtclass.name == MT_CLS_WIN_8_FORCE_MULTI_INPUT ||
-	    td->mtclass.name == MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE)) {
+	    td->mtclass.name == MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE ||
+	    td->mtclass.name == MT_CLS_WIN_8_IGNORE_FEATURE_ID_MISMATCH)) {
 		if (hid_haptic_input_configured(hdev, td->haptic, hi) == 0)
 			td->is_haptic_touchpad = false;
 	} else {
@@ -2495,6 +2507,12 @@ static const struct hid_device_id mt_devices[] = {
 		HID_DEVICE(BUS_I2C, HID_GROUP_MULTITOUCH_WIN_8,
 			0x35cc, 0x0104) },
 
+	/* Hotlotus touchscreen */
+	{ .driver_data = MT_CLS_WIN_8_IGNORE_FEATURE_ID_MISMATCH,
+		HID_DEVICE(BUS_USB, HID_GROUP_MULTITOUCH_WIN_8,
+			USB_VENDOR_ID_HOTLOTUS,
+			USB_DEVICE_ID_HOTLOTUS_TOUCHSCREEN) },
+
 	/* Ilitek dual touch panel */
 	{  .driver_data = MT_CLS_NSMU,
 		MT_USB_DEVICE(USB_VENDOR_ID_ILITEK,
-- 
2.51.1.windows.1

