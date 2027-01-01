Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790468;
	b=TfDrEoxc2lPyjd8aMTcpNY+S2X/2ZvoZdjMWRmXWwEk2t8gnTEDewtFlqvbHZ0s7uv9e
	 j4EHWBHWQb0iSmxvTOoJRjMA4wCIuFEsejkIeYcwWc42Rlp0WpOBvHS2eeFVdtECqgQDI
	 DSO5BRpzVttKytLHO2Pj9GpA3hKFsAlePUE2lOyo4rr3N3t33WshpxlGXyrMeBZYZzz3C
	 3nnqyeElgweWs96tZCgiCgwuvRQ7+0mGuTx9PJhGCUfVEzNHRY5/FcEnaqRqZ78+8aBxF
	 IRdSvBekdEZd2S8L0KBK2v8JIZd1RgCJPGQrZOZwaZad3f6XNV/Tj3E/lJOv1d19QVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=O+DXUd5EkP/neXsbWUE5WNb8H8VodDHyzk68aemOGR4=;
	b=S7u8nznqZNYvO6xoKZ0/055uXVG50q3vtpwyk9HJ63/QdKUkyHEJPTugAPi5TCZJdCgI
	 4xuh7UeIG/eI0Fq3VanxjWN1llynjlDzgoeVj5/pA5Ql0k9ia2y+VZy9CYG5y8C4BBj8v
	 I/L+4+SXMvvmNDcF6sxPWNcGXD6SLgHmDZsQw1Eg2COUeh10Ddy7ejw4isuUw4aP9v4mm
	 MR9Xrz2v3GLaHsjjXu+oWtFHRBpJmKxpNzA9VS62FSummcRmSdP6MFq+Rpaf6GoF+wk10
	 GMW3wiCT3KTIcbmRQ89crbQnItH5OAenNz8iKP3UWWIR3OpLNSGYU55a8yFSRxg7e0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bwy8S7F7;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E4BE606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 08:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E4BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bwy8S7F7
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3cf7885586aso873021fa.2
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 00:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790467; x=1799395267; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O+DXUd5EkP/neXsbWUE5WNb8H8VodDHyzk68aemOGR4=;
        b=Bwy8S7F7QqAB8UcSoixopWodcqfUE5oKfJgQnyD/3Tiacov8Sm7KDjglqg6NoK3vM7
         Z3LBoNlrwxkoTp7UXcsEIfJ0pyYDhQwFikG98X0I261mMdLoABOrT+B+RfekERrniclr
         M5mhaM67r0Cs9aMFI7DOvIU6aKy0Z56wQvLM9eVwh0G00yUAxdPc1voFbbOCg+eQJY63
         Zpe2Kk9DDZxdSpbQN4RxpzPgDFeMXTHVEuL7NWoXb+XLcLZNqbaY8pmOjUt6QwcIYHnj
         qQbSbaRowRf46hpbyi2sCdJIwKzpgTyRzXZw0mIsTpse7l7DLM9hkqti8tI3rp/yS4x/
         k/sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790467; x=1799395267;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O+DXUd5EkP/neXsbWUE5WNb8H8VodDHyzk68aemOGR4=;
        b=bjtgKayzl1iMG42qDQDVyaVdKB+uEz20nQGJ1RgNisOURjJtkk1bHrTHzqJ0OAg6mZ
         RzByCA1aobroWsE3EMBU+NzYtP9xsc5G0tGIpguA+COtDvUZm2gOo4v6JlAtoJJ5Mg0c
         /nqViQqmGuJYBTufFLxWNkPFyM1bCVgYDzUvGgsqvh5BgIrsUyyzQhfLsRdREJfOVQP3
         ZVS7yC122FUxxrt7vsT+X5jfidnK2YnWUHcgLC/gehl+hRI28uNdsrgQ1XTrbYIztGDs
         funaxRKr2lH9L/Ndu0/bNdVulkh8+cBWfLWhiglzpx3pIIaFsl1+0FkqRyhtDbSjmreM
         UFpQ==
X-Gm-Message-State: AB4q+uFS+a+MY4UjGZ2FHw//38YLZ3JdR402JoiQI1zaBr0vhKMMfpe5
	1Vx39zzhd0JmyNpTYM8yFuLi27RgtANKMBE0GnMN+BAVHYcV4VR9mnVl
X-Gm-Gg: AZFdTZc0B83PaK/XnIC9rffA5L9ifHCWeCZSQm/kFauUWz8Tl667cb/CKdvWVWXFNEg
	hWJh2W03iUJloJ747aEU+AWlwda+KbQzBa34+lkuWTHBHNvCcKZ2HYXdO4iZhWjHDEcrfb1+AAM
	b1oBMSzATvz01lsG8nceKdycapexKZTD8Ebh56/JjJh3Cwzr+WywMmGJqzn5dPij7MvXLH/Oycw
	7NZmSorzRWCcZSUHvAHhtUXL2k5kmgfV6q4h85zPYmwpj5PMQ/ECD+BKpar0zXCrQgJzmBZ+i1U
	Yng5hYAk6Ec5S8rD72Crqr+kZbJWOJjXGQywQDdxlxDrbRoW6gr1axs/4DMgxagay6ApJvf7AQq
	cZKSEbLj13NL5glmgIXuBJMr5DRe5i0BpP2OcWno4H7T4HmBdiDCtwWiC8UZCnG93hNygc4/71R
	+QM999bFxmD1oXv1e1INUzdkLpfRZZnGh3cgdzhkO8JM9uAkFKi4Qq1KRu2gWBpz7EUMaztegud
	OxYGGWlUANgJxoDMDJa+okh0ZBkeOr1tUpX9C+HPejpUgHd8hf0FWM71QiPbx1PxyhBCIsEkGo4
	QUjjInJUHZpxziZOM5OYndkY5ENp8+TAiVT9dDL10DEiegpxPVA=
X-Received: by 2002:a05:6512:3e0b:b0:5c5:9306:2840 with SMTP id 2adb3069b0e04-5c5a3cfd773mr6683253e87.19.1798790466475;
        Fri, 01 Jan 2027 00:01:06 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.01.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:01:06 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Subject: [PATCH] Input: tps65219-pwrbutton: fail probe on config errors
Date: Fri,  1 Jan 2027 11:45:57 +0400
Message-Id: <20270101074557.436-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The power button probe ignores errors while configuring the PB pin and
unmasking its interrupt. An I2C read or write failure can leave a bound
input device with incomplete button setup.

Configure the pin before unmasking the interrupt, and propagate errors
from both register updates. On either failure, make a best-effort attempt
to mask the interrupt: its NVM default may be unmasked, and an I2C write
can have taken effect even when it returns an error. The new failure
paths run after wakeup is enabled, so use the managed wakeup helper to
release it on probe failure and driver removal.

Register the managed input device before requesting the IRQs. Input
registration adds a devres unregister action; requesting the IRQs after
it makes devres free the IRQs before unregistering the input device on
probe failure and driver removal.

AI helped review and draft the changes. QEMU/KUnit used controlled I2C,
real input registration, and substituted IRQ actions. No TPS65219
hardware was tested.

Fixes: c8cf6e2328ce ("Input: Add tps65219 interrupt driven powerbutton")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM64 driver object and PocketBeagle2 DTB; QEMU/KUnit
controlled I2C and real input devres with substituted IRQ actions.

diff --git a/drivers/input/misc/tps65219-pwrbutton.c b/drivers/input/misc/tps65219-pwrbutton.c
index 3d89be97aec6..5cf221569c01 100644
--- a/drivers/input/misc/tps65219-pwrbutton.c
+++ b/drivers/input/misc/tps65219-pwrbutton.c
@@ -48,7 +48,9 @@ static int tps65219_pb_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct tps65219_pwrbutton *pwr;
 	struct input_dev *idev;
+	const char *failed_op;
 	int error;
+	int ret;
 	int push_irq;
 	int release_irq;
 
@@ -70,7 +72,9 @@ static int tps65219_pb_probe(struct platform_device *pdev)
 
 	pwr->dev = dev;
 	pwr->idev = idev;
-	device_init_wakeup(dev, true);
+	error = devm_device_init_wakeup(dev);
+	if (error)
+		return error;
 
 	push_irq = platform_get_irq(pdev, 0);
 	if (push_irq < 0)
@@ -80,6 +84,12 @@ static int tps65219_pb_probe(struct platform_device *pdev)
 	if (release_irq < 0)
 		return -EINVAL;
 
+	error = input_register_device(idev);
+	if (error) {
+		dev_err(dev, "Can't register power button: %d\n", error);
+		return error;
+	}
+
 	error = devm_request_threaded_irq(dev, push_irq, NULL,
 					  tps65219_pb_push_irq,
 					  IRQF_ONESHOT,
@@ -100,21 +110,31 @@ static int tps65219_pb_probe(struct platform_device *pdev)
 		return error;
 	}
 
-	error = input_register_device(idev);
-	if (error) {
-		dev_err(dev, "Can't register power button: %d\n", error);
-		return error;
-	}
-
-	/* Enable interrupts for the pushbutton */
-	regmap_clear_bits(tps->regmap, TPS65219_REG_MASK_CONFIG,
-			  TPS65219_REG_MASK_INT_FOR_PB_MASK);
-
 	/* Set PB/EN/VSENSE pin to be a pushbutton */
-	regmap_update_bits(tps->regmap, TPS65219_REG_MFP_2_CONFIG,
-			   TPS65219_MFP_2_EN_PB_VSENSE_MASK, TPS65219_MFP_2_PB);
+	failed_op = "configure power button";
+	error = regmap_update_bits(tps->regmap, TPS65219_REG_MFP_2_CONFIG,
+				   TPS65219_MFP_2_EN_PB_VSENSE_MASK,
+				   TPS65219_MFP_2_PB);
+	if (error)
+		goto err_mask_irq;
+
+	/* Enable interrupts for the pushbutton only after configuring the pin */
+	failed_op = "enable power button IRQ";
+	error = regmap_clear_bits(tps->regmap, TPS65219_REG_MASK_CONFIG,
+				  TPS65219_REG_MASK_INT_FOR_PB_MASK);
+	if (error)
+		goto err_mask_irq;
 
 	return 0;
+
+err_mask_irq:
+	/* The IRQ mask is NVM-programmed and a failed write may have taken effect. */
+	ret = regmap_set_bits(tps->regmap, TPS65219_REG_MASK_CONFIG,
+			      TPS65219_REG_MASK_INT_FOR_PB_MASK);
+	if (ret)
+		dev_warn(dev, "Failed to mask power button IRQ: %pe\n", ERR_PTR(ret));
+
+	return dev_err_probe(dev, error, "Failed to %s\n", failed_op);
 }
 
 static void tps65219_pb_remove(struct platform_device *pdev)

