Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236492;
	b=r0pDSiGVzjvwzlbfHB35oZcHR9r/U5oIxknbkV8cuoiwH1drSvxK0UjEK24QVuC2ypuX
	 aI7pUG9eE0LjvBqv6cTgNuVZztBIHw21thZc5c5vKfCZTi0oUnGmnaLlGez3M70Iy/AMc
	 qBBmiFlfHNDsRaxRVEKtdJ3GJeFqL2VUp54HkWZjXY24gj8iDV0PoRUr30P8pK7Hed7N1
	 rvROnfE3ZeNnu0ZfrEufPm9mesjWy/lQ1gdstCXaSEqxXX/pX6vOTuR/7ZIb+qRtvRvoy
	 nZJblWcErsNy5HNdr4ps4Ds3JNLLqxsihdsulwB7JsUDRVJsqWG1SLqpImG3O8tRLmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236492;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=aC060hw/xILixRChv+XpgQLlifQijTt2WbusaIDZDOQ=;
	b=UvBPVOeUVbFZ6qkLYmy/dZDpEj4m8lkelCKWVPzc5qfiizgz9SvTDIBSs29wcyNrVSg0
	 yfaW+Z4iGsJHNzuz1dsjcpEhvi+toBofMZNweYyVTwwEqFxbZ7qFtK+oT6JdmdcBQjkJw
	 audQR1pCeWsPZf2Fbqbja686ZE+feILpZv86qYKhbQ54L0mb96S1wzJrfnM3F3i1s889R
	 a+v0/hkeuj9ZCvQGj3RY3Z398CWEVUaOswnSI9DGChyBW7PGygQUOd3ZxAhzMCHd29FAG
	 hp3ntn/hO4XJD282T26oyTvXd1bFHdZsqYUSgmuTvquXAur/Q24tEriDDwFeWA3gNMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=NBfQ1W1i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE81606A68F;
	Wed,  2 Dec 2026 18:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CE81606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=NBfQ1W1i
ARC-Seal: i=1; a=rsa-sha256; t=1796236433; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=j9fL23tLsFQwk3dsOBwzBRAOkrto1FiUj3+1VRSpJ0zNijl+smCjxZaxDgl/6DRmifss3Ngpf+S7rs4oklwiokP9PdrCKmeaWQbii9Sq5nlfhLhkKIW3U42/zkdL3qUrWT/cqyW2RiQvIMUVETpu5YeTGqcSu7sTV7LrzCgDgVY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796236433; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=aC060hw/xILixRChv+XpgQLlifQijTt2WbusaIDZDOQ=; 
	b=Oi+dXyJ33/ncA8EdxFQzcfIqymbjpsn3vVRZb4f4lwhWFz9+c7C+7DQCTzZqd4EW6VQbMX1aHUxyNWQ7fJC/cllsy6wdgQbB9ZxPzo4NnYJAw+4QBK62utj95vUtDrKnrnhsNud4oTiVPIz3lrAJn/8zDyU+Rj6HlbsI2zpEa+Q=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=NBfQ1W1iuQHAVAVTNSC03z1JJFEGWfiLtMEHu+QzrIgWKXvWd0XBkmLBWUot+99IguQoywAX/yMfrqR9lkGHKMGr34GtVqZRSQJ/OYyPCS/xGtvXaQGVRMuartut/gTWvAk+l3F4PSaKY+mOMO2XhYCNTcC4+nOJqW2AImCXzd1qk2zRwTq/IVdzwSDYaSdE0Lvm+1U4zw+I+CdTYPuFAHz/gjMCkitYn/vuHX1wxCjq7E+rkBHjwSmllzghTkHU6aYrru/i5sCZPuy0/jHZxQq4TOdbUqn22KKNhWBnL+ObPV/2wUFU+92c+lx9Zo1KoXlxc5oDNsDjnwd3fMEiTQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=aC060hw/xILixRChv+XpgQLlifQijTt2WbusaIDZDOQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 17962364306688.529239129766324;
	Wed, 2 Dec 2026 10:33:50 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Thu, 03 Dec 2026 02:33:18 +0800
Subject: [PATCH v6 02/13] HID: haptic: Fix use-after-free when draining
 workqueue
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
Message-Id: <20261203-hid-haptic-kmod-v6-2-95a1273b9e40@rong.moe>
References: <20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe>
In-Reply-To: <20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Aaron Erhardt <aer@tuxedocomputers.com>, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Rong Zhang <i@rong.moe>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

The haptic->wq is destroyed after freeing effects and their report
buffers, which is too late. If any work is still pending or running
before the workqueue destruction, haptic_work_handler() will access the
just-freed contents, causing a use-after-free.

Fix it by destroying the workqueue before freeing haptic resources. The
allocation sequence is also adjusted to the reverse.

Since the workqueue allocation is anyway touched, also drop the prefix
constant by integrating it into the fmt string. The workqueue's name now
also uses the input device's kobject name instead of the HID devices's
descriptor name, as the former is unique and much shorter while the
latter is prone to name collision and WQ_NAME_LEN warning.

Also call __clear_bit(EV_FF, dev->evbit) in the bail-out path to match
the behavior of input_ff_destroy().

Fixes: 344ff3584957 ("HID: haptic: initialize haptic device")
Cc: stable@vger.kernel.org
Signed-off-by: Rong Zhang <i@rong.moe>
---
Changes in v6:
- Name the workqueue with the input device's kobject name to fix name
  collision and WQ_NAME_LEN warning
  - This can be triggered by the Logitech Bolt Receiver once the
    following changes are applied
---
 drivers/hid/hid-haptic.c | 30 ++++++++++++++++--------------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index c20c14bdb3e8..503d332a14f8 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -382,6 +382,9 @@ static void hid_haptic_destroy(struct ff_device *ff)
 	struct hid_haptic_device *haptic = ff->private;
 	int r;
 
+	destroy_workqueue(haptic->wq);
+	haptic->wq = NULL;
+
 	kfree(haptic->stop_effect.report_buf);
 	haptic->stop_effect.report_buf = NULL;
 
@@ -392,9 +395,6 @@ static void hid_haptic_destroy(struct ff_device *ff)
 	}
 	haptic->effect = NULL;
 
-	destroy_workqueue(haptic->wq);
-	haptic->wq = NULL;
-
 	kfree(haptic->duration_map);
 	haptic->duration_map = NULL;
 
@@ -411,7 +411,6 @@ int hid_haptic_init(struct hid_device *hdev,
 	struct ff_haptic_effect stop_effect = {
 		.hid_usage = HID_HP_WAVEFORMSTOP & HID_USAGE,
 	};
-	const char *prefix = "hid-haptic";
 
 	haptic->hdev = hdev;
 	haptic->max_waveform_id = max(2u, haptic->max_waveform_id);
@@ -446,15 +445,11 @@ int hid_haptic_init(struct hid_device *hdev,
 	haptic->manual_trigger_report_len =
 		hid_report_len(haptic->manual_trigger_report);
 	mutex_init(&haptic->manual_trigger_mutex);
-	haptic->wq = alloc_ordered_workqueue("%s %s", 0, prefix, hdev->name);
-	if (!haptic->wq) {
-		ret = -ENOMEM;
-		goto duration_map;
-	}
+
 	haptic->effect = kzalloc_objs(struct hid_haptic_effect, FF_MAX_EFFECTS);
 	if (!haptic->effect) {
 		ret = -ENOMEM;
-		goto output_queue;
+		goto duration_map;
 	}
 	for (r = 0; r < FF_MAX_EFFECTS; r++) {
 		haptic->effect[r].report_buf =
@@ -483,12 +478,18 @@ int hid_haptic_init(struct hid_device *hdev,
 	fill_effect_buf(haptic, &stop_effect, &haptic->stop_effect,
 			HID_HAPTIC_ORDINAL_WAVEFORMSTOP);
 
+	haptic->wq = alloc_ordered_workqueue("hid-haptic %s", 0, dev_name(&dev->dev));
+	if (!haptic->wq) {
+		ret = -ENOMEM;
+		goto stop_buffer_free;
+	}
+
 	input_set_capability(dev, EV_FF, FF_HAPTIC);
 
 	ret = input_ff_create(dev, FF_MAX_EFFECTS);
 	if (ret) {
 		dev_err(&hdev->dev, "Failed to create ff device.\n");
-		goto stop_buffer_free;
+		goto reset_evbit;
 	}
 
 	ff = dev->ff;
@@ -499,6 +500,10 @@ int hid_haptic_init(struct hid_device *hdev,
 	ff->destroy = hid_haptic_destroy;
 	return 0;
 
+reset_evbit:
+	__clear_bit(EV_FF, dev->evbit);
+	destroy_workqueue(haptic->wq);
+	haptic->wq = NULL;
 stop_buffer_free:
 	kfree(haptic->stop_effect.report_buf);
 	haptic->stop_effect.report_buf = NULL;
@@ -507,9 +512,6 @@ int hid_haptic_init(struct hid_device *hdev,
 		kfree(haptic->effect[r].report_buf);
 	kfree(haptic->effect);
 	haptic->effect = NULL;
-output_queue:
-	destroy_workqueue(haptic->wq);
-	haptic->wq = NULL;
 duration_map:
 	kfree(haptic->duration_map);
 	haptic->duration_map = NULL;

-- 
2.55.0

