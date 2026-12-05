Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796496162;
	b=5JKi6NR91gClKyBcIloKzo3eljv418R5ULFfgZolylTT76/OlV5pVUMZNtRbnTkc+rbv
	 KebtPUprLsoej3z8kiIwDhWkRaZUk5SjXNHPKaQeDbpjv66JaxmZKH1BuIXOdcfx/2ENe
	 flhx5gDtrFNbDQDkY2bTeS1ZFouzAhn7yvrZHw1DBo2KvhSVJsgvIrIR/pKsqZZ8V6dBc
	 XXzXa0VeKxiDWbzOWsaE6PC+Hy8SHfqvdIeYZrP+wZqCrioVbVILztdcWx2TOFhQ45CLQ
	 gFnXrjbOxwtrk8A5K2Zw7s002MksLHtcYdB4StNg7jy3+cU31FD6uhZEHckBf6h0/wQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496162;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=aC060hw/xILixRChv+XpgQLlifQijTt2WbusaIDZDOQ=;
	b=ZNBrFDYp2aSQ3s5d9OaREMfjsXoXZUxt7UDK3v6cOvSnqfOPjtjhjQPpJnI5Ue4V9w1w
	 8Tgfj0cP5vJU3YFyKjBFZ1W8nQ5VVIpc/tNteVSlciBEbKMEcIpt3WvOQeTAdymFVVDtc
	 V+8eGiI/iuPOjUvu0WREk0U88GzNFtsg1YAM+JcXqaBaF8vVa+vdaF8TCSpf1woNfWNx+
	 P77DDPeQSpm0Ww6dbuDb+kK7BAI+laBvqvQ8D4gzXT3XIE2mS2D9UkoD9CYLeeHVJNYka
	 tW9GLKCYM3X/AVfY987xEEllYbyexzWKOPyl55ScY8M0+MfWaxLvtpKDX7dFkmHre6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=O916hvOb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC82606A31F;
	Sat,  5 Dec 2026 18:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CC82606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=O916hvOb
ARC-Seal: i=1; a=rsa-sha256; t=1796496126; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Wza0FKAKYHfY2Cr34R9ceUHXVwwqYVlE97XB2y669/qLKFX7G+AmUJinj3mOeEV5pIehz5c0WSiQ15/ver8l82NM76Yz1TJsq4RkDUcjQFL1MFNsAVvo2aHWACZYd3ohzcWg5+ZIfxV7g5ssZ2ctcT5Q7eyQmuPZJ+kNZ92ovUQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796496126; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=aC060hw/xILixRChv+XpgQLlifQijTt2WbusaIDZDOQ=; 
	b=PbTgS8QoW1il6loHu17sTlxs/RdGsaO3Q7aLOUyc/dQYsWg0FTkQQ/QORYVswIlLByC/TxM/uxGu2UhCerBpVCYTY0dndwh9g8PuDD1uRX/yVAoZtphHmZPmb5p5rnoZoWgNvm5Fkr5BkNhkRrh0ofzIQvPcYWadNjJzLc2jyFA=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=O916hvObDy6oTTmcXaOTEDO/QA1wwxkdtXxIVaP1eBV1VtFmdV/4t7dQjBn8RA1tXkYfSfytnZpz/H1aab8BMFZonwj1OX69xTBH5YkgxCw9iCd3PZgXxu4Q6AP7wyeEeGEDj7DHhfTSjaD3AohEIqkoIDA/VsRWtD3+BBbHsygjl1OYUTAD/atlvxbfpq2fuSrJBlRVfBI1d8UZcHGTHpChIBWMMMrG959IUr1S8ukMg0QZqKkmYGyYHFRKrx8ZePypARHyL9OL/hXnMR5RCiEbTJEwmDPUOjo8hIq0aWgBOSy3bN4y4et63gJ4eYTp6fagTKIPDb+qzAfhZ1diRQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=aC060hw/xILixRChv+XpgQLlifQijTt2WbusaIDZDOQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796496125132590.3292867803261;
	Sat, 5 Dec 2026 10:42:05 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Sun, 06 Dec 2026 02:41:51 +0800
Subject: [PATCH v7 02/13] HID: haptic: Fix use-after-free when draining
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
Message-Id: <20261206-hid-haptic-kmod-v7-2-3eea47035836@rong.moe>
References: <20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe>
In-Reply-To: <20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe>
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

