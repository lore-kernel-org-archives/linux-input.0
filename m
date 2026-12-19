Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675184;
	b=DjJqRp6nW3P4QwJJfmEGiIcrcduJbrathQhS2qiauAkVggRQsi5JW5LuInhQtrHC1BbE
	 LER6vWGAVhZJmfFFvFr5hDvGKuKw/flAcPTrRR7uKEifRoUH3oZsRhfL1fBl0z47VQL/4
	 ZhX+tMWBuszzN52DkVBAiYB61+cJE0NlQh0+z2dYCou7dvHMvECvQdCu819IW/YsPq+lg
	 LCHEa/WoGIu1RjjrTQH+3M3/3GfrkSmeCsFeIz9EN5aqGAQwY2Qz+b9KVRPraf9dpYPWx
	 PXLfk9TxaR/gF7jw2K0M5T9NA/WJNx4Z5jPRyzLyynlgH7J32YDz6y1FtIe/150M9NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=7NpCANxYXT6Dj0Vvdp8xwMFz72+cdC3q9G5MzbQ+Xns=;
	b=PFQPV1vlDyFh68FblzXnqtMDz8QItaYADaL+zaCTctobE7ZEXeDZ6SfxdjpKQn8YxeWV
	 rY1sXr5Q67I29vaSIurh7S91n2KpDQlIhr+u5Pv6XkUx2TztWOSjg9LPuPCcaEjLHG7zn
	 91ajFHG326vdrM9zdeuXBAjnW9g6NGHhnMZZ4k5E9P0RANX9sMsN1m+SBdyr/LUbkqzT0
	 EnXgBWfsRZ2R0JwH6p+yVfzg10TuoE0MViWY3mhs0sbh3OyEJ10Vv3tU94Y7gk67lATZM
	 ly9WvoSgSVuxHWAJs+G77ClGjxDqBzSbM0PePe6evE/hQgf04pUUg1eIMX0IAhxS/Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6xv9aYn;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31BDC606A332
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 10:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31BDC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6xv9aYn
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-49412eb1474so1789407f8f.3
        for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 02:13:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675182; x=1798279982; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7NpCANxYXT6Dj0Vvdp8xwMFz72+cdC3q9G5MzbQ+Xns=;
        b=h6xv9aYnbZTBhht/w3BwaANHYGIVQT74lQODHazyaWrkRz2fLnGtb5PqrOGjgPJPJC
         hcvzGseS9jvvqg/789ex+7LF56czIlEXIlKoKHfjWP2k0GAb0I0f0j+u/hV4hGodidTA
         YEOgepdhMm4Jb9ErDt0irAkiB3jkYl0x4eTdGJ/WT8NWeHBXVgLZnX/owZz6CdJKUx6h
         qJedPDvbse9NILOfjcP28svrqaaQZrOJc1y2mvNq4wOiRWX7f/SM27tF11tsi0kgdWaj
         JuE3p+vHC4Ju4jZPASiND0Zg6IefgzPQd6SJpXvYOCFBKJuk7eeoQClQipk15NxMODwX
         +vrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675182; x=1798279982;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7NpCANxYXT6Dj0Vvdp8xwMFz72+cdC3q9G5MzbQ+Xns=;
        b=KCosgg01KESb7ocvJlmlOWi2bf20fDLK4basImUeu+m9tcqhrwwHU5X2AHT7XeKgCy
         LKGfFkckMQFrLejWJvub/nhc6Had2zPvcXtTlWzLh4jbYlXFZ6YWxptWykYEZXuAdXJW
         Uif4+uy2JDs/q6T7FL/hxQC3hJ6GqeCwOHS8guBU5xka6oQd5p/pMkGDshbPcQofZZnu
         3/xyha3xDnpQguw50SUXHSji3DSiqWk4U5vYkkIjy2LRATXCotKtupaGg2mdSA7qU1tn
         JRootXKthBtUZoAhst0Dr5n4L5EAzQwNyqXWjVM6OcDH0kcyFQ3kAGkO1pd8BZnCW2jz
         F2ng==
X-Forwarded-Encrypted: i=1; AL+hErGgTKhmN40wCQxoKwHnVL4DadgAuqwMO0bjB+MNaDO26LINVjl8pJXS1WIAUgRzCiiHpc9irDVhOHx3hg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGGyHWrLLLZ/9dS7CjYNiKj2ZHlaBahqlasPLsQ4ND1uvvGjfHa
	6Z5/shiWhGLvt8PNtVNaxGwmAO6rXt62P97xtkb20iyen6LdwUj/IjZn
X-Gm-Gg: AZFdTZfMWvIq0pY5GWODccDSV2Z16Y1i3gLmyRSiljB68z2UmjGiVewWKqU26z3LhET
	Cxj0KYzypUkMoHI+spP+M8oCLh1cl2EsSZ78FsFiSsm26UiaIpU06QN5uLS2l4FEsUTYMVrNLx6
	cGF6qbfhrp1OVugqHnixvKCZ9/wlO3fBUdW0m0G6MQ26JiWInjW4t8i5Z9NjoFfRkaVIZcLbGtq
	USUstHzCO19/tyF+6wpn5I3/u0JiR5YYwvcoRGf22gYvEm3M8wRzHDqasTuaLnwJC7UbRsng3Kw
	TXvR3dM6BBC59P2F0NPr9/uhUUqYmUOd+R91QCyoccl4jaatF5fckPU46uMGqioGCAgpmLHHW6E
	XTu6yNpIEJ0Ybb/CHYS3EhYtugmuFHRTUwLsD3Zu/DvKtC5plnQJyiOB2GEmcoDl8BUo/OvaDZ1
	2XS1wZgzyNn0edFrtwudeR9/q9P3H8sKkTGE4UBU7cY0QUKD9wExCF6oUFD6c1SDXleSxdzJJX1
	onN+xlO0BVi12HAMjbuTE2zZOeJFa35cUIiu3rMgiDQ5KPNN3tm+g/8TnFMYuv3uncYBA6Do0Az
	u3KvEsjcOVYGVkkcs5YJ9CKSHrN028ZmHP+BKBM327WLmRJvUUfk8xARM48cpKxnaAUQcUE/xd2
	JoowL
X-Received: by 2002:a05:6000:3106:b0:4eb:79c2:7d75 with SMTP id ffacd0b85a97d-4eee17f58f9mr2140315f8f.29.1797675182504;
        Sat, 19 Dec 2026 02:13:02 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eee19e0307sm2842586f8f.43.2026.12.19.02.13.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:13:02 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Sat, 19 Dec 2026 11:12:42 +0100
Subject: [PATCH] Input: rb532_button: don't configure GPIO direction during
 probe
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-rb532-button-use-gpio-as-is-v1-1-3fa0c11daa84@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MwQrDIAwA0F8pOTcwY1dwvzJ6qJq5XLSYtgyk/
 z7p8V1eA+UqrPAaGlQ+RaXkDjMOEL5rTowSu4EeNBsyDqt/WkJ/7HvJeChj2qTgqiiKIXoi6yY
 32wh92Cp/5Hfv7+W6/rsZSKttAAAA
X-Change-ID: 20261219-rb532-button-use-gpio-as-is-cdb22394963d
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Linus Walleij <linusw@kernel.org>
Cc: Imre Kaloz <kaloz@kernel.org>, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

Since commit 42671e9c1e40 ("MIPS/input: Move RB532 button to GPIO
descriptors"), console input does not work on the RB532 board. The
GPIO line used by the button is shared with the UART RX signal,
however the devm_gpiod_get() call added by the commit uses the
GPIOD_IN flag which in turn reconfigures the function of the pin
from UART0_SIN to GPIO and this disconnects the RX signal from the
UART.

Use the GPIOD_ASIS flag instead of GPIOD_IN to avoid changing the
direction of the GPIO line during probe. This restores the previous
behaviour such as input is working on the serial console, and the
button still can generate input events.

Fixes: 42671e9c1e40 ("MIPS/input: Move RB532 button to GPIO descriptors")
Cc: stable@vger.kernel.org
Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
Verified on RB532 and RB532A r5 boards:

  # evtest /dev/input/event0
  Input driver version is 1.0.1
  Input device ID: bus 0x19 vendor 0x0 product 0x0 version 0x0
  Input device name: "rb532 button"
  Supported events:
    Event type 0 (EV_SYN)
    Event type 1 (EV_KEY)
      Event code 256 (BTN_0)
  Properties:
  Testing ... (interrupt to exit)
  Event: time 6625.620273, type 1 (EV_KEY), code 256 (BTN_0), value 1˙
  Event: time 6625.620273, -------------- SYN_REPORT ------------
  Event: time 6625.730257, type 1 (EV_KEY), code 256 (BTN_0), value 0
  Event: time 6625.730257, -------------- SYN_REPORT ------------
  Event: time 6626.390251, type 1 (EV_KEY), code 256 (BTN_0), value 1˙
  Event: time 6626.390251, -------------- SYN_REPORT ------------
  Event: time 6626.500257, type 1 (EV_KEY), code 256 (BTN_0), value 0
  Event: time 6626.500257, -------------- SYN_REPORT ------------
  ^C
  #
---
 drivers/input/misc/rb532_button.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/input/misc/rb532_button.c b/drivers/input/misc/rb532_button.c
index 63aa1190b806..b6164e5ef07e 100644
--- a/drivers/input/misc/rb532_button.c
+++ b/drivers/input/misc/rb532_button.c
@@ -72,7 +72,7 @@ static int rb532_button_probe(struct platform_device *pdev)
 	if (!button)
 		return -ENOMEM;
 
-	button->gpio = devm_gpiod_get(&pdev->dev, "button", GPIOD_IN);
+	button->gpio = devm_gpiod_get(&pdev->dev, "button", GPIOD_ASIS);
 	if (IS_ERR(button->gpio))
 		return dev_err_probe(&pdev->dev, PTR_ERR(button->gpio),
 				     "error getting button GPIO\n");

---
base-commit: 4d9765c05ced135d791044b37822c17e99acfc69
change-id: 20261219-rb532-button-use-gpio-as-is-cdb22394963d

Best regards,
-- 
Gabor Juhos <j4g8y7@gmail.com>

