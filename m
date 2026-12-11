Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957973;
	b=DLP9jL8cA6DgLtdYeNcmekqn5By6jO7i9aXP2hGUCb1zLYGtl47TMilXQvn7t9Gc+5rC
	 nEHtscjcZ0WugBKn6ve2z9nYKheL1NniFkxguiKf8PvWGZRefD410uD1m4Mp5cWQDnyzs
	 LXGyJHo2xIRy4y9PJLOt2VEbwF1vynSCutdnW8Ogwpi3nkolTX4QdX+mdxPgwCukOTfte
	 1Nk5hz0HH6OnpYOxihf+YMzhWjrZUBv9Vhk6sUcOScHVd6IxPAAghiDN8Q09GnLHrxQ0/
	 4h+r6F4ywTCrJHQS4s6NUSVZXar8kYxRz5oP00dGLUOhQbf2kqFu71qN/s/9TAfR4SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=E9jdXzHCko3N3kKh5vqph09dLNMioyfC5Nomq3e9u04=;
	b=YOyutzcg4sFIQJK6amGfCddpJkmPpJgOr7TsI39Qh+S3lMKTi/t3lt9fBnb+PUpEHkdw
	 3en/Zi8hXw016xtGbhEKgQsnMsOphoQnS3N6CuYke24+Dx5mEbzvfvmuyKVW6zIbzpYVx
	 yFRpo7fjx5snKhohjkS3D2O4/TAhNwJrWsucMCilZzrcPevVVt2SXdq2kMQn/wyniGBWd
	 CmLry7Kl8+aeHKyKrFHQekC8oB85dMex7MFK2ghGR98a+dMtjvAmPx/p5ElR7PDNftQId
	 ZYmlwgUWmo6S3kKf4FRgOvtl6THqVZSllsYzT4WAiv9Hjd81sGArJgE5rI+NKf7NQiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozkvA6kY;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6487606A335
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6487606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozkvA6kY
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b86bbbe954so50830a12.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957971; x=1797562771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E9jdXzHCko3N3kKh5vqph09dLNMioyfC5Nomq3e9u04=;
        b=ozkvA6kYIGrybImtCfT/r0pA0/6jqCCkxKISdDqLghNMGxfyHR2ejI8Pn6h3ypC6Wj
         +eIMzbhsJRqkSmzNqkS2lHHsvttFrnaHaS3e4R1shRx6lttYxS3sCXETSc+88jL801kD
         8uEXco5k+wZK1ZZGIve2Sg8ZlcelsL2TTqn923sVZAUaE4FEmWuvhAFjoaPSfAO5LGOi
         pD+z//saRoj7hnAp5VJhUNXEhYmZvr3DjU5+TxqrePoU8C5mPfPz3QbyN00k6Rw1FvTA
         IJJq2YlhqUCjnslcxV2yNINApigmrwh+PwWOWF9JJXndLftIsCnuWR1Up3hgPoGy7JYU
         +DkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957971; x=1797562771;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E9jdXzHCko3N3kKh5vqph09dLNMioyfC5Nomq3e9u04=;
        b=Qd1SOTmmCCOz271cd3i1rT7r6yxAhqgSKIjM6MMfHN1c5PET0fxMMtGBXOzsDsvY+r
         l52ht2iY/CdQrTQAy0ALstIl+u+YZ4q3aTguCtI30uwSLkJ4507MpQNEqN+hwlSANSLA
         ZxoSQK+/y+b7j7ZrVStCFv6woCUJoJUQMiKAjZGqx4LO4HLszifsx4NiwwopqC4SdZ18
         EexuqPzKT/GY79tXS69f08qoddKl/IETn8gG89T0eN/s3fZl31P7TVIa1EIGv7LMLVSC
         WqyFvf5eXdTZYJlGqs305BjK+c9aT0GjA/O2ZVFJYUdRNVXfhRCd0V43Y3/k9Ivaj8m/
         CEBg==
X-Forwarded-Encrypted: i=1; AL+hErGWA1FMaYrCo1Mq6YDj+2eLgWbmrIpSJylx9eg9Te2kF6fK4qtw1mmZ9dN4/VO8W3KvefErDyWgJWRxFw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGRimaX6Cw8YchDP4SxJetHsCWpsGQ//yFOKusBjrph1oxYP35D
	4942syp3KeM4vnJsau4V0ZsuzFfYvvPP5FBzrpcxY+IJaVSE67Y4GWyM
X-Gm-Gg: AZFdTZdlCeiMthY1zxT5EIq5N8AFUhKSJmpqyyPtmNoS0oC1+P2QIr/Tf9zLF/bBO/J
	/xatnty7HDw8a5BdjTyMVDXi9xpj9ZtigkZtWiUY4qAEL21EAWcPtG35C4fYdk0NyP7AkSMdlTj
	+bl17fNOdEc2gBDo5no3rv5q4oyEMcBiRweR2D9jQXMNMJz4mC0iYz/7vVnExm0WogY5GTBJw5C
	h/mNAYgmB94dmXq9SHIfw5xsnRdz04nB97ZgIXAcRS8Ge2CqjAyRZlBNyUV/FH9Hcp//fdIIsXl
	pmWRmzn8zqbju332YDdRpikefZHfEUsMtLgxqiB3Z2XGrTt6ZGjqI/nQoWuqOqUv0BAOi0FpI9H
	4kDhOoOlTFiBAvE5yuB0j8FBy8UWyIVyJxPVKXN4S310a6IgW3GI23nHxir067qTOAIqecRM//2
	IcdF7jPJE7KyqsyTOP2WY9vk07ifAmfDAv06jxubG912j3BR5yX05heBV3EfeengNuYySnWzOZ1
	KNe6HoNF40WvD16NN1uC71zc8uHbjML2aI/pb+Osi1qIzT9/lsMJ3J1wreiebGNGoyqbQYG4NJU
	vobER+VwjUytQ/UnAqWq02TCB32eGegrIp7lXURTMc21c0pnk81L3nWWg5szWzLUgd0frMEqd4r
	rZO+3Peg=
X-Received: by 2002:a17:906:85a:b0:c55:738e:ef08 with SMTP id a640c23a62f3a-c55d0a9d050mr65969866b.0.1796957971297;
        Thu, 10 Dec 2026 18:59:31 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:30 -0800 (PST)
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
Subject: [PATCH 06/44] HID: pidff: Rename FIX_CONDITIONAL_DIRECTION quirk
Date: Fri, 11 Dec 2026 03:58:39 +0100
Message-ID: <20261211025917.2662277-7-tomasz.pakula.oficjalny@gmail.com>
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

Aligns better in header file and takes up less space in code.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/hid-universal-pidff.c | 20 ++++++++++----------
 drivers/hid/usbhid/hid-pidff.c    |  2 +-
 drivers/hid/usbhid/hid-pidff.h    |  2 +-
 3 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/hid/hid-universal-pidff.c b/drivers/hid/hid-universal-pidff.c
index 6d98b68a7f89..a3a0760e9a24 100644
--- a/drivers/hid/hid-universal-pidff.c
+++ b/drivers/hid/hid-universal-pidff.c
@@ -147,25 +147,25 @@ static int universal_pidff_input_configured(struct hid_device *hdev,
 
 static const struct hid_device_id universal_pidff_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_MOZA, USB_DEVICE_ID_MOZA_R3),
-	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },
+	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_MOZA, USB_DEVICE_ID_MOZA_R3_2),
-	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },
+	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_MOZA, USB_DEVICE_ID_MOZA_R5),
-	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },
+	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_MOZA, USB_DEVICE_ID_MOZA_R5_2),
-	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },
+	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_MOZA, USB_DEVICE_ID_MOZA_R9),
-	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },
+	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_MOZA, USB_DEVICE_ID_MOZA_R9_2),
-	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },
+	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_MOZA, USB_DEVICE_ID_MOZA_R12),
-	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },
+	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_MOZA, USB_DEVICE_ID_MOZA_R12_2),
-	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },
+	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_MOZA, USB_DEVICE_ID_MOZA_R16_R21),
-	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },
+	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_MOZA, USB_DEVICE_ID_MOZA_R16_R21_2),
-	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },
+	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_CAMMUS, USB_DEVICE_ID_CAMMUS_C5) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_CAMMUS, USB_DEVICE_ID_CAMMUS_C12) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_VRS, USB_DEVICE_ID_VRS_DFP) },
diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index eda14d59e8c1..79d20ee0b32a 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -410,7 +410,7 @@ static void pidff_set_effect_direction(struct pidff_device *pidff,
 	int direction_enable = 1;
 
 	/* Use fixed direction if needed */
-	if (pidff->quirks & HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION &&
+	if (pidff->quirks & HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR &&
 	    pidff_is_effect_conditional(effect))
 		direction = PIDFF_FIXED_WHEEL_DIRECTION;
 
diff --git a/drivers/hid/usbhid/hid-pidff.h b/drivers/hid/usbhid/hid-pidff.h
index f5e07ab9587b..6da708c70b25 100644
--- a/drivers/hid/usbhid/hid-pidff.h
+++ b/drivers/hid/usbhid/hid-pidff.h
@@ -13,7 +13,7 @@
 #define HID_PIDFF_QUIRK_MISSING_PBO		BIT(1)
 
 /* Use fixed 0x4000 direction during SET_EFFECT report upload */
-#define HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION	BIT(3)
+#define HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR	BIT(3)
 
 /* Force all periodic effects to be uploaded as SINE */
 #define HID_PIDFF_QUIRK_PERIODIC_SINE_ONLY	BIT(4)
-- 
2.56.1

