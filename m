Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148066;
	b=wRlJPiYSRDCURpGF5MK5JcK5WqiNaAZajLB4ZzC5bgLQhQXLdxg+uG82gsWMLdZIaQhF
	 pVWjx0upXQ9eRv08AeUGFtebk5jXR3JLFU0OElGjpjBnHgb+IFvMGAJwhHvQk1JaEpQAb
	 FWmIR65PkHn7Iivctu854R8sI/ZqMSZgGuHuSYo6/UmqnK84Dbo228W6OcrTqogo6LkJZ
	 loCvAk/VAnwpqfai50ZrJ+kVelIGOI8u9WQEgKaRJDNEayaG8MIGE29v60jHtx8n0tkOd
	 MHoB6NXiqz1pjo94HJ2NER2OXDnluFzjJdtiWz6cujwa5togptk5rZS5ZOBokmyZdwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jgKN4M2aE5WZoz2DclzVLTaxmfINiXz1sWOB04eHmo8=;
	b=lpomAzkf9xdCZv7MeFceFqioeJzIudiz3XP8MwMYUScB39GULalATRNUv3Q58icpXHgz
	 K3VHLJod1Y+0KMVvGLUFg33hRFXWbADjWGyfnkVU+z+KyNqnw4yv98ik6Lxx+0u3BoRmI
	 urC6STl86bit3AjAJr+THfYeNV30SBQR+XqPceqE/PVkoMqdu2gAx6DscsfPvxqQMeEqy
	 nCrBxrA4PFYIA5F5GpRoG/D/3ce+WmIIk9QthzsGqIOtID7+90M7myRfnKfk39lIcwyOg
	 Bg2u8TXUcfJJis3kKmFucOfABcfmQ6Zissmvn0Q0A1GM/DFJzxfzWV/7lAbNJX08mnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aofUonlI;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C39606A336
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 21:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C39606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aofUonlI
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efce28383aso1943229f8f.1
        for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 13:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148064; x=1798752864; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jgKN4M2aE5WZoz2DclzVLTaxmfINiXz1sWOB04eHmo8=;
        b=aofUonlIH/QRSh3uVLeKfYDBYAIa9J45Lp4BaFd1+Gkc4jKPJSpz1YFRu6nbELhGsU
         E6UGNTZTGJD7SFg76rom9DYJBbdWsKUW7nwbCnqvW0AyExMc4HMxpaP62s4abpRorlyB
         n2N7sgPICEl2E6V3D2RTuqaXMQW99cJ3Ol2OAXRyYNrvsL9X9LZo8Jfat8iK6LPPZWSV
         BUdJJwRgNDEEOTBbZRTM5PdICzro371FNSm4la+kek3/lm7kf10HcIaFn5Cv5oXrYsca
         Ge3PF1yrbs8J5ZOGGHxdL+RtmUpKcsWSlS7aWfCXl6F136IvXnNttzo7lKIiSHfApvGk
         M7ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148064; x=1798752864;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jgKN4M2aE5WZoz2DclzVLTaxmfINiXz1sWOB04eHmo8=;
        b=vZwHdkbUoae3RvKOolPa5Y5Es6h1NRRGCQmPU6Qq4O+xvNLrY6Z2S1uOSGxQkSdW7Z
         3ZPvC1F+HK0T8GZt6ZAYNagH+RH/tgLT6btCp/mpxHwz+K4ZRURnO4VgEH6DOMnK/5OA
         4yX4hjV/o66kR8MIc8pEZOSl2E7+IJXXiQOZL7KDRnyw628od744/2uHJA3iegUeWvoY
         MjfazjbyFYYU1EYHDQbkUoWdMq/ekkEm6ewFz2XqsoToySlDpsrVtOsCpdTnQINyKmhl
         tZPIHW29jebAMZAbjDvOgDaJSLJ3MRIPi1l8g7VFLa9bbZgJwKW5FO9qe0cC1i1zJ1rF
         fqDg==
X-Forwarded-Encrypted: i=1; AL+hErFj3kNngg5X38pFiq0E3oeft8iMv1Y/d9OkLft6tP0VuV+cgPyMKyiYvSOXinYaA/mFE3I3dmkqJ4WCZQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHYQ1BwMNlQLcwAF93WNwy0ApBvYbD9JIQ7dcXCAD7no6H15EEz
	WWbgRW+fKcUF9ADbvk6W0SKI9tFkGtbfIOy4yJuNXGuh79hM67U5oM4M
X-Gm-Gg: AZFdTZc8OSuipanrLxGe9N8RGS/duYv2QwpkR6z0BYQJ/yeHkcwpo9d6wYWUDz9Fg/1
	VNVrDSm2W21atsVLzJe3JCIGNH0o3JGKzmLUyekJ9hST1MQPKAqbEjBRRe6smaYlezrv4C/zZJ+
	6mZf8jhqRbM98MIhbdPPjtu+9QwwN+RfYLzdkOiNWE0K1itnVnh/E7bXgmS4OVlsFb+slKRSNfO
	PfcSjaHo9iWFWKBl3ptTmllc8Nm5Zn1ZfqY6RHOrAXnfJ+wdh6ZGdhSUKOBpP2aj4+Rec2b4RpM
	PwoEbt4bq8nRyERlbJ7mkeaGACBsNsV8UEoC+UZLPxAhkWd4/baxWzHjAMxqd+G0nk8H2P3v/SI
	025AsfnlEmfaF0YNCeHOJHX57i+y7349ldwZAf6LsJymiFeyeIcoJw88W2sduqWAfmJx6FjbQj3
	vWZkYmfiPeXD/4OSUAhhxkYgki3nW2UH6wKm7w5RK1xd+v93mGlnbGIqR53DQdJv2wdP5YqPOjC
	CLPVVhZUljCjdestnceYqSgjWU/Pa8q1qkgMhved1daNCWgRMRGsInevkKa/T5aP6CSLr5fkFhK
	MfXuyLofFN1m+xPZNHs3pXDrc3wD9omSSQmy+z+XaaGL0CDrsC6kKP30oDXOacSgqpd8wTP8/qB
	4FDwBYzG53bJE9SCy3jiSMPG/sTeMWwdxBV4=
X-Received: by 2002:a05:6000:2283:b0:4f1:5064:ea0c with SMTP id ffacd0b85a97d-4f15064ebb5mr4854965f8f.30.1798148064517;
        Thu, 24 Dec 2026 13:34:24 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:8fab:8939:85a5:aa94:2f56])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm22703787f8f.48.2026.12.24.13.34.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:34:23 -0800 (PST)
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
Subject: [PATCH v6 2/3] platform/x86: x86-android-tablets: Add Yoga Book TS3A227E
Date: Thu, 24 Dec 2026 22:34:12 +0100
Message-ID: <20261224213413.404893-3-mauriziocasciano7@gmail.com>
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
index e45188094f0..eed9860adf5 100644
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
