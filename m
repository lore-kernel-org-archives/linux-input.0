Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957982;
	b=FkQ6rdhNDc+htWCwgO2zFtZosPKN/iUfA0x4ccsDka1MA5mnoI3KSbGtic3lGLm8/J8m
	 stvN1RoRRmeLVpWO7nAECyJkth7TJ4JmCKNKNglCAUE4urgl8gbPAaO/3QakVPadNDOEI
	 5wWrTDwDGD3eiTSGd7kWFKiKBmBXCdx6gK/xjBpExsfOPQOOEAWT0zoj8UKb7uSpLd/i2
	 R1heSYVXxet3pTZGYnLPI5x6o34NfRywTz5Ybr6QrMXawmw7gvDkpq9S0n324bonk6Bon
	 +zBR4mb3t4c+rMARRtPeNG68XV6IZmh2tZykeSkkLcqJm5W4MsLRtyTgk8PaxkY8yGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8CEC7WqJuhNEBrZDQAa98YAwGiruBK30E2Y1xtI8RqM=;
	b=R/oNk0muazK9AB5XlbR2STTg/Badk9j9PoaRAQu9VUwOMl5tnJNlKrWEOSKG6UVHbpdB
	 U0c8+IZHGEXUiZOrEix5L3KtEtLgU+YsqSRGn/DfQR4RKQxQ5WRnCgJiOBo818uRqjwWF
	 loeQj73TCu9tQ/ULwT3YG+g9St+yn/8MLkcpJy1gcR/R2TwectD6ultnzbCxNnMqNk1NA
	 p454F6/3JaCI36tPyND/tO2HkjbTjnC4jZcWWKw2jnoR3E4FHSdiFcYCYI63aLOTlGxIw
	 tTVWDmZzT23jCWLImsX0ocvYuUgtpu2rZFcJ5tZNETJVWYq1BP5qb98235uJEOOYsLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQdmqJr6;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 614A2606A33C
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 614A2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQdmqJr6
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c524ceb14ddso4006366b.2
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957981; x=1797562781; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8CEC7WqJuhNEBrZDQAa98YAwGiruBK30E2Y1xtI8RqM=;
        b=eQdmqJr6AcalliN/GgEQiXfp7PyXOSZ9K7quaRogQVsD9AjQsHv8QKY6N7+jSGsd16
         kWg2yj/F+HRl87GlDDXfH6aNoPoGgRP9J6+YVCaO6iDfJ7gi7Yk58pCPcztJ1cEo5plg
         /NOlt8FxLs6oFJ7dG7GMB4sXC0wSQfJ8hc7zsPUIU7++qNo+IffTCyJLb/h8jknaX3ue
         Pv4wh1jmyUIBbcqHEXio0R0p6yJdYkivYmhlfCv7Y2gcpyZX8SJ8U6ACqfHoH1OSMJ8r
         vht5X0QhPNLZ4JVxo54rCbg1GKGk9eXacHJQ1cN02dY0p8DRNlxxdXnL/mhLlhJ4s7fa
         o16A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957981; x=1797562781;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8CEC7WqJuhNEBrZDQAa98YAwGiruBK30E2Y1xtI8RqM=;
        b=YIXCkq0bMzxw7fxYDN/WZe3BWQj2mM+4Et0jxJ0gcwCpswTE1LaB3N4/7wX1rBMJCR
         NkLaGq1PmtFQFEYWhpPEHu80/cp+J4f9YEi8CqGnO523AkM//VA7rddTkeTgBqmW6uSp
         cGq+HxWm2nzZg06k6eIJHQnpwQaU8GMaaX/hPQhGxuU5tV+A3To7TuzPEdSze4+nJId9
         Zav7IFI1o4ENgeZ0sk1mq0PzsZNip39nnyRtTdLcgC8xt6YIXaJ3/ri2Hc6y4YSJr3yg
         NmHtRikBqLCeOE68Y0ahUZp0ktTiy5D/EkYTy5YYsHP4CXVehLCDc+1HGa+xOESFJe4V
         ScpA==
X-Forwarded-Encrypted: i=1; AL+hErHxJDsl9rvwAxwPhg2Wn+a7gw0+c0C4nUpZu2IB4tvrR6JAP32Y5ajI8nFrj3eFBhPziLXVfjWQ/V57ug==@vger.kernel.org
X-Gm-Message-State: AB4q+uH1AkRZnmfp6Ns2h9Lrh0QIwjFZSae1aCk5haiLpEDf1udyxZxM
	6DMga0T6d3RnqSGShThUqGGDPzqOUyyh7TmAXsJ/wRS9CJHLDMr49iYs
X-Gm-Gg: AZFdTZcwAMDlSXwSBNv6n6LrIh1SeLx5Br0VrNcNc5s1FR1cZPHk9tOY+hfDa9CsAe6
	z8VI8yQLY3P9DBrYoFMpD4NvgH+q9oNLUVRH2qpYyKReIkIxk/rXZkEjNNg8WcVJR+h1NQmTkcy
	31Y8Ogwhcv6MCd41bQOFNGZ7Y6jd8qUBKRlK7g0liEfqSmPyxaHhXUs15rh1XjQklpB/+drkR2b
	54Y/HHKYCYMlPHnHQwiWEKp5iK318hQKKZ42DQsXzy+Mn09gxHqcpl44ptOU1I7kAIqHUBIqquU
	XVxAxtz9Xfubi1ZGCZtfTZXzxH4vwLUa0/laaoldm0aVxZY5V0c8VtMmQI6hfw7HlVcZcqd/B4Z
	BgJXVl9Fr7CMdicoQmGhh0YaILOul88bGjN2+iN/q7GBrAV82WeJGSbo+txIvLsUCYFpUvuewT0
	Mt5wu0UPeLf+brFIeUI4CUS/l4qjnuiSpBCAqByUYkzqs0WtnTS34RTqJTJL5JxB5/04XJhvQwD
	aLsLR0nE5OPdEzKFHfZtRIdOyodz//WA4LTJ8ltKok1rIcTsZohSXlhBk5MzFP788yr/G8cBEUM
	xfWtWacnbmGa9Rjt5nlYQHGHe2WZngZtSElu2M9qI4imdnZPOrlTSdp8oVGgsK0KgU/QY6qphE2
	Ch6vVqB8m
X-Received: by 2002:a17:907:edcc:b0:c55:791f:fe45 with SMTP id a640c23a62f3a-c55d21c13a9mr63896466b.2.1796957980782;
        Thu, 10 Dec 2026 18:59:40 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:40 -0800 (PST)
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
Subject: [PATCH 13/44] HID: pidff: List all missing special fields
Date: Fri, 11 Dec 2026 03:58:46 +0100
Message-ID: <20261211025917.2662277-14-tomasz.pakula.oficjalny@gmail.com>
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

Just like with the previous change to listing required reports, list all
missing special fields before returing from pidff_find_special_fields
with an error. This will facilitate descriptor debugging.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index f3e65b865c55..abb46488ad90 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1287,32 +1287,36 @@ static int pidff_find_special_fields(struct pidff_device *pidff)
 					 PID_EFFECT_OPERATION_ARRAY, true);
 
 	hid_dbg(pidff->hid, "search done\n");
+	bool failed = false;
 
 	if (!pidff->create_new_effect_type || !pidff->set_effect_type) {
 		hid_err(pidff->hid, "effect lists not found\n");
-		return -1;
+		failed = true;
 	}
 
 	if (!pidff->effect_direction) {
 		hid_err(pidff->hid, "direction field not found\n");
-		return -1;
+		failed = true;
 	}
 
 	if (!pidff->device_control) {
 		hid_err(pidff->hid, "device control field not found\n");
-		return -1;
+		failed = true;
 	}
 
 	if (!pidff->block_load_status) {
 		hid_err(pidff->hid, "block load status field not found\n");
-		return -1;
+		failed = true;
 	}
 
 	if (!pidff->effect_operation_status) {
 		hid_err(pidff->hid, "effect operation field not found\n");
-		return -1;
+		failed = true;
 	}
 
+	if (failed)
+		return -1;
+
 	PIDFF_FIND_SPECIAL_KEYS(control_id, device_control, device_control);
 
 	if (!PIDFF_FIND_SPECIAL_KEYS(type_id, create_new_effect_type,
-- 
2.56.1

