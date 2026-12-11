Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957988;
	b=n1+FSRfW23oe+ux2A694u3tV4LAmUByTnz6ahq9AKCt4H8S5rjo0nrmemE2re+ygCSFF
	 cfV3O9B3NroLMCKU7uGvbAtKH62pwtjNbHt/UCVtLtCVCvYK0ZyqaipFV9uq6HCS5iBzb
	 16i+MymAF80Qo+KdoeOF+Ea7S3McvNUU+amkLIVY6qO1JXapqweebe3mtHrJiXKfAizDi
	 A1PfLTmoTuQzKSVCDw4MX9VrgePBObv9ulpTEWBy9qM3OK/RpgsV5f0KAhCHuToA1Vw10
	 QT9H+OIfXxuSX8q+rq2jdqYz9Fz7TULveC/nm75KprT6VlIh+tYKpnrtbpxq2z3Mmhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eiwsFj1DJGAD6eUSwL3QJ7gjjl9A4uD/IsfoOn96gt0=;
	b=viu6hEesA/HCaPGLAs3QzUCsuQL9RkAVvib7JxcCbmMqGxIEElDaZcKNpbQMZYc2ocw3
	 6vFAPtk3s98udKOYiQJaphs0SfYMfYENmifI0brZdkFf+zaIEIA4mQXOKjopIIWayLrQe
	 YDFxrRgYf6dOJwdUAWakMS6babpY4yX/eqD93SDZBYdG9/H4xrF24sBDQgD5xwe0XervR
	 cm4gWOyeboKHxosExPFi4x9HetdWqQ2ylMk1p68cMMLA1yK6S8dVYnZ412ev7afyhGCfc
	 ed3aE4PDfcMVFmVuqDwcaJJBA+PpdHUzMqs0RDrS98gzetu/4Qw8byvu5zIxIwFFdfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irgPfV2F;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC02606A6BD
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC02606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irgPfV2F
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5571d448b2so5816066b.1
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957986; x=1797562786; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eiwsFj1DJGAD6eUSwL3QJ7gjjl9A4uD/IsfoOn96gt0=;
        b=irgPfV2FilDqC21DYHiKnznFrvXR+Mq+32gVIVziiSrS91kQ1IFAMdc1oclavPEKO7
         oaFoQWR975OGVnCKyZS59dzC9tjWlDu9GhOWVrxM0Qgr4sorzcI4q72Rw8xAD7mNpq+S
         8J+H2MGTNM32LZupalIUlKhClO6mpz9hRQv1cOVHivkshkX95O0QfM+LC0PI3s0e1rTa
         Tsy0uvlylJwg4I1AOrD9dhdkClMSUE3P6GzW/IMJ6v5kic8BygyryegGycN8LRDXeJCm
         q6zFxSgUXsAI6PzsxoD/REDqY1BnKN1b7YXea8ik/HozGIs+/msdcxDtj1yBpcrtb76j
         FjVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957986; x=1797562786;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eiwsFj1DJGAD6eUSwL3QJ7gjjl9A4uD/IsfoOn96gt0=;
        b=khHM9wAhzI61AN8oVoYjnkN5y7nOgcGpGNichl/4Bp3ZmmVCR/7gBsws2Ufe/Luaoi
         KAg+b6pY0+zfydNs8qpMVYfeTulOzU2WNk4ulo7AX7E/UzUxtW9NyUbNLMKn1IZbyGJt
         cVKbunfTMqn3ACDTmYCMDA93Gn8yp7OG/pNRpLNyx3wMLPI3MMHvkKpBDP7Pl/8aCS+t
         B//K2mDQX4VUGeCsR3cEcIPDplgCG5JzN9Sjc66gJK+iZ240BZTST/NCyZz4erdLQgms
         jLVmlnK9XG6mizkONrQyM8IsSHhNNrEfrCZsb6cRpRBNPP2Eo5GJ+2/X0FOf1ZB0javR
         UF/w==
X-Forwarded-Encrypted: i=1; AL+hErEXeWSsZnwV7WBFhjjsUvzJdQ2wiE0zloNXyjavvyd0Mn69kde1nuZ9NUAPG4pee801bJXxlFiWTHzWYg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEebCktjG2/GwhiMkLnEOTPAvSf/hf9ukb4pyjY+9XuBUo21kFK
	g9YmZXF82u5nFxF+il/lpeNPoG4Hu1ThIJqX531jjTOaYPz8pDN/CVEu
X-Gm-Gg: AZFdTZcTp3XZ9nMlAtHEgrfkAg0xcLczO45DVu4oJX+pWpAOCzYgitmrZiEspa1fIte
	1UL/DswacIHaQL5QqbxRQcCgzDduRNsLDIfTpsMJqdzX7K4lXq0Hw7ZRJt8BSzQ/WwDiNjh3aFa
	W38rsgRC9B5y8AwKHFIH7HNlCOpWyX9JUoyUr7JpFM0l/0c4h7HvsOq2E0yJS9mKdabMqIa0XnV
	1P4+wAvd/W3ClVrYTgF6Jf31HBO1qdNaN8z8OlrE2lCtayf1R/4+rtqaqxC0FTWspx7eMe/OC3n
	bQFUEG3clwqnlhWqCHdYO0UhoA6SwLESgV/hayZSRCif1Hs50JarpR8fHAq9SqL7AuqDRG/tutt
	PnmPBR1jh7Xj+8J8RNnakPLdzsO1jjscvDDOkQd9rHvhvGnRqBkcFnoRl6u9hUfaBETFEA5Aajx
	F53phiMcpJvU9+SALJw3nfSpUUfgSNl09KIWyGjjuGY11tq1GW5v8aak8orr5N6BYGXNa/Zrzsr
	rli1zSknaXSQV+EzXcTzOGbIgfc6xSi51qY0/Mq1oiqDPqO5xeWKuoyAPriUSvzTsuCd4JzSg5J
	r8FCOu3CNG9fTUT4FrMgEcxCOAqQmLA4AImhTzq7K/rp1nCVvlxpkmyaDbPIeZg7IEaYMMFrNnH
	t8415sCE=
X-Received: by 2002:a17:907:7e66:b0:c51:356c:2657 with SMTP id a640c23a62f3a-c55d21e489bmr65015566b.3.1796957986099;
        Thu, 10 Dec 2026 18:59:46 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:45 -0800 (PST)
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
Subject: [PATCH 18/44] HID: pidff: Keep track of device's max effects
Date: Fri, 11 Dec 2026 03:58:51 +0100
Message-ID: <20261211025917.2662277-19-tomasz.pakula.oficjalny@gmail.com>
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

Now we can internally detect anomalies and devices that lie to us.

This will also make it's way into debug logging to make it easier to
follow effects and internal memory state.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 74a803027801..1e27ec0dae53 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -246,6 +246,7 @@ struct pidff_device {
 
 	u32 quirks;
 	u8 effect_count;
+	u8 max_effects;
 	u8 axis_count;
 };
 
@@ -1700,7 +1701,6 @@ int hid_pidff_init_with_quirks(struct hid_device *hid, u32 initial_quirks)
 	struct hid_input *hidinput;
 	struct input_dev *dev;
 	struct ff_device *ff;
-	int max_effects;
 	int error;
 
 	if (list_empty(&hid->inputs)) {
@@ -1748,14 +1748,12 @@ int hid_pidff_init_with_quirks(struct hid_device *hid, u32 initial_quirks)
 	if (error)
 		goto fail;
 
-	max_effects =
+	pidff->max_effects =
 	    pidff->block_load[PID_EFFECT_BLOCK_INDEX].field->logical_maximum -
 	    pidff->block_load[PID_EFFECT_BLOCK_INDEX].field->logical_minimum +
 	    1;
-	hid_dbg(hid, "max effects is %d\n", max_effects);
 
-	if (max_effects > PID_EFFECTS_MAX)
-		max_effects = PID_EFFECTS_MAX;
+	pidff->max_effects = umin(pidff->max_effects, PID_EFFECTS_MAX);
 
 	if (pidff->pool[PID_SIMULTANEOUS_MAX].value)
 		hid_dbg(hid, "max simultaneous effects is %d\n",
@@ -1773,7 +1771,7 @@ int hid_pidff_init_with_quirks(struct hid_device *hid, u32 initial_quirks)
 		goto fail;
 	}
 
-	error = input_ff_create(dev, max_effects);
+	error = input_ff_create(dev, pidff->max_effects);
 	if (error)
 		goto fail;
 
-- 
2.56.1

