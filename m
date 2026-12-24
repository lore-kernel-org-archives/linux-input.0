Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798154987;
	b=Z9HGbybcSxGXt4HXJxiH48Ob2JY4FGgV4sJx4sVmmvjCnmaS0SYNRoh9bGBl4Kd9wsnn
	 u9wBOilZL/WowqYtSj9x7MRUEQSCicGq2Vtc4F8Q+RS6tK1Xv1+J5kR2GoAvK2WeCTEUW
	 hDIkIka1ZaxYJnIQP1LZO9Ln5O2FzGjmPkOVe94SyVMxQvNOyg0kVh9rRaf0h/DxHR3xU
	 yL+ho1vSoQ3m+K+Vq7jeWqm5LgueY3RgT1EOfVpc6eW4dGBdEwQKeMoXFsxRlCB6K809J
	 VMjTjL+EHBfC+wENb/er3VIS46g8J2yZXeXTbh0jTD3nlbF348b1ZNWtHx2IZGWIUeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798154987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OyxeVGk0xQsUudcA6diW3a1z0ZpICkrTBknSA2qZF6w=;
	b=v8N7y5uCZKcUqQE9X+hNzR7bVlBMT+P9L3C8+EyLqOv5e633ArKJWAFAWqcBe+D81//A
	 pWxt7tvzTEVQREaK6sZZFTY3w73HAbPkSErXysVh9IQMQkO9C3NczG8N+J3KtiIRGtimR
	 9N5BnxyqT2SzymDvw6nKGW53MaH5VWVMiMkdh6AlL2Xxp78ACis2CEZuWsPVzgLKzBfjh
	 j+8Yy5juxQ/00eBHCB+BEc7V/yyAqAQY8kN9sVAF7WHsRIEunwcuJv6vn2B1gdaxorb6T
	 HM/HuqMm5LZjKsotCriASVFMO6cJOCtB8Mzgv40X/W9mnX9EgR7deIdaHBbboq7EbZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJJVGxnE;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52545606A337
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 23:29:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52545606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJJVGxnE
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso1852031f8f.2
        for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 15:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798154985; x=1798759785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OyxeVGk0xQsUudcA6diW3a1z0ZpICkrTBknSA2qZF6w=;
        b=RJJVGxnEWC6o3Ylp/LszBAcRvnJyGYVLN1e+UjhxxTsb4kMYI4AyN3l47az/TYFSjx
         QfW+ExZMatARY+mXYQNOlfHf8QOnKZ4UuB8Z48mftfBd4iPnC1dqn/dBu8cVPJNwaCM1
         8vJXWqU1/Bq384VzRLtCG072MuFyPR7qg5jab0TmiE/gEpdokboHgAQhG1y2DHZWWGI4
         1UaCO2I8eLXvwitngULBxc63MQjCoBKBqu9EeZSiFROwL7hZ0VTCy/S4H7vNbhMCT2TJ
         uvGAeiqkjURT0j1bY/UpihmmoS8ut76mJOVLvQ/2HMFai/EvOxarZEVo5EQjjSo5OQwO
         2s6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798154985; x=1798759785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OyxeVGk0xQsUudcA6diW3a1z0ZpICkrTBknSA2qZF6w=;
        b=dBKqShIyzhz4f95800fdZppai6fDTvsWURV46fFWv5E0/5yVPWaUo/yhCz8Vxndidn
         YzgaYuk2X10RfVFGENGOgazAkPPcTi16iQRk/9pTR4HJYeerv4GPW8D8cCzAkqDHFiHI
         JbeYENj0ZMkztaEbpO8dfaQTgF2Od3ZYpyv8KmlnhqQaZ0MZPdEtxWC8l5fn5/xeIS9C
         KddDUb/Q6KhO6CYSuqnOklNsxK4srdWAtcFyKV9JIZRYi7UG28wuIp2suibq8ZhTVT6f
         jmYa14Zvrh58o86cI2tm5Wfl6sEQUC81IzXwCu+QLH28ow26F+e/GqovA9D7/pAEoOt9
         t/tw==
X-Forwarded-Encrypted: i=1; AL+hErFK2CgeWHzX8IsjvEomORKe6ITHj1tpgfaFrrAqcKTyYlQ82KNAichrQmvTM24SAN02Tc4Reet9iAcwag==@vger.kernel.org
X-Gm-Message-State: AB4q+uEgiwk37rLruhl9SFW6CMcOL7YhGlQS1XThYV0i05gtJtV06TTw
	Ov4qeiApRRro9ljnCwMELwFiNnrMIEEQzIcFVamn/8Ih68Bs61gLH40c
X-Gm-Gg: AZFdTZejrRKlXcHedXWnnHyPp9aIBTsKnKszJJNx3Yz+vIYZ9LPN3RZf8Anp2cBToPt
	7qrS7BQTLFrWBCiiw/Eee/sVB8yJUPV6uyiDhFgG7ypCmmh7yGO4IT4pKmBHR6y39aOwN3Oo5i6
	2dqPAA3P1FAan0kgPwNJCffb7WFcIJw2E+p23gI8G9iPsaw8Ez6apFBJDZHfgLZx0/Mzsrkmjfj
	wQMauuMCiar4qEigTeek46QGp32+ZnqMwL/bmyoiDFAv9RPYGshP9WUcOPgZ7oj6HMSRW7d6BSy
	ai0ciZOKukB3QIMc0zOnv2pp/0lQxsO1PB/TflQut7YJzEm2Q++R6iUtBZtU7N7McGSc44n8idY
	kqjBdHIsUNK1oTxDRWARLzK5Jju76h6Jt25rhumjHxAZEFwCBKQ4MgfY4K798h+MRE0GA9k4o9Y
	JC/AX++qxLLSF9gieTjIotMkGVsrRM4mlIYhEvMY0tAa5r3G47xZxaoskr37SFo/qL2Yw89itTk
	waD6RK01O6yNjH0OhiQJbhW/GbV4d6qNlQg29TfLCaK2xt2E8K6dn1tqIUqHeTQ45zKyMgDPHTu
	NNP+b8OU6751nKVjnCGFvy0Nxz6hFM95+TJXePHniHs6uPoz4+6qAOV3anJ/0UKMlUmkTXGH8uH
	sm1Ufbeu92r9IjNdM6jmWMwSMKT2k6mcxw1FqhNOQMZv9BdGAGqWp4KQQ
X-Received: by 2002:a05:6000:1863:b0:4f1:5599:6873 with SMTP id ffacd0b85a97d-4f155996ba2mr2326805f8f.20.1798154984615;
        Thu, 24 Dec 2026 15:29:44 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm24695550f8f.34.2026.12.24.15.29.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:29:43 -0800 (PST)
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
Subject: [PATCH v7 2/3] platform/x86: x86-android-tablets: Add Yoga Book TS3A227E
Date: Fri, 25 Dec 2026 00:29:34 +0100
Message-ID: <20261224232935.572695-3-mauriziocasciano7@gmail.com>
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

The Yoga Book YB1-X91F/L firmware describes the TS3A227E headset
detector as a secondary resource of the RT5677 codec rather than as an
independent I2C device. No client is therefore created for it.

Instantiate the device on I2C1 at address 0x3b. Let its driver
request the active-low level interrupt. Match the button reference
to the nominal 2.7 V output of RT5677 MICBIAS1. With the Android
kernel's 2.8 V reference, a Blukar headset produced spurious
volume-down events on resume. This setting changes only the
detector reference.

Allow one second for the plug to seat before impedance detection.
At the default 90 ms the switch sometimes classified a JBL headset
as headphones. Repeating detection without touching the plug then
found the microphone. At 150 ms we also observed an incorrect button
event. One second is the next available setting and adds 910 ms
to the nominal insertion delay.

Request pinctrl-cherryview before the one-shot probe looks up the
interrupt GPIO. The client driver supplies the trigger flags.
Make the detector optional to keep the BQ27542 client registered
when its interrupt provider is missing. The sound card still needs
the detector for safe jack routing. A failed setup leaves audio
unavailable until the tablet driver is loaded again.

OpenAI Codex assisted with trace analysis, code, testing and the
commit message.

Link: https://www.ti.com/lit/ds/symlink/ts3a227e.pdf
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 .../platform/x86/x86-android-tablets/lenovo.c | 36 ++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/x86-android-tablets/lenovo.c b/drivers/platform/x86/x86-android-tablets/lenovo.c
index e45188094f030..eed9860adf54f 100644
--- a/drivers/platform/x86/x86-android-tablets/lenovo.c
+++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
@@ -262,7 +262,19 @@ const struct x86_dev_info lenovo_yogabook_x90_info __initconst = {
 	.init = lenovo_yb1_x90_init,
 };
 
-/* Lenovo Yoga Book X91F/L Windows tablet needs manual instantiation of the fuel-gauge client */
+static const struct property_entry lenovo_yb1_ts3a227e_props[] = {
+	/* Match the nominal 2.7 V output of RT5677 MICBIAS1. */
+	PROPERTY_ENTRY_U32("ti,micbias", 6),
+	/* Allow the plug to seat before measuring its impedance. */
+	PROPERTY_ENTRY_U32("ti,debounce-insertion-ms", 1000),
+	{ }
+};
+
+static const struct software_node lenovo_yb1_ts3a227e_node = {
+	.properties = lenovo_yb1_ts3a227e_props,
+};
+
+/* Lenovo Yoga Book X91F/L Windows tablet needs extra platform descriptions. */
 static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __initconst = {
 	{
 		/* BQ27542 fuel-gauge */
@@ -273,10 +285,32 @@ static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __init
 			.swnode = &fg_bq25890_supply_node,
 		},
 		.adapter_path = "\\_SB_.PCI0.I2C1",
+	}, {
+		/* The jack-detection IC is described as a secondary RT5677 resource. */
+		.board_info = {
+			.type = "ts3a227e",
+			.addr = 0x3b,
+			.dev_name = "ts3a227e",
+			.swnode = &lenovo_yb1_ts3a227e_node,
+		},
+		.adapter_path = "\\_SB_.PCI0.I2C1",
+		.irq_data = {
+			.type = X86_ACPI_IRQ_TYPE_GPIOINT,
+			.chip = "INT33FF:00",
+			.index = 77,
+			.con_id = "ts3a227e_irq",
+		},
+		.optional_gpio_irq = true,
 	},
 };
 
+static const char * const lenovo_yb1_x91_modules[] __initconst = {
+	"pinctrl-cherryview",
+	NULL
+};
+
 const struct x86_dev_info lenovo_yogabook_x91_info __initconst = {
+	.modules = lenovo_yb1_x91_modules,
 	.i2c_client_info = lenovo_yogabook_x91_i2c_clients,
 	.i2c_client_count = ARRAY_SIZE(lenovo_yogabook_x91_i2c_clients),
 };
