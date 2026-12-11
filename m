Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958000;
	b=ZRttKpANswycuuL0bO4C0LrSjY6HT05Qyh+atjlIB/2nGH85YaaneOrLljF5hUWJDId6
	 AwewrJHjM/2vtnfKugEXrR/N8Ens3sd5QPgu3rrU3H4N3efPh3jdC8pNt7v7K0O2MBkfD
	 CjK1iXchisqb94SQ7k+Tnu5oj4Y1k3Y4InKc5zHpDIbYLKPaBehnnXARhkMXy5XENFsPI
	 5tpMIvGl1tR9cClGtlQFagBoqbRdgQrznq794AEYxwtSSwXcElS9MtHy8cZUsz7S7WkJG
	 axNjO6KYYEfofyyDpXK20DJUbwUZG6wkVWItBUlwLEQTLL7Oq0Nnu8DHAWEz6CprXzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lyNZ6AGZcOBK4+FvAn2h7m18sX5lv9A11pvoBAHnGS4=;
	b=sdUd4bl4b66kEXHSvucB6Jx6SLXscrbkuOR8pImjqvFYtkGq5ypSbm1IaqH7S5JtCRYI
	 AnLC4MxvMxhFqVqB3eF8FUT2YVXmEHAvJc/U9aDze/tQ/7XacUazWTtFmeasQWGdrxLby
	 WmSrbgFc24sUGXBe309Dgm8uv9p0o7Zr6z0QTT3ZbaYwEd+MtsnizlutHBVXFtZ7cJ/NI
	 oRxM1dmkGQjkDCQEnEfoWe6ydvbMFNTQsf7VkruxVkgbZsLfP+vjyGHRW8Wac3GZ0umVV
	 w1xzOJNkl0dnKaZ/IOxBtN3JHDS22teS7IynsnC+5F83j3/f7lQd0fD15RNmuFeOXZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKzaaUO3;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5624C60A5BCE
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5624C60A5BCE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKzaaUO3
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5572e41ef7so5847866b.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:00:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957999; x=1797562799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lyNZ6AGZcOBK4+FvAn2h7m18sX5lv9A11pvoBAHnGS4=;
        b=VKzaaUO3W3Sam2rGNGXWnBQNPWZjNnLQ9CvKyCLhTq9Gq0XW58g8tlIx5feQvAhtBg
         Aa1aWrDHYaCkKrVdd1XninZnrV/NwTCFbtRxn2UDGgy0IO9YZHEsOIWQnMLtBoGBWMbX
         iOHEu8ZgVtXVSYBoqdNAxM5MQRC8NXwLQZla69mhdpBaPR/n1p9G5B+7Egr5FjtAIKRg
         TOcNLdtmRM8Ty7qHlnvo4pBEcLY9PuGi3/o+CC/dvLq93rnl0HZVBYRCWCKDCVJ6PsL+
         WH/uz8j/UWdUNAm1CwTf9tg+/wAhh0N6y3cFgxGk/zAY5k6YRBh3MaFwDqkV/CawbKsH
         xrkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957999; x=1797562799;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lyNZ6AGZcOBK4+FvAn2h7m18sX5lv9A11pvoBAHnGS4=;
        b=V/YI8qpdHqKpdfUL2ZJixvjZ9rF3B9FZyWQd5Uhk19m270+A7/WXuBOcFySYVvopsH
         w1WcNrb4b4HZKtao6SZhIKsD8nmEKMSSOEm15Wx6G10o87YE2g324K9wFul/VFHfz9yy
         m7frgKn+OlHA52mTiVBceBJM3j5hD4ZzzeuyBPvnE0mRbM+4bk9hZdhh9iGNpoQHxkue
         Wn8iGYXx315VFSQ0BQcfDGrk3pTGqM5gZnJoN54xuviTAN/sK8EXZBPTBBf0KCO3Apnn
         eL0i6GS3OhSoPM2GxUXM4FqlGvVKS1UQQAgpx8b545II2vpqiM8zdw32RF3tiEJrQRQC
         Gwrg==
X-Forwarded-Encrypted: i=1; AL+hErHGawlWm8W86Deo1jf0a7IJUmyJfvgjZFQtz1TDYHS6U5mXtvIn1fNFzb03ptmoS+FtK0l3tXtUzA3Eaw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEv+U+vonc5L3lZTspo34Gtr4E5FWdsZAxRKzw6RJgBjO4qbe+i
	YyTtvq0n9367mS0F/H+rwXMzAeDsT8gXivO1ho7oHhKwJrkebNXANh6D
X-Gm-Gg: AZFdTZePLwQx60Bh+x7mfYCY2HeIu7zYhnpqgxa07XQjBeT8PmUE8FpiRvUm0NL8tKX
	XJlkvhCfSRmfHd9XvSmA7PbRA+NWVBk5Q8hgfn6zQT9EVlorpdBgPDqJlGPlHLIjYxEOqo5y/O3
	MB0xQheEm/HqKuTsAUytu9K/Et+62vHKFyQx501VTlMbq1WfzsQixzWGbJHWPvV9sPj1f6nLR42
	tGHYlHWe0sgyNQ4jFC1jORwvNoYvnvMKol3svKZZzomvlkaVBqE2FXOmGYFFiSdy7yLdOGvdtEz
	7fWpUvfpn4WNiwPSHmsR7EL7nC/qUY+m7vj9c6DCJsketT79eXRpz0b98cLBzoqyKQwXE0BSLE+
	gaa1Q70DDd7A6tq5sdtl5QUMp3kY7ryZwP+em/wSWf+/6wgsX4g0hcOq/cCdpE4GQSd6vpjNajj
	NoT5ip7o4qSW/LJcVE8/Daf4i/WGwyPmwKI9j+dWPHJ5AFmcEE8/b6Rlc2TmKhDVIBI7IJ2kSi4
	KLUiq2gcXJ0Ci3RRQ/jT6WYxnhWMvQxneKNZP4napx0VNp/OqBBfV9OfgXRclzGpSepq//LQgSi
	ZFOdMvkpTmCMjvmiQxoe6KIhCHDDKYzEJcBcjKrt9+esdrhuPqXJ1DzC0MA8D6bS28K4DxWuiEB
	mzBClg0s=
X-Received: by 2002:a17:906:b749:b0:c40:5ee3:8694 with SMTP id a640c23a62f3a-c55d2205a45mr49543066b.4.1796957998787;
        Thu, 10 Dec 2026 18:59:58 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:58 -0800 (PST)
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
Subject: [PATCH 29/44] HID: pidff: Refactor set_ramp_report and set_gain_report
Date: Fri, 11 Dec 2026 03:59:02 +0100
Message-ID: <20261211025917.2662277-30-tomasz.pakula.oficjalny@gmail.com>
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

Small functions so I did them both in one go.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 84c1f7f53471..6c88a89863d6 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -847,14 +847,13 @@ static bool pidff_needs_set_condition(struct ff_effect *effect,
 static void pidff_set_ramp_report(struct pidff_device *pidff,
 				  struct ff_effect *effect)
 {
-	pidff->set_ramp[PID_EFFECT_BLOCK_INDEX].value[0] =
-		pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0];
-	pidff_set_signed(&pidff->set_ramp[PID_RAMP_START],
-			 effect->u.ramp.start_level);
-	pidff_set_signed(&pidff->set_ramp[PID_RAMP_END],
-			 effect->u.ramp.end_level);
-	hid_hw_request(pidff->hid, pidff->reports[PID_SET_RAMP],
-		       HID_REQ_SET_REPORT);
+	struct pidff_usage *sr = pidff->set_ramp;
+
+	pidff_copy_effect_block_index(pidff, sr);
+	pidff_set_signed(&sr[PID_RAMP_START], effect->u.ramp.start_level);
+	pidff_set_signed(&sr[PID_RAMP_END], effect->u.ramp.end_level);
+
+	pidff_hw_set(pidff, PID_SET_RAMP, false);
 }
 
 /*
@@ -863,7 +862,7 @@ static void pidff_set_ramp_report(struct pidff_device *pidff,
 static bool pidff_needs_set_ramp(struct ff_effect *effect, struct ff_effect *old)
 {
 	return effect->u.ramp.start_level != old->u.ramp.start_level ||
-	       effect->u.ramp.end_level != old->u.ramp.end_level;
+	       effect->u.ramp.end_level   != old->u.ramp.end_level;
 }
 
 /*
@@ -871,12 +870,11 @@ static bool pidff_needs_set_ramp(struct ff_effect *effect, struct ff_effect *old
  */
 static void pidff_set_gain_report(struct pidff_device *pidff, u16 gain)
 {
-	if (!pidff->device_gain[PID_DEVICE_GAIN_FIELD].field)
+	if (!pidff_check(&pidff->device_gain[PID_DEVICE_GAIN_FIELD]))
 		return;
 
 	pidff_set_scaled(&pidff->device_gain[PID_DEVICE_GAIN_FIELD], gain);
-	hid_hw_request(pidff->hid, pidff->reports[PID_DEVICE_GAIN],
-		       HID_REQ_SET_REPORT);
+	pidff_hw_set(pidff, PID_DEVICE_GAIN, false);
 }
 
 /*
-- 
2.56.1

