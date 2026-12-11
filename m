Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957974;
	b=SRQ7Tws3exSaDPkHNDf5N6CgDYvoMf1wAz0unHIK2olbbbg4KytDE4xh8IDjdzpmYhEF
	 yMHtrBUFVYsuCrky7JBnpfICpMv5WIz0W20Utb/Wg8ViCYdDMAmUQwF1XBCjuPhPwN6wR
	 VDmcaxGSBFIvqO2fNOyLVZjcAbTH8YFKFzJUyq/U4sUwxMaK3MB9KmyC4WRECwptc6JFn
	 pamd2Yz6+yK3k26k+Ii/WcKpMO0r23V8tgTkkgQqzsH7Rfn6+r72K/5k9mRMIe69RzgD0
	 tQTy/iOoiqii1K91aZwcMWtYEtyysYgEilMdvGG8E7LOz8uBHKv9KYBmbww2a3XJzzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xvGPHDp8RVvudixZVybu3b5GazVDwLMi3Fdg903s/xw=;
	b=OV5v9DI0P7nSAGJoyyCHTo7OrbiXxWtPT6ugFZzADg4H9w6nNLeaWQdTy6+LfHI+iUgj
	 SWv5w01hI5cfvpjN0YwaYvgFM9VKLydoo+STfQz3Xp5jDYbiLjNmXNxV7YCW/+4w3j9kE
	 J9z30E7FwbN59kxyY9rN204yG7xfS+zv7pfy+qQcRCIh5lqqlfPonKt9f/0U0xngP5VJy
	 73giR84Uu6pxNocP09YnAxNuQOP2nhRbZ+686iZBXqDp6wQQC2Le4qzpSwba3Sdso/C/j
	 0FfwqxF5NUnAI+1CYaa63QnZI2RygNE+HVq/Sy3np5g6pw6kka0G34VJwxP80OXJ3pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A6LP5RCH;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC20606A33E
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC20606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A6LP5RCH
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c524ceb14ddso4004966b.2
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957973; x=1797562773; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xvGPHDp8RVvudixZVybu3b5GazVDwLMi3Fdg903s/xw=;
        b=A6LP5RCHcwEwLaRyVEb02U5iP0PqM6TP89ITrFZ9nX6aFYQwYlwt7OWV3SqwOPT+50
         ZYwev6eLP+rQfntSADVMTv7muNp8jFY3QHWq4K6mdoKyll4nCON9WyBcYKACnjvuSBiY
         HE3+J7Asr2+hSco98ksqhEZP7ZN4oo3T1GfyKhY5DhH4A+/bbFiGgVXZWVECNBQbZWtc
         BZuUyScS4TCuDArPaR0mhoEyamyFYMF4lndaG1j+FSXx1fsCsAWcj1zWjH8mRXJTQT2f
         EDVw+BT7CSP489g4e0DSIIu6oXY4HS7/adR00gj150WJMzvUKLLjYMZTw09EhuqEn7VC
         VK/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957973; x=1797562773;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xvGPHDp8RVvudixZVybu3b5GazVDwLMi3Fdg903s/xw=;
        b=joFjZtZIwoLl6NHV/8Mbh9If2faFq3pNxa2AY0t4TS0f4BIhI5DQKbqxiG8I59C398
         WA0B22a+3Gi8dZj0UEk4sP+5UMOZTGVdpkn1MM+73AmRLBOxCGsjKdJlQBMeDU9uvNH/
         e9r2Gdq59pZe/8Mg+jZRLbC++jEtxHVLNI87aEvEzEOP8bJ8i0hqgD3lmWtG0jfqCRXK
         CObiXW+eRW5yJg88hOFMPWsBSRcCm94qhehliv+Jv8ouHVtzbRL4M2q0PO0ehhWY0hCi
         w+2RP5Zdwi5g6OIzSd8PnM/Yq5CFz8uY/9un2JR2zMuOLnKIi33qUfYEw1ZualjZ2GD7
         MT5A==
X-Forwarded-Encrypted: i=1; AL+hErH+O+p7xIdpOABBtV9dpCZZFUxOBYkmQ9UCHmHkpdX1OzNNCeGMCDy9XgFd7VHn3wiijpTUjtrnF5Sg1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGZjmhiY59KOMg7JiSFRzqaWsUovQcI8mSlnOrJXYdR8FcPqN4J
	LOy2Msd1ZwPONNUr/te+Yip1FVyjA8uT1WoYvn5mauWbURr42NTto61+
X-Gm-Gg: AZFdTZfG207Hi8VV0cudbF1nuyETM8YeejPL5eZ7jHO5+AzT8wo3Js2WBwbgRLQt0wo
	79/ojjIFKtaxA0gmdGXCRr3RnjQUSHJjWXPSMuqdsL3Y2gyLJhaJxkPI7jJSJhY6OvY4ecNtOsA
	cS5N2KXFYCJW1VTrH972zHA3q5cj6rsMALXDrTiPmZCkSTenSrtlU3z7/t/f/0TeQsctrCWVZ+V
	bspfKIgkoIk2e2YHMCes9Ua/06uL+CZHNSpk+74vfboZaAokLKlM7cjkf+oS3y0laoFuJ1+s6uS
	kXraRRqxTZj0CYM5up6CfqaU0U2wt3jApKpNoF+vWkHPrZu3DiouJr49wI1RDJaWz/e4bSRuYnX
	u+EQqYUoIc3tK8x7Np2x0JL/KlukqgH9uHBy2pba8n1+a3p79RQPSf3UHHEtCk2W/6SlccgbkV0
	kD83ayvjWTX86EIQc2hl0XqgEGvFs0iLu/cMAJ4GrJxBrQ+EUpIbxRwRWFggM6bDQvrK9faSKzG
	wzEi8ife75RqWyR1hi9wVwMwLgb4ha0GSfQcKcMEO0MnnllnW/5K1jNKgKVrBzGea0F3dH1BDRt
	u/rleKIlmEi8jSuz/O5ByOX9mS2y1rnL8Ac+PzQxNys2ZBT5nJf9ZbNdSuCgugImUeAGF6ykA3o
	anHaMi0g=
X-Received: by 2002:a17:906:63c2:b0:c55:71e9:cd85 with SMTP id a640c23a62f3a-c55d20a8083mr52661766b.1.1796957972629;
        Thu, 10 Dec 2026 18:59:32 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:32 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 07/44] HID: universal-pidff: Fix debug messages
Date: Fri, 11 Dec 2026 03:58:40 +0100
Message-ID: <20261211025917.2662277-8-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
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

HID user-facing buttons start at 1, not 0

Add missing newlines

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/hid-universal-pidff.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-universal-pidff.c b/drivers/hid/hid-universal-pidff.c
index a3a0760e9a24..6ecd1c18ad8b 100644
--- a/drivers/hid/hid-universal-pidff.c
+++ b/drivers/hid/hid-universal-pidff.c
@@ -47,7 +47,7 @@ static int universal_pidff_input_mapping(struct hid_device *hdev,
 		code = KEY_RESERVED;
 
 	hid_map_usage(hi, usage, bit, max, EV_KEY, code);
-	hid_dbg(hdev, "Button %d: usage %d", button, code);
+	hid_dbg(hdev, "Button %d: usage %d\n", button + 1, code);
 	return 1;
 }
 
@@ -107,7 +107,7 @@ static int universal_pidff_probe(struct hid_device *hdev,
 		goto err_stop;
 	}
 
-	hid_info(hdev, "Universal pidff driver loaded successfully!");
+	hid_info(hdev, "Universal pidff driver loaded successfully!\n");
 
 	return 0;
 err_stop:
-- 
2.56.1

