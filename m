Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957986;
	b=g5mMVrn5TguvtEa6RHAc98p1gN+lE/ePRWGuWjJyvFCNVl3gTuEqG9tdvG1bkOzyMLho
	 8ifSjCASlmD2AN9buNrqMvIJ2ch4937lpPy2jk3smPGLEaZOW7XCGB5cAtWdWa1rINov7
	 cXI+TAaies1JFQ0K9xDgfW2oN+Zw1vgPw9rp/z0w/em13J2mFeqLQ6kPqEMSl+dlq/MgR
	 6fbxon4hNBp+meHfXsEk5fw4thba/a0I9dVgOVujT/NiRp+Yul899CVZaDiVX7cxj1SV5
	 s/HHrw0B7sbMM5eojTNPpnw+tJV7wfXojeplEBhEC5Z+hD2iOANBuZRq6882RMtqISw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dZ41QfijTCWV+qOrpremCoBqH1N88kPKZi8LmzJy9fQ=;
	b=XV4ydhjkC0pocN3QieSVB3vdD6jiVUoMOC7zQugPC/QM0exREE+sl4NIm3vTicbiX98T
	 bwRiNLegqfHObgzftmWlsEWUCeXDsWtV4fWdTeB6XhUCB0z7Sc0iRekHn/I/Sjhundgds
	 a+okbhzMDf1BuEkexdMZ+cxJycs2oUnbMjFybZOJ4GnZ2Y5GfKiphhHk+CjGkC9UQMQ5U
	 Q8yDW81PRsqNgCUroGglIDJlgXaZVBI3XmB26MLkaIpsBPzEp0SDHrh1y5TR6EdW55hYw
	 SyESsyW1DURqILwF1U0Utjxp2lXeDqFlncemmxdDdY3HmFycA9iliggAH0+Oh+wKuMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x2jHrqWq;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A77606A695
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A77606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x2jHrqWq
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b54c019db4so45848a12.1
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957984; x=1797562784; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dZ41QfijTCWV+qOrpremCoBqH1N88kPKZi8LmzJy9fQ=;
        b=x2jHrqWq4gjtTy6i9h8pZ63D2CNA1tvOr9lPRmDo7aTmgOEid4C/rs2w+mLxPECP8R
         rOgB2n/ooFI7yh/eGKAQ2EVTrpZAkpCAV3UYxK9S3MHgZwb7w1HezL7is8a5PLv4PXZK
         a00L+8Q+9ieRPzcNzpXBp6EAXJtZ7sm1WimGVPWoseEpbcwKF7MVGWp3kxa/YMq449KA
         9AlkaUAB0jF5t+nLTeL7TZknss535c4U9VE7HBWFTTwiGKGAP9oTUi55nfzneQI54FuA
         8Cm3RZWrz5VPthZkrX1STCUcNs6H4MYsGIgEUGOvSqh10n+UsDW2YIri7ByA7vgCi5S2
         mxHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957984; x=1797562784;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dZ41QfijTCWV+qOrpremCoBqH1N88kPKZi8LmzJy9fQ=;
        b=YwsdYEaScxgnIF+RhEMBllhLg49b77JexI3SXMTcecGOx/zE3E/8as8pVdK+1zTL86
         WnL+mtfEYpmOI8Y7Snc3vH2eyQBIbb+FDFMlG7ee1HElhZxwD34qFvcZLzijwfIWAbKQ
         PkyGYjyZ1uADwoWlGcIwVCR8XFRgwCX/cpsdPBe/DoKxcIhTLUb9eTygDHYQHv99EEnD
         lrx7yg+LqsfYPj7MlqHAtk8zU5zPfZp1FQO5xJzyO7WIsn2O3LwhHc83IVtzDzjKhd6Q
         bfAIMzbiVkEcRpbyGuPYXIY7I9nDwb0eFc0VpQg7XZWNRWh2aT6ivrQroxOiyJrP8L/x
         OExg==
X-Forwarded-Encrypted: i=1; AL+hErFZ0WKjJ9KZR+fJ7R8H/OauSw5sDSAMM4EJpr2ovhuSRko/CNbraVJTc2eRGC/qPJeYzcNXp4rURa3Iuw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFpAq2QjA6RR7LLSTDt44ubU4PliJ9SaYyZ1XrTjLY6LcRbDgnE
	G0HD6BfB9KkMnUP9C+3pV+lpLlH/cutkAT3LtWeFm4Hl+i6TtNEdlOwx
X-Gm-Gg: AZFdTZebSUS2MwL/33384In31rwIiOTRUJSqugWI1pZyEMAMTRE7ovninA86RMiw/3D
	YGej01oMLmJg4E/9Yt9M/NBMHh9A0tuqzR9YBMCtz8SBHcI+k6oqVbLcacrrTNLBev26/ROwPjh
	my3ZZvhbAgiit/B/slAsHI3uguwWJ9DRMawxRCi2KlMtcnVai53T43+GFHi1BRFojCm4q8gJyaI
	00Wljy85sB0uKCIZJGwdS+P/OmZmi6rEwtYvtQCR+4OL9x0GnwdBfqBUCIRuUHLBMG6gDZWDkBM
	QDZ0xbt4rvDh3larKNKEjtF5QTl4HUf66yNO/beKcC+IgmJIM+0ktO/jmeKN5fIZ7zZn1EYz13k
	3bdSnK97e6bO0rABlQjWJqQ1rokslocftcGVpNA/87lDsB6CjaU0KYrnI5YfeBuOIWzD+wL/ssJ
	/bN//L5E2BFKbh8PoVAHEgYQWemfL46I3dzdbsFyy6Jb+hSJlJBpmLo7+Gl7sFJk1VfCXUCKhzT
	QPC2YQmNcpn5auk4M7R7A2NPAEWlI5avCCGbWUP2Ao6ZQpKlbj+ADqtISBzXa0Tb4Ggt0Y4IHtj
	3+ZQbjKcwyU59gApYhgcirTg918dMK/6LsQU2cSA+LPu6pwmn/llbBhsTW/tDAm0oTQMrI0NCI0
	xNZ53Kdk=
X-Received: by 2002:a17:907:ec0e:b0:c51:f757:12ee with SMTP id a640c23a62f3a-c55d1121f73mr79869466b.3.1796957984105;
        Thu, 10 Dec 2026 18:59:44 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:43 -0800 (PST)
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
Subject: [PATCH 16/44] HID: pidff: Add quirk helpers
Date: Fri, 11 Dec 2026 03:58:49 +0100
Message-ID: <20261211025917.2662277-17-tomasz.pakula.oficjalny@gmail.com>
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

Standardize quirk setting/checking operations. Again, this will allow
a bit of a leaner code.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index f5a83d492a2d..218162c1e4b0 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -249,6 +249,12 @@ struct pidff_device {
 	u8 axis_count;
 };
 
+/* Set HID_PIDFF_QUIRK_@quirk */
+#define PIDFF_SET_QUIRK(quirk) ({ pidff->quirks |= HID_PIDFF_QUIRK_ ## quirk; })
+
+/* Check if HID_PIDFF_QUIRK_@quirk is set */
+#define PIDFF_QUIRK(quirk) (pidff->quirks & HID_PIDFF_QUIRK_ ## quirk)
+
 /* PID helpers */
 
 static bool pidff_is_effect_conditional(struct ff_effect *effect)
@@ -318,8 +324,7 @@ static int pidff_get_effect_type_id(struct pidff_device *pidff,
 	if (id < 0)
 		return 0;
 
-	if (effect->type == FF_PERIODIC &&
-	    pidff->quirks & HID_PIDFF_QUIRK_PERIODIC_SINE_ONLY)
+	if (effect->type == FF_PERIODIC && PIDFF_QUIRK(PERIODIC_SINE_ONLY))
 		id = PID_SINE;
 
 	return pidff->type_id[id];
@@ -374,6 +379,14 @@ static u32 pidff_rescale_time(u16 time, struct hid_field *field)
 	return scaled_time;
 }
 
+/*
+ * Set the value only if HID_PIDFF_QUIRK_MISSING_@quirk is not set,
+ * using the provided @helper function (eg pidff_set).
+ */
+#define PIDFF_SET_IF_EXISTS(quirk, helper, usage, value) \
+	({ if (!PIDFF_QUIRK(MISSING_ ## quirk)) \
+		helper(usage, value); })
+
 static bool pidff_check(struct pidff_usage *usage)
 {
 	if (usage->field && usage->value)
-- 
2.56.1

