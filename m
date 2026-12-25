Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166316;
	b=gJqB+7PpnF41GHmhDzUna3BrBcl5UPngnSPUhd8Tz0VYtcWKYLG8Llfu8hs/G/GewusD
	 JYIaFreEvJ0NPO3SvDbeMuuzSJfqFE0v3US0M5aWAzQfnvAOAm95S8Bf/kjg3b6m9aRDm
	 6DC1B8yx73844Y3fYrv+JGCe8IC6Kj/63XDEVbNHXJ1ECNTxeLdpnVRMiPN7E2jar5yVl
	 co110P0Q5nO8/dtwC6UXVqfFpfNKUYBxrd0vfOu/qWhWLqczk3E5mhXuxKmuZbAL2s6nv
	 h7WCJ3PKQWNWFzlj5VLgvkVYyhjJqghca/HT7FaYUJs1mY845LEzuz9EGTk3eSLeDkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=DV5fysltVxlAyVchoqla1ml63a0B41ccAE0L9W1qJts=;
	b=V6Q0+AEizKA8EoKkYOOojloEywtcu5rcotdjk9FATC4iIRFAMGpnToxtRJH9qrHPcXKt
	 VXKcYwWXZ53EUrle2SvfyjAZ1y4aAzmnV3KmXej1TmeaHRIZwkBKtH+MFSFdl+HKtqkt9
	 mPqvgG+cxZ4lvUBlWub61yGtqDrolXDhs7uVlaBD0VgDpykHH4WDdrA7rLEDL6t+NcLP1
	 BbguH+zJAyD7HogyB4D1CUnYNUWaUYyEaKic99yvaLF9uFq9pN23I5jn0wInD0LFkS3hW
	 1TSY7buEX3Wu2K+DNNJ5CduPT1MWnrbv/LVgMJ07By0tBT373ILjiXNGeiaJprYrfxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GiRGNrOp;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D14606A31F
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 02:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5D14606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GiRGNrOp
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so23584845e9.2
        for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 18:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166314; x=1798771114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DV5fysltVxlAyVchoqla1ml63a0B41ccAE0L9W1qJts=;
        b=GiRGNrOpArM5Fffhu2hRD4cjewb5TgtgCamtnelPeTENW6eV/wo4gjZXs5HTwP0jQt
         wC7WOXgBWAPhyzbhU939tXyUMYabx2NSBg8IjjygK0MasVpNbL0acBPdshPuKzNZgBdx
         LH9fbH5pOuRL+4zMfDC2Obn5bLJVnwJcL26owzzXMdClnb+qW2fFazNYqA6hS6mUGpeF
         /4j46K36OIHssrYiObyDeTeEwNn0/2eU0i7UdXWnLCdKVQMKDUk6M0RbXLVIOcZEChHF
         CU9vOVe7e5PxicMqKNImR4LsJOHg+yIIoDBnV92T7JLPe2Pwh1fXvHiwD90PkI9HuxBX
         cjRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166314; x=1798771114;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DV5fysltVxlAyVchoqla1ml63a0B41ccAE0L9W1qJts=;
        b=J0qCZpqe37LZ72Pt7ufjZf+5eVa99nW2Ssg6pyFRCDkLgAVEYYVEl7cDUUNwkylc35
         mwk91/CoYRIC5TgLacanMkTBQChSixoPiHKa3sYp+acRcG0/ibsHRd5UhOUZ/bzo84QW
         XK6y3gDQRHxkCtg7MQ5uqlUFwKGfp4inouUSHYa58X1fB0mbUvqRADuaekhvilumcoSi
         O/olbTzrCvja1Of2B4MU6Ndm2+4R1Vn/iCuwP8sEZvBfOIub/F1WhgPUYCbTDA2EqdBF
         ZBJ4eBbVp6XeDWCui/z6FmsuFHtsq8oQzynMbY283xpjxxQpS1ocr/bcnnkohtxK5Dbz
         Vj3g==
X-Gm-Message-State: AB4q+uHOJwr99ZLJCqU0DDEs2V7ixQwdeXWZ+cri4ntII5bjmvbQKGP9
	TxTAPcERXRxr/g9jbb8hLuu6GOMCO/lG3AZO+CcZY4Gr3EAusV1vA3LA
X-Gm-Gg: AZFdTZcmmbjCCgRetidRkFX5TDz0nOXot8zWcF8dHKVRi3fUbbR7bXdJ/6VbreZuMuR
	34mNDVzPGR3p0S+VnYdoPGdAlaXvRL7kAAAIrAlCBz0JHqi/p0XusyfczLpew5Fy0OSfe8OtxpI
	8IQOMRVVS2IZcVfMVQLh3LdNmwpX4iCSSuj71APDAr4DiIrfP47IoWvESPzumF7uD4byD2SVx6J
	oy/i81v6vkYD1bcmJgyS76fGpoGgouGtUV0RA7bqhj1o5lWc21AV68wXeEtlKBhWaBR1/pAIKxQ
	5fPEEmv5HeOqjrwNlq9cdbWyZI3c5BpyReei1g3Tyx4lAGjgLKw893Q7GE/0pKvB0LVfLFJx+pS
	SrEALoud4JiCekQkuMtNMa+/BWvSbhH2cHbrDI768jWqIOxnvXGGjcwGoDrNqMQUtRcKFHO8yel
	4ILOFyO/dKwH71Y7hROYzww26dD9ggDHeKOe1+tjuw1UdfI9wxLQ8Z9T1D0RYqP3GSxbWNExjnP
	uFNNfX6q2PpWHEq3nyq8XqzBv81oo8IAWmgbKBA0LGjUfuL0Mx+HGIgxiArIWz82uYg2wJ7hxNE
	Zoyoom2MR0/RKy8Cw1RROtUa2LC9J5yiAhssMeA+8Rs96i3mfsN731zRT2RDsgRpQ2utHzmtKH0
	OIgCYR95VqovSlxE=
X-Received: by 2002:a05:600c:a00e:b0:4bd:98d7:bc3e with SMTP id 5b1f17b1804b1-4bdcf8b222bmr202877335e9.24.1798166314038;
        Thu, 24 Dec 2026 18:38:34 -0800 (PST)
Received: from eray-kasa.bbrouter ([212.175.193.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm14756445f8f.35.2026.12.24.18.38.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:38:33 -0800 (PST)
From: Ahmet Eray Karadag <eraykrdg1@gmail.com>
To: sofia@schn.dev,
	jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ahmet Eray Karadag <eraykrdg1@gmail.com>
Subject: [PATCH] HID: hp: Report mic mute button on HyperX Cloud III Wireless
Date: Fri, 25 Dec 2026 05:37:27 +0300
Message-ID: <20261225023726.105514-2-eraykrdg1@gmail.com>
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

The mic mute button on the HyperX Cloud III Wireless mutes the microphone
in hardware. The headset reports the new state in a vendor defined report,
which the driver ignores, so userspace never learns that the microphone is
muted.

Handle this report and emit KEY_MICMUTE. Userspace treats the key as a
toggle, so only send it when the reported state changes. The headset
unmutes when it is powered off and the dongle reports that as well, so
the state stays in sync across power cycles. This follows what hid-hyperx
does for the QuadCast 2.

The state is not known at probe time. If the headset is already muted
when the driver binds, this is not reported until the state changes.

Tested with evtest in QEMU using USB passthrough, and on Ubuntu 24.04
with the driver built as a module for its 6.8 kernel, where the desktop
microphone indicator follows the button.

Signed-off-by: Ahmet Eray Karadag <eraykrdg1@gmail.com>
---
 drivers/hid/hid-hp.c | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
index 723e4bbf9f29..a99c015334ae 100644
--- a/drivers/hid/hid-hp.c
+++ b/drivers/hid/hid-hp.c
@@ -8,6 +8,7 @@
  */
 
 #include <linux/hid.h>
+#include <linux/input.h>
 #include <linux/module.h>
 #include <linux/power_supply.h>
 #include <linux/slab.h>
@@ -27,6 +28,7 @@
 #define HYPERX_CMD_GET_BATTERY 0x89
 #define HYPERX_CMD_GET_CHARGING 0x8A
 
+#define HYPERX_RESP_MUTE 0x0A
 #define HYPERX_RESP_CONNECTED 0x0B
 #define HYPERX_RESP_CHARGING 0x0C
 #define HYPERX_RESP_BATTERY 0x0D
@@ -37,6 +39,8 @@ struct hp_headset_device {
 	struct hid_device *hdev;
 	struct power_supply *battery;
 	struct power_supply_desc battery_desc;
+	struct input_dev *input;
+	bool muted;
 
 	/* Protects battery, battery_level, is_charging, and is_connected */
 	spinlock_t lock;
@@ -264,6 +268,23 @@ hp_headset_parse_connected_event(struct hp_headset_device *drvdata, u8 *data)
 		schedule_work(&drvdata->battery_work);
 }
 
+static void
+hp_headset_parse_mute_event(struct hp_headset_device *drvdata, u8 *data)
+{
+	bool muted = data[2];
+
+	if (!(drvdata->hdev->claimed & HID_CLAIMED_INPUT) || !drvdata->input)
+		return;
+	if (muted == drvdata->muted)
+		return;
+
+	drvdata->muted = muted;
+	input_report_key(drvdata->input, KEY_MICMUTE, 1);
+	input_sync(drvdata->input);
+	input_report_key(drvdata->input, KEY_MICMUTE, 0);
+	input_sync(drvdata->input);
+}
+
 static int hp_probe(struct hid_device *hdev, const struct hid_device_id *id)
 {
 	struct hp_headset_device *drvdata;
@@ -335,6 +356,16 @@ static int hp_probe(struct hid_device *hdev, const struct hid_device_id *id)
 	return ret;
 }
 
+static int hp_input_configured(struct hid_device *hdev, struct hid_input *hi)
+{
+	struct hp_headset_device *drvdata = hid_get_drvdata(hdev);
+
+	drvdata->input = hi->input;
+	input_set_capability(drvdata->input, EV_KEY, KEY_MICMUTE);
+
+	return 0;
+}
+
 static int hp_raw_event(struct hid_device *hdev, struct hid_report *report, u8 *data, int size)
 {
 	struct hp_headset_device *drvdata = hid_get_drvdata(hdev);
@@ -358,6 +389,10 @@ static int hp_raw_event(struct hid_device *hdev, struct hid_report *report, u8 *
 		hp_headset_parse_charging_event(drvdata, data);
 		break;
 
+	case HYPERX_RESP_MUTE:
+		hp_headset_parse_mute_event(drvdata, data);
+		break;
+
 	default:
 		break;
 	}
@@ -398,6 +433,7 @@ static struct hid_driver hp_driver = {
 	.id_table = hp_devices,
 	.probe = hp_probe,
 	.raw_event = hp_raw_event,
+	.input_configured = hp_input_configured,
 	.remove = hp_remove,
 };
 module_hid_driver(hp_driver);

base-commit: cdda4107e5276348857a885a37ae9286d8cd97fc
-- 
2.43.0

