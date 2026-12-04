Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350566;
	b=40aCiX8Vbmcz/qO1wCKKpPCc4eSGlQkxCvrolZb4Xk+77tJ2HG4RYkLYG3KyIW8wFIdj
	 wCJtp/wFWUrOO1/0dgROujONNiN2NKY/usp9HMzxHOc05E2gewOHx/FWb4WvBhuvxCWnz
	 DtUA/8/298SGsNeoW8D2BkBhfNNV3WOThzYnhlk1j9r+/pTHjKQcYBvKCqyCEpcj9iOIl
	 MWFleokFG691523rfIxwKOxovuGORBTDnlk/T2+P/FM5VAG8zR0i23mBbkqdhbHi7wtBR
	 qbN9GWVX5WR8OvF/+3e3Ws/CSmjO/6dd+F1kFcuOlr3FVNdVjvBCnaictvHhObeNWBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350566;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=W/NtqjHAw0JJZvtXuMr31st51e+Xzrs7PUfg9uE0Znk=;
	b=b+KoqXvXlNVP/epfJz0Dm2/zc66s79ru5ptOJBMfwSkvrbg/rpB6uRz/1rG/jXnqTNGg
	 mvFx318dC9YkvchbE8lhDBpb5ad3qdafR613+Z0fbel0ryHGfCydluh7FjjEZb0xlY5EF
	 3BVd8j3cdMEL1KEKWNlSq7glyflNtzEa3o1Kc70sLN+dzKw7QLryCjBtWPeUT9azifF75
	 Hu2Zh4IPGsawvP3JVZZC5H7/g17Smsg2SBBlqUmIqPiA3b2AYXo0+3KnRH/9ea5Ed+VhD
	 rPgtvonwBArw98LINDtOjA7swNH9oZwi9mDK0C4o1uXB78KPXbdnnOits8j1Pm+Rv8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=d902bc19;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2ABD606A334
	for <linux-input@vger.kernel.org>; Fri,  4 Dec 2026 02:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2ABD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=d902bc19
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=W/
	NtqjHAw0JJZvtXuMr31st51e+Xzrs7PUfg9uE0Znk=; b=d902bc19rvJ7fCplxK
	duALRTgYgYhz2W+VpxWh0JqhSwMGsFQrPqR68vZ5J1mOwnMWKBzr6sV/x0vgNGqx
	FxxxU2nofkEsT5wNul8nnUvrWogzNIDfB6NsJ0Ce3GgDjoBaAMFsk4IoFqu9aGky
	5YwALkgaFj4JXTZHuu4ga1z+0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3X9ZfIhJrTJvrLw--.42506S2;
	Fri, 04 Dec 2026 10:16:00 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] Input: cap11xx - use IS_REACHABLE(CONFIG_LEDS_CLASS) for LED support
Date: Fri,  4 Dec 2026 10:15:57 +0800
Message-ID: <179635055707.74470.8799988367750141440@163.com>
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
X-CM-TRANSID:_____wD3X9ZfIhJrTJvrLw--.42506S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tF1kXF1DGrWktryUtr1xGrg_yoW8uFWDpr
	WrCayUCa1Sqa17Xw4qyF4qvF9Iq3s7Zryaga4Ut3s5XFn8uw1rKFs0kFyrJF18X3Z7Kw1a
	qr1ktr43Wa1rZwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUhvtXUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gAAyGsSImDeewAA34

CAP11xx skips LED class registration when the input driver and LED class
are modules. The sleep decision also needs to agree with whether that
integration was compiled.

Use reachability consistently for registration and the sleep check. The
existing device capabilities and firmware LED descriptions still decide
whether any LEDs are registered.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: efe3b616f88c ("Input: cap11xx - add LED support")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built cap11xx.o on x86-64 with GCC 11.4 and W=1
(CONFIG_KEYBOARD_CAP11XX=m, CONFIG_LEDS_CLASS=m). No runtime or hardware
test was performed.

 drivers/input/keyboard/cap11xx.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/input/keyboard/cap11xx.c b/drivers/input/keyboard/cap11xx.c
index 6ef70bc52640d8814636da238cc73e8cba8092cc..1f9014ebfcbe4dd5e327c59225fe5ce324b2528d 100644
--- a/drivers/input/keyboard/cap11xx.c
+++ b/drivers/input/keyboard/cap11xx.c
@@ -55,7 +55,7 @@
 #define CAP11XX_T_RST_FILT_MIN_US	10000
 #define CAP11XX_T_RST_ON_MIN_MS		400
 
-#ifdef CONFIG_LEDS_CLASS
+#if IS_REACHABLE(CONFIG_LEDS_CLASS)
 struct cap11xx_led {
 	struct cap11xx_priv *priv;
 	struct led_classdev cdev;
@@ -377,7 +377,7 @@ static int cap11xx_set_sleep(struct cap11xx_priv *priv, bool sleep)
 	/*
 	 * DLSEEP mode will turn off all LEDS, prevent this
 	 */
-	if (IS_ENABLED(CONFIG_LEDS_CLASS) && priv->num_leds)
+	if (IS_REACHABLE(CONFIG_LEDS_CLASS) && priv->num_leds)
 		return 0;
 
 	return regmap_update_bits(priv->regmap, CAP11XX_REG_MAIN_CONTROL,
@@ -399,7 +399,7 @@ static void cap11xx_input_close(struct input_dev *idev)
 	cap11xx_set_sleep(priv, true);
 }
 
-#ifdef CONFIG_LEDS_CLASS
+#if IS_REACHABLE(CONFIG_LEDS_CLASS)
 static int cap11xx_led_set(struct led_classdev *cdev,
 			    enum led_brightness value)
 {

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

