Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974914;
	b=BbDD5eQc+48zh93Bec8JQCXqRy1XbloqBaDcxght/ptG3FfSwUnenNEUaSEsCrbTSksF
	 4I/r1uI0rVmBZ5cpHM0/nrql0ayYq0PU2g57b6T7SfdvoO4ut7GlMpBJ7gek48FbmQTZB
	 6aiTd+VMxeQP0gWyMS/R+tUL9FxHecnUA0Qh6X6UqvYeQWHQLMvvEQP8q4pJ8sqpfI5Dh
	 52eUNRUSTBiGzsophluSWzQ084cde/m38MLV7jvmpm9SCMQk9LNdjvRG4iQQrEYkUXroH
	 MWcZkCGxdLjqCZTS/M+cfdRJs/NCA8FoMQloBIR2IuAenHIUF3y/DjCn1l1T8rub0Mw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974914;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=b9RLLfvp7FUk8JlP6Vuqey+7uZBVJetgWx9RY+X+6OE=;
	b=qOlT9VM4G36nfL4pRHJVBYs78ujI+xYkEpxzXNzFK9xRp9reo4Rj9uWamFM0JHCf5m6s
	 Jor/zIPbs7zx5fo3avWisDDEMkssIRpvWr1BMGrSamqtsZyyYqJYfOnlkoSlrhUBwJkEQ
	 7NtbQM9MaInRa/i7eZ7nYOnmMqDXj4JG/gIl5+oIsnbQLX47SmQmcPqOhFD1ZYNW9GP4/
	 14CSN8SLS/vatVNJUIiNK90Z20Cdq0e/8dxONeZo99kSjHAmzhvWBQOG2bCJOCF4MiQfA
	 ku+/XOqxN1/Q5vKhJfQA38tyXjTitJQNMDgXw0ieWTEXQmhTsqzI/rG5+zITTncf1Nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=AfdQsr8+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A8B5606A31C;
	Sun, 29 Nov 2026 17:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A8B5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=AfdQsr8+
ARC-Seal: i=1; a=rsa-sha256; t=1795974872; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=iR9R0wp0sz8/W7uLMsC69O0fRu7+Efw02e9J6FC1Z7HmHwSW3Oj/1f9nEdtCtG1GScs4e+PjXm5wMGtU2H1iPIIFg8dllwIGMybxoCbjx6umO+n+QbKcO2yuYukvDfM6Wa2Amgg83Q+Fa5pVQKySOEtlFmuaPy098DQpr+tuc5A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1795974872; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=b9RLLfvp7FUk8JlP6Vuqey+7uZBVJetgWx9RY+X+6OE=; 
	b=ITeTy9IQf9u1g7CIjnV9YnLg6q0EtGpP5QuiCsZKEHyVG+Djx2IWEnUWZ80GDMCEibkRNZRCMGWq9cCZdWqYhbV/1du2XLe1tbwlT3+mY6PFlunEn2PtOTWTC5eo7YlJOblHNbjnW6HYg+VHLy/+Wpy6/aVjha6fN192lfOp2Hw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=AfdQsr8+eVppg7nUGwZa14GgZXfaQzu5o00jXjSxdihm05OD4n5xlSKcRbudfkhQmcomwkT6BGyBR2qtbXCJ94vdC1nBQn7YvSofUDed9aub5KXAhyy2Wd6rVqIEaFxkKWcQkTeCmm4iwE4AdH8BUF5VeJah1ikJtuUuF6M9nUW33UmyrcblPH4seuoIgXCOzjr4zyNY4L0AuWE6omPJ70PNBafr+pxCAynVEp9pdKddQd3qQroWuG+qNbwRF4oblLROiDAtzwdCCDim0ehu23hwYwEYssD8TRfuZsUuQAQDLn7oTekPGGuxjaEAgijdmOGM7Q0aO/J9wg4ssuIvEg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=b9RLLfvp7FUk8JlP6Vuqey+7uZBVJetgWx9RY+X+6OE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1795974869489467.58608761350195;
	Sun, 29 Nov 2026 09:54:29 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Mon, 30 Nov 2026 01:52:26 +0800
Subject: [PATCH v5 02/13] HID: haptic: Fix use-after-free when draining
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
Message-Id: <20261130-hid-haptic-kmod-v5-2-4903f73d8cac@rong.moe>
References: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
In-Reply-To: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Rong Zhang <i@rong.moe>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

The haptic->wq is destroyed after freeing effects and their report
buffers, which is too late. If any work is still pending or running
before the workqueue destruction, haptic_work_handler() will access the
just-freed contents, causing a use-after-free.

Fix it by destroying the workqueue before freeing haptic resources. The
allocation sequence is also adjusted to the reverse.

Since the workqueue allocation is anyway touched, also replace the
legacy creation API with the modern alloc_ordered_workqueue(). In this
manner, the temporary buffer on heap can be replaced by the API's
formatting.

Also call __clear_bit(EV_FF, dev->evbit) in the bail-out path to match
the behavior of input_ff_destroy().

Fixes: 344ff3584957 ("HID: haptic: initialize haptic device")
Cc: stable@vger.kernel.org
Signed-off-by: Rong Zhang <i@rong.moe>
---
 drivers/hid/hid-haptic.c | 36 ++++++++++++++++--------------------
 1 file changed, 16 insertions(+), 20 deletions(-)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index c675e14f06e1..8312b8edc847 100644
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
 
@@ -411,8 +411,6 @@ int hid_haptic_init(struct hid_device *hdev,
 	struct ff_haptic_effect stop_effect = {
 		.hid_usage = HID_HP_WAVEFORMSTOP & HID_USAGE,
 	};
-	const char *prefix = "hid-haptic";
-	char *name;
 
 	haptic->hdev = hdev;
 	haptic->max_waveform_id = max(2u, haptic->max_waveform_id);
@@ -447,20 +445,11 @@ int hid_haptic_init(struct hid_device *hdev,
 	haptic->manual_trigger_report_len =
 		hid_report_len(haptic->manual_trigger_report);
 	mutex_init(&haptic->manual_trigger_mutex);
-	name = kmalloc(strlen(prefix) + strlen(hdev->name) + 2, GFP_KERNEL);
-	if (name) {
-		sprintf(name, "%s %s", prefix, hdev->name);
-		haptic->wq = create_singlethread_workqueue(name);
-		kfree(name);
-	}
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
@@ -489,12 +478,18 @@ int hid_haptic_init(struct hid_device *hdev,
 	fill_effect_buf(haptic, &stop_effect, &haptic->stop_effect,
 			HID_HAPTIC_ORDINAL_WAVEFORMSTOP);
 
+	haptic->wq = alloc_ordered_workqueue("hid-haptic %s", WQ_MEM_RECLAIM, hdev->name);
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
@@ -505,6 +500,10 @@ int hid_haptic_init(struct hid_device *hdev,
 	ff->destroy = hid_haptic_destroy;
 	return 0;
 
+reset_evbit:
+	__clear_bit(EV_FF, dev->evbit);
+	destroy_workqueue(haptic->wq);
+	haptic->wq = NULL;
 stop_buffer_free:
 	kfree(haptic->stop_effect.report_buf);
 	haptic->stop_effect.report_buf = NULL;
@@ -513,9 +512,6 @@ int hid_haptic_init(struct hid_device *hdev,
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

