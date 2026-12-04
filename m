Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350622;
	b=0V15Hl2ByazhpeZWDIrNDHfjFcWZiwYLHgw192U6i90DnKSvbTkj6mXt28KnW7ECnwAU
	 tSS6hrj1e3TqDiHQzDv4AmGgE7wa6LMJlFdWbeDDJC4X8V039UFXDLW3vAALxhfOp085e
	 STQ6eTqilWbrM3GdG7HeqCQQaJJk4cAHePz8/F06rHi7XkKTirCCl5/gnl5UyHZl51SwY
	 TwkQnJ6TSqg1TLhMuUF3FfA+UIBVC7gII64QEkiE6+19CLnbiYbKUyJpPC9POpXJ6wM/S
	 TK27yntluhv19rAd+kGeOUWMliwh0ZFP7/iYDACz6tL5m9Ptxjt3b8gLTp5obGRnilA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350622;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=mr+LKFAbtYlwcVuvfpBsCER5GHPthpxWYmKSEi14UZ8=;
	b=LKM843ZW7KQ8ScdKS3t9SGHtjORneJEmZnlhgNY29STZO2FcaY2EEfIUfO/Z//cZp2C0
	 fGcWUcpaiTrqXbrwQMqnawq9Y0bRJY5IJ0A6HBahRBOVMF2uU1Rsq1bhlZyEKEQ4hvMe8
	 m2YkpNSxuVYZXGHNHro0a/lCcBR/Wlb/BiDxll8Zrb2D8Y1jbK/tJ2jS+bHmhFEOg/uLN
	 ssvXVoiCFJKC1rwnShK8o+eP7gzYav37S9WrgyHAuBdAyKKjOe/PUa9zsKhQGN9WdP3Mk
	 vxpqGPVgjEm2uC4hxyP1Afj9Zm7jW7o/TMIJO7TS5eyYHzc/Aa6ZaVhgVL7RTw7Aocg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="d6/gFfQI";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A280606A322
	for <linux-input@vger.kernel.org>; Fri,  4 Dec 2026 02:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A280606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=d6/gFfQI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=mr
	+LKFAbtYlwcVuvfpBsCER5GHPthpxWYmKSEi14UZ8=; b=d6/gFfQI0GE/QKqvVN
	S9Z/GbGL+v0av/uUGdhpezWT/6aEZ2iNE6qYYRlUxxLJDdP4otpBppuL1IEY2+FL
	16KGO31AQezfLnwSaB6WAomoWH40Ks3L+NjvdmZCOK34j42vMgEQhekT89mKVlMD
	YTbcXVXhVMriIrn/+dG3iliQQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgB3tpCZIhJrj2M7Jw--.3016S2;
	Fri, 04 Dec 2026 10:16:58 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] Input: qt2160 - use IS_REACHABLE(CONFIG_LEDS_CLASS) for LED support
Date: Fri,  4 Dec 2026 10:16:55 +0800
Message-ID: <179635061554.74470.11008662245320906616@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:PygvCgB3tpCZIhJrj2M7Jw--.3016S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFWkWF17Jr4kuFWxCryDKFg_yoW8Kry8pF
	yrCa1Fkw40qa1xZw4qyF1q9Fyayr17Ww129a17GwnYvF9Ygw18tFW0yFyrtFnIyFy8Kw42
	vw4DtrWfJa1fA37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUhvtXUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hoO1msSIprudAAA33

With both QT2160 and LEDS_CLASS modular, qt2160_register_leds() selects
a successful stub instead of registering the controller's outputs.

Use IS_REACHABLE for the LED data, callbacks and registration. A
registration failure still propagates from probe, and built-in QT2160
does not call a module-only provider.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 0e47e3dccfcf ("Input: qt2160 - add support for LEDs")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built qt2160.o on x86-64 with GCC 11.4 and W=1
(CONFIG_KEYBOARD_QT2160=m, CONFIG_LEDS_CLASS=m). No runtime or hardware
test was performed.

 drivers/input/keyboard/qt2160.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/input/keyboard/qt2160.c b/drivers/input/keyboard/qt2160.c
index e045475dbc5f27870d5ec8f67b62aa21693a2307..d8374da0d109607e3af3102264db5f4cca1b23a2 100644
--- a/drivers/input/keyboard/qt2160.c
+++ b/drivers/input/keyboard/qt2160.c
@@ -41,7 +41,7 @@ static unsigned char qt2160_key2code[] = {
 	KEY_C, KEY_D, KEY_E, KEY_F,
 };
 
-#ifdef CONFIG_LEDS_CLASS
+#if IS_REACHABLE(CONFIG_LEDS_CLASS)
 struct qt2160_led {
 	struct qt2160_data *qt2160;
 	struct led_classdev cdev;
@@ -56,7 +56,7 @@ struct qt2160_data {
 	struct input_dev *input;
 	unsigned short keycodes[ARRAY_SIZE(qt2160_key2code)];
 	u16 key_matrix;
-#ifdef CONFIG_LEDS_CLASS
+#if IS_REACHABLE(CONFIG_LEDS_CLASS)
 	struct qt2160_led leds[QT2160_NUM_LEDS_X];
 #endif
 };
@@ -64,7 +64,7 @@ struct qt2160_data {
 static int qt2160_read(struct i2c_client *client, u8 reg);
 static int qt2160_write(struct i2c_client *client, u8 reg, u8 data);
 
-#ifdef CONFIG_LEDS_CLASS
+#if IS_REACHABLE(CONFIG_LEDS_CLASS)
 
 static int qt2160_led_set(struct led_classdev *cdev,
 			  enum led_brightness value)
@@ -234,7 +234,7 @@ static int qt2160_write(struct i2c_client *client, u8 reg, u8 data)
 	return ret;
 }
 
-#ifdef CONFIG_LEDS_CLASS
+#if IS_REACHABLE(CONFIG_LEDS_CLASS)
 
 static int qt2160_register_leds(struct qt2160_data *qt2160)
 {

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

