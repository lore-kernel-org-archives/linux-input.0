Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957968;
	b=JvcFV1DvcLlbBSa/jUxP8njTEtc4se4rryBXHV3eLrlD1hIUSkkSWm+3cdPvgMx6ImvV
	 kUEcXr1Jf8w//U0FbrwlUImIsZcwnb0jIKZ/O5PF/q7/X8C6QM0+L/TybdZhEBFq9O7jG
	 Yrnj3GcCo9fQh3P48LGZyDXjh+7pmHiEGAU8Q7xa/wkabzsgKpWESgyJ/ZlEI9y5E3Gsj
	 SnuRJA8kwjkbrYG6xLsppkpsj5081zI1/6t6WqMmfGQMOYMvd0zBLsS4niNRZ8d9pZpNP
	 x2ao8/9WxfMCzhe75Xtix9oGPs777LXDZdIajjKmheDrMjDg+SSVt+8ZBoK+CJxQhlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EK41aU+dfczGDTTyKkV/AlVkIzbgkYEt7s14Aq1z+3Y=;
	b=qH3QkSO4BLqD/H5xTFKMr7PtQ92PA0YZkZ2i1qyu5mFOHQFXqzmuuw3SI6bRbf2dswos
	 kUN6mwD9a9stORi/57KlLoP0+JZalYtY+IMzt9xqCDRXF6/lIwxe04vPG/o7HDmk3yaPJ
	 qlwW3YaX1eODWvBPQZpiYg/HaSPa8MywlxE2xKYrGEqYmNKbQlKs+qwqvdAoeeqmSnfX5
	 E+Slzdlmg/IgIBbzr0AI8ERNh7Ayex9fI5tJgNICdaw/U7yPLy9cAf8w5SGOLtour51FL
	 b70xJzLdkyICnS/WvbJ5kIhDuf3mo3JBsTz4HBJlAKrRbiJTyUcNfAcxA3Kj8mSwOWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZvD2+n/4";
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B43606A330
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1B43606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZvD2+n/4
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b54c019db4so45808a12.1
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957966; x=1797562766; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EK41aU+dfczGDTTyKkV/AlVkIzbgkYEt7s14Aq1z+3Y=;
        b=ZvD2+n/4fLBxDwIOBn3p2Rv54kmyqpyUqj6ZyL6sbEMWIFp8ltn6t/TZCpl4D/kH4B
         HDc+Gc3TEFFL7I/gZTooLoVxybflLioQOCFjXUP44Qe0/gVWTU5Msm4gWxDcSx2YFdWz
         xk0E3JK43X42zcRqLCE9zxEZxavhksPkxcxLy9KxrTbE2OIaTUb4ydhmxiLlOT6HiRZB
         lBwrKA6Fotmq2GnRoHTahPYJLrOAQNI7195wSSKpj8Kgotcy/fYY5dulYetPAL7/trZB
         CaFPcV8BlDz9S4Ot5fw9uB8g+l14FzNDUBPCYR/7+9z64XpQjPj5mmUsRRwJk/BqdNv3
         jCxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957966; x=1797562766;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EK41aU+dfczGDTTyKkV/AlVkIzbgkYEt7s14Aq1z+3Y=;
        b=t71ruB6m3wP0bA6+GZUjC5iFSmld6sDS0lGmuDPfMFAt0nZ0nwbLYcODI2h2XYO7N1
         ylu8LnbjASxrwJp563xapWWe3K1rIgLLSZcBC+0jrIWaAhj1UKXq6RjjU/jmROZyPBo8
         giqGUMoGAxjuxpc5WEN/Qgm/XQvmk3P2PwA2IwynT0F8MAzZRYXvDszpqNz/jXzS4zvn
         z9YnxVfuKN+pB1EZox5y4ERoo3a78ZMkgzaYpLfomrUSqhrLMe+kyl0ZdRhlWTc9M2ex
         GKo/c3x+KKd6lfgEQ39w5NpXTKqBeNv2L+gLg2vXCYvCzwrus7BReIBFVKqxKEP132+I
         oRmQ==
X-Forwarded-Encrypted: i=1; AL+hErHsNpTibNKQy7R403AyE1FMffSFIFVeMTKhmjM0hmfIDb1kpD/Sr5/sTt1HZKK19rMmf4G2V0HHEUv9nw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGxKy0tr1/8bYYiCMiJwQJZrcGKJXpC7YJvdOHFbvUXNNN25SFR
	eHgEDj8p4BzvEBrPItXkUjMq1WGv8HAqfoMydaUuKfspueicz+Tf4KPU
X-Gm-Gg: AZFdTZcRdoXvfqokp1kOYEHT9/kNyNhlahsrdVz80BGyRwhY9m/E22v75DXXmazGhxU
	dFtVGDhdUku14gnW/U7Fy0MtikN835tO7OZJaVUbIERgATlQT+UrZ11yBDxOqB3gvG8pJbMzQPc
	8b6a+te8it/Ch/RlMsc5QVwtcIXQtWXH7n5FrUXeYzOdpmMti88UueypERbh6JxJC5DwzFVOKj7
	UozPR+d5oPMEPBh8zrzaLiBvPsStbfLl5ZhcsAs1qS22ypLfFMtgGtOsL88A/Gh3BGFzOeXIStF
	pQKqyT/EqQhpC44gNKrNtN67qUiOMhDTWrKaFLaljJ8FHWr0tRLofDVIn7DPvG+piBMk+A5pbTH
	7QFQI96RKFeomu6ifYwmE3yF48u9Kkb8V8tChwnM1iR2ZEPQEYLOHU1cHm03L8jdWFdfVDlqam2
	MZGpjgLbzkdpNzU8P+m4GWCZ9OIdjdYWsTQMCNP+GBZFCO9dkhRAqFcQDWfPCWguwT1O+kIK+OM
	F+FGaBOF355dhIYp27Q3/aIiRn4pZwl0v3GPytKSyyZWkHYhAGX44LZyLJI32Uk91XIwLsFwBi4
	bWJo9TTzeHu8ucNx0v0fOg6/ewzqgWbRgXznXld1LNdMs97SF+oi9111cEMsgyHp2YcCXTGu4tf
	Tt4cPb6GM
X-Received: by 2002:a17:907:ec0e:b0:c51:f757:12ee with SMTP id a640c23a62f3a-c55d1121f73mr79830466b.3.1796957966133;
        Thu, 10 Dec 2026 18:59:26 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:25 -0800 (PST)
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
Subject: [PATCH 02/44] HID: pidff: fix undefined shift for infinite duration
Date: Fri, 11 Dec 2026 03:58:35 +0100
Message-ID: <20261211025917.2662277-3-tomasz.pakula.oficjalny@gmail.com>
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

From: Shengzhuo Wei <me@cherr.cc>

pidff_set_duration() computes the infinite duration as
(1U << report_size) - 1, but report_size comes from the device's
report descriptor and can be 32 or greater. This causes an undefined
shift. A UHID test on x86-64 triggers UBSAN and programs a 32-bit
duration field as zero instead of 0xffffffff.

For report sizes of 32 or more, store -1 in the s32 field value to
set all 32 bits without shifting. Keep the existing calculation for
smaller fields.

Fixes: 1a575044d516 ("HID: pidff: Compute INFINITE value instead of using hardcoded 0xffff")
Cc: stable@vger.kernel.org
Signed-off-by: Shengzhuo Wei <me@cherr.cc>
Reviewed-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
Cc: <stable@vger.kernel.org>
Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 5e4a937237d5..856e49249936 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -394,7 +394,9 @@ static void pidff_set_duration(struct pidff_usage *usage, u16 duration)
 {
 	/* PID defines INFINITE as the max possible value for duration field */
 	if (pidff_is_duration_infinite(duration)) {
-		usage->value[0] = (1U << usage->field->report_size) - 1;
+		usage->value[0] = -1;
+		if (usage->field->report_size < 32)
+			usage->value[0] = (1U << usage->field->report_size) - 1;
 		return;
 	}
 
-- 
2.56.1

