Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.189.148.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588319;
	b=5IXAlvAxcNpaipwbayE5GEVLKLcoY5lqCHokincXbyTlFileEZ+WP8FN48cXLnMRjeSp
	 eF+Zpmx8EZCE4FJFIR0tmUK0L/mdVn7CNi1HBTLw9GA8m7WTlT8xO4pJWMHR0YCChg6aT
	 y8NZmF8Vc4M6FrJMmjTajuBUSXC/UA93j2A4yktX46pYs44qImFiSPCrX005kqcvyQCO4
	 fAnAtKsR0q9J7UE4EkkWDxeCoWS+zoVXEes58KR/Knu44nQFbO5HJyQCj32kzdP1h39Su
	 qQ0qKahmrYUtj7GK4m2x4ia6b9DBP9sQRwzi0P7IJeyzLpkEyp+6OFL3jV98UlGMvfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588319;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PM1VB/cGs1JMsSe0uAD2nYjIigP2/THJOX6/F5zLSR0=;
	b=JS0BnPDeRyfi6DE7EUM63VMay1eKvry7yuEDG/Bf/CCwEDkAWp/NuMg+51hLqA+laWDK
	 kDsCln9neECjvcKX6AZheTSv6NtvfrIbFDfcCZrBs9rXYD1whQSX2vW/OoAbGO/klwKSa
	 MkJwnkyKmKTkIssAQTMvhB+ZjdGDmo+Loqyb7enz5+XdiaX8BoDXEUbbcK355JwsYPKPg
	 Jv5mdFBJe/x/PW4Ry9kz27ftAuCe2TO8hqEC4wCPRi7VH0n4xRS1EZJV0fd9ekTPMpNWH
	 uAz4otsNARCzUURqK2O1LkBTsDw+EBpX+fAndzYhzEGDjJfMTOPJ760/npxkWxc/cZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=teuscher.swiss;
	spf=pass smtp.mailfrom=teuscher.swiss;
	dkim=pass header.d=teuscher.swiss header.i=@teuscher.swiss header.a=ed25519-sha256 header.s=v1-ed25519-20261203 header.b=o63pdY2E;
	dkim=pass header.d=teuscher.swiss header.i=@teuscher.swiss header.a=rsa-sha256 header.s=v1-rsa-20261203 header.b="QefUI/4V";
	arc=none smtp.remote-ip=185.189.148.218
Received: from mx.infinytum.co (mx.infinytum.co [185.189.148.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309DC606A31F
	for <linux-input@vger.kernel.org>; Sun,  6 Dec 2026 20:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 309DC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=teuscher.swiss
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=teuscher.swiss
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=teuscher.swiss header.i=@teuscher.swiss header.a=ed25519-sha256 header.s=v1-ed25519-20261203 header.b=o63pdY2E;
	dkim=pass (2048-bit key, unprotected) header.d=teuscher.swiss header.i=@teuscher.swiss header.a=rsa-sha256 header.s=v1-rsa-20261203 header.b=QefUI/4V
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261203; d=teuscher.swiss; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1796588300; bh=PM1VB/cGs1JMsSe0uAD2nYj
	IigP2/THJOX6/F5zLSR0=; b=o63pdY2EL1caT1MjWclWkHRemvCWa90CvANhWsVMQ4G169g44V
	fPHqedg65lOjP++VTSXPbxxD19XA6RzjCdCA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261203; d=teuscher.swiss; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1796588300; bh=PM1VB/cGs1JMsSe0uAD2nYj
	IigP2/THJOX6/F5zLSR0=; b=QefUI/4VEDoeSCQDxKGKafrEicSJipNjLXmDUoiy6dYjf79dDQ
	Ut2WgvheFhfCMTQbfyU/viVBbqYEutvGTRiTR/1GvBDyX7dUq8eV7cfNfVy1XeQScGc7jsDtOSE
	LM9ijTJJ3EU+QCsdSn4r+0/zl+5vmakliTCORAeUwCvsyyRqZV/AOagsyvw5EjAqzx4zirtngo6
	mHv9tCweXO59Uvnpv9dmygldX03i3sTT1s1KR81vDxNpSi8P0VrPzsu+YCa9dCb+/jaDcJf6phe
	0/ZxyOb+ghaP/maYXN9KG17n1sSMDbmg1LRMd9CYwY4QiZJLPAMPklM7qBDuP6otIJA==;
Message-Instance: m=1; h=sha256:gJcxkx3TblfN2SJ/fex2N2V2rDs4n+iLK0YFsVlE
	cQU=:9ohlsiSlKjAGE4fds4DSjhBY2MYxAiE75ty900+70n0=;
DKIM2-Signature: i=1; m=1; t=1796588300; d=teuscher.swiss; mf=PG1pY2hhZWxA
	dGV1c2NoZXIuc3dpc3M+; rt=PGJlbnRpc3NAa2VybmVsLm9yZz4=,PGppa29zQGtlcm5lbC5v
	cmc+,PG1pY2hhZWwudGV1c2NoZXJAbGludXguY29tPg==,PGxpbnV4LWlucHV0QHZnZXIua2Vy
	bmVsLm9yZz4=; s=v2-mldsa44-20261203:mldsa44:7eouRnPiBxSNGR0bZVySkPDv1CrZ
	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
	Aw8TGSc+VW97vMHU2N3t+gAAABYqPU0=;
From: Michael Teuscher <michael@teuscher.swiss>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	Michael Teuscher <michael.teuscher@linux.com>
Subject: [PATCH] HID: steelseries: Add battery support for Arctis Nova Pro Wireless
Date: Sun,  6 Dec 2026 21:18:14 +0100
Message-ID: <20261206201814.1777965-1-michael@teuscher.swiss>
X-Mailer: git-send-email 2.56.0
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

From: Michael Teuscher <michael.teuscher@linux.com>

Linux currently lacks headset battery reporting for the Arctis Nova Pro
Wireless base station (1038:12e0).

Query interface 4 with the 0x06 0xb0 output report and expose the
headset's battery level and charging state through the existing Arctis
power supply support. Scale valid levels from 0-8 to a percentage and
ignore the level while the headset is disconnected.

Signed-off-by: Michael Teuscher <michael.teuscher@linux.com>
---
Tested charging, discharging, headset power cycling, USB replug, and
battery display in GNOME on Linux 7.3.4.

 drivers/hid/hid-ids.h                |  1 +
 drivers/hid/hid-quirks.c             |  2 ++
 drivers/hid/hid-steelseries-arctis.c | 31 ++++++++++++++++++++++++++++
 3 files changed, 34 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index f84166707..8d6ecf6c8 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -1459,6 +1459,7 @@
 #define USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_7_X_GEN2	0x2258
 #define USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_7_X_GEN2_2	0x229e
 #define USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_7_X_GEN2_3	0x22ad
+#define USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_PRO_WIRELESS	0x12e0
 #define USB_DEVICE_ID_STEELSERIES_ARCTIS_PRO_WIRELESS	0x1290
 #define USB_DEVICE_ID_STEELSERIES_MSI_KLC   0x1122
 #define USB_DEVICE_ID_STEELSERIES_MSI_ALC   0x1161
diff --git a/drivers/hid/hid-quirks.c b/drivers/hid/hid-quirks.c
index b4de1a6de..8f7e15ca4 100644
--- a/drivers/hid/hid-quirks.c
+++ b/drivers/hid/hid-quirks.c
@@ -781,6 +781,8 @@ static const struct hid_device_id hid_have_special_driver[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES, USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_7_X_GEN2) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES, USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_7_X_GEN2_2) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES, USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_7_X_GEN2_3) },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
+			 USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_PRO_WIRELESS) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES, USB_DEVICE_ID_STEELSERIES_ARCTIS_PRO_WIRELESS) },
 #endif
 #if IS_ENABLED(CONFIG_HID_SUNPLUS)
diff --git a/drivers/hid/hid-steelseries-arctis.c b/drivers/hid/hid-steelseries-arctis.c
index aa5123427..896267503 100644
--- a/drivers/hid/hid-steelseries-arctis.c
+++ b/drivers/hid/hid-steelseries-arctis.c
@@ -148,6 +148,13 @@ static int steelseries_arctis_pro_wireless_request_status(struct hid_device *hde
 	return steelseries_send_output_report(hdev, battery, sizeof(battery));
 }
 
+static int steelseries_nova_pro_wireless_request_status(struct hid_device *hdev)
+{
+	const u8 data[64] = { 0x06, 0xb0 };
+
+	return steelseries_send_output_report(hdev, data, sizeof(data));
+}
+
 /*
  * Headset battery helpers
  */
@@ -300,6 +307,20 @@ static void steelseries_arctis_pro_wireless_parse_status(struct steelseries_devi
 	}
 }
 
+static void
+steelseries_nova_pro_wireless_parse_status(struct steelseries_device *sd,
+					   u8 *data, int size)
+{
+	if (size < 16 || data[0] != 0x06 || data[1] != 0xb0)
+		return;
+
+	/* Headset status is 0x02 on USB charging and 0x08 on battery. */
+	sd->battery_charging = data[15] == 0x02;
+	sd->headset_connected = sd->battery_charging || data[15] == 0x08;
+	if (sd->headset_connected && data[6] <= 8)
+		sd->battery_capacity = steelseries_map_capacity(data[6], 0, 8);
+}
+
 /*
  * Device info definitions
  */
@@ -348,6 +369,13 @@ static const struct steelseries_device_info arctis_pro_wireless_info = {
 	.parse_status = steelseries_arctis_pro_wireless_parse_status,
 };
 
+static const struct steelseries_device_info arctis_nova_pro_wireless_info = {
+	.sync_interface = 4,
+	.capabilities = SS_CAP_BATTERY,
+	.request_status = steelseries_nova_pro_wireless_request_status,
+	.parse_status = steelseries_nova_pro_wireless_parse_status,
+};
+
 /*
  * Headset wireless status and battery infrastructure
  */
@@ -794,6 +822,9 @@ static const struct hid_device_id steelseries_arctis_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
 			 USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_7_X_GEN2_3),
 	  .driver_data = (unsigned long)&arctis_nova_info },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
+			 USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_PRO_WIRELESS),
+	  .driver_data = (unsigned long)&arctis_nova_pro_wireless_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
 			 USB_DEVICE_ID_STEELSERIES_ARCTIS_PRO_WIRELESS),
 	  .driver_data = (unsigned long)&arctis_pro_wireless_info },

base-commit: 47d0d5ce3cfca63a04eabcbeef7086d06240ff97
-- 
2.56.0

