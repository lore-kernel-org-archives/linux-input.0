Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104599;
	b=CNyAHwqYeFk5jLi7J4G5ggNNfrT+P320zxZNlNj/bIp/6QJJ1f9fgHfc8rOD+SN6yqD8
	 N+1KrsZqa4I8uLqufhXnojmEm/cEi2HcKxVAnzXXxMBLhe6/UXAzFa8SOM8kHeB/tfx3D
	 vgx+oAHcFUuvEDqyJAS3t/iRxTXvTkNAAFt5O5ouCIMm61HktKOYF068On9dTKOguobf6
	 d3wwkfXZGj0mLSHtrDYVc7NWOXGSoA82+k0+UeBgnjbYkfkvUJW2vrzTJs4KRxlaQwc/Z
	 5GyyEp6uDm92CHa6fKSmfNWrTs9sEtw4kBaR5Y5D2P/69X5Z2SReFsadLHUMdU/ZuhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:To:
	 Cc:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Developer-Signature:X-Developer-Key;
	bh=w8Wao7WpgbDpdaqptzIFqX74sk/yaMl8T8l8Xe3pH4o=;
	b=CqaBLHMsAJVzCHOecW+ypwM22bwwoDYjQa0NADqSYv+5AQTS6YBOcoq8LURGx3fRQvCy
	 I1Hd/EGUZPSshC0DC1Og3PcsXEYflI6nHIdBAqREh4e4M+nJsxQ5qjcN2zBeyLOsKEno+
	 8ctH6jZzUdgvJ1hIwGIJlxlr5JL+jYQRyornU3m7KYDYzHjUyAElQs94keHetoAwCUjXr
	 3rUjI4KDFEoGqIcFDxO7fPkzGQYpssgA/VG4dgvIuVlmplyDUEbY/12rBYU/JUCNcunVU
	 OLs4gN3PY67YFNtLEucL/JWxJNAWXFU1XVP6tzj4hjooc7oW6HMpfI5DuT0oL2I6LzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlGrXj2r;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76BCE606A31A
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 05:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76BCE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlGrXj2r
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c10dc41270so11725000e87.2
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 21:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796104598; x=1796709398; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:cc
         :to:subject:date:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w8Wao7WpgbDpdaqptzIFqX74sk/yaMl8T8l8Xe3pH4o=;
        b=rlGrXj2rT0d2sFopRUTSAZ/SHWSp0Ka3fZ9fn12AI2WbHZYQGDjdKIHXxAPpq3f4OK
         pX+mW/lNqDzu7Jq34wMOdnqPQ9u0jGMaIWp+EQVvBp+xuAQ0l5mfGTO4YT87quCu31fa
         xdSF87Wxl4Y0MXdqRdZyhFuz5PPs8zT3q4irDGNaDJQQHcHF6JNWe+LD0lLiKWXjj0uS
         9AFiCt5fasp36N9xIYqdhLnFBOSAOurHzexTp1UjHGbLDKtfxB6gqm5bm/31FZITs/Lx
         bERgPJN+tPKu8K241idORDsTvp902olCBhAQAMiqlxjZg4K81PNemJlWMlfqYsEtJaXn
         d6rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796104598; x=1796709398;
        h=content-transfer-encoding:content-type:mime-version:message-id:cc
         :to:subject:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w8Wao7WpgbDpdaqptzIFqX74sk/yaMl8T8l8Xe3pH4o=;
        b=WOXSjM1hRPcXhGnhCr/VNK49ZGWWd4/4XRLIbs6kuX/sQH7TINN1Oh5cO2NzSIgdQo
         SpnViObnhTavm3hDUFj/l6smn5xh6fx1cdYEw2KfHHNSGsVsR1c84Z2vET4gsXcGiKp0
         K73mLE9EwGzkH6rTk1CS12NCMr8chENH5WWK0ug9Ey2K6/q12KOIaBXgQ/DXDA7zDDzB
         W/6skN8HeCifvwx4OBY9RHwEeb4sxbobP8xZNq7hdZhg8zwFtvG5k9l/x1qXpUrMc0vd
         UxenBhlWEvP4GaZWng4S6hUxIFGOkXz9/iHsgmzkKnVpqPyBa1l3NmumnN4+X42SyN3/
         odAg==
X-Gm-Message-State: APuU4Z8AX9nz+C/q5TMB1YJIop/hUfOKGcp0IDCegVkESt2Bojo/TF5N
	kpNzxqGTAYWS4aR8/aVUSKb2HueWCqFJsnWToTmL8ToSpwwpJzGfPP0Kw6517uPCb/Y=
X-Gm-Gg: AZFdTZfLhiiaQAdJEylCJhjuc6/C//ip3fWA+yHNtSNZDL6Ga+8rdVpeTDILS/JoGnD
	cR0x4ViAy78TwhlChivVFS2ImsCXgPC/6xeHxa0pGaS5hsdJcl2maQlGojE2QDbDRRN3IOgbkds
	nqH2+Fvcj8tLI3e60cbF7/ob4tIyGn6ZxJAT+ec58p6HQCSsmDuPa8l9XFbqTxnPA7u6Y8oR7kT
	oNGSkN5c4AS7I5i5utlJFR8CTwEzRla5jbJKeHPRlTZAYSaP5bd0F3/o3kcT0h9lFLLqQirAp04
	TxugEC7s8WD4AR6Y69fflvSTFJ5nMD9uZMZTzqU30vcZd+NOTtSUGxdZSgJjwWkOz7D9ZSoeI2r
	ZPsK4r/mXYFnOSdOzrShXUDTOUJLQzYCDPYfT+fZ4kVIurr800YST4kj6EHBiPSmpoaNzi3nnXH
	7xp6cPfkznUZeo7Wd9/CI6qoBXpA33BafYuSvWjOErgh06WY+L73G0LXtFLNF/dGLP8Jf9aOSD9
	FETIGME4V2iiB5yCY6CqYXo3GngGOHm1DzisN91ySeC4OezKmpIb0jY2skWWkknTiuwK3rIYJKJ
	I+nef8RDpvfMa8fEEJ1L/azt2Ea3oUnKyiE66DexKxJDOueQRavCzlE9
X-Received: by 2002:a05:6512:2255:b0:5c1:4f2b:a2ba with SMTP id 2adb3069b0e04-5c1bc7da45bmr11844184e87.34.1796104597449;
        Mon, 30 Nov 2026 21:56:37 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd04451csm8719105e87.59.2026.11.30.21.56.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:56:36 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
Date: Tue, 01 Dec 2026 08:55:51 +0300
Subject: [PATCH] Input: sx8654 - ignore incomplete SX8650 coordinate pairs
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Message-Id:
 <179610455108.3.15606708745723347564.sx8650-coordinate-pairs@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796104581; l=1787;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=fy06gVpwYHKqA+t83MvZuyV5xhtVOYPVXGwYLA+yBkU=;
 b=umI6xE3ovn9XU0/+fjhqf2GDwCjdz9/Qzl8XZJegGKmS8dbD9TGBoouc6A2Y7gT1IqpX+ias1
 +SCEt4ECYQ6DFFu70Nh4CbXJOtryqMA7dVCWEcrM4X8CF4qBwk2qrO6
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=

Invalid samples can leave one axis unset. Reporting that scan sends
a spurious coordinate and resets the pen-up timer. Require both
axes before publishing a sample or extending the timer.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
Based on Input for-linus (through 55909e337adf).
Tested touch input on Securifi Almond+ with the backported change.

 drivers/input/touchscreen/sx8654.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/input/touchscreen/sx8654.c b/drivers/input/touchscreen/sx8654.c
index 1ae00cc2a..6fba0176f 100644
--- a/drivers/input/touchscreen/sx8654.c
+++ b/drivers/input/touchscreen/sx8654.c
@@ -131,6 +131,7 @@ static irqreturn_t sx8650_irq(int irq, void *handle)
 	struct sx8654 *ts = handle;
 	struct device *dev = &ts->client->dev;
 	int len, i, stat;
+	bool have_x = false, have_y = false;
 	u16 x, y;
 	u16 ch;
 	u16 chdata;
@@ -155,8 +156,6 @@ static irqreturn_t sx8650_irq(int irq, void *handle)
 		return IRQ_HANDLED;
 	}
 
-	guard(spinlock_irqsave)(&ts->lock);
-
 	x = 0;
 	y = 0;
 	for (i = 0; i < nchan; i++) {
@@ -171,15 +170,22 @@ static irqreturn_t sx8650_irq(int irq, void *handle)
 		}
 
 		ch = chdata >> 12;
-		if (ch == CH_X)
+		if (ch == CH_X) {
 			x = chdata & MAX_12BIT;
-		else if (ch == CH_Y)
+			have_x = true;
+		} else if (ch == CH_Y) {
 			y = chdata & MAX_12BIT;
-		else
+			have_y = true;
+		} else {
 			dev_warn(dev, "unknown channel %d [0x%04x]\n", ch,
 				 chdata);
+		}
 	}
 
+	if (!have_x || !have_y)
+		return IRQ_HANDLED;
+
+	guard(spinlock_irqsave)(&ts->lock);
 	touchscreen_report_pos(ts->input, &ts->props, x, y, false);
 	input_report_key(ts->input, BTN_TOUCH, 1);
 	input_sync(ts->input);
-- 
2.53.0

