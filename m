Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974896;
	b=hGAHnjkKVqufb4fIE7OhI1mKkMjJdHtOaqvE3qLtgYqkClCvBX1sxRw807IES9V+z2iE
	 2puHmgHVudWf5JOeNVXUQmH2po/pYWmZZzNQBmL0z2SYAXKFhL/7sklWnqAMUgnY0EfjN
	 7KZfVYHbpKfsviiZXQ9jaFIgPsxzbpa20U6pRe6a3Brn/LKJopEcNCSdwhT+Pd28deTAH
	 /fC+6SfBBffIKcB62WAn3KETiDd3vvrXU6aG0Kn+k0MOL+5eRIgrjVZxFDFvBJzZfI7u6
	 EuIpoMJwGZFb4eSIk6DYCf702xzQzL28gG6TXxHLpr0jQ0AM3yFGiK0A2josGXS8hNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974896;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=xqrxJu6MdF4Kh80nTOPb8g8EUDd/NlC+gV+t0iKLi7E=;
	b=5Y2qqA2Fm3KjL0icK7Xz+X7KHVV4eUzB/bOGDI7HHIFmijEdD/kmOluvcm/vP7+N+Xje
	 t0/vArQZ0L5GhWaAei+M3B4Y9uFG1iJFjeAgj9nQk2tCWE3Xoal1iCSbr53FnxLBofmZ0
	 kOj6NNbBuAgZR6dr5dbezXawYDN0XRA/tgTpYamLpWWXvV0+s+qqoIcV0Ba01F1QyHqrM
	 GVBJBlkLBkmGwYOj1KDmnnfu1kkZK1DA+siWkLPNISAQRDAZZmANOgyzX7z8VzrlF+HcI
	 jHZFQgiSX6/PT2uy+STKPiWU92m96JQriV+JcoqSKaxx64MtmbeMNfzJvoGl7lXPzPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=GD6A2eRp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C21B606A323;
	Sun, 29 Nov 2026 17:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C21B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=GD6A2eRp
ARC-Seal: i=1; a=rsa-sha256; t=1795974868; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=DjzmB4hEU0g3mNqpafnnXFcUzHgPyv5yL4Lq06SLUa5KT1amueFsl7jQd24pkbgTx0gs5Lgn9V2nUSnxX5iE6Xg1UuT3OZnp+XMmD6ExbJPQHwKMwN3wPZVteIt6Zls/kOLfd9+qIb9a7QZECAsuPJHyyWEt1hB2AuWGWuDnm04=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1795974868; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=xqrxJu6MdF4Kh80nTOPb8g8EUDd/NlC+gV+t0iKLi7E=; 
	b=Jh11QeChOulFD8hI1bUSKe6vEKNTtWBipDvQA51Dd0YcrrYx8k3loC4wzWWPi2g+ZuYle6c6TSxCUoUrusn+7pjK/6G1LWktw8gd9SPHvBEKz1x2l3FL42Y8mpDLnL4v+nPY638yYkewNq/T7l4ts/1GlWXcSTQIL4xtmxaNer8=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=GD6A2eRpl9KFG8EpolojErQq810cDnaXtHatPFNHSrGIi4ZTBOhkvYR/Nq/DWtAMcllneE/V8/eMPsHTUH+txVKUQVoaA8yVp3ss3A+f7MyA1b+viTbN46ni0yrvpVa4N7wBAe0fm5hM8erj22cllMfI3lDfhZdbgnSmBmj1LfXoL3Iqu1oplCvpnmipjy7VF3TnSaH+wINfXwWTK2LtbEw++nt6CxAUkBlCn4LDUeeGAf6Sr0/V3JkYorNg+FbToyWaUY30CEf+ORLpa8gV96bJB3F79JXgW5K5mLlK9iXUmKTSBkTsf9NGzHikwhocD67oIMJLyM2FGS2D51nwuw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=xqrxJu6MdF4Kh80nTOPb8g8EUDd/NlC+gV+t0iKLi7E=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1795974866625140.25204444382405;
	Sun, 29 Nov 2026 09:54:26 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Mon, 30 Nov 2026 01:52:25 +0800
Subject: [PATCH v5 01/13] HID: haptic: Get rid of input_ff_destroy() in
 error paths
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
Message-Id: <20261130-hid-haptic-kmod-v5-1-4903f73d8cac@rong.moe>
References: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
In-Reply-To: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Rong Zhang <i@rong.moe>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

It's painful to have error paths after calling input_ff_create(),
because input_ff_destroy() frees too much things but does not restore
some other things. For example, every error path calling
input_ff_destroy() frees ff->private, while the others don't. This
divergence has caused quite a lot of trouble.

Additionally, the driver's get_device() bail-out path calls module_put()
right before hid_haptic_destroy() calling it again, causing refcount
underflow.

Since commit 2ae35f090d02 ("Input: destroy force-feedback device on
input unregistration"), the HID device is now guaranteed to have a
longer lifetime than the FF device, making get_device()/put_device()
unnecessary.

Due to the driver being unable to build as a module since commit
083a4f3f3cc7 ("HID: Kconfig: Fix build error from CONFIG_HID_HAPTIC"),
try_module_get()/module_put() is needless, too.

Remove the said calls, so that there is no error path after
input_ff_create(), eliminating the call to input_ff_destroy(). In this
manner, we don't need to restore dev->flush and dev->event either.

Fixes: 344ff3584957 ("HID: haptic: initialize haptic device")
Cc: stable@vger.kernel.org
Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://msgid.link/f44447354f28c295e79a025bbcab7a4e@gmail.com
Signed-off-by: Rong Zhang <i@rong.moe>
---
Changes in v4:
- Drop get_device()/put_device() and try_module_get()/module_put()
  completely, as they are needless now (thanks Dmitry Torokhov)
---
 drivers/hid/hid-haptic.c | 25 -------------------------
 1 file changed, 25 deletions(-)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index b7fadfbddc4c..c675e14f06e1 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -380,12 +380,8 @@ static int hid_haptic_erase(struct input_dev *dev, int effect_id)
 static void hid_haptic_destroy(struct ff_device *ff)
 {
 	struct hid_haptic_device *haptic = ff->private;
-	struct hid_device *hdev = haptic->hdev;
 	int r;
 
-	if (hdev)
-		put_device(&hdev->dev);
-
 	kfree(haptic->stop_effect.report_buf);
 	haptic->stop_effect.report_buf = NULL;
 
@@ -404,8 +400,6 @@ static void hid_haptic_destroy(struct ff_device *ff)
 
 	kfree(haptic->hid_usage_map);
 	haptic->hid_usage_map = NULL;
-
-	module_put(THIS_MODULE);
 }
 
 int hid_haptic_init(struct hid_device *hdev,
@@ -419,8 +413,6 @@ int hid_haptic_init(struct hid_device *hdev,
 	};
 	const char *prefix = "hid-haptic";
 	char *name;
-	int (*flush)(struct input_dev *dev, struct file *file);
-	int (*event)(struct input_dev *dev, unsigned int type, unsigned int code, int value);
 
 	haptic->hdev = hdev;
 	haptic->max_waveform_id = max(2u, haptic->max_waveform_id);
@@ -499,8 +491,6 @@ int hid_haptic_init(struct hid_device *hdev,
 
 	input_set_capability(dev, EV_FF, FF_HAPTIC);
 
-	flush = dev->flush;
-	event = dev->event;
 	ret = input_ff_create(dev, FF_MAX_EFFECTS);
 	if (ret) {
 		dev_err(&hdev->dev, "Failed to create ff device.\n");
@@ -513,23 +503,8 @@ int hid_haptic_init(struct hid_device *hdev,
 	ff->playback = hid_haptic_playback;
 	ff->erase = hid_haptic_erase;
 	ff->destroy = hid_haptic_destroy;
-	if (!try_module_get(THIS_MODULE)) {
-		dev_err(&hdev->dev, "Failed to increase module count.\n");
-		goto input_free;
-	}
-	if (!get_device(&hdev->dev)) {
-		dev_err(&hdev->dev, "Failed to get hdev device.\n");
-		module_put(THIS_MODULE);
-		goto input_free;
-	}
 	return 0;
 
-input_free:
-	input_ff_destroy(dev);
-	/* Restore dev flush and event */
-	dev->flush = flush;
-	dev->event = event;
-	return ret;
 stop_buffer_free:
 	kfree(haptic->stop_effect.report_buf);
 	haptic->stop_effect.report_buf = NULL;

-- 
2.55.0

