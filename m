Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957972;
	b=jPJ6ubBOtU0TKPVJastaukeYqeyxJkelbo8Qj9FU50tQIBakwfzVIVETPb3wzloRfQqQ
	 g9g5fOwIR2kyvxWLzXcCtobe7UpYPApmjvHeAN3MqCBpDFgSXMITOgXxpyU+uG41xcGd8
	 WXLIWMlWSYVepiHX5UP9EyXs4ssWKAjf4z5K+VzdpXndBWTCRJQ6k+/8yDAcCRYlP88I0
	 drOaCvHCe71tEC4TSea12SxpVT5d7SIaJVGp68RN2B1srtaX8iNrunu23nAtrq1k4b9/p
	 uewhozQ71HZHnwVlRBmlOVKQyo3skVrlZjAbDxWr40Lj25DkzXK9+M9GmNRHIDiBTjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=K2JmrE+QhzKImo5g7EBrRs0Yy9i2F7vQ4R4HzYt95WE=;
	b=u9q4KQEL0gxOfO79cWmvFt1I1sbyqFxwLP5TXRU/dx+f/QaqTGQPCt3Gd1koYma17fZ9
	 JqF0MigFHZuE3yz7El09dL5DybBcMFsCtFU6T5Ji4vTgYifn/o/uB202HU21evpYjMQft
	 TOywNuk7F4YTgKsa2yLqcwtENHY0/KgxTyH3y14rqv0NzLez7MCe3O8fQGzuaYkXpKyqd
	 LXXcYMFn0qBHcAC+10w5UH2KWsDdad3IFUyuFWxiMh+vMastTYPvzWFyL6uZQjqsxdzdt
	 xfQHzbg7NvkHQKljgm1eHnmnV1//hrw/P/mDZAXgIo7TjPRvJ7q4jrmi1QXxITJfMdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZtK0Sq/K";
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00413606A339
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00413606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZtK0Sq/K
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c52759d62feso7054866b.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957970; x=1797562770; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K2JmrE+QhzKImo5g7EBrRs0Yy9i2F7vQ4R4HzYt95WE=;
        b=ZtK0Sq/KZwtMHKC00ml/s8+x/XSmiJ4gJfruuElTG5UprCH9+XzSCYsvqDaF8RvcKS
         +LCdblwNNbLQTbYF1ces7PRdcUpIwpagA+hjLlMJRiYnBWVv9nmfQfGpF8X/5Q+SiyB6
         lrsL9J//hPHQL724WJEtLvAvnuJKQq9060SK8NXcFHNUVfb/kD5N066RVYhDzhihDQ75
         Z6vunjRXWKEoYiGHjZymSnwUGRWEzt8HsPuIOHdlAvJv6aHaDiXbf+zUbEWPsbfw0Qx5
         2ojQRzHDMy18CoTNPZciUVbt3qTyJXGTIMZDF1c6QMKxcnJi0ks73/HL5PhDAQL27a1x
         whzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957970; x=1797562770;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K2JmrE+QhzKImo5g7EBrRs0Yy9i2F7vQ4R4HzYt95WE=;
        b=ATECzsQIeREn7hi8YhpDiVRUm+sKYmj6kGUT+rv9iOSXxz75zxuAcS5RmFbL8nTnlD
         3bexlMduLDc88PujbXsfJxLHRJwyz9Yg/3o2Q1z9wPO34uV3QxZHAOAdEpcoaF/vKeNr
         BxmJKuGmcOm1U6dp9RcKNSfyYqr5hwT/ge8/+SvAUG70i+Bf/9GQ3JShgTONvBzmZL/u
         k5AoQ1HouOQNWx7U+kpUa8a4y4PFz+PFJpZ3ZoABK+MK7h7n5ZSEexoFW9nTuc8b6pZ2
         k+4xZhRfqo+afCrtI4nEm6htZZqn/nhMO9GZh5JDQQ/bz3yOMI3IPrgtggtcJ54QP+fO
         ZQIg==
X-Forwarded-Encrypted: i=1; AL+hErHskzbbJSMSNhUJ7JjC1WF07Grz5fRow+EpD9JG649Fl0SywmszYDgnu7uSXtgYVEeX0O6jiVklZ6wJkA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGEXnmRfh99b7t5RyPZOq/AR8Si4R2798f1L/SOnzSWyM4TdnuS
	03/XVtcrliL1CWAhnG/ptpvTEW/ZX/jMPHFOB5MbG0UMgtGa0XW4E1tk
X-Gm-Gg: AZFdTZcAkZh/qsY4NgcRjIImvF6T/LZ0UqW1oQb5siAhPVERW2z1U22lLgwFlCdzgpZ
	sYx9isikyDc8wsfS7pS+q8cSuLYjfJW0wQmTYrlnOyyJpRDJShHRaPbAJ3/XSIuhI18H/2cGAkL
	gbAKubUKJrl2utl2TED/4Xx4WrzHdIKTbieiNA73hVtFQiiwbmACZr5Hw84Na9obg0THnzhLt0m
	Tbqhsot/cIogoQ8E6AIP+NdX1GiF3LOM3R0Lr5wmRIslQncsQpcuPEIhE1MzjdmCftPFwTEsTeP
	IzVNPntXfJuZaLMOVw7HJA3riuRXTCEUdKxzKkDN43e5SvlzT8f8Yhpftjxb3JURwVaojvb1R3Z
	NYktJ0vYEEU3N5OCclBX0XBF5E17m1i4s5WszhCk29XX4rVxV0brVYiMs0S8zfbV00tepcdD9wN
	grax+JptteQXIrydEtP/LmH1HzmhGqYFKcZdStIBT/CAiD3gbQiZhzyVGTEH12u0qzjw3dWC/Tp
	sr/GEb3MXW3LbjxKC2cFJ0WCKjDzWNvlKOjvtvWbRJoqesAhFhPttXI4mZwoUUcrwo0CyT5fuIH
	ca4D+M7/D+yTVyGE8UI9KJWiIFtVA3S/ueZeYd0bbeWohN3/L3etKqBeA0g6EBUdU2WpLGRm78m
	a7Xfi4iE=
X-Received: by 2002:a17:907:a601:b0:c55:85f4:859c with SMTP id a640c23a62f3a-c55d101eea4mr79379966b.2.1796957970202;
        Thu, 10 Dec 2026 18:59:30 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:29 -0800 (PST)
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
Subject: [PATCH 05/44] HID: pidff: Remove PERMISSIVE_CONTROL quirk
Date: Fri, 11 Dec 2026 03:58:38 +0100
Message-ID: <20261211025917.2662277-6-tomasz.pakula.oficjalny@gmail.com>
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

In case of device_control being a bit mask, a logical_minimum of 0
is a completely valid value and we already handle bitmask-type
device_control.

PERMISSIVE_CONTROL was always automatically detected, and set.
pidff_find_special_field was always re-run in such cases. The quirk was
never actually checked, so it didn't DO anything useful, besides being
shown in the quirks mask during debugging.

We already have all the necessary info coming from device_control
operations.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/hid-universal-pidff.c |  3 +--
 drivers/hid/usbhid/hid-pidff.c    | 12 +-----------
 drivers/hid/usbhid/hid-pidff.h    |  3 ---
 3 files changed, 2 insertions(+), 16 deletions(-)

diff --git a/drivers/hid/hid-universal-pidff.c b/drivers/hid/hid-universal-pidff.c
index f1854cfe42d0..6d98b68a7f89 100644
--- a/drivers/hid/hid-universal-pidff.c
+++ b/drivers/hid/hid-universal-pidff.c
@@ -168,8 +168,7 @@ static const struct hid_device_id universal_pidff_devices[] = {
 	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_CAMMUS, USB_DEVICE_ID_CAMMUS_C5) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_CAMMUS, USB_DEVICE_ID_CAMMUS_C12) },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_VRS, USB_DEVICE_ID_VRS_DFP),
-	  .driver_data = HID_PIDFF_QUIRK_PERMISSIVE_CONTROL },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_VRS, USB_DEVICE_ID_VRS_DFP) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_FFBEAST, USB_DEVICE_ID_FFBEAST_JOYSTICK), },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_FFBEAST, USB_DEVICE_ID_FFBEAST_RUDDER), },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_FFBEAST, USB_DEVICE_ID_FFBEAST_WHEEL) },
diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 54ad6c8b8508..eda14d59e8c1 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1268,17 +1268,7 @@ static int pidff_find_special_fields(struct pidff_device *pidff)
 					 PID_DIRECTION, 0);
 	pidff->device_control =
 		pidff_find_special_field(pidff->reports[PID_DEVICE_CONTROL],
-			PID_DEVICE_CONTROL_ARRAY, 1);
-
-	/* Detect and set permissive control quirk */
-	if (!pidff->device_control) {
-		pr_debug("Setting PERMISSIVE_CONTROL quirk\n");
-		pidff->quirks |= HID_PIDFF_QUIRK_PERMISSIVE_CONTROL;
-		pidff->device_control = pidff_find_special_field(
-			pidff->reports[PID_DEVICE_CONTROL],
-			PID_DEVICE_CONTROL_ARRAY, 0);
-	}
-
+					 PID_DEVICE_CONTROL_ARRAY, 0);
 	pidff->block_load_status =
 		pidff_find_special_field(pidff->reports[PID_BLOCK_LOAD],
 					 PID_BLOCK_LOAD_STATUS, 1);
diff --git a/drivers/hid/usbhid/hid-pidff.h b/drivers/hid/usbhid/hid-pidff.h
index c413aa732842..f5e07ab9587b 100644
--- a/drivers/hid/usbhid/hid-pidff.h
+++ b/drivers/hid/usbhid/hid-pidff.h
@@ -12,9 +12,6 @@
 /* Missing Paramter block offset (0x23). Skip it during SET_CONDITION upload */
 #define HID_PIDFF_QUIRK_MISSING_PBO		BIT(1)
 
-/* Initialise device control field even if logical_minimum != 1 */
-#define HID_PIDFF_QUIRK_PERMISSIVE_CONTROL	BIT(2)
-
 /* Use fixed 0x4000 direction during SET_EFFECT report upload */
 #define HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION	BIT(3)
 
-- 
2.56.1

