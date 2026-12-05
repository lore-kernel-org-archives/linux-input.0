Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796496231;
	b=UpFI0HO7wuYivo8tHTx9NMzneig1v9Yf5obrnGLd8/zbndxpA0PZ/+6WAo+2zneGYg9F
	 E4zHth2wpbssTEXWZN6/SeZSbnJDG4MeYv0tBw7hO4mom/DYc6Khi+T/gjpf6JjZqZnQy
	 OkLYegaAjQE+XwJS9zgKin1bzeBuubF4oYwa+HyZfqmdzaG2RYdsxf+qfkCjyqO5HlwKW
	 k+PAhq8NxXKs1Ij6YBqDLmrIq0uHBXQRjdgoe/vcQvP4VHTy4LIOHj6bV/heG4qs7j9kk
	 7Ik3PBLMHHpxh3+uZHfSH13QGTAKtclV8jRiLlDRWB3y4XmzW4nLimNBxTMQS2QqaXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496231;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=u1JGNzh+DWtcOxRJ69IHpBEIthWt0mVttVXWj8PbPiY=;
	b=jHypO4WaKvFtVKU01Rn+bka99zrFkV4N8eSDdpH87C51YFGKgEqjmo9OhwCeULbBUnTe
	 CZBBEUQyFEO47VzN0eW2cpjRU1OvHRrCyIpcUidyVxkcwjEK41d0DXf9dn4KJ2WYYaLKp
	 ZRyjJDXxLor9j+HrFVvcA+JCVDJ0ZiBiqx0GsPWkXCezw4+Efnl5aXvx5nhlHKSvK3a+i
	 wB92NM2qjamIXkdhmSIr6xPCbzw2z/a57iZS3qAZJ3bpacI92qH5wlK4hokf4H0cQxby/
	 ldnwqJgiNSSgUqHj2V0dg0aWsxCYNo9pv4XSp54t61C0C/5hjQZ+Ebkdo+ftsDanZ0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=cXb4kB4C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2805606A69F;
	Sat,  5 Dec 2026 18:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2805606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=cXb4kB4C
ARC-Seal: i=1; a=rsa-sha256; t=1796496142; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=IUZyXECaamUDbLCtWpiU1qdF6RXqy7VJALfKLBTQasKcEX80sfJrhHUHJn/dieOV1BKZf27K91Fvq0wNiFKPH6Z2rHVlvFFtutgSfXboi3XFYbKm9+X3qsWgHsCmI6eGfCbsbH2zzKgPnmM+exsx/DEUqnv83syR359Wi8F6fi8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796496142; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=u1JGNzh+DWtcOxRJ69IHpBEIthWt0mVttVXWj8PbPiY=; 
	b=ILDbgY7tX8ZAfoIH2ujFcneyKWFi2/va7hM3+We7a+eKkIqxjZDOOI2uQFSlEd7TKQ+uJfmxT1eYfSH69lj9PEumu0/iIl8cXnNPkjM8UbwufdEJvHVZo6+jsBzmhwYXIrwkYopm3GmxivDEXr85IUTvt5aWdSA2/qwut01sP4w=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=cXb4kB4CVkI9es1esEOyOED7M9zeku3qRkV2NGQ0+4vmi2hP1xebSX0Jeo+sKmwJ8cpO5cKVzCieDvXDBQWJXzjmc011s3nLwSWzhTBhMdUR9xtBzPfyHhRpFuGvlEM1lp5Q1SyVPDefeSnJ0zJP2nD+N5yVQG6Tyd5aNFtNBpaRM/30Npx8J3/Ush45Q6bej5PDiYRsDlE+EuRKtj069pBNW8KeYPme5wCK84bqUaXCvMOt8QfyE3b7vJQUXthQ4Jq0kcJFZafc/hbOpael4U6H0d/N8pvRraop8FcfZ5XgT3gZ6RjlJ2Kvwvz810nnt10NEV0Aln+w4vhH0KtlyA==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=u1JGNzh+DWtcOxRJ69IHpBEIthWt0mVttVXWj8PbPiY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796496140660213.17891181128778;
	Sat, 5 Dec 2026 10:42:20 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Sun, 06 Dec 2026 02:41:56 +0800
Subject: [PATCH v7 07/13] HID: haptic: Adopt pr_fmt, dev_fmt and hid_*()
 printk helpers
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-hid-haptic-kmod-v7-7-3eea47035836@rong.moe>
References: <20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe>
In-Reply-To: <20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Aaron Erhardt <aer@tuxedocomputers.com>, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

Now that hid-haptic has been converted into a plugin and will support
all sorts of devices in the following changes, printing messages under
other HID driver's hood may be confusing.

Add pr_fmt and dev_fmt to help identify the source of printk messages.

Meanwhile, migrate from the tedious dev_*() printk helpers to tidier
hid_*() ones.

Signed-off-by: Rong Zhang <i@rong.moe>
---
 drivers/hid/hid-haptic.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index ab2366a58de4..bd2f72e94b12 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -5,6 +5,9 @@
  *  Copyright (c) 2021 Angela Czubak <acz@semihalf.com>
  */
 
+#define pr_fmt(fmt) "hid-haptic: " fmt
+#define dev_fmt pr_fmt
+
 #include <linux/err.h>
 #include <linux/input/mt.h>
 #include <linux/module.h>
@@ -18,8 +21,7 @@ static void __hid_haptic_feature_mapping(struct hid_device *hdev, struct hid_hap
 
 	if (usage->hid == HID_HP_AUTOTRIGGER) {
 		if (usage->usage_index >= field->report_count) {
-			dev_err(&hdev->dev,
-				"HID_HP_AUTOTRIGGER out of range\n");
+			hid_err(hdev, "HID_HP_AUTOTRIGGER out of range\n");
 			return;
 		}
 		haptic->auto_trigger_report = field->report;
@@ -418,7 +420,7 @@ static int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *ha
 	}
 
 	if (haptic->max_waveform_id != haptic->max_duration_id)
-		dev_warn(&hdev->dev,
+		hid_warn(hdev,
 			 "Haptic duration and waveform lists have different max id (%u and %u).\n",
 			 haptic->max_duration_id, haptic->max_waveform_id);
 
@@ -449,8 +451,7 @@ static int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *ha
 			hid_alloc_report_buf(haptic->manual_trigger_report,
 					     GFP_KERNEL);
 		if (!haptic->effect[r].report_buf) {
-			dev_err(&hdev->dev,
-				"Failed to allocate a buffer for an effect.\n");
+			hid_err(hdev, "Failed to allocate a buffer for an effect.\n");
 			ret = -ENOMEM;
 			goto buffer_free;
 		}
@@ -461,8 +462,7 @@ static int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *ha
 		hid_alloc_report_buf(haptic->manual_trigger_report,
 				     GFP_KERNEL);
 	if (!haptic->stop_effect.report_buf) {
-		dev_err(&hdev->dev,
-			"Failed to allocate a buffer for stop effect.\n");
+		hid_err(hdev, "Failed to allocate a buffer for stop effect.\n");
 		ret = -ENOMEM;
 		goto buffer_free;
 	}
@@ -481,7 +481,7 @@ static int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *ha
 
 	ret = input_ff_create(dev, FF_MAX_EFFECTS);
 	if (ret) {
-		dev_err(&hdev->dev, "Failed to create ff device.\n");
+		hid_err(hdev, "Failed to create ff device.\n");
 		goto reset_evbit;
 	}
 

-- 
2.55.0

