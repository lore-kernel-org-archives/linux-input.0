Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057245;
	b=g1GO3xENJkTRWIYZd4CvFIXB/r/TUMsP0A+3WrFZtjadDQyUCXbBwOdL/FdPsUPbo81c
	 vWA7SeB6Y4ST+x84E1BwrU1FHvU7PvenrFNZIoMaK9d+EaJkNTtN9EYfydZC+a1994epf
	 rFfaLPdgvmdj0Qir1EUSds6Pk4oQKJtd7Ad1fblQReYwgA8BA56g8cEM8JQ+IXMTT0hMj
	 QrCw4+33Le0iFi0mA+TjdwSrmwA63YEjcB2RixUx3dbP0v46dFcc5G3oIEKEUpnJT1J6z
	 vp2JX8OeBfBBATllTR2fkgT+SXs8GbmtyOTjj6DeJCy42rj1ErOqEzRnEMYRqAbHCXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WBzC/qEBSOZDrpcN2gdYad7/viRJ1ohFta5o0lhGlOw=;
	b=khEopNbx5/ZckAZrNG3FedJVIewa0HHlB3areda3G8VDpBWDvnESXMowNo0rog6lRK6u
	 B5nMS+AuEQ73r8fVpmMUa2mJsIooSPgUr7KxqBXKsndyl501gtEFccxmOh6cWuRX5nl6x
	 E25RwDIM3YvfgS6mTbDUkWu8OG+lTp710lDkig2F9+stVjMcD+c489PV99zr8HwCtQ5++
	 EPc/M1bLS7X76yodXkkSghLcBOoVUrc880bjgp+6WNMtadfjnUWyUDOt9V1Zv6+tJWNa6
	 n1fumX+ps9OCsfU3wrBp/rLsUIDiA1hJPiRK+LRkkxXdHCPDfhMAiGtQ64xJSpQyOFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qBTVCHw7;
	arc=none smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8194B606A31A
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 20:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8194B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qBTVCHw7
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-6820ba17bc0so2350047d50.2
        for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 12:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057243; x=1798662043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WBzC/qEBSOZDrpcN2gdYad7/viRJ1ohFta5o0lhGlOw=;
        b=qBTVCHw7Pv0QOFQrdO50EYCjRem9QneLsD87dDV7ZOXWu8jBmM4YiwNXWAwOoX72nJ
         o4lVvGClXdvH/62cJw0eUiTUD35oVUmvY7Z+pLDRjhiER+5iMlnVkAJ3/dhJUfKUeAVO
         vRK4+sinoRlIb+fM+tR7ABcchpN9i2i3tWDl0LMwi9xZBiDmRoNeVZpO0XuFnKKvvsm/
         50U6rutbSbXf5i3o2fCXJER/axMjtInwjPAfBDteKSd2eDDznadvXo+7F5f8plgeysQd
         EDNKoaspBIXjiYOTL84bACsYIwbuesgqXPH07VsMTu+XoZjEC8yY+OC0lwICm7HxWnZg
         ofBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057243; x=1798662043;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WBzC/qEBSOZDrpcN2gdYad7/viRJ1ohFta5o0lhGlOw=;
        b=ajiKi9lrUtQc02I08gY1VI5qh7+810Prgiufc1FDFj2gKlSZfAn0VzF+jZQ+qdu0c3
         d8vpK6+i8CzXytZ3gBYjjJXQJOaYivXQU7K+4UNzURxBVnywqXuvRs3nrXXO3WMy/uKG
         yBN+6a3WUag94kiaCS89/Tvqf97L1aHpCIeT9K8sM6vtxodP97HbF5keE/EFzqLdmqBX
         LrotH7TkcCfGilsNScZwnyC9YuPDGEjE45dodLWyldJYG/ehkeKuL+CyHllPpv7rK0HX
         OhUgT0V9YZG4W/gcIa9zeiLp0U7h23wLN8KJ2fRUdEs1xY/C3P0GN60nMuBcNyOZPAH1
         yQOw==
X-Forwarded-Encrypted: i=1; AL+hErF0LyvB+xZlrlJ5PN3/Q9oslVLPWclArPIOFcm6pMu42ZCN247OgYyfNQUYJmo5pqum7h72URZn6ozcsg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHZf4wxX2AVMchhmQU2nHLo1YGj0b9y6QRNCSGDeASaFDu+Feda
	BWLl3Yfm0RhzNMDAkMp4owxnmTMY8hwXcSjI6sZGP2BOBsJawWuRNx3b
X-Gm-Gg: AZFdTZc10y8laLAHi5CvV8HDkHxMUGPw175D+JtufShlXYrRDo4zLKD7dNkGtd5ppf9
	1zCqr6IXXv230sTrafEPMqb1vXuGEUaShYO6tx99CuoSFQLCcHXj2IYgAwi+vP8+EyNW2COkPxd
	osHJti8Df6Au267oDxxX6zkgCIYvn1h7w5NzYpzPidjpP9WZceYYTwpKn44+P6rDG+czAzTqfBa
	sWP5CLOmFfp4J1k0sfITICWW5tzZ5mzbde81rKs6kN8In0ovBPPBF5wHlCrR8qu9G7mLpRF2BGe
	f0EXtyhTBD3lbix51x73zzHW9e7uGOVNXIvLlQMVUjZNFBYvCe9RSRuHiaD3iYgCrMQveqm5+2I
	GhmrGS9pOFe3/vlcV9Am89ybyVPWU8wJVfKNEBKbcxMm/JihslhFViKmT32HOIWnnTmNhDG9Upa
	7rESPBylJeVUR1GTrA/HmUu3hL96X0kbKjyVp6yxbj2amHfGicrrQZsJ5wDvu41CN+I8a/tb/3N
	57m2uLxCBDewsqSaHoSe1HwrUA8yMiWm5yimhkQ64X6q5L3gq582oiuDiL5ccBvF55BWY5fZnpL
	m+kxb3cItSjwSpRDakVsx/5mrWEjzcssxMBATtjmIUv1VVb08jJeIyOsGh0j4YTqVXqfvrwkeRo
	Bz5KZq8tgmuhLKIRdPY1SqMmnF3R26Y5hfWNoa2IlLyAL4tUQ0qkTjMMYEQemTognOyQ5uuLbAF
	/xjVCfPQ==
X-Received: by 2002:a05:690e:4084:b0:682:2209:db0 with SMTP id 956f58d0204a3-68222091172mr1073054d50.30.1798057243484;
        Wed, 23 Dec 2026 12:20:43 -0800 (PST)
Received: from gaia.home.nedlinin.com ([136.53.37.123])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bd9b0sm6156556d50.9.2026.12.23.12.20.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:20:43 -0800 (PST)
From: Chris Heath <nedlinin@gmail.com>
To: nikolas@koesling.info
Cc: jikos@kernel.org,
	bentiss@kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] HID: pulsar: add ATK Z1 Ultimate 2.0 and Compx 8K dongle-L
Date: Wed, 23 Dec 2026 14:20:33 -0600
Message-ID: <20261223202033.30811-1-nedlinin@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Add the ATK Z1 Ultimate 2.0 in wired mode (373b:1201) and its Compx 8K
wireless dongle-L (373b:11d9). Both speak the protocol the driver
already implements.

hid-ids.h already defines the shared 0x3554 VID once per brand. Do the
same for 0x373b and add USB_VENDOR_ID_COMPX for the dongle. Add
TYPE_COMPX so that the battery is named after the USB product string.

Tested on 7.4 with both connections: battery level, voltage and
charging state are reported.

The patch and changelog were drafted with Claude Code (Claude Opus 5.6).

Signed-off-by: Chris Heath <nedlinin@gmail.com>
---

Notes:
    This overlaps with Natalia Laskowska's pending "HID: pulsar: add ATK A9
    Mini+ and Compx 8K dongle support" (373b:1278). It follows the review
    comments there on USB_VENDOR_ID_COMPX and TYPE_COMPX. I can rebase once
    that lands.
    
    The device info is 01 13 03 00 when wired and 01 13 05 00 through the
    dongle. The driver does not know connection types 0x03 and 0x05, so I
    left the type out of the model name instead of printing "unknown".
    
    Tested by building this driver as an external module for 7.4.
    
    This is my first kernel patch.

 drivers/hid/Kconfig      |  2 +-
 drivers/hid/hid-ids.h    |  4 ++++
 drivers/hid/hid-pulsar.c | 12 ++++++++++++
 3 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
index 51d313681..40f82613c 100644
--- a/drivers/hid/Kconfig
+++ b/drivers/hid/Kconfig
@@ -1407,7 +1407,7 @@ config HID_PULSAR
 	  monitoring via the power supply framework.
 
 	  Additional supported devices: Kysona M600, ATK VXE R1 SE+,
-	  Akko Gaming Mouse.
+	  ATK Z1 Ultimate 2.0, Akko Gaming Mouse, Compx 8K wireless dongle-L.
 
 config HID_WACOM
 	tristate "Wacom Intuos/Graphire tablet support (USB)"
diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 9134e3ef7..46e8030f8 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -270,6 +270,7 @@
 
 #define USB_VENDOR_ID_ATK_ALT		0x373B
 #define USB_DEVICE_ID_ATK_VXE_R1_SE_DONGLE	0x1085
+#define USB_DEVICE_ID_ATK_Z1_ULTIMATE_2_WIRED	0x1201
 
 #define USB_VENDOR_ID_AUREAL		0x0755
 #define USB_DEVICE_ID_AUREAL_W01RN	0x2626
@@ -378,6 +379,9 @@
 #define USB_DEVICE_ID_CODEMERCS_IOW_FIRST	0x1500
 #define USB_DEVICE_ID_CODEMERCS_IOW_LAST	0x15ff
 
+#define USB_VENDOR_ID_COMPX		0x373b
+#define USB_DEVICE_ID_COMPX_8K_DONGLE_L	0x11d9
+
 #define USB_VENDOR_ID_COOLER_MASTER	0x2516
 #define USB_DEVICE_ID_COOLER_MASTER_MICE_DONGLE	0x01b7
 
diff --git a/drivers/hid/hid-pulsar.c b/drivers/hid/hid-pulsar.c
index aaacc0550..aaaa1f4a7 100644
--- a/drivers/hid/hid-pulsar.c
+++ b/drivers/hid/hid-pulsar.c
@@ -12,10 +12,13 @@
  *		-M600
  *	- ATK
  *		- VXE R1 SE+
+ *		- Z1 Ultimate 2.0
  *	- VXE
  *		- Dragonfly R1 Pro
  *	- Akko
  *		- Gaming Mouse
+ *	- Compx
+ *		- 8K wireless dongle-L
  *
  * Copyright (c) 2026 Nikolas Koesling
  */
@@ -62,6 +65,7 @@ enum dev_type {
 	TYPE_ATK,
 	TYPE_VXE,
 	TYPE_AKKO,
+	TYPE_COMPX,
 };
 
 /* ----- structs ----- */
@@ -565,6 +569,10 @@ static void model_atk(u8 *device_id, struct pulsar_data *drvdata)
 		snprintf(drvdata->battery.model, sizeof(drvdata->battery.model),
 			 "ATK VXE R1 SE+ (%s)", con_type);
 		break;
+	case 0x0113:
+		snprintf(drvdata->battery.model, sizeof(drvdata->battery.model),
+			 "ATK Z1 Ultimate 2.0");
+		break;
 	default:
 		snprintf(drvdata->battery.model, sizeof(drvdata->battery.model),
 			 "Unknown ATK (%s)", con_type);
@@ -758,6 +766,8 @@ static const struct hid_device_id pulsar_table[] = {
 	  .driver_data = TYPE_ATK },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ATK_ALT, USB_DEVICE_ID_ATK_VXE_R1_SE_DONGLE),
 	  .driver_data = TYPE_ATK },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_ATK_ALT, USB_DEVICE_ID_ATK_Z1_ULTIMATE_2_WIRED),
+	  .driver_data = TYPE_ATK },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_VXE, USB_DEVICE_ID_VXE_DRAGONFLY_R1_PRO_DONGLE),
 	  .driver_data = TYPE_VXE },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_VXE, USB_DEVICE_ID_VXE_DRAGONFLY_R1_PRO_WIRED),
@@ -766,6 +776,8 @@ static const struct hid_device_id pulsar_table[] = {
 	  .driver_data = TYPE_AKKO },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_AKKO, USB_DEVICE_ID_AKKO_8K_DONGLE),
 	  .driver_data = TYPE_AKKO },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_COMPX, USB_DEVICE_ID_COMPX_8K_DONGLE_L),
+	  .driver_data = TYPE_COMPX },
 	{ }
 };
 

base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
-- 
2.98.0

