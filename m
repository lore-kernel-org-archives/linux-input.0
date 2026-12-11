Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957980;
	b=0SKy4j62ghKMEGQiHelZDG+GvYhnm5c6B6k5H455u1ZmW7kJOOC4/ghG6zOeti9MRGCy
	 LYHU9MZJFnmsZAWA+wADLKjks809CI4v+qE7Pn2iFhRc2OXbkDpZMi2tC7XgqjE+lkXnS
	 GSi5V2qsLyXWD68oXtjKf+5ucVVtvkZnAXcTNYn12fzmAOJv29oLT7MwI2OAEBTnfIXEM
	 H4Lb7EX2v3squxxcq4e0YWgArHdBOFkdEJd0fhWu/D5yLkxQMOiXuVtKX2UEJlLO4M4WX
	 vDjpBnkJ733smlCz7SkH4dU1gMdDaAR2A2aCKDICBmt2VWaH8CEQXW45el1xlR0iX4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=X6lGfsKBVmLYQefEcTXsp1Qeoicpa5gZFTBK1vFo/xE=;
	b=XeNvVeJmTo5NsFxaZYynOUPeWftMoAfDB8eTbAX8tQS9BgRcRrb+OSqa8H5L61THMHGt
	 lSjFThXEhTmI6g8UDMknam8i22a8z8C/WqG0rN7983YPpMsbQUAhVvbTvxooTTq15iV4B
	 swuR1OdNc5FHrWDb28f28BEHr50DMNtrlPDg1Hj4E5GRcZdziaHlp/NTUAeS1R1yKIfWU
	 51wz0WH3jdFSfMLR3a3kEofPStclMaKtaxmJIvmBfMykn0POTWZVQTZa1lOyuQ5SDMOir
	 /tG5J2YdoX1raEW6Hq+u10n+iHBayF89Jo9qBHVfsCDILnSDpf3Mv1SYpdwcA+pxCWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A+ulSE0x;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 160A8606A6B8
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 160A8606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A+ulSE0x
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ba85ac95b7so62092a12.1
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957978; x=1797562778; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X6lGfsKBVmLYQefEcTXsp1Qeoicpa5gZFTBK1vFo/xE=;
        b=A+ulSE0xhzIeLjGaI9Pibn7tINaDOt/VgwSCOjvc44HvSGAtSIb0B2pDVjQ3Hu3Hy8
         ftRavhJSl9RExkTtK8RMUajVccS7w9HBs65IzutmtEswDw+yeEeJHegvtX3kBTz3iRAN
         QJz56FT7YxEhPFJzrBce3wciB9Q8c3pWN3we1Zx+cYD9usubWtuXUpu1FEVp8X6TFmzd
         78QcxQ+RE1vPotDFb6PUs/YQhD31CRyq9F2ki5DCn9weZCAnlFYWVRv1DYMWIAsyPWIi
         fZxlS7vRcaxMZrxaL1LMH/om+h6v+EB6cHXUeARF8RhlzTlmtKlXagsO55WZK8pL09al
         JjqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957978; x=1797562778;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X6lGfsKBVmLYQefEcTXsp1Qeoicpa5gZFTBK1vFo/xE=;
        b=qWDJKmHPmJuJMVU0a1/bvtO2YwAJ6U7vMdwXr5hAdqTsy1C5E6z2j7rmenfuPtbriw
         4T/n3bymiA/OJ/fFa0gyQbBqB4F1sbwiW7Jj8XmFyPsndgK1/PBOuKqjZ72te5FAtBFS
         f5Dft5Wm3srGXNoQeotkgQbb+r2KF+h8WYCDdJGGgdWR3ODryhOLPZTd79+N51W2kcYJ
         NoOzDdPT+Kh9jze3aXf+TvfggIqlQdkV1LEQq82w9YavEI7Y2711cS7x4j1d1L+nQ1CG
         9EeiWR6deMfhvNZqNS+Z+MBM0eBW7kDUKenchDXsMqDvfTcd41m0s7S9WdlGS+wN7Dgn
         iVCw==
X-Forwarded-Encrypted: i=1; AL+hErEqILp6O1gehMDtO710vYQ02txUa0nU9/9pufDSzGRo/TKEEU171aTccvpesv2cIxiPZQCkfvkrh4ec1g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGqnQP2fGMj4ZEHUPchF6W9aaNbG4rYgKYMBpJxM06XBzmJUmmL
	VN6n9EpW+IvVnMv1mIAHNuBgTpy39Gxx9Pl2wFmXP9GT4PErNrHmTnTb
X-Gm-Gg: AZFdTZcePhWT2cNt3mOAvexjRIe+jekXl96DCu3Ec986ZfFDUZoladn3+o84/ykW3pV
	Vi6bKKXxnATgbudXl8jJVIE9aptixf9ng8aK1koAKn5OjmGy8JCZrxKm2vXn4oYw6OlPGW+psnK
	0r/cDJaPdeX103j/oEDQtxWiDk2ouJERxj+Pn5z4nXsoanSnZXYElehppm0LS3duNb1+/hmjs1L
	yDC2XYzDXa9pFDOxnX+62PLOVjz5GYaTMWw602LwpAWlLdY6N9b9Ex+TLU4Kk1qNoK5RbFSslZP
	KxtLiL3lGHJGyH4o295ievOK14o7k3PdA1qNumYgFYNfu13QMLvxxW+VDH3Ns4UUxXgeGes4cfp
	W37EXrk4GJoyTHFbfUlNpHx1QIHubujVojbZcTypxzf4CGlP1KamQ3ZFRRdWehnORKjyf5Fh+tZ
	X7Yy03g+FFiesAOeC10qkqFD9dEcZeR0OXFLvBOmULrwqoLDsXUSBdxtAuH+Cke8guegrE3nJyq
	MsHvLYEp6ucPKfuUGNFw0ZhEftp2vhAqv1y3Pk1nfc7L0OAtztiqhGAmImFzzFWUr7sly181GB1
	Tx5cgGl4f9L+FXVxKG/PtJtXwdrXeAmj+L07Hsvc+5sAWnnhz28Hfq5S4LzwXJZ0anB1qDfQ8y3
	OWQddZBw=
X-Received: by 2002:a17:906:704f:b0:c52:3341:b4f1 with SMTP id a640c23a62f3a-c55d0ccf3d5mr68480766b.1.1796957978297;
        Thu, 10 Dec 2026 18:59:38 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:37 -0800 (PST)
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
Subject: [PATCH 11/44] HID: pidff: Use bool types instead of raw ints
Date: Fri, 11 Dec 2026 03:58:44 +0100
Message-ID: <20261211025917.2662277-12-tomasz.pakula.oficjalny@gmail.com>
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

Better reflect intent of arguments and return values. Helps out with
debugging the driver.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 83 +++++++++++++++++-----------------
 1 file changed, 41 insertions(+), 42 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index b25acdeb41ea..fd0675d58acf 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -249,7 +249,7 @@ struct pidff_device {
 	u8 axis_count;
 };
 
-static int pidff_is_effect_conditional(struct ff_effect *effect)
+static bool pidff_is_effect_conditional(struct ff_effect *effect)
 {
 	return effect->type == FF_SPRING  ||
 	       effect->type == FF_DAMPER  ||
@@ -257,12 +257,12 @@ static int pidff_is_effect_conditional(struct ff_effect *effect)
 	       effect->type == FF_FRICTION;
 }
 
-static int pidff_is_pid_periodic(u8 index)
+static bool pidff_is_pid_periodic(u8 index)
 {
 	return index >= PID_SQUARE && index <= PID_SAW_DOWN;
 }
 
-static int pidff_is_duration_infinite(u16 duration)
+static bool pidff_is_duration_infinite(u16 duration)
 {
 	return duration == FF_INFINITE || duration == PID_INFINITE;
 }
@@ -479,10 +479,10 @@ static void pidff_set_envelope_report(struct pidff_device *pidff,
 /*
  * Test if the new envelope differs from old one
  */
-static int pidff_needs_set_envelope(struct ff_envelope *envelope,
-				    struct ff_envelope *old)
+static bool pidff_needs_set_envelope(struct ff_envelope *envelope,
+				     struct ff_envelope *old)
 {
-	int needs_new_envelope;
+	bool needs_new_envelope;
 
 	needs_new_envelope = envelope->attack_level  != 0 ||
 			     envelope->fade_level    != 0 ||
@@ -490,7 +490,7 @@ static int pidff_needs_set_envelope(struct ff_envelope *envelope,
 			     envelope->fade_length   != 0;
 
 	if (!needs_new_envelope)
-		return 0;
+		return false;
 	if (!old)
 		return needs_new_envelope;
 
@@ -518,8 +518,8 @@ static void pidff_set_constant_report(struct pidff_device *pidff,
 /*
  * Test if the constant parameters have changed between effects
  */
-static int pidff_needs_set_constant(struct ff_effect *effect,
-				    struct ff_effect *old)
+static bool pidff_needs_set_constant(struct ff_effect *effect,
+				     struct ff_effect *old)
 {
 	return effect->u.constant.level != old->u.constant.level;
 }
@@ -568,8 +568,8 @@ static void pidff_set_effect_report(struct pidff_device *pidff,
 /*
  * Test if the values used in set_effect have changed
  */
-static int pidff_needs_set_effect(struct ff_effect *effect,
-				  struct ff_effect *old)
+static bool pidff_needs_set_effect(struct ff_effect *effect,
+				   struct ff_effect *old)
 {
 	return effect->replay.length != old->replay.length ||
 	       effect->trigger.interval != old->trigger.interval ||
@@ -601,8 +601,8 @@ static void pidff_set_periodic_report(struct pidff_device *pidff,
 /*
  * Test if periodic effect parameters have changed
  */
-static int pidff_needs_set_periodic(struct ff_effect *effect,
-				    struct ff_effect *old)
+static bool pidff_needs_set_periodic(struct ff_effect *effect,
+				     struct ff_effect *old)
 {
 	return effect->u.periodic.magnitude != old->u.periodic.magnitude ||
 	       effect->u.periodic.offset != old->u.periodic.offset ||
@@ -659,13 +659,12 @@ static void pidff_set_condition_report(struct pidff_device *pidff,
 /*
  * Test if condition effect parameters have changed
  */
-static int pidff_needs_set_condition(struct ff_effect *effect,
-				     struct ff_effect *old)
+static bool pidff_needs_set_condition(struct ff_effect *effect,
+				      struct ff_effect *old)
 {
-	int i;
-	int ret = 0;
+	bool ret = false;
 
-	for (i = 0; i < 2; i++) {
+	for (int i = 0; i < 2; i++) {
 		struct ff_condition_effect *cond = &effect->u.condition[i];
 		struct ff_condition_effect *old_cond = &old->u.condition[i];
 
@@ -699,7 +698,7 @@ static void pidff_set_ramp_report(struct pidff_device *pidff,
 /*
  * Test if ramp force parameters have changed
  */
-static int pidff_needs_set_ramp(struct ff_effect *effect, struct ff_effect *old)
+static bool pidff_needs_set_ramp(struct ff_effect *effect, struct ff_effect *old)
 {
 	return effect->u.ramp.start_level != old->u.ramp.start_level ||
 	       effect->u.ramp.end_level != old->u.ramp.end_level;
@@ -839,7 +838,7 @@ static int pidff_request_effect_upload(struct pidff_device *pidff, int efnum)
 	return -EIO;
 }
 
-static int pidff_needs_playback(struct pidff_device *pidff, int effect_id, int n)
+static bool pidff_needs_playback(struct pidff_device *pidff, int effect_id, int n)
 {
 	return !pidff->effect[effect_id].is_infinite ||
 		pidff->effect[effect_id].loop_count != n;
@@ -1087,7 +1086,7 @@ static int pidff_find_field_with_usage(int *usage_index,
  * Find fields from a report and fill a pidff_usage
  */
 static int pidff_find_fields(struct pidff_usage *usage, const u8 *table,
-			     struct hid_report *report, int count, int strict,
+			     struct hid_report *report, int count, bool strict,
 			     u32 *quirks)
 {
 	if (!report) {
@@ -1191,23 +1190,23 @@ static void pidff_find_reports(struct hid_device *hid, int report_type,
 /*
  * Test if the required reports have been found
  */
-static int pidff_reports_ok(struct pidff_device *pidff)
+static bool pidff_reports_ok(struct pidff_device *pidff)
 {
 	for (int i = 0; i < PID_REQUIRED_REPORTS; i++) {
 		if (!pidff->reports[i]) {
 			hid_dbg(pidff->hid, "%d missing\n", i);
-			return 0;
+			return false;
 		}
 	}
 
-	return 1;
+	return true;
 }
 
 /*
  * Find a field with a specific usage within a report
  */
 static struct hid_field *pidff_find_special_field(struct hid_report *report,
-						  int usage, int enforce_min)
+						  uint usage, bool enforce_min)
 {
 	if (!report) {
 		pr_debug("%s, null report\n", __func__);
@@ -1265,25 +1264,25 @@ static int pidff_find_special_fields(struct pidff_device *pidff)
 
 	pidff->create_new_effect_type =
 		pidff_find_special_field(pidff->reports[PID_CREATE_NEW_EFFECT],
-					 PID_EFFECT_TYPE, 1);
+					 PID_EFFECT_TYPE, true);
 	pidff->set_effect_type =
 		pidff_find_special_field(pidff->reports[PID_SET_EFFECT],
-					 PID_EFFECT_TYPE, 1);
+					 PID_EFFECT_TYPE, true);
 	pidff->axes_enable =
 		pidff_find_special_field(pidff->reports[PID_SET_EFFECT],
-					 PID_AXES_ENABLE, 0);
+					 PID_AXES_ENABLE, false);
 	pidff->effect_direction =
 		pidff_find_special_field(pidff->reports[PID_SET_EFFECT],
-					 PID_DIRECTION, 0);
+					 PID_DIRECTION, false);
 	pidff->device_control =
 		pidff_find_special_field(pidff->reports[PID_DEVICE_CONTROL],
-					 PID_DEVICE_CONTROL_ARRAY, 0);
+					 PID_DEVICE_CONTROL_ARRAY, false);
 	pidff->block_load_status =
 		pidff_find_special_field(pidff->reports[PID_BLOCK_LOAD],
-					 PID_BLOCK_LOAD_STATUS, 1);
+					 PID_BLOCK_LOAD_STATUS, true);
 	pidff->effect_operation_status =
 		pidff_find_special_field(pidff->reports[PID_EFFECT_OPERATION],
-					 PID_EFFECT_OPERATION_ARRAY, 1);
+					 PID_EFFECT_OPERATION_ARRAY, true);
 
 	hid_dbg(pidff->hid, "search done\n");
 
@@ -1409,7 +1408,7 @@ static int pidff_find_effects(struct pidff_device *pidff, struct input_dev *dev)
  */
 static int pidff_init_fields(struct pidff_device *pidff, struct input_dev *dev)
 {
-	if (PIDFF_FIND_FIELDS(set_effect, PID_SET_EFFECT, 1)) {
+	if (PIDFF_FIND_FIELDS(set_effect, PID_SET_EFFECT, true)) {
 		hid_err(pidff->hid, "unknown set_effect report layout\n");
 		return -ENODEV;
 	}
@@ -1421,18 +1420,18 @@ static int pidff_init_fields(struct pidff_device *pidff, struct input_dev *dev)
 			 "duration field has unusual time unit exponent %d\n",
 			 exp);
 
-	PIDFF_FIND_FIELDS(block_load, PID_BLOCK_LOAD, 0);
+	PIDFF_FIND_FIELDS(block_load, PID_BLOCK_LOAD, false);
 	if (!pidff->block_load[PID_EFFECT_BLOCK_INDEX].value) {
 		hid_err(pidff->hid, "unknown pid_block_load report layout\n");
 		return -ENODEV;
 	}
 
-	if (PIDFF_FIND_FIELDS(effect_operation, PID_EFFECT_OPERATION, 1)) {
+	if (PIDFF_FIND_FIELDS(effect_operation, PID_EFFECT_OPERATION, true)) {
 		hid_err(pidff->hid, "unknown effect_operation report layout\n");
 		return -ENODEV;
 	}
 
-	if (PIDFF_FIND_FIELDS(block_free, PID_BLOCK_FREE, 1)) {
+	if (PIDFF_FIND_FIELDS(block_free, PID_BLOCK_FREE, true)) {
 		hid_err(pidff->hid, "unknown pid_block_free report layout\n");
 		return -ENODEV;
 	}
@@ -1440,7 +1439,7 @@ static int pidff_init_fields(struct pidff_device *pidff, struct input_dev *dev)
 	if (pidff_find_special_fields(pidff) || pidff_find_effects(pidff, dev))
 		return -ENODEV;
 
-	if (PIDFF_FIND_FIELDS(set_envelope, PID_SET_ENVELOPE, 1)) {
+	if (PIDFF_FIND_FIELDS(set_envelope, PID_SET_ENVELOPE, true)) {
 		if (test_and_clear_bit(FF_CONSTANT, dev->ffbit))
 			hid_warn(pidff->hid,
 				 "has constant effect but no envelope\n");
@@ -1453,15 +1452,15 @@ static int pidff_init_fields(struct pidff_device *pidff, struct input_dev *dev)
 				 "has periodic effect but no envelope\n");
 	}
 
-	if (PIDFF_FIND_FIELDS(set_constant, PID_SET_CONSTANT, 1) &&
+	if (PIDFF_FIND_FIELDS(set_constant, PID_SET_CONSTANT, true) &&
 	    test_and_clear_bit(FF_CONSTANT, dev->ffbit))
 		hid_warn(pidff->hid, "unknown constant effect layout\n");
 
-	if (PIDFF_FIND_FIELDS(set_ramp, PID_SET_RAMP, 1) &&
+	if (PIDFF_FIND_FIELDS(set_ramp, PID_SET_RAMP, true) &&
 	    test_and_clear_bit(FF_RAMP, dev->ffbit))
 		hid_warn(pidff->hid, "unknown ramp effect layout\n");
 
-	if (PIDFF_FIND_FIELDS(set_condition, PID_SET_CONDITION, 1)) {
+	if (PIDFF_FIND_FIELDS(set_condition, PID_SET_CONDITION, true)) {
 		bool test = false;
 
 		test |= test_and_clear_bit(FF_SPRING, dev->ffbit);
@@ -1472,13 +1471,13 @@ static int pidff_init_fields(struct pidff_device *pidff, struct input_dev *dev)
 			hid_warn(pidff->hid, "unknown condition effect layout\n");
 	}
 
-	if (PIDFF_FIND_FIELDS(set_periodic, PID_SET_PERIODIC, 1) &&
+	if (PIDFF_FIND_FIELDS(set_periodic, PID_SET_PERIODIC, true) &&
 	    test_and_clear_bit(FF_PERIODIC, dev->ffbit))
 		hid_warn(pidff->hid, "unknown periodic effect layout\n");
 
 	PIDFF_FIND_FIELDS(pool, PID_POOL, 0);
 
-	if (!PIDFF_FIND_FIELDS(device_gain, PID_DEVICE_GAIN, 1))
+	if (!PIDFF_FIND_FIELDS(device_gain, PID_DEVICE_GAIN, true))
 		set_bit(FF_GAIN, dev->ffbit);
 
 	return 0;
-- 
2.56.1

