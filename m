Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925894;
	b=ihYvHefV6y/Fu0spwZa+bvDBppsOzITDT77NGcaeNgdlgxwv7VqmrMEyY4EJ372XdV5u
	 9X/QK5fdVyQw6JrqeBfp5oEPtWrm/IRSCfUeh2+S9m36tj0F899H1iW0yPuYQBP/1llha
	 s7/RkOwhu6+6/QQ/08XbVgb7ESuxjpilEryTus7wDPbtl67vXwRz+8w6Z6Fxd2/9gK382
	 wpEjgbH88QHiqXlYs/smOoCzsSKFm5/KJFSp2FpzFfCTLyv6zoFqpqSltUl7DPL6Qctwb
	 CqC6ldY3oBcYJZ36CD1HTugwuYSdZzIx+1UKgr+/mGMFhQWpaT5LcDC3CHDdi1MHYKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925894;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=clSssGk4O/MZ7QQTzzmYaLpI01BKrtiMz7jnxfeoMsU=;
	b=B3Mtp49pLfQzMQg2p4AbVXv0LNBpNrwAfs06h5BAO2+rujk/T3l1uSUPj2K8wMyHd7en
	 QJDVKu3jgXJ1m7+V48bglPK+smlVJ0WQfE3JJ2N1dk1A8vEXYLjxm9Fr43AsgJT25OUet
	 shCzGMUSa5ZACh4YIBADbkXQW6ckgbuOYzIExAc5IRH+XarjRvojR257sASwZO9aEIQrg
	 CPcRWpKJnhZpaNHgn4danIAoErKDIiAbt/LsacQLMGQNVnCkVSA+NIpU7tQm4tF9/XWbN
	 +kYUEXqREDqrEXmExQaclIe6rznN2H4yLR8OACNeYxi2z7urCN9xi2sr+bsyvzSHN4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=oJPVVXWp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69BA1606A31A;
	Thu, 10 Dec 2026 18:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69BA1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=oJPVVXWp
ARC-Seal: i=1; a=rsa-sha256; t=1796925841; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=PzZVOI/O1gnr/zXATyCEuyw9hfnZMoWqpoHt2Dv/+47Tr2j06ldcqNPzD1GnYV0eU2FTCXAyX2FGKYAgiyUFcR9ohGwiA90QUjA5ogUUuiHcBeXe+Pbd40MUHjoArBn68sQqicUk6ZwLmVypAlAsXtHTUbTePVVcYwA6ruDv094=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796925841; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=clSssGk4O/MZ7QQTzzmYaLpI01BKrtiMz7jnxfeoMsU=; 
	b=a6GAyzIjjHho3Ssvdjw4qEVDTjt7mrN3h41y40pvrmpLbeFjzemGSsDAAT3gxbxYdpZuMk98q/FIa+ISihbneH/9KzugiigkfnGswN8JA7NzY+4DVGCGKOi57e97kIkHsi3d6zdykKIQbsS3gIN5n6CWhgxUztKCX7Mked3Sm8Y=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=oJPVVXWp9x4HkRy/4/7JHA04/Pa9O0YxhgAZWQzZboUsnt6+hXPxKWUQBzfL7OPUGHy2i0irhacWtJsRfN+bV3cN06nyumBBQSaP1pVg0BaWXRr8m209gCuz5RHOkawUks+DGVUB4qH/5UtiOSmmFzNVizAtXlKr4KfF8mMwNfDhkmlzDQge35dZobMC0lG7DGwm9mG/BWwuApcJ9EOrFG8Of9Paojd6PAZNZkQo9IAQYczjvJXpZdoTPPUI/hz59M1cEmu/48IdfjTW+RM1OWae7kLxxGqUNlSG7krO5/Mh/F8tTesp6UDRjg3lz2NvO7jGUdCUMNORU2/UETmh3A==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=clSssGk4O/MZ7QQTzzmYaLpI01BKrtiMz7jnxfeoMsU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796925832180465.58215706438875;
	Thu, 10 Dec 2026 10:03:52 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Fri, 11 Dec 2026 02:01:14 +0800
Subject: [PATCH v8 04/15] HID: haptic: Fix use-after-free when draining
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
Message-Id: <20261211-hid-haptic-kmod-v8-4-5cdd4ade6c42@rong.moe>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
In-Reply-To: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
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
 drivers/hid/hid-haptic.c | 31 +++++++++++++++++--------------
 1 file changed, 17 insertions(+), 14 deletions(-)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index c20c14bdb3e8..175859e13bf9 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -5,6 +5,7 @@
  *  Copyright (c) 2021 Angela Czubak <acz@semihalf.com>
  */
 
+#include <linux/device.h>
 #include <linux/input/mt.h>
 #include <linux/module.h>
 
@@ -382,6 +383,9 @@ static void hid_haptic_destroy(struct ff_device *ff)
 	struct hid_haptic_device *haptic = ff->private;
 	int r;
 
+	destroy_workqueue(haptic->wq);
+	haptic->wq = NULL;
+
 	kfree(haptic->stop_effect.report_buf);
 	haptic->stop_effect.report_buf = NULL;
 
@@ -392,9 +396,6 @@ static void hid_haptic_destroy(struct ff_device *ff)
 	}
 	haptic->effect = NULL;
 
-	destroy_workqueue(haptic->wq);
-	haptic->wq = NULL;
-
 	kfree(haptic->duration_map);
 	haptic->duration_map = NULL;
 
@@ -411,7 +412,6 @@ int hid_haptic_init(struct hid_device *hdev,
 	struct ff_haptic_effect stop_effect = {
 		.hid_usage = HID_HP_WAVEFORMSTOP & HID_USAGE,
 	};
-	const char *prefix = "hid-haptic";
 
 	haptic->hdev = hdev;
 	haptic->max_waveform_id = max(2u, haptic->max_waveform_id);
@@ -446,15 +446,11 @@ int hid_haptic_init(struct hid_device *hdev,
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
@@ -483,12 +479,18 @@ int hid_haptic_init(struct hid_device *hdev,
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
@@ -499,6 +501,10 @@ int hid_haptic_init(struct hid_device *hdev,
 	ff->destroy = hid_haptic_destroy;
 	return 0;
 
+reset_evbit:
+	__clear_bit(EV_FF, dev->evbit);
+	destroy_workqueue(haptic->wq);
+	haptic->wq = NULL;
 stop_buffer_free:
 	kfree(haptic->stop_effect.report_buf);
 	haptic->stop_effect.report_buf = NULL;
@@ -507,9 +513,6 @@ int hid_haptic_init(struct hid_device *hdev,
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

