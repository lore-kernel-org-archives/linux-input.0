Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717108;
	b=NNpJBIQPIxHHuA7R1UK3j0iJhph3827bWpRSVpyXvbwgvdmAmK+BqyHBibpNLYSb42Rr
	 dYj+W9w0h51vsc6xUT7p8vy/+2yv1pX+Lh84Q414j222+6ZrunOjP/+hPndASmgBo22Sw
	 LRzh81jaO8QGst3jehZIyoEjuGmB0hyI3KiBiU/OfElrHL6Z5WweMEGueqN0A+uOT0uFa
	 Nn+7lp+XqhRsdWQdF7r2m4v4ohStm6K+WXqJ66jSEi+GFyWiQB5JRp+o9uzOfAGTeS75/
	 AF7plaJaVo+DNduVJdzEUX55KKISEo11U/nPj5REoC4izvT5pixTM9MjnMEfJKUgkJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XSjrOAYRxj27DKXZGytq70NiBs84ZK8JpeqN9zwFQIk=;
	b=iD5p1HehjKkusGCLWI9mKk0/ROv+Cn12ELrrtGdhsu/ZobcLFXJsiaoDRV0qz0RS+sYo
	 d3KZtoo65/c+0Snt5tG8U+23zBuTFDx/XgWIzLBToA+LL4ZybxsYtGDpI2xIV+05I1c9/
	 9uxgDnAw3AzMXX/DsQvr39fbHviv24tADMPf/P0dMBEXTslwxpwTwq2NvO6uwovKUHKC0
	 jz/t+M3yJWbIZFgXwBaTVVQxgKTVXrwtOZRJ8WhyyEdL3Erb9VyInq4OdtK8L/UmD6vwH
	 NhwEuAqyUZBBPham0Rs971OzBQKELdF7h0HIvYcj08v0nqhKADWfnUyOQA9dv+G3FMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sSLZuAFm;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C395F606A332
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 21:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C395F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sSLZuAFm
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5ee36376a0dso1852357e0c.0
        for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 13:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797717107; x=1798321907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XSjrOAYRxj27DKXZGytq70NiBs84ZK8JpeqN9zwFQIk=;
        b=sSLZuAFm9ts2qRjwyRz6m5iPL8WKUbGFpl+ERRCNp416bpco78fVRaQGAahPYb6UMo
         hFa+Z0yN2VFGTtio3J0EgREaDaorr05EQaPBZbj7OgxzZj9kHBHSueByrCPItFUcwJUZ
         9uo/y1wn8URgNHVpRsoMG8ojJXEfb2EpD/cM2f9kaGfQPq/RqcJZtQG1VV6Xj1ncosQy
         rKgLsgNgce40x/20rFWL/2Uo4F/owjG1YTd22D1noUKY/gTyYEMllfAVAVY06gitrmbN
         VoB/hJIoy7gfhcF8XF8MBDQyDLs8LLbCBZ4ZpNumEl03+HfwiKGhTkfES0qJEoq54Q4k
         rwlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797717107; x=1798321907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XSjrOAYRxj27DKXZGytq70NiBs84ZK8JpeqN9zwFQIk=;
        b=qTvM+ygK/9uw7/9NAXIMye4zMWg/rrTUrADAOw+28P6BD1SI9pu6by7D3gnCYoqj6g
         plHtNC7vK/Fpciu8UgcOt+I0DkbYsiOzVurH2FDkc5opx1gL81p4/dbwlFhnXwTFXuzI
         TQBHOvhYJIsXw6Cp/asCEihSDjv2Rr0bMkOq81Z/k785eQDwe7UQgap01TuNNKczIvJA
         U2OFEZttGSKpp3to+p9YMBfsS1BL+h0xsJgS3qdd1V1qwfwthyOpD/QDzOMg+JAshLCu
         VLLDduY+NFsGASkRzkssNh6dirApwwsGfHEF399EjQxDoPr3Pqlzt/xiEnABi7jKR2g9
         /vqw==
X-Gm-Message-State: AB4q+uEwA7uH0tWGhN+XqhLrOEzw50vOP726DhBwWzuPNVQyUuCdHkZz
	DAhaCO+FmjnDBc8oZVbwn99PTO3OBjFi6qerPE/B+v24ccdS1uQSejDu
X-Gm-Gg: AZFdTZfPJckVC8yp7sovKiVsdH+VH4axoqdIyKbOSgkQuvp9ywas2F/fJmvVWNM0WW5
	muTNpy9O7gIR4CJ+I1jh0taylYLMZJP1zTgLjn6C/q41WhloopokkaDGQjFFVo83OX6jHsZaxoZ
	PgqngUA9D0aTjfdXls1NjEysNzzczm1RU6hbW1ifugjKKaVX/P1IdpyvZZcuzs0HR+FvuW5ajHj
	Czhz7TrQ7et1LJT0ch/bwYc4pywj4HlZp0UN0CG+WswAn44LZgWwMAveYfz00t3JIxoamvBt8kj
	94UmDZq9aiQLv7Egbq4nIPPwmtEzymHptci8MdxUMn6XKDd0/Fx0TabOdP3CQUrmhu2ByX8yE+8
	l+EaeHZwHbzXWbOwUjjhYAgQfoIQnEl5o4n4p7a9MLgRnoeMrOF3yzrZN0vcDts5HYokdW0GerL
	EjKceChCKYv/3l7K9ctJGATpTa1x9SD7kxNB344aEQlzh7H8VU9MzwyyhIrHITjZKBtAVXM5ZfL
	luPGSIUefsdax5UE4U/KQ00kY5Ep3LfB0m4IESw2vUvQ+IFDU/JIeWrlNnIYaeMjJFHOfzEKq+K
	dYK3cxULUgc9qdcwpDS2/cDGHn8Y+h2ncO39N9paTyKbCe4TlVt0WA3JZafNK00KYJ9cF9WuaX6
	PPCjctnjLJapAnx4l68lPmDBbYdBGEsFpqAKnisBzquYMJAGUi4+tRH5Bl04Fbgdqy3W9oCHaSD
	etuw==
X-Received: by 2002:a05:6122:178b:b0:5f0:3389:14ff with SMTP id 71dfb90a1353d-5f1d899896emr978639e0c.17.1797717106611;
        Sat, 19 Dec 2026 13:51:46 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9028806sm606581e0c.7.2026.12.19.13.51.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:51:46 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2] HID: haptic: fix refcount imbalance and error return in hid_haptic_init()
Date: Sat, 19 Dec 2026 21:51:39 +0000
Message-ID: <20261219215139.23556-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219213028.21907-1-davemadmaxxx@gmail.com>
References: <20261219213028.21907-1-davemadmaxxx@gmail.com>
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

In hid_haptic_init(), ff->private and ff->destroy are assigned before
calling try_module_get(THIS_MODULE) and get_device(&hdev->dev). If
either call fails, input_ff_destroy(dev) invokes hid_haptic_destroy()
(calling put_device(&hdev->dev) and module_put(THIS_MODULE) even though
those references were not acquired, with module_put() called twice on
the get_device() failure path) and calls kfree(ff->private) on the
devm-allocated haptic struct.

In addition, ret is still 0 from input_ff_create() on both error paths,
so hid_haptic_init() returns success after tearing down the force
feedback device.

Defer both ff->private and ff->destroy assignments until after both
reference acquisitions succeed, set ret = -ENODEV on failure, and fall
through to the existing buffer and workqueue cleanup path.

Fixes: 344ff3584957 ("HID: haptic: initialize haptic device")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v2:
- Also defer ff->private = haptic until after try_module_get() and
  get_device() succeed so input_ff_destroy() does not kfree() the
  devm-allocated haptic struct before the fall-through cleanup and
  caller devm_kfree() (reported by Sashiko AI review).
- Add Fixes tag.

Found by static analysis; compile-tested only.

 drivers/hid/hid-haptic.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index b7fadfbd..b2cabf9c 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -508,20 +508,22 @@ int hid_haptic_init(struct hid_device *hdev,
 	}
 
 	ff = dev->ff;
-	ff->private = haptic;
 	ff->upload = hid_haptic_upload_effect;
 	ff->playback = hid_haptic_playback;
 	ff->erase = hid_haptic_erase;
-	ff->destroy = hid_haptic_destroy;
 	if (!try_module_get(THIS_MODULE)) {
 		dev_err(&hdev->dev, "Failed to increase module count.\n");
+		ret = -ENODEV;
 		goto input_free;
 	}
 	if (!get_device(&hdev->dev)) {
 		dev_err(&hdev->dev, "Failed to get hdev device.\n");
 		module_put(THIS_MODULE);
+		ret = -ENODEV;
 		goto input_free;
 	}
+	ff->private = haptic;
+	ff->destroy = hid_haptic_destroy;
 	return 0;
 
 input_free:
@@ -529,7 +531,6 @@ int hid_haptic_init(struct hid_device *hdev,
 	/* Restore dev flush and event */
 	dev->flush = flush;
 	dev->event = event;
-	return ret;
 stop_buffer_free:
 	kfree(haptic->stop_effect.report_buf);
 	haptic->stop_effect.report_buf = NULL;
-- 
2.43.0
