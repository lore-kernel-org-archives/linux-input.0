Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148063;
	b=O8504gjuNY76+7DHvO2i2IlfdC+vJwvxXODmwe7lhYixW8ywzis3mJxZmk8ZNVOgpQxP
	 HS6XigSIss2gmozeqrlPpgKceRBmoXeFG5sUgOAyH3DZhM/HQuSoE9zNDOnJ9/9eKuwaO
	 fvtBg7McbmLSTJjT2cGPVSC0oeKnsYXIjhkbz8n4mnhNibJI8hpi2Ed7eDRzmIzrY+UMo
	 MqncJEk0oru6dfT4hQgz41NF1mNxM0tivPdhuEYSxec3rxRD+PZVo9ke+kFcthPFQJ0My
	 kvWxAiVeCjOH8wbA+Hn0YbiLxrqqnUQ48jM6pQiRTTE3BErOie3zAd992GH2FXUMwmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yENSqWIkoS4qGs9vtfz2kmvIL1J3umGelvoekbvYr3o=;
	b=kPkGMfa5px3jvSCvKSK/ikDP06JvJ62iUNFBOH1EGDKlY/tpR8Y7keX22dxTaPeHoquN
	 54XMcx9UnyAdjgOFkStWEpRlWJ6BdQ/2DJMXxsBAV9vGCunxED0ssUJwc+SXl9g4z7RF9
	 usrc//ivaSDt0VGMVFoKKlEbnYnY2zKuyzmgO20sqyC0XNrqTO+1AC0aJHg2UMKCD7sfI
	 82/Cb/nIddmpZzq2PEp/m0AufoW/ktPGMBR9oIxCHRYrmhaJOjx7iZdHq+/2e5qDDz3hk
	 VH8WMGLIud70Cc98kepVgAvmLSECC1TRnyZ59bd4Kon9M62pOTdIbxohRhyukzFPF3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqlykiWq;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A382606A697
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 21:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A382606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqlykiWq
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f1540b4945so255521f8f.1
        for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 13:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148062; x=1798752862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yENSqWIkoS4qGs9vtfz2kmvIL1J3umGelvoekbvYr3o=;
        b=gqlykiWq54o+q41UCDy42EerpC3b2a7+3DDOj7GMj5T+aymxDBVo/H0ORvjyFrUBvn
         Q4/xCGGURuzTjNyNXd2YmFiOmJfUnT6Q07XgkztGJZzABYY+lY7MNDPiT13Sw7PbzsyE
         kh1vqQ+jEUv6x0cC6Mil6JF6Mcl3y+AOzP6YQzezlmoqetQNt8XSOZYxaqDzAFub0QPz
         bxdJEchAHQ7lw8gjQ9Hv37WbVkkfwNQGxQWj8gpUK1bVSqsAK/PWId5Zpoi+Qk9Cw9Zs
         /lXBkIz/svyLw7M0DCL/Yu+KoG8rU43+vvSuYBCmwly/YMqvCY0VfENUzILZh5XEb4f+
         Wg+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148062; x=1798752862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yENSqWIkoS4qGs9vtfz2kmvIL1J3umGelvoekbvYr3o=;
        b=YUWjaRZ9f23+0udlS7D2udz9JwUemnWkVMDs2F4t3k7Tw160gcvxG5XQ6SXaqB60jE
         z1EBltTjLs6n9Z4jHfGHFLhCrPvzT3M4LHCHsu/IhSqPnMZIqkLWogRHQWIPNOkX4H4i
         127SEzFyAHBUVOmByJut+TlLSd9w/vNjRoXL51V1v6yZGvBzMoftYqqt2ICtN5zOIE21
         MOEeji65zJuOa1ts2bk09/wdZgbw/X5+G929tY6N6k1W9Agp3lrpArWA2AlK70tyi31e
         /Ons+QXl5pEQBK3szxh4BOnAb55hspKJTK03DS/WZlXUX2pfatV59qYzGb7m/0T4gyU4
         wkCQ==
X-Forwarded-Encrypted: i=1; AL+hErGrHEsxRG5/LB/mwLJy2SpjRzGNi2uTATkHUywNlKIwgONe+WXyID/1cNjEvsbPifHkq0wk/8vRZ91jhw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF+AsGQ4onW3Lumf5JXt9e2HiPVOdJC5QfiO2s9Xf+UaZfQmjWD
	r92GB8mN5O5c6I/BVfd2FZMOxqqbNd1drpBmapYC6dSHHjMpsxG/sOes
X-Gm-Gg: AZFdTZfIQ97u9pC6vclVSUKi0zFj4bxCtN1q9ffKRRV0TM56bP6UmSc8GCh5gaRRoe5
	jD4M/ffeOzIvbkJsYVHxCB3b9davtFms2lWROeBle+ycMbjTJ8ellZFX8qtfdhyRu3QWRkLvmod
	Ey6VNIl0pdVO7d1q/xVz2yvbae/gEeXKgPg9MwPR38xw6mUg5kCv55XhsOLRK78FVp3BTfI8CXL
	0d9qEdWE7b8PkgBA544UiM/MmSX2TYh5S6u0oiZWUSmCTljqwSH/aIyO8yZFadmzywGKH238q5a
	+/w4oMdwAZc4XkCFWiyOvZIwzNgxbsq84eW1VKg7W/PeXM9/czrVspy8YNHlsBQqJBtbPNX+bg6
	FWKW6gYPNa6D1bjCd49LCFsejcAr4QN2rUYYLiumSzfIqHzTmhS78Ad1xU9TmLhnCQ/RW3sFEuE
	JufsKLDVpieKzi5rlLh9JovwyA3V1ca/imed2cMYhL7tm4CT2fmhNj2vXnXGdaXEHSfdezFpcr9
	/fq+6YUF1sFJQwVdJc62zQn7J3cLrSLsD2PMWNO7fhhVq0xAe7TDX+JEbZYr+1dyCQL+IJddcgV
	3wWOIiShd5rbszx7cKFoYKXKML0S9R4KaWZwFnhaW478kCEvDpu9IyuQe3dxTQohGsnGeAuTRZt
	QNBVN5X/DFl+tiq9i858mPS3xZzZA2T35L6+P0fOC3+tqwNfaSPWdaJ1s
X-Received: by 2002:a05:6000:41de:b0:4a8:a1fe:ea94 with SMTP id ffacd0b85a97d-4effb7b554dmr19762517f8f.3.1798148061751;
        Thu, 24 Dec 2026 13:34:21 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:8fab:8939:85a5:aa94:2f56])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm22703787f8f.48.2026.12.24.13.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:34:21 -0800 (PST)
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
Subject: [PATCH v6 1/3] platform/x86: x86-android-tablets: Isolate optional GPIO IRQ clients
Date: Thu, 24 Dec 2026 22:34:11 +0100
Message-ID: <20261224213413.404893-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224213413.404893-1-mauriziocasciano7@gmail.com>
References: <20261224213413.404893-1-mauriziocasciano7@gmail.com>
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
index 5cd200489ee..9f7dc08de5b 100644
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
index 6e6534f8fa6..489ba68da88 100644
--- a/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
+++ b/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
@@ -53,6 +53,7 @@ struct x86_i2c_client_info {
 	struct i2c_board_info board_info;
 	char *adapter_path;
 	struct x86_acpi_irq_data irq_data;
+	bool optional_gpio_irq; /* Client driver sets the IRQ trigger. */
 };
 
 struct x86_spi_dev_info {
