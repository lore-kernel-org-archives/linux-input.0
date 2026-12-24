Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798154984;
	b=FZOSTbSb8Ozt908KeIetPEwPfZa8iUFDKsOCNxywapGglZ+PozXHZi2Qa/ra6inG9Dt6
	 j86pMWdiIlnLxGPBZVTrDT0JrlxXYvh5gOrjMF8tvLecS/GyWgVU6hlZt3TSrbrR4TzFN
	 4E/kkAwo7TEqs08Qy+lwY/m5QxNlCFCHzmt121Ps5YT6YzgwXfK+r8p6zRHSQWjrmoW8j
	 6i3rRhdvaWDOAkdAcTcNSMIjsA4pXfqbnK+dqHf4nY0URaRpvYHn3oOio57NgjaQIgT7e
	 jv2lcbW7cehUSAImMQoqSWkZ8XcVZpquhOTTacGhpk6D7PwlE4XhEoIKR/atvNgD4UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798154984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ctpDxVvWuOMg8DpyrURB7MXsuaXjwK8GogKbeOGiYlU=;
	b=l0um2NzEIc/tBB06MZ3NjHAyzBEhMHQw533WY4ctletVC826M7OB95OV7bRgCRnEPU03
	 LW0MJ65tD5llySuLpX4CVW8mhMHO9Lh/VCtDxXBMYnsNRDQZoOiVbjDnC7AneRaBEhIwx
	 kFIXR2/HDsyfqcqcV6o2u++fAAqrrqcyvEVgo1Y//tTtnVWkNlBsNu3Ytr/GNIWTpCjV+
	 WU5cXTSZ1e679R3V6XFxLBEYRk0hUoqT06+ii9uS90XS2T71ASFcXVIfSrWWc/7HbQoqU
	 gis80KKYUV62E+n/68KrREQGLR2BWWCegME4JB5CMzF8hycuqUvz4lNCJokSeSXhnog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="U0UD2Th/";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73890606A339
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 23:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73890606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0UD2Th/
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efce28383aso1973570f8f.1
        for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 15:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798154983; x=1798759783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ctpDxVvWuOMg8DpyrURB7MXsuaXjwK8GogKbeOGiYlU=;
        b=U0UD2Th/j2psZ7niaWzS65W0aX893LFvgW/42qvJby58ilRV2kjgWAL1HmPDRxdXAX
         yrWuuriAN2y4Dln2pZvrKmVMxufVo9yZu0qkfqzBujyC9l6i1RPdXj0PD8mUNl36TnOK
         3wKVeVf8q4cayiuK2vJPU9clEoslvF6KyXkYNkYOpCi3qyPmtiuft9YFKNCS5xtm8OVs
         uym1eW+UkocMtgKXuD2qiFw8B5enZBNPoTh6Sr3dXEeC2WTaYk18Rt4JaFCphd4EUGPc
         k7ekzKbVEQBKgpL4HpEuF6qOK84J5XWQ/lVp+fNfmIqG0ghmBSJrMZXoesB4Fmz3gKxT
         CD9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798154983; x=1798759783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ctpDxVvWuOMg8DpyrURB7MXsuaXjwK8GogKbeOGiYlU=;
        b=zi9XxpSc6RD+KjSToBAldsOoh373c47cptXGDlB9emNh4NttS4iib7FVutj0gNseGP
         6TuNI37aYKNecnm9wt0KAUu9Wwf/juyO/2fWId+OXpGsqW0oCfEy91lJukZZc6zDT30N
         LjkTBr/NfF3Ol/g3jh3UtAYt9FXrlwbpuP7NfLpUXpAUMubNJI3zaGjOocrQk6KPD1g1
         PKBpa8wj7jvtNgujwAcVUTutTJo+S7n8bl817ewzROJ5ELZgHn57u9sPKE6CIpAT2+tv
         6YUUorYl5mm980LVscZQY9xP4GGbpBf8Hu6inL82Exf6gQ4oO0u7QH47HYSxKKw1qqy+
         8ywA==
X-Forwarded-Encrypted: i=1; AL+hErGVpCJo5zqPONXn18yMs4lHhJjrjI776ePskT7Qlv/84Jblm3xYWV0iufuVOKhb+5COhNYH/T6PK2qJTg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFfJMAQfk491oHvQjNMIRrkWHOKSOxiNHAKn1Iv4qXuvDqpyPZ1
	eGHtiNLuSs10JQLZNvAoSJGIOpyhCDKwRgXH+v7tkBoYbtVEVOqPUl8u
X-Gm-Gg: AZFdTZc5bwao51AJ9/P8e7+pKTbskuLVgF+WagAbinFxrJ8caQ0mDhbCSCVO1aeShw0
	7yGwurggiH8T5OtkhILrZpqrPc8CjUgpZLAH8JKFosLbbWjeUxqeZ8Y98Rylg/Ke/oY+0kZy++N
	KrJRXmfftJFN5ffgykx5CkiypkiqCSOcrICARkZ7Xepf5FkB34aEppNFwhMBh7LsI4KrzrOT2rb
	H8F+VA8vUA+NUZPv3oPIojfOD+VeCp34SoOB4hr8cUwVuELCqUNs7WombDV4nugThIiXYVkKIvY
	mWkIaKMwiNmzsOIl+E+2eMhDpXWrb0wQV2V7A9ioYgz071w+6mN22NilA6nXvMqt7IvsDAYwkh1
	W6oT/w5L/C7n1uKJ026qiIFlhjYoSI6NxKVXzFeh7jV4sMMr04jU4HXiiTE35D4CGyUf/6jXV9b
	cluKGzOtM3PpUUbMexOO6RIHHB/xP9vyTbrgx9xYFOzp3wNGLPSXkoM28vDQvv3Rx33ZQTRjmEZ
	zDaVI+VL+pOtKHB2uweX1jfFyPJZncNidGwRPNfn9FsmVTH97tgAysWdNBHIEq1t/rHUVAVHSNY
	vLjRMdxbhYxRYiJLOFgGkaNWVpeTySZgirs++daaSa0yMszq7PqPW9LlaeY+vd+DzA0N3uTl294
	ZiKd/cNh5HDjYTnYR5kMB6tNDf16UznERHdo=
X-Received: by 2002:a05:6000:615:b0:4ef:920d:4d5b with SMTP id ffacd0b85a97d-4f0066a8a95mr17716465f8f.32.1798154982620;
        Thu, 24 Dec 2026 15:29:42 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm24695550f8f.34.2026.12.24.15.29.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:29:41 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org
Cc: mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	i@rong.moe,
	linux-input@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com,
	dmitry.torokhov@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 1/3] platform/x86: x86-android-tablets: Isolate optional GPIO IRQ clients
Date: Fri, 25 Dec 2026 00:29:33 +0100
Message-ID: <20261224232935.572695-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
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

A failure to instantiate an additional peripheral currently tears
down working clients as well. This one-shot platform probe cannot
retry deferred GPIO dependencies. Let boards mark a GPIO interrupt
client as optional if its driver sets the IRQ trigger on request.
Release its GPIO on failure, including failure to map the IRQ,
and clear the failed slot. Avoid changing the trigger before the
client is registered.

The Yoga Book needs this for its headset detector, which depends
on a GPIO controller unrelated to its existing fuel gauge.

Sashiko highlighted the failure path. OpenAI Codex assisted
with implementation, testing and the commit message.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 .../platform/x86/x86-android-tablets/core.c   | 32 +++++++++++++++++--
 .../x86-android-tablets/x86-android-tablets.h |  1 +
 2 files changed, 30 insertions(+), 3 deletions(-)

diff --git a/drivers/platform/x86/x86-android-tablets/core.c b/drivers/platform/x86/x86-android-tablets/core.c
index 5cd200489ee2f..9f7dc08de5bed 100644
--- a/drivers/platform/x86/x86-android-tablets/core.c
+++ b/drivers/platform/x86/x86-android-tablets/core.c
@@ -203,13 +203,29 @@ get_i2c_adap_by_pci_parent(const struct x86_i2c_client_info *client_info)
 }
 
 static __init int x86_instantiate_i2c_client(const struct x86_dev_info *dev_info,
-					     int idx)
+					     int idx, struct gpio_desc **gpio)
 {
 	const struct x86_i2c_client_info *client_info = &dev_info->i2c_client_info[idx];
 	struct i2c_board_info board_info = client_info->board_info;
 	struct i2c_adapter *adap;
 
-	board_info.irq = x86_acpi_irq_helper_get(&client_info->irq_data);
+	if (client_info->optional_gpio_irq) {
+		const struct x86_acpi_irq_data *irq = &client_info->irq_data;
+		int ret;
+
+		if (irq->type != X86_ACPI_IRQ_TYPE_GPIOINT)
+			return -EINVAL;
+
+		/* Leave trigger configuration to the requesting driver. */
+		ret = x86_android_tablet_get_gpiod(irq->chip, irq->index, irq->con_id,
+						   false, GPIOD_ASIS, gpio);
+		if (ret)
+			return ret;
+
+		board_info.irq = gpiod_to_irq(*gpio);
+	} else {
+		board_info.irq = x86_acpi_irq_helper_get(&client_info->irq_data);
+	}
 	if (board_info.irq < 0)
 		return board_info.irq;
 
@@ -543,7 +559,17 @@ static __init int x86_android_tablet_probe(struct platform_device *pdev)
 
 	i2c_client_count = dev_info->i2c_client_count;
 	for (i = 0; i < i2c_client_count; i++) {
-		ret = x86_instantiate_i2c_client(dev_info, i);
+		struct gpio_desc *gpio = NULL;
+
+		ret = x86_instantiate_i2c_client(dev_info, i, &gpio);
+		if (ret < 0 && dev_info->i2c_client_info[i].optional_gpio_irq) {
+			dev_warn(&pdev->dev, "skipping optional I2C client %s: %pe\n",
+				 dev_info->i2c_client_info[i].board_info.type, ERR_PTR(ret));
+			if (gpio)
+				devm_gpiod_put(&pdev->dev, gpio);
+			i2c_clients[i] = NULL;
+			continue;
+		}
 		if (ret < 0) {
 			x86_android_tablet_remove(pdev);
 			return ret;
diff --git a/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h b/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
index 6e6534f8fa6cb..489ba68da88fa 100644
--- a/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
+++ b/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
@@ -53,6 +53,7 @@ struct x86_i2c_client_info {
 	struct i2c_board_info board_info;
 	char *adapter_path;
 	struct x86_acpi_irq_data irq_data;
+	bool optional_gpio_irq; /* Client driver sets the IRQ trigger. */
 };
 
 struct x86_spi_dev_info {
