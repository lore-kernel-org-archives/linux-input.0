Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957998;
	b=FkG3SoQNai86YiUGIkKr89grJbcTctXX9ROC81lUIvu/ZaYMbHsFGICYeMe1AnUank2F
	 LkISYispi3Y7GqbAmnEpLKxc1Ycs/XBiqp/paK5yK9XnVIaFqmnD7Mc0i12lfdVy2u9Ql
	 wzW6YeYGtOseAmqheycFJJZpizLDzYf14bdpXMzGfbf46uhdFnZvBYaNzx67apjEDK21/
	 zy+DGpdC5lL3SLNYzWEbfoskiJZOwTqR+NWO/8ddpwrF6P4Uq1z9iiYpisiAfJqdBlLip
	 L3qIBuWdfCu408SGhWzzgdIGt5LEcZjECuYuQX5H1k6z27mYxZx6a5JYqOzpNJoiMwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FkNmDVUHGn4RoZCYZkSuGWrEjjSpPJTWo5KsQC7qWXE=;
	b=2dF/jidH2bvdU9MxbYJXtEJ6XKDkB/GB8eRB3g19PNEkc5CbJ15i1DK8pT9pe1G0OXLb
	 tL404q1VVxKZIv1Sy/IZL2Wj0rPMjiB8v46H0OGG5fw46urQEQE3t2y1ZDqojyF0oU79G
	 vCzVnp/O6v9laUrUge87AU3WFR/GyFknB+0Kg39epPCFNnI7OMjlPbXufWqBCd9d3v2uS
	 fNyrfMYt19xmzs72eGIPNaohPaqJNoOKlGvkLnrTnwA54qgsQrcbPNzMSTbiFdyFWu9Of
	 GT8Diy1wRxtLukc3LGMi+iO+mnaromWZRkwX4R18U+jdci8adzu6R0wcykZtTjjMXbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZOAiSsrk;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF1F606A339
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CF1F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZOAiSsrk
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c524ceb14ddso4009966b.2
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957996; x=1797562796; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FkNmDVUHGn4RoZCYZkSuGWrEjjSpPJTWo5KsQC7qWXE=;
        b=ZOAiSsrkCK1qpLeOthok2CW4/1PWpxRgL+aZjaMFvkHgGtMs6J/+7BQh0k6zA2ztJL
         xp9/iwkb90LqDoajYyxAkNi1xUfsvkiL8EZsk9wjPpZazOsbKStLU7wFjHT11wobiSsg
         TothJyrUHggMzjDlUzsIzJfFgei4C+vV6RkavH/dM5wvOHQ8eZ6I2SzsQCX2MVYGG4jO
         PUGwJ2s10Gu+EE8hVs4C6yaV8WgXuJ0mYQYWSD8qcuNaIcxsA5AFw1hdz6wCZe3BSoYY
         WDy9w5hBZHLPknQEb4JRCKss3+k/wGzNfVEq1Fq9miR9gNaFLq+GedAohS4oaA2/Xpd2
         yJ/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957996; x=1797562796;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FkNmDVUHGn4RoZCYZkSuGWrEjjSpPJTWo5KsQC7qWXE=;
        b=Be0gf5vELC28TR/4MB7H1FT7M6Ee/LpQepiJnPq1Uk7LmdtZLoMW22nkJVWkDn2yhe
         Uf8ZZULi0O6cOs9ZMFCQZm8LQJrGlkhdR3sKJ8NVFNadKedu801y2zukr4z+PQHC5qZJ
         9776mUD3Ya/VNCX8VWoXEEZJyHQKBXrrMBsPdxImVvUqsKlDk9kheEdZlVM/XUiu57nT
         OUL0XsR62VAMe8/HlOdxVILwuDsbTBh5zMJwlLhhPySCYD4QTtAlHmLjY685uOBIOkvv
         Wm4ST0xy6L/jFXa/Syk5xrpxtbBuEW7EsEUt3CxXBkwO+S3mvNxe+Ogu093hSMSlxrUq
         IVLA==
X-Forwarded-Encrypted: i=1; AL+hErFz5ocWSaYmVyjF/J6mU/wwWSBjahgfGT9tUro0To/J2375QCS2d5OmaleV4YWO7rIZNc5vpWL5yFvvHg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+bRZFrys9QPfebxA3q52rjJHpQEMii/JT+taeThILNTImnNpKV
	CCo811fjW2K1pjkYl+kpeoTRUUQ+OOfzUbkhaBj5fapmdhdNxl93c0kk
X-Gm-Gg: AZFdTZcBQ0bg1LFLZcaE5o0pJN+5SyT41qs439X2sMghWc01uzWdFEGGh7ud27dr53F
	xDgpySHOsl5a7J9OggCqd3Q48vbgy0LGXLvJnZil+aqpctjFHlzRGh8ZXsR00+tIVtLCxJCA2B0
	jpbIKfalnEF7EZh+/6+rijPpMfNjd8stB2tGX9+Ni9wxOVf/cN5OCTTWVvfTqQt6Bwdft1SqVbY
	2SQL43Sh7dOez0CSNKMZQz4mBIpALcNggFx+ke6Wu/Ll1S6qd3C2d3itkQzSb3ivw6KZdguMR9P
	2Hbjg79N/MZZD2vT5m+VOOg4qBup24brKSUAY+GE2y80BHx4cTNGuBtsYDWOaY1F+lxdFprjOeN
	sZjDDCfRAsetKySJbYsmJCbyf8H2H04zTML9AkVD4EbtCAhZh5Iqr1R0LVKU5fwLfd2vvqlo9zM
	x7YNgH+allAB8ofrzaW+yC9fMQVQCwg3NuEYFwwjQVAAj/U6RvNuLWoW0VelmjAjnMuX+Os1l6r
	OjgBoF3Pb9HXvwAzLGGZ52jU5VG/XogBwoWOzyUbOEqAtj007zGKQI/JGAbi8F4YVSOrKhsiKge
	DrCLHNmUmjITHnldBYHTUkbO5mlVCHI+hVBfhXTOJSLCFjutVgCAT49cApmsWTtQUcFzY+5uy6H
	WlQlRRNU=
X-Received: by 2002:a17:906:5946:b0:c55:8aca:1aff with SMTP id a640c23a62f3a-c55d1deb1a7mr57578866b.0.1796957995699;
        Thu, 10 Dec 2026 18:59:55 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:55 -0800 (PST)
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
Subject: [PATCH 26/44] HID: pidff: Refactor set_effect_report
Date: Fri, 11 Dec 2026 03:58:59 +0100
Message-ID: <20261211025917.2662277-27-tomasz.pakula.oficjalny@gmail.com>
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

Use helpers to clean up the code.
Use the same order of values as in ff api.

There's no harm in setting repeat interval for trigger button
if it was invalid. It's omission was purely vibes-based and only lead
to mentally cluttering the code here.

One of the biggest readability gains of the whole rework. It was
starting to get very messy in here, especially the mental load of
traversing all the pointers and arrays.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 51 ++++++++++++----------------------
 1 file changed, 18 insertions(+), 33 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index ac87d71e0a65..e0cd47897631 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -722,39 +722,24 @@ static bool pidff_needs_set_constant(struct ff_effect *effect,
 static void pidff_set_effect_report(struct pidff_device *pidff,
 				    struct ff_effect *effect)
 {
-	pidff->set_effect[PID_EFFECT_BLOCK_INDEX].value[0] =
-		pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0];
-	pidff->set_effect_type.field->value[0] =
-		pidff_get_effect_type_id(pidff, effect);
+	struct pidff_usage *se = pidff->set_effect;
 
-	pidff_set_duration(&pidff->set_effect[PID_DURATION],
-			   effect->replay.length);
-
-	/* Some games set this to random values that can be out of range */
-	s32 trigger_button_max =
-		pidff->set_effect[PID_TRIGGER_BUTTON].field->logical_maximum;
-	if (effect->trigger.button <= trigger_button_max) {
-		pidff->set_effect[PID_TRIGGER_BUTTON].value[0] =
-			effect->trigger.button;
-		pidff_set_time(&pidff->set_effect[PID_TRIGGER_REPEAT_INT],
-			       effect->trigger.interval);
-	} else {
-		pidff->set_effect[PID_TRIGGER_BUTTON].value[0] = 0;
-		pidff->set_effect[PID_TRIGGER_REPEAT_INT].value[0] = 0;
-	}
-
-	pidff->set_effect[PID_GAIN].value[0] =
-		pidff->set_effect[PID_GAIN].field->logical_maximum;
+	pidff_copy_effect_block_index(pidff, se);
+	pidff_set_effect_type(pidff, effect, 0);
 
+	/* Linux FF api doesn't support per-effect gain */
+	pidff_set_max(&se[PID_GAIN]);
 	pidff_set_effect_direction(pidff, effect);
 
-	/* Omit setting delay field if it's missing */
-	if (!(pidff->quirks & HID_PIDFF_QUIRK_MISSING_DELAY))
-		pidff_set_time(&pidff->set_effect[PID_START_DELAY],
-			       effect->replay.delay);
+	/* Some games set this to random values that can be out of range */
+	pidff_set_valid(&se[PID_TRIGGER_BUTTON], effect->trigger.button);
+	pidff_set_time(&se[PID_TRIGGER_REPEAT_INT], effect->trigger.interval);
 
-	hid_hw_request(pidff->hid, pidff->reports[PID_SET_EFFECT],
-		       HID_REQ_SET_REPORT);
+	pidff_set_duration(&se[PID_DURATION], effect->replay.length);
+	PIDFF_SET_IF_EXISTS(DELAY, pidff_set_time, &se[PID_START_DELAY],
+			    effect->replay.delay);
+
+	pidff_hw_set(pidff, PID_SET_EFFECT, false);
 }
 
 /*
@@ -763,11 +748,11 @@ static void pidff_set_effect_report(struct pidff_device *pidff,
 static bool pidff_needs_set_effect(struct ff_effect *effect,
 				   struct ff_effect *old)
 {
-	return effect->replay.length != old->replay.length ||
-	       effect->trigger.interval != old->trigger.interval ||
-	       effect->trigger.button != old->trigger.button ||
-	       effect->direction != old->direction ||
-	       effect->replay.delay != old->replay.delay;
+	return  effect->direction        != old->direction        ||
+		effect->trigger.button   != old->trigger.button   ||
+		effect->trigger.interval != old->trigger.interval ||
+		effect->replay.length    != old->replay.length    ||
+		effect->replay.delay     != old->replay.delay;
 }
 
 /*
-- 
2.56.1

