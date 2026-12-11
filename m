Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957994;
	b=Wueem375f9loKNMZGkxLi5xvNUgQtUcJW+JSVjBKvpud5OHePI7vMLUx+q4PxkfNqq8m
	 kF25JsLZvyZrxNsuWWDoGWWNpYidV+EZX5ym5G2urrFEbu9yi/v2WwYw5yRiso7n28GAH
	 FQor8UsJURCjg5v2jC9Wc2qazQEvLJk2Ya6PIN140iDRZK6I2uQitKeKh+cK2J80vlb7v
	 vl2Fks8dyrA19GLD+PQq+L5lDPSSjlJnm7L6XBU8NSOMU3AK1VxrJenYqwPWAJHR+XGoZ
	 JjTn8Ft3r+FBZcwkB4bNLNHmt6DgluX841GPsNb/6m9JE0zQ3RFG7GskIf7E/UmvnPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+Q9agXqbK/otPhNuOslYuFmyZhbN4gBa/t1jHFdykYc=;
	b=rRSdXICvrQShkCgm43pBJZBz6wN7p40QsPLoPIc7D6f8Uq83clPA9RM/obiBdGiz341e
	 0ir2i/SfMTHIDgS8puIwc0nVC5dwVvBeR+b4PMqeeGYEI1W+ySfaGOxUaG4LYzATgJ6Iz
	 FMWZUsAAafPT0zHSNatzaKk4gtoqnyPpeI9c0llxL/Tvtq2Wf7Vov2odJUt5iVN6IJHED
	 A0wHWjhktv5plTqI7nYSyrrYjtzFGcIegk7fF7UFnbUdc081+3URlHm6QhV5dIX2dSm3e
	 atsRDbH2lJJiyRzbSTzTBuAGXkvlQCxERjGYIa013dfsO16ERcjsT5hhSJ9vp8bMFrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXPlZmS1;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B5660A3817
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25B5660A3817
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXPlZmS1
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b86bbbe954so50894a12.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957992; x=1797562792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Q9agXqbK/otPhNuOslYuFmyZhbN4gBa/t1jHFdykYc=;
        b=QXPlZmS1dRmdAxzynCP4IrhLW53x+QGetsUT7Iqsb8kuYrijtQs9yL34yIPzAntd2W
         XImgx2QYrVBsire2wOgw3JhMtWihEuv5BZiUtLczCg2IIfWawGQ9KtOc3M86ykYmNJQP
         2Vdrz6RoHbyJaTA31puHBI1wZiCBsj1wrRrG88gjJ+3oimZ9hrQdHoEDzQQ2DWfavl/x
         2JIyOnXpelLzb8za8qDFNWT8fybS1PkomPrh5KQFp3vPq0KolST5Deotg90ti3gd4B+P
         a9cllis7QQPuKwzBiI3PnWR/+W13ZMzmKuw2akOXKH+TiScEQf1nuBMSwt3Yf/ORFZnx
         9nQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957992; x=1797562792;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Q9agXqbK/otPhNuOslYuFmyZhbN4gBa/t1jHFdykYc=;
        b=KZZIw60epS7qBIOny2eyYWlB7Gg/LLpSsuQBUdIPRei71gf+qtXJCy5JzPY77AyQIk
         Jgwjvd8T7oO/JukeyUF8sI1FexwR9f8CSFVlS9DZYYk2JCwn8IYRfIYdpFnMWmSu/Qmx
         UewixUwhmicxOTAKMVMr3sJkPIlE4BeKWFQe4JtrddzK+I1kqv3GrdqnfpQpKU9xwew2
         TMhdcBih7cbnFIDuNcEk+DL7qXGD80TWCZJaL/GVPxUFCtOjGH3tdIAZk0oGOmdtY30/
         19Bjwj121bUWv500JZhykbPX7it5yEkADAmRk7e43pewfV5dnTvAaya3Se59aUdbGuTh
         nPWg==
X-Forwarded-Encrypted: i=1; AL+hErGSsQ997TuLM/zVqzsk+9IihSYyUGOy2E1JZmUjvJamKdvpnuD12bS/9d5vT/sf68SuQH9Ah7keeIs8AQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEtGJekeKQjJ9VBz4lGq5RHHhr2uDY3OXb9ssAiPK6iijKqBWO7
	FIbJwcIpQx0qFOjFcL5PVJW+3+qIqDI5e34h7d13E1qfGerDCAbnHDKJ
X-Gm-Gg: AZFdTZfOygFsOi+a0GvPOjKFpDeHVT6S0uwOMQXhtbRyWDwr3jzr4zSQBEa1awdZpQA
	TYU7jOIXcAQwqP3a2BiZH3JGR1SGK7vX3dXohewLRVNIeWcYeBdveiukHYIIuC8YYaMz2CWwS+k
	Rk4nips7SDGc/PyhOd+f8Z8QUY2wENls1dIQDhzBHn2M/v2okNxcUfoWJhkGHfe7xNvlq5HeXnj
	iIfz+h5HDx2VRqJA0mVQVgWPyX69u/RzNbVlYrKyuvm1l49RVxIv9WI3W3/WE4ff5morZe6zbmn
	jt8+dmjKJtNaPGEf/+k9BPe9efnsNGRgH+9S4/8Z4ljfRSz5Q05pgqae7ulZES9ECibTbczkm5/
	MLqNFJXUndNlOSpKCqV3o2Zwss21C3bqGNJcEGwWE3Tsv29fL8RQp9IwHxccYoW1xvmAH/M4wwe
	x3jTfVei9/XwnJWggB4NnLmDWszryPyWW7wpPadq+tLpX3SxWfgkcQMLHL4Uxv0AJGuO3yz12xf
	yi1jYM034PBltSjzxryLZyA5frXje8+DCHDKI5RgT744jSOFSUAZdAopzDjSRMA46lkMuXB4BK+
	384zi5YZcILZ4mj7KewfUsimCjpTCl8teWs6vJuj55tc5+lVIVK95Nhh0F6D6dK5n8IY3q1rHNy
	Qz3LYXjA=
X-Received: by 2002:a17:906:85a:b0:c55:738e:ef08 with SMTP id a640c23a62f3a-c55d0a9d050mr66016466b.0.1796957992326;
        Thu, 10 Dec 2026 18:59:52 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:51 -0800 (PST)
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
Subject: [PATCH 23/44] HID: pidff: Refactor set_effect_direction
Date: Fri, 11 Dec 2026 03:58:56 +0100
Message-ID: <20261211025917.2662277-24-tomasz.pakula.oficjalny@gmail.com>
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

Use helpers to clean up the code. No functional changes.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index b469c1d69168..a3a50668b41a 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -617,25 +617,22 @@ static void pidff_set_effect_direction(struct pidff_device *pidff,
 				       struct ff_effect *effect)
 {
 	u16 direction = effect->direction;
-	int direction_enable = 1;
+	const int direction_enable = 1;
 
-	/* Use fixed direction if needed */
-	if (pidff->quirks & HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR &&
+	/* Use fixed direction when called for */
+	if (PIDFF_QUIRK(FIX_CONDITIONAL_DIR) &&
 	    pidff_is_effect_conditional(effect))
 		direction = PIDFF_FIXED_WHEEL_DIRECTION;
 
-	pidff->set_effect[PID_DIRECTION_ENABLE].value[0] = direction_enable;
-	pidff->effect_direction.field->value[0] =
-		pidff_rescale(direction, U16_MAX, pidff->effect_direction.field);
+	pidff_set(&pidff->set_effect[PID_DIRECTION_ENABLE], direction_enable);
+	pidff_set_scaled(&pidff->effect_direction, direction);
 
 	if (direction_enable)
 		return;
-
 	/*
-	 * For use with improved FFB API
+	 * For use with improved FFB API. Currently disabled.
 	 * We want to read the selected axes and their direction from the effect
 	 * struct and only enable those. For now, enable all axes.
-	 *
 	 */
 	for (int i = 0; i < PID_AXES_COUNT; i++) {
 		/* HID index starts with 1 */
@@ -644,9 +641,12 @@ static void pidff_set_effect_direction(struct pidff_device *pidff,
 		if (index < 0)
 			continue;
 
-		pidff->axes_enable.field->value[index] = 1;
-		pidff->effect_direction.field->value[index] = pidff_rescale(
-			direction, U16_MAX, pidff->effect_direction.field);
+		/* Placeholder direction */
+		u16 dir = pidff_rescale(PID_DIRECTION_EAST, U16_MAX,
+					pidff->effect_direction.field);
+
+		pidff_set_arr(&pidff->axes_enable, index, 1);
+		pidff_set_arr(&pidff->effect_direction, index, dir);
 	}
 }
 
-- 
2.56.1

