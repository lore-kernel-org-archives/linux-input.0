Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549194;
	b=rYYiVdyEcwm5ppCBegEx2cSyjqYXRUg928GvWQ3kbjfD75N9YQFh9pQhgI2VCtBUEpub
	 t7CgA1Et1JKN4gRI4n1VqWW3w+HiVCKVU8pfHcVIINxLZ5mp8F1VRRtRYf9wSGq+ZG8eO
	 AuLLOOv4SS2CiK6Tobujp2l1X3WP4hqLvkCSMSsxrzspk+iAO6/2iCN9VBIYWFEa4FWPY
	 fm+c81VBgGJJD/hCnyRCC7AMsQW4IRp/6zP7ZFVgCaU9urJG5DLDBdDT95ckQvd8WmD4C
	 XnA5JiYVUxQrD87ar7qPIisIOxP0mVUagfXH1/1vsd6z8Ruzg5oZ4Q4kHpowL21ESoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549194;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BvWzb1J+vxh7xKEMLOHFrw53yxdwVQMUaCi1m/CckjA=;
	b=lJGtZEuCe9QXrKUbitqnfb7AYBRIPH7o6IkW73sw48OXyL6GPdokG14zlP1BcEDKrvii
	 YZXd0a6iexaVhjO1u3Lyh++v6KIy7l3OyBwNtLjRSMosIaU8fiIXjX4qtcJLkREeZoATP
	 hhX/uoCV5w9fbRmtlmibB74Nn+faKPwPnEDWN0lTm7AXRYB6ujPeCVjyuNvR9W/nk6rSP
	 jtEpRcg4fyUzUOuAdxXM2gsvW8RupdmOagKBr2fdraGaIy+Mzu2LFd7Nm9ASYv5DNtMxO
	 gQHkgBg6MIc48OwN0YQYMl54kZjLofIcdVafJX2CsmLjdAsGvU3VwyX6TRENr40LK6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqVlH2cg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D23EA606A684
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 12:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqVlH2cg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798549194;
	b=yd2mXnFjGn2eEkEv7HeeMicCYlLN15n/aeOQRdu0NGRi5O+aZLI9Ce7QbOYcKbnm0Cza
	 O/redN2vhq3OGSyEHTfepmsI+pMowHwt49WTs1mII8BlU+7ZrCWChQaq/7navNu5FhMu6
	 bvQEUz0PbZUcCbr6TU0vKKeWH3Ca9UrUGolNNS5xaaIwwzekkB1PzSwl+vj4Jc/hj0gCF
	 +4ff1I8w5rcp5G72JKWs8kaBdw2vTlbS8X7cHejiaKs4eYKexhw+lY8Ro/MeughDvVqmK
	 q3bo8ctBAFUSvNSRJ4DUpV7H36THbtsFH7gnywXxcl5S1uA4r+8KEeO1pMoGBXn2VTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549194;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BvWzb1J+vxh7xKEMLOHFrw53yxdwVQMUaCi1m/CckjA=;
	b=X7yGFu1M1ZBzoJNzAqBP8JCkvRr2DBgJtUoINojLVSyCtGS8cksLy7blzQOV4esFU8Oc
	 VhNaNtw3i+hlPDXQWgUBFOjxpGzkGrypNQFEApsFKS/197o50o034Ieyfr/P1cwa1ZE80
	 Ey6ztjwVpL5lPTAjbCfePTgMn1qa6UnsWa23jBAmlsaMQ4Qwgapo0E2KSnZ4rTdp5ylCI
	 px+0u4Hqympme//1WkJUPrkySQX3dUl61u84nJ3zzje3kATLJ+3nkxNyS8+SVtymoyQ9G
	 FVYb00HVgwk4LrM3oJGyEimnHa9KXprdmA5EKXkELQ6fKj6tw43dZMWoJBLpvra/sFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0491C1F000DA;
	Tue, 29 Dec 2026 12:59:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549194;
	bh=BvWzb1J+vxh7xKEMLOHFrw53yxdwVQMUaCi1m/CckjA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NqVlH2cgUHc5btyHqldYi6Ja1fkqT5GxsmNLSQBBA8HkELExkNCwkpYqCxnIumL3l
	 rJizqajUsNkbUT1zZYHv8+8VB6P5wbUs5E9sJKCoP8/DL8uCJ8oHywJhMYo2pMAiCQ
	 GGzfDSpTElN5xGHhU6pJACfeKxkPpdCW2pN/CcuZ61FNrzlDxY93xrRFA2h8ZhfzGp
	 4vylkjjTSa4ylfIKtW95vL9Ys95j3UUayIvqYo5wjMNMOTiP92pcraEEoydl5/P+a+
	 m0gwEUub0NLgq5+gXiBDBhBPUoiVBjLmbHrPLbOqu/+kTcgkWF08o46xexWpk/i8Ff
	 EPUJYZHzJFNUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 895FA586A5;
	Tue, 29 Dec 2026 12:59:53 +0000 (UTC)
From: Nomophobia via B4 Relay <devnull+contact.nomoworx.com@kernel.org>
Date: Tue, 29 Dec 2026 14:59:53 +0200
Subject: [PATCH v2 1/2] HID: logitech-headset: add the G325 LIGHTSPEED
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-logitech-g325-v2-1-789a06b9137f@nomoworx.com>
References: <20261229-logitech-g325-v2-0-789a06b9137f@nomoworx.com>
In-Reply-To: <20261229-logitech-g325-v2-0-789a06b9137f@nomoworx.com>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: =?utf-8?q?Filipe_La=C3=ADns?= <lains@riseup.net>, 
 =?utf-8?q?M=C3=A9ven_Car?= <meven@kde.org>, Michael Neys <michael@neys.be>, 
 linux-input@vger.kernel.org, Nomophobia <contact@nomoworx.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798549192; l=3773;
 i=contact@nomoworx.com; s=20261226; h=from:subject:message-id;
 bh=LSiGeAmUG4xgc5bD1mIVkMX+RqfrfSHAjgQKRR6uKg0=;
 b=jFdG6peDRBngupRUiTNcsknCxypiqj2eYu23TjvIExXM+hGXRGhlURvxopWyRNKndGAH1XtlI
 Fu3srCLYKomDZZz1SP/n4XE/y1tWbmCet8uy77JyqFh9Gqzr6z115ME
X-Developer-Key: i=contact@nomoworx.com; a=ed25519;
 pk=hQvTQc7WNSrJe3vY0txgvhr+orcqicepfVlWPN4L5S4=
X-Endpoint-Received: by B4 Relay for contact@nomoworx.com/20261226 with
 auth_id=1999
X-Original-From: Nomophobia <contact@nomoworx.com>
Reply-To: contact@nomoworx.com
Content-Transfer-Encoding: 7bit

From: Nomophobia <contact@nomoworx.com>

Add battery reporting support for the Logitech G325 LIGHTSPEED wireless
headset receiver (046d:0b21).

The G325 uses the same report 0x50 protocol at headset address 0x23 as
the PRO X3 LIGHTSPEED, with the battery feature at index 7. Captured
frames on physical hardware:

  request:     50 23 08 00 03 1a 00 03 00 07 0a
  discharging: 50 23 0b 00 03 10 00 06 00 07 0a 36 32 00
  charging:    50 23 0b 00 03 10 00 06 00 07 0a 36 32 02
  full:        50 23 0b 00 03 10 00 06 00 07 0a 64 64 03
  power off:   50 23 05 00 03 00 00 00
  power on:    50 23 05 00 03 00 00 01

Byte 11 (0x36 = 54%) reports the fine-grained 1% battery level and sits
at the same offset as on PRO X 2 and PRO X3, while byte 12 (0x32 = 50%)
is a stepped value.

Tested on physical Logitech G325 LIGHTSPEED hardware (046d:0b21) with
UPower and KDE Plasma.

Assisted-by: Antigravity:Gemini
Signed-off-by: Nomophobia <contact@nomoworx.com>
---
 drivers/hid/Kconfig                |  1 +
 drivers/hid/hid-ids.h              |  1 +
 drivers/hid/hid-logitech-headset.c | 15 +++++++++++++++
 3 files changed, 17 insertions(+)

diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
index eb69f2546..31855c825 100644
--- a/drivers/hid/Kconfig
+++ b/drivers/hid/Kconfig
@@ -701,6 +701,7 @@ config HID_LOGITECH_HEADSET
 	option.
 
 	Supported devices:
+	- G325 LIGHTSPEED
 	- PRO X 2 LIGHTSPEED
 	- PRO X3 LIGHTSPEED
 
diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index f629cb585..9929ebbbb 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -955,6 +955,7 @@
 #define USB_DEVICE_ID_LOGITECH_Z_10_SPK	0x0a07
 #define USB_DEVICE_ID_LOGITECH_AUDIOHUB 0x0a0e
 #define USB_DEVICE_ID_LOGITECH_PRO_X_2_LIGHTSPEED	0x0af7
+#define USB_DEVICE_ID_LOGITECH_G325_LIGHTSPEED		0x0b21
 #define USB_DEVICE_ID_LOGITECH_PRO_X3_LIGHTSPEED	0x0b45
 #define USB_DEVICE_ID_LOGITECH_T651	0xb00c
 #define USB_DEVICE_ID_LOGITECH_DINOVO_EDGE_KBD	0xb309
diff --git a/drivers/hid/hid-logitech-headset.c b/drivers/hid/hid-logitech-headset.c
index 6cc1cc820..6a52108b2 100644
--- a/drivers/hid/hid-logitech-headset.c
+++ b/drivers/hid/hid-logitech-headset.c
@@ -67,6 +67,11 @@ static const u8 logi_headset_pro_x3_request[] = {
 	0x50, 0x23, 0x08, 0x00, 0x03, 0x1a, 0x00, 0x03, 0x00, 0x05, 0x0a
 };
 
+/* Report 0x50, headset at address 0x23, battery feature at index 7. */
+static const u8 logi_headset_g325_request[] = {
+	0x50, 0x23, 0x08, 0x00, 0x03, 0x1a, 0x00, 0x03, 0x00, 0x07, 0x0a
+};
+
 /*
  * driver_data is an index into this table, not a pointer, because new_id in
  * sysfs can bind a device with any driver_data value. It starts at 1, so a
@@ -75,6 +80,7 @@ static const u8 logi_headset_pro_x3_request[] = {
 enum logi_headset_model_id {
 	LOGI_HEADSET_PRO_X_2 = 1,
 	LOGI_HEADSET_PRO_X3,
+	LOGI_HEADSET_G325,
 };
 
 static const struct logi_headset_model logi_headset_models[] = {
@@ -90,6 +96,12 @@ static const struct logi_headset_model logi_headset_models[] = {
 		.offset = 1,
 		.battery_tag = 0x05,
 	},
+	[LOGI_HEADSET_G325] = {
+		.request = logi_headset_g325_request,
+		.request_len = sizeof(logi_headset_g325_request),
+		.offset = 1,
+		.battery_tag = 0x07,
+	},
 };
 
 struct logi_headset {
@@ -353,6 +365,9 @@ static const struct hid_device_id logi_headset_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH,
 			 USB_DEVICE_ID_LOGITECH_PRO_X_2_LIGHTSPEED),
 	  .driver_data = LOGI_HEADSET_PRO_X_2 },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH,
+			 USB_DEVICE_ID_LOGITECH_G325_LIGHTSPEED),
+	  .driver_data = LOGI_HEADSET_G325 },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH,
 			 USB_DEVICE_ID_LOGITECH_PRO_X3_LIGHTSPEED),
 	  .driver_data = LOGI_HEADSET_PRO_X3 },

-- 
2.98.0


