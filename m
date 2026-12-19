Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715842;
	b=KGgxeFAKTGKp3Tph9dWqnm2psP+5St1WOiGwpuVZjwFkkMiyqPgtM4z18xCMlRQam3Nr
	 q1H39cptYkBPl2I39rj0veHZz8dq7AIL4yLCDCpwHcZoQF6wRIzO5dzwI0CZWWvFQrGgJ
	 B4y5qrBKIrap2jShS2JVYDpp+obLig6ad5UKy5GS8/gNmLiMwHNnv+Q6eqm3RysYN/ukZ
	 x8dx1Ex6C8zdEW0vb41qP8z284jnb1fQBTj270gXH/yXCCdSx1FeItRdzeBThZUj6I0xe
	 a8KK+Ar5kRtdkObVzo9Th7UY9PYZ5ZRPff3O6aaz/ijncDoDixR1qdFWFGWpwMudRKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WF3E8MJ6sj0cCM+ZYTdeP+5EwJGldBAaQLC2VkraeAI=;
	b=jGBcqsH+/U9mTmLVYTKeTegjAJ+BLFdY6CO9XnA8rislySXyqKSnMG3es+hOcziGPkSd
	 m43+hCca9uJQ4e6REF6UciOsc24kkynEdQK3cmK3MVigam+zpt/3xyLWvRHgY2rWnLes+
	 RIfpuzr5lqzClVLvdrYOpMpJnKumD7jz4w5YSvj1NuIykDe7ELqJAN7pBumviBEWN2x/P
	 zqivS1STgIL7ccQWZYNZ9NBdcclSX0CQxq2f9EN5kNgn10AuRjao0ljdM/XS4Cm8IaJUn
	 EP2E2PTmfd0Vq+LzVp6My+ui7QK1V/+5/fgiQTXjMZQAFyZzaWjCwIecprXv6q7+VIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EYMt/Pip";
	arc=none smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C8CF606A32F
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 21:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C8CF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYMt/Pip
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7dd738aabbcso799082137.2
        for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 13:30:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797715841; x=1798320641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WF3E8MJ6sj0cCM+ZYTdeP+5EwJGldBAaQLC2VkraeAI=;
        b=EYMt/Pipx+X5yI5EprXDmORzlC0FLpgHPRtSq6Q49ItAR7Dt2hbAiZ7CkfYjz6t9Zf
         PPs7srMzHdqmeDzgp0GJo9fJimK83fH8iWNk7WV9ScFP/8rtRi3AaOYwiQ/Tl876irik
         lv+aDzMhHqbvXQHhI1zbzOw7kVTtJ0bbeUmgSTlDPggNRUSx6TQATAb1oITEyX8n/yUJ
         0o/rl7lubWfuGI4zi4z0jvjqAQIqlbp0V8KYcx7hEp9tP63XaKMFiBuuiEPKQ1zKcDEk
         kD7XyJy2ovVAHpPM/7j/jcHjGCe6Ow1JxtkmYz+2eyPuf1kp64fMJXOIZwDYQu8wxpvh
         g6DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715841; x=1798320641;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WF3E8MJ6sj0cCM+ZYTdeP+5EwJGldBAaQLC2VkraeAI=;
        b=AtANIzkdrU7f0yG9vjPVuwMM0b3NVp5Vt+Su9KDbSC8Q3Vof0RDjhmVlvjgPXppOhA
         rSBKk7g3Ab8UDcUNbTsQDVCxtgP0dCx0fZdrmtMlsSQee2VmL16QbY+Q21OVd5hSu4QE
         QM954WoPWc8dnQmfUIVbf0UUrdlx+x9ZZVtj5oV0igvdQGJegN4VhpkWVCf4PbISbYDL
         6rDs89Xo47I437Ur+Ua6RRGUe6RnudN2WTiRaiLi2K7XO/l8fnKC563fc6sqDAbjU/RN
         8Xc/y102bkAJyyPJDomk1bsveavhOLXL8w7mUvXnkgPe0CcKG0YQAhtZk1AD9opF+Wp2
         YwIg==
X-Gm-Message-State: AB4q+uEwcUQXQdk6UWZWwl1HhZCDMYsyvRX3PHPxtMbVKfGvihOwuhbs
	s9MYP1PONMsUwE5pL5l/EqaG7KpQuZXDim9RX33PhNJFF4qSZz3DDunj
X-Gm-Gg: AZFdTZfxByHpGpQBCuy4e5qI3/xRSmb8CEAYPpWfjHJBLJH+GN6q9mv3lU05SZrXKTU
	OEJHztM5yZsMxnq6ASct4EEhqJYzC212hOu1KYrzeTXk7FwXTAOOs5DfuFbjVlETpJt/NrGynqi
	jLjQD7QBM9Nou/HRBekYv86OiYigb1RYPeHtDn/AtrPEQ2qGmVy8worPs6/qtUrH88eYsxaWgh0
	OvKhuvi+dBFLfvGc1cvXFh1eRUI5zJ4e8+XtXXlkXQ1Z27el3Qa0rOLeCf13UEPLmx8AQMgwqtd
	NMbv2eflvMI/2hP0btEJ15YMK0xNhB5zzjmkUPXvdJWFl27iGYFWaU7i0pS++HmBRrgx2iHxG8Z
	R7Dv/oT6uRTM5T1Ps/xeYlCRk/9IHoX13kWmXo/eA005nkMN+EFFYhKutSlGy+4u7XQFJXCLi+3
	MeMtMQFNuxs5TzEP4boYwXozrS6yNyosKkxXJdkOrUWYKlHfyYVeR149zQKfemYySkXWHvsSHKL
	q/816I3bBAEeu5mAxzxNC3neVknPXhzc7Va23HchdvnzyG+wkimJoDnXxceriPqFm0bZhCvTGAm
	bd3iJ50LUhsFyL6ZjYqL0+7mkmW2AzF9mqZC1rflARV7lH3peL9vgwsGVoBMHm2tm51RdZLhNi+
	2/BUqodpFgkCIvLDh48wsfKBrEzwqjAHFXHb/VOPhESTZ0nBy2IZtv2jjfmqDWun+a4sVL70TPZ
	AO/Q==
X-Received: by 2002:a05:6102:5124:b0:779:5049:87b2 with SMTP id ada2fe7eead31-7dd92d3ec31mr544264137.0.1797715840973;
        Sat, 19 Dec 2026 13:30:40 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9037a2c1sm762011137.2.2026.12.19.13.30.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:30:40 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] HID: haptic: fix refcount imbalance and error return in hid_haptic_init()
Date: Sat, 19 Dec 2026 21:30:28 +0000
Message-ID: <20261219213028.21907-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In hid_haptic_init(), ff->destroy is assigned to hid_haptic_destroy()
before calling try_module_get(THIS_MODULE) and get_device(&hdev->dev).
If either call fails, input_ff_destroy(dev) invokes hid_haptic_destroy(),
which calls put_device(&hdev->dev) and module_put(THIS_MODULE) even
though those references were not acquired (and module_put() is called
twice on the get_device() failure path).

In addition, ret is still 0 from input_ff_create() on both error paths,
so hid_haptic_init() returns success after tearing down the force
feedback device.

Move the ff->destroy assignment after both reference acquisitions, set
ret = -ENODEV on failure, and fall through to the existing buffer and
workqueue cleanup path.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 drivers/hid/hid-haptic.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index b7fadfb..33ce435 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -512,16 +512,18 @@ int hid_haptic_init(struct hid_device *hdev,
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
2.39.5
