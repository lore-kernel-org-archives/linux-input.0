Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796496148;
	b=12/ozlx95Vshm86w+mgLyv8ifOjx324jerdro1WA4BuPDHCFUAjEofVf3ddPX3/2xouB
	 MXnPJ761IGg6S9nVQJiBGbwjlpL8FyBqhPhMyF4uvaDVhFxGC0ClSkwNh1FaojAXdI7qv
	 ly0vUMwU0/M9EgldUpZaTNKM+x5elUIRGbP60d8WGtjmuPi6ovMm1rsqdjpZcpbGV2Axo
	 +djsdrv7Vd8kaHuDNUD0OcwuE+Xq5t62fx2oW8T5PaWdQN0/5sbcayCTD2PvNgBUnNcAq
	 bEcoqufq0yt6OSesJat7uUC6vEdBNaKw+J/vwMlPuY9Tkc8HLFPM87nnMeHHiExo4iA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496148;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=3AYKKQ3tZ1oga8N31lK0NTPbPAaf5gIZdZRK72HQhxM=;
	b=hHXASX3jolGBJGMk+d+yBYHWGNfu8PJ2Pfoskbhw/olNUZHzjQIAn9YxsHWHOJebC+tv
	 Iy+mqlB+GbFw4X/QXebMOdYohhVGCLliWno8FLdqqTUilBN/4DDaLOACuNjRsIA1M3+Ab
	 ERIwNgqwA+JKQostvftldcHqr5a4bNxA6pbmk5vVZoDesdolryVGeJo1p1ENhnWjcHpN1
	 HlUFIeWvXAz1PIy7q9Qf7LDo5/HS18jzsorC7Ilyx1rEO8xbhImHdkN0ec8Kry69XCz7c
	 xE3gPX8jaX+JOd1474cyHiZ6alAhXIv29g29bBxezasPBAAUAR/hk6rWoybtlU8yVqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=dATUjpwD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CBA606A31F;
	Sat,  5 Dec 2026 18:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24CBA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=dATUjpwD
ARC-Seal: i=1; a=rsa-sha256; t=1796496124; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=MXhU0ytmtN5AwSNPSO3YhCLmYvWyDTFF3F55A6RVm/V1YrtKcOmDrtHJAfLwD9BuP+1Hukc5aQzv07UluRC+IsDfIDDOOSeoXeY19KXNUkLWEhJungi7YSKbOQ4mITYZQ6Q3A8P1xEo+E6mEjNwjluEaiVbe5oJuUzSgVkcvYi4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796496124; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=3AYKKQ3tZ1oga8N31lK0NTPbPAaf5gIZdZRK72HQhxM=; 
	b=B1qryvzvaiH1FFT4kKvLMfEqHCZUtKDTqMcJsagS/gf5r7XZypHzjPE0SeSpRPS28jr+zXSi2QzszI6WzZxyMns4BxwxXA/m+IToZFkOUAkTQmmz+aVwjbllovqQ2bM7PrRGe0udDjscd0L4vvIVwJxNIg6mGruN53ok+bwdIQ0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=dATUjpwDzk64CN354Cvxg4vGVw2DCuKg3vt5uXFiTCK7T3tufBkkA8hYdjrncKjc3xVMUqjw72OjnNYc3QYS2cRZqu52SfyC7duSmTzIU7o2x/uPI1iSffiWCFlgsSgXzUJRy2Ax5I2OP2md5mjx6/LDO5v+Kh7QFhwDZNL9glAwDmGucPRN74O6iS6kNosrce2azA55yOCI37a8H3ddBuZFdFRtAjS0KmU8iExzgGJ8wiCXWc3wcsZmHRu8WlOvJ3J9rfvlzN59NZ06K6BOy63g3TYquLKbjLIz2rj3OOe15rfmLJCXCvYTJGqRAdbcqlVuRxGsBUXxfYVw4ymXJw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=3AYKKQ3tZ1oga8N31lK0NTPbPAaf5gIZdZRK72HQhxM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796496122140777.5704081254532;
	Sat, 5 Dec 2026 10:42:02 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Sun, 06 Dec 2026 02:41:50 +0800
Subject: [PATCH v7 01/13] HID: haptic: Get rid of input_ff_destroy() in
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
Message-Id: <20261206-hid-haptic-kmod-v7-1-3eea47035836@rong.moe>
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
index 9e50276c2dc5..c20c14bdb3e8 100644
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
@@ -418,8 +412,6 @@ int hid_haptic_init(struct hid_device *hdev,
 		.hid_usage = HID_HP_WAVEFORMSTOP & HID_USAGE,
 	};
 	const char *prefix = "hid-haptic";
-	int (*flush)(struct input_dev *dev, struct file *file);
-	int (*event)(struct input_dev *dev, unsigned int type, unsigned int code, int value);
 
 	haptic->hdev = hdev;
 	haptic->max_waveform_id = max(2u, haptic->max_waveform_id);
@@ -493,8 +485,6 @@ int hid_haptic_init(struct hid_device *hdev,
 
 	input_set_capability(dev, EV_FF, FF_HAPTIC);
 
-	flush = dev->flush;
-	event = dev->event;
 	ret = input_ff_create(dev, FF_MAX_EFFECTS);
 	if (ret) {
 		dev_err(&hdev->dev, "Failed to create ff device.\n");
@@ -507,23 +497,8 @@ int hid_haptic_init(struct hid_device *hdev,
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

