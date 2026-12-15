Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332767;
	b=wmVRyeWm1LST88dlxcF5rrggBxPuYwwleXTIUFGcRgvdbnlh239n739JBOIq5ZdSA9Yh
	 inBBqDc5GMn81UHHUwdm/U9DKTHzxWYg4lLO0yKr8chzuNNiQ9cVQaBPaU12/v72Cv7nC
	 0uWtnUm0o59Q2ZX62twGHLu3pg5hgogFseRolJyV5E0Z0HwPnlKIxJuXUrjb+Boph85nr
	 1bT3viRbrtzffARc6rpmcZAz0Bt+c1Q9HwJfujelt566Kk33UmF1zKRJX3qWEu+DlKaRX
	 2UF6ZiDTol8NJXT3q8sHB7Zn96miT5z11tAQaGoLu3jWdUGc7QOHZfX6BAhqj10ya2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=bqhFnDOnMJIj6OOVZ4HwWZ8wlpJPSVFLVMQnEoHRopo=;
	b=FcDUrbfzTQYlN+6zBFzneElavn9/Xr+NrqLEJXEFT7RUG1T+taDKm5iZkXDULUCZFPUz
	 IaemqWnWmhde7JfeFJfzFVAgo1n9yxnbE7AXYnNyq55yTE3Rrov+fZU4C553LZcsH1jm7
	 TzO1yEOqg6YBq+VPfu208QZ1ibBd01cRrQAtZP1Q2jKHdn1P91zMqUuo/Jzbr6nTH/7Jt
	 m8umcz99C2Oj8jPHJB8BUnOwl+2SuxL4mfC2vNklT1w1qf2+lv6zCHDYhqda9FBisIYld
	 t2T7UDh1LlTMUV7kGivCFL4RiOB9lV65WNKA6BMVZeA7cYrnYW3+eIjbHJS/BdXovNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VZnd5ft0;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250EF606A68B
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 11:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 250EF606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VZnd5ft0
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5588e01920so175141366b.0
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 03:06:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797332760; x=1797937560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bqhFnDOnMJIj6OOVZ4HwWZ8wlpJPSVFLVMQnEoHRopo=;
        b=VZnd5ft07z9yTWSb5G3t9DD/SbFJyfZkKJE0ILq9DkWhzaYrF6E5Q/DHYmji/TiDbP
         1gjejnhjS5wiS+BMqClL1NPRgcf9YLp1HZDM9K7qj9s8OHw3nj6vCd9IS2P44JnUhGvx
         VjJ8AxURVBaJvWqtcgfsP5lO3IxASNW+8YBf+1zoIuvcm/JZaPG7Kh1Uq/iEPIaT9kPH
         TWj6QveqPI/mAdXPVxp0DOeHGHhJ+5KPOyowMCcJTYvdBlVlPl1jICQD97y3blF4u9Bx
         UyAO2F1IlFnauH58Kh0Jl2gQ3kGsZqMQpoMVJ0pif+IoJEezZz8TDh2e5OSeOUqtt+sp
         8mRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332760; x=1797937560;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bqhFnDOnMJIj6OOVZ4HwWZ8wlpJPSVFLVMQnEoHRopo=;
        b=vadqTLz4xgcSMdKN8D19LKUNnd+qWzbe3EwXvYV4WKwJ/MCnaTi+YsxHLo4JwkU5xi
         u018A035fYdnMgkC1MZmEXcl3/zS+IRGGRrRlYX5c83lgMrW3lj/kHhxYjMEQEAOnopM
         NHOcTHjj5hRMtvgT8IFpy1S9DEhGGs2JHRBueYCEX4+LXlXpDUeiB2GHx2RtE4GajOx7
         lX+Cf8A5veLhgDWViuFbQIX8sGhtb0imZj/7+EoI4rw8lrlyQ4YICbiJtlWzc1UMGiZS
         fJ4ByUZw4MVLDSXDUO+kZnCVIxEBMgQX3GwcVdZHmm1ULa+g1cIoLOjmtQUW8gIbhx1I
         9hXw==
X-Gm-Message-State: APuU4Z/OP6ScgDeNXZlluNbOriBQEaLXO3K3BdJgiP1udQkffKN+YiWK
	UKjO7flGq8l7XzdmuijmcnDajf6dPt9foIGnZzVrnK+Z8sk0C/6q2Rpqxizydesywyw=
X-Gm-Gg: AZFdTZcqFxG+WKhPr1Z9xydZ9V7emrTwLzcL6YRmiVKEL54kOXTVHBLxNSj8+nXxAGj
	R8P53YkroM97stJE4vayLQKZYU1UtJ2A3wHOzB8/l8gDNnddLxjcPHDBIEZS2Ds9OnXKzEotqeB
	UfW3XN7IZm5DMEqlygJxSX++HW2xbVw57riRjLUays0Ri7yxX4W/6+U6dnz/MaZdU6w9yFv9Z+1
	qraNUXkFxoRUYvLfUx8L0Lg9SHY2MuS55l9HP4Pfznj6+nbDoC2tOpUZF2dj4vRLKypvI4+2LpJ
	u7bLsfzhEf+wClGS+rFlwOw2TsQ0+mQvNP+I6mK75lfk3ED72HtXcaEJVZ70VxHQytRp6pP9vg2
	kdHXS+b5g4Y88HcqWGRPgHeLCU0+O1rJcBCMr19HUzt049VNkQJfpIpeFvUhJau0sz3amlwTA3X
	k4HrXxMBIyh5Ma3o2WTcwifo73x/HBoH7GBWZ8ujwFdfu+X5rd8x3dbS+QmA0/aJ8H2ydSR9VoP
	FxR8NMr/ZcvaOLpe1Ri6SMLHROFPab9VNv6D4JH11AH+7bIKjXE0dteXdhC+4x8PxDNzxizoUet
	94+4YzBa6wgrFs778qD5gCNdsDJWUqvqESDybFV99hW5pPslp1sIb7kgmST43NzlcHw4dsUEIE8
	Zd1/0cli9OrYELQF5PAfWqjk1tYw1jEgryytUeA==
X-Received: by 2002:a17:907:800e:b0:c55:88ad:b5 with SMTP id a640c23a62f3a-c564b36ea43mr116969866b.19.1797332760473;
        Tue, 15 Dec 2026 03:06:00 -0800 (PST)
Received: from localhost (p200300f65f125a087f80a665a2553fee.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:7f80:a665:a255:3fee])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc69f4sm3018116f8f.34.2026.12.15.03.05.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:06:00 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>,
	"Christian A. Ehrhardt" <lk@c--e.de>
Subject: [PATCH v2 6/9] HID: steelseries: Benefit from pointer typed driver_data in hid_device_id
Date: Tue, 15 Dec 2026 12:05:07 +0100
Message-ID:  <dba2ab86c3d749917735dcb3d286ff74c85c7916.1797330265.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797330265.git.u.kleine-koenig@baylibre.com>
References: <cover.1797330265.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5228; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=u31yf4Iuk3UXtGVmAo+vrTif+WuKWCnEPGPcrpb35sY=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrIR7vcQzujt0T3MTjopTCcMXw2M7aER9dMersf 6Qs3wugs76JATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayEe7wAKCRCPgPtYfRL+ Tjp/B/9o2PDuoVdCIUCwkZaebDG1UBw0cWkSvWNGjumJjWeov5N6CVTVF8k8hvqq7Z6NO2E3YdK /seJb8/O/Uo9raqYvXRwtAIaNJ9tARxe6WoTpOemZIUJh/HeuQC4Fz2HpDHrJrDzK+NBsCmH8bI Eu1CKLbjbO7ELmPNMinHVZNmQ8S2hgqt390gUcC+tu/x+/B8zbpSp23sakuKMNmZhqEvcR7HFLI RzbZKElZoIU1oMwCOi4gxiDDBfMmlWZdh6ymmpyxlAhA9E8V34DVxbJNwBB39a5EgPEN4zAS/5v 2vo7T5+hIsKPh42qz50ZYYedSw9V6q15oJmtWePT4GnAJ4to
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

With using .driver_data_ptr instead of .driver_data several explicit
casts can be dropped. Do that. Note that with

	const struct steelseries_device_info *info = id->driver_data_ptr;

instead of

	const struct steelseries_device_info *info =
		(const struct steelseries_device_info *)id->driver_data;

the constness of .driver_data_ptr is checked by the compiler without the
explicit cast.

Reviewed-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hid/hid-steelseries-arctis.c | 41 ++++++++++++++--------------
 1 file changed, 20 insertions(+), 21 deletions(-)

diff --git a/drivers/hid/hid-steelseries-arctis.c b/drivers/hid/hid-steelseries-arctis.c
index e1cf1b6951c1..edada441ec7f 100644
--- a/drivers/hid/hid-steelseries-arctis.c
+++ b/drivers/hid/hid-steelseries-arctis.c
@@ -544,8 +544,7 @@ steelseries_get_sibling_sd(struct hid_device *hdev, int interface_num)
 static int steelseries_arctis_probe(struct hid_device *hdev,
 				    const struct hid_device_id *id)
 {
-	const struct steelseries_device_info *info =
-		(const struct steelseries_device_info *)id->driver_data;
+	const struct steelseries_device_info *info = id->driver_data_ptr;
 	struct steelseries_device *sd;
 	struct usb_interface *intf;
 	u8 interface_num;
@@ -751,59 +750,59 @@ static int steelseries_arctis_raw_event(struct hid_device *hdev,
 static const struct hid_device_id steelseries_arctis_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
 			 USB_DEVICE_ID_STEELSERIES_ARCTIS_1_X),
-	  .driver_data = (unsigned long)&arctis_1_info },
+	  .driver_data_ptr = &arctis_1_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
 			 USB_DEVICE_ID_STEELSERIES_ARCTIS_7_2018),
-	  .driver_data = (unsigned long)&arctis_7_2018_info },
+	  .driver_data_ptr = &arctis_7_2018_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
 			 USB_DEVICE_ID_STEELSERIES_ARCTIS_9),
-	  .driver_data = (unsigned long)&arctis_9_info },
+	  .driver_data_ptr = &arctis_9_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
 			 USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_5_X),
-	  .driver_data = (unsigned long)&arctis_nova_info },
+	  .driver_data_ptr = &arctis_nova_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
 			 USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_7),
-	  .driver_data = (unsigned long)&arctis_nova_7_info },
+	  .driver_data_ptr = &arctis_nova_7_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
 			 USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_7_X),
-	  .driver_data = (unsigned long)&arctis_nova_7_info },
+	  .driver_data_ptr = &arctis_nova_7_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
 			 USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_7_X_2),
-	  .driver_data = (unsigned long)&arctis_nova_7_info },
+	  .driver_data_ptr = &arctis_nova_7_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
 			 USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_7_DIABLO),
-	  .driver_data = (unsigned long)&arctis_nova_7_info },
+	  .driver_data_ptr = &arctis_nova_7_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
 			 USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_7_WOW),
-	  .driver_data = (unsigned long)&arctis_nova_7_info },
+	  .driver_data_ptr = &arctis_nova_7_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
 			 USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_7_2026),
-	  .driver_data = (unsigned long)&arctis_nova_info },
+	  .driver_data_ptr = &arctis_nova_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
 			 USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_7_P_2026),
-	  .driver_data = (unsigned long)&arctis_nova_info },
+	  .driver_data_ptr = &arctis_nova_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
 			 USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_7_X_2026),
-	  .driver_data = (unsigned long)&arctis_nova_info },
+	  .driver_data_ptr = &arctis_nova_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
 			 USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_7_DIABLO_2026),
-	  .driver_data = (unsigned long)&arctis_nova_info },
+	  .driver_data_ptr = &arctis_nova_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
 			 USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_7_GEN2),
-	  .driver_data = (unsigned long)&arctis_nova_info },
+	  .driver_data_ptr = &arctis_nova_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
 			 USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_7_X_GEN2),
-	  .driver_data = (unsigned long)&arctis_nova_info },
+	  .driver_data_ptr = &arctis_nova_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
 			 USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_7_X_GEN2_2),
-	  .driver_data = (unsigned long)&arctis_nova_info },
+	  .driver_data_ptr = &arctis_nova_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
 			 USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_7_X_GEN2_3),
-	  .driver_data = (unsigned long)&arctis_nova_info },
+	  .driver_data_ptr = &arctis_nova_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
 			 USB_DEVICE_ID_STEELSERIES_ARCTIS_PRO_WIRELESS),
-	  .driver_data = (unsigned long)&arctis_pro_wireless_info },
-	{}
+	  .driver_data_ptr = &arctis_pro_wireless_info },
+	{ }
 };
 MODULE_DEVICE_TABLE(hid, steelseries_arctis_devices);
 
-- 
2.53.0

