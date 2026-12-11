Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957970;
	b=Db+uWF5wKvNj9gKdqnZXf5vDasuW5xhhVGsTJpVYg0jDYau9JUFcYEtqPRTNLXUHdswo
	 oQNVtR1M21JQGPuz72ro+ORwBXb/xE0PnkPRSGWTMcZ32TwERDqDVApsYetcKBNRdezZE
	 QxBFeR0u2xkbAkPxSygBdpGIwgvwFQgTZzd4/0Vp4vDpZ5onLnFYEB/M1ROPUL07w7ksL
	 ws5VnbaaqMTlTW93xv484BbpKdqn1a69zPqlpJ5R+Jy7TPdYZ9uMqx/5dVAqVicacyuGH
	 RB6ix3z69lzoM0tVEC91JLZm0wcvczBTTCW52KY2NbRu1/zjuWr1IOaj4wCpRkSfM6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=w/IPF9SwGvGbw+HN8pVLLPwWK23qUob7kxPvm4r19yk=;
	b=k9x+So1SihY/fSaKcdOSqvDqpQVlayBxg8oT8keu3wiw3mL5nPWwo9j0dJoYsOcmD0dh
	 FPt5eHnuBnDSgEBerJjku4mrktqnX4FeMr8fKdEkxp77MHdW2970YB5OijGOmz5oSoTN8
	 xabIzDzequ4ffMvDldAX7P10Z78bUWc4Kpwhy3YPmUQ01n1gfiXvwVRMXk4ye2M1wTyH0
	 0funix+PUWa3hzUrs/FROjEDaytWMAK3hql9nlCJITlgdyA+QGs9HFcD+6oWOFPqf8UZT
	 5YK0dBHxZqI17Gyb+kJfGejRjS+fWfkBlTNxBnPsn543q6OgOKpzSo4lNyZHAnsIS9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzMiH+Ym;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EDED606A68D
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EDED606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzMiH+Ym
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c52b17b9a08so4904366b.3
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957969; x=1797562769; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w/IPF9SwGvGbw+HN8pVLLPwWK23qUob7kxPvm4r19yk=;
        b=mzMiH+YmarxKBJHTbb2LF0T7VAMW2+9o01qlyrn58+iOI2NqxUgU+AVUtMUfK+a7IG
         2SvascjF35Ho/diwt8+a8f7j4EsY0JYAqnEfaY5s/jW4xTujZcoK06XJjUYtLJs159jT
         QuLZZxbv6262Yxa1sCrmsuwGESv6y9JKjFhKueYkpjbUXY/018nLrESNhZh4Fq/DTfU6
         j+qXy6odEzD1V3Ei3C7Ys2MTMOg2h5hrwMYWl8TOG+1lrzjK1e9ZxQHMFYMgsvXoqZfr
         4X8UCCCWTBEXDEBxoSer2eqMVZOtTeOQP2SsoS8ayvrsk/3s0MHSP5E9AMUKpwHzRtiJ
         B00A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957969; x=1797562769;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w/IPF9SwGvGbw+HN8pVLLPwWK23qUob7kxPvm4r19yk=;
        b=Y+lal+6lOSDPD4fdb73ngUAqPJuhbxkM6Vj5QN60fdy9wB3C0Iv2oFEd440niymdIU
         3uf90cXoRkal9ryEtXd/WLmeybM6IRPS38oBIWd2POUCeTEjAKBpNH4+5vCxmq8VIqSf
         ZhXwqwc3zl0EH5fbEG9dfng/Symyoze886Dosm5zuJJyiWSWue6reFlMJ6+TwOJLfIWr
         LFHbCUnzhF4Ig2hLlorlFREL1BdUjxfgnXoGBjD0hmz4jI5pdMqPTbnA85q6/JaD93Uy
         pY9spKjFEGU2pPSd9vu562d8bTNdph5295z0nVRxxH4OcJ1KOxxnzLBOplZL7xaNto4l
         M3JQ==
X-Forwarded-Encrypted: i=1; AL+hErHEmt1usMn/SRvLuRx7C5KdRhvCw7ZE3Yb1Ud7uHiUk8wdiLmguQj2X8m2Mr0F9npX7PKsCOvXRyzWbYQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEBY/boZjc2SeIBgVcCbAds2PzAPXFyXjYtqQpMet95WxTBZqvb
	iqndZldJBInOBAIEu6BcQeMax/Y1905thWu4fcxF+i808OTKA1gYyvgj
X-Gm-Gg: AZFdTZdsgmrjMj8eWHf75r5r7ugwQC6YB4aEpPN3FtS7WDs8iqA0s6x4PktvhC2mIGu
	D5Bn+dKRNxoj6T0PQaDML6OvHYhORTdZ+wAWONNDIrQY3s9N9rbLTtU+ekGAwoxv3vfY2CXUhha
	eZgZ6pXdyM+eE/NezRmLkby3O7ynTIPDAtQvcBu0f5OwbM3YgHaaQv7BkJB4Pbhxzn2gP5nZJvi
	F9iXpGKXVAINUhDM47s1RUUaylITx9BoMI00NozRbGsRY0TytATtzEJtLYJyXNznARm4YJ3ZO0F
	SCUWvNCN8V8v/fuWDd1dFFbHXuAR+Vh2r1BNOcH6zD8j5KsTssF2HMeWFLs5Zow9lE7oPpP9Aml
	Mun9oSpyCxkC9HqqrZkati4MQap4CLUu10ooGFaxOHRSpj/YnG95GZ7VejOkrwAKgwIVGsziKt4
	KYDGtximKzjVT0cBI6ui7gV6LQVa8gvPAI7UUt6Wl9Idk8iZ8RQHDF4PJ2TCXP0cwr4mKOQSK3W
	J5Cs+O6iY4narg3HUJfyXWydcgkRnkzAxxFjLGAwqQv4aEbEVuboedWH60uwmS/+vAmYfwKKoak
	1X/JIFUfydirgNB1cDrl3ffeadO/NENi5R1DdUW2nrRRKRvrektq2Rro2ieLjR5XsjiIEX+cky3
	VUmwCwlGG
X-Received: by 2002:a17:907:7e66:b0:c51:356c:2657 with SMTP id a640c23a62f3a-c55d21e489bmr64963466b.3.1796957968853;
        Thu, 10 Dec 2026 18:59:28 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:28 -0800 (PST)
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
Subject: [PATCH 04/44] HID: pidff: Fix negative saturation scaling
Date: Fri, 11 Dec 2026 03:58:37 +0100
Message-ID: <20261211025917.2662277-5-tomasz.pakula.oficjalny@gmail.com>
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

From: William Valzelli <info@w-valzelli.dev>

Negative Saturation is an unsigned magnitude like Positive Saturation,
but since the MISSING_NEG_SATURATION quirk was added it has been set
with pidff_set_signed() on the __u16 left_saturation. Values above
0x7FFF wrap negative, so the common full-range 0xFFFF becomes ~0, and
values up to 0x7FFF are scaled twice as large as intended.

Set it with pidff_set() again, the same as Positive Saturation.

Seen on a VNM Elite wheelbase: with Assetto Corsa Competizione the
device received 0 for negative and 10000 for positive saturation of the
same effect. After this change both are 10000.

Fixes: d9cef0989ace ("HID: pidff: Add MISSING_NEG_SATURATION quirk")
Signed-off-by: William Valzelli <info@w-valzelli.dev>
Reviewed-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
Cc: <stable@vger.kernel.org>
Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index d0638f6b5a78..54ad6c8b8508 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -634,8 +634,8 @@ static void pidff_set_condition_report(struct pidff_device *pidff,
 
 		/* Omit Negative Saturation if missing */
 		if (!(pidff->quirks & HID_PIDFF_QUIRK_MISSING_NEG_SATURATION))
-			pidff_set_signed(&pidff->set_condition[PID_NEG_SATURATION],
-					effect->u.condition[i].left_saturation);
+			pidff_set(&pidff->set_condition[PID_NEG_SATURATION],
+				  effect->u.condition[i].left_saturation);
 
 		/* Omit Deadband field if missing */
 		if (!(pidff->quirks & HID_PIDFF_QUIRK_MISSING_DEADBAND))
-- 
2.56.1

