Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263821;
	b=XJTAaQC11+hSs5gDzMg6/N+1oIAtL2ax3tj2UoBM3Ijpiv7hK0aW0Oh2c3r4UC/cO+fy
	 D25m+RiOPkne42wev7l9omezQ6x6DvYivGtlmzqsE/2TMJu1plJ367a/42nCqe9Pijxn9
	 qCgvPETdIfmrvQRsQS2xJXm2NJVwQtBfmMeY1yhuoe3F53VJ0VL3jp9zytZJj2/HHaQG5
	 opw5jzgoo/AWYDja6RIeey9s7h1j0rcdG3e80rrrVhY5fr/HoLO2yDrBdtwxppNTiJyzm
	 luQGl4LmDmvUc164rjB9n1lYhsnuw/e9DGNxaoT6sr7voKrkCs00hgCxzFHuXzBisWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Jkj1bkaprnKxY7rCGG9vSxfOfqRmGBSr1o3NHcxyWQ0=;
	b=AmrD8lHZecA1+gdWJO2hlGyCcj+OHrmFzZLOJzl9xMFtm3ytTTMtLurIDOcLZZL5ODL7
	 KLP8JdLxdL1VtsKhPW0XcH0H20Xyn94N426t70cdCREVwvNm973NjjtUw637U8fujTkOM
	 frB593NQL45RTGb5yV8tCZbh1iWFVhxNF5IBkirodzgfiUrInY8+BIexeWzjs9vRODaLe
	 m8mi6F2CJrJQO/CrV1M1rDB1PmrOrini2PaebNcBD3vYgH/CyeT9K7U22Aj5DRbM53hBO
	 NskseAJObtAKOrUWGbhbqCiUP07FBQh443MjasBXXwoI8C9EZPhYS+4DPNB589DxkjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--svv.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NIRPTOYp;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A4D606A32D
	for <linux-input@vger.kernel.org>; Thu,  3 Dec 2026 02:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A4D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--svv.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NIRPTOYp
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a0f79047so15647174eec.1
        for <linux-input@vger.kernel.org>; Wed, 02 Dec 2026 18:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796263820; x=1796868620; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jkj1bkaprnKxY7rCGG9vSxfOfqRmGBSr1o3NHcxyWQ0=;
        b=NIRPTOYpHYmQhBsXJx9TstGueWvV51VTjlWzbBVdLQnbBGb51IfHLUA4IJlYU5Rsvv
         kp7FA59qyKVUPPrI70Y/wmG9jcR23z21GfochOvTCQiZRhxvrtEfaU6fFe58G4gjcJrN
         nw1tMI8/px5KZ4q/sOUP1Fb1D3PMmXfkrQRqMkmGOHiunwexZ4Mt/XIoOHvPYuUs/2ga
         7yQywu3/uwfGC6ymTXvdcShrxQHT7B76I8VN4tG1GnKI+iYL+vYBRFapFs95t0m5ptwM
         G/D/JASwAppRbjBiULTqUwVkJ0cCQ48OuJQrdcZsw7Uma+Df9lRSzDITPNInSFBRNC8s
         +0gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796263820; x=1796868620;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jkj1bkaprnKxY7rCGG9vSxfOfqRmGBSr1o3NHcxyWQ0=;
        b=HFtRGldMJmkHv9o9ZcuzjNyxNXNbJeTSKEjmcOP5lhovON8qx0YBHMBnBnpJgutZHU
         bVeEBV1asb4QMtE8MKAN3hHx9X11GARo1+uwf4CWMEn8+pORqVvigy37eDv1GlZF7hyN
         QIXvCuHVihwzPd6FHKqQvzpRkr50kDPzsd7yDRa+zmk/x6Fz3o84FLWlgEFCdcJQZZ/R
         Qw/8PiIay3DvrKUwdFMwRiWc9QTRJz7vAtvZ5tqAuHfyv9tQwi2ljC0gnsRLs+z7cSUV
         QbwVGEittHc4hSuKFPl9yLHb4+ZNJBx/+blDBBXpBaFixfo9qua1GNxfJhjYnbuO6ruh
         uIaA==
X-Forwarded-Encrypted: i=1; AL+hErGuscmOSzz9qT/GIobGWruPad108Z4xVL8fACUKqk3ziiwHuumOQpwBXZxh8lQ0LK8er4+DRfLLyGcVLQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/VK5DTcGi6AfLNpDFZoo9exV3S2c0acRNZu7el2+8UArqliOP6
	KXf0wg1Mvb6aAMyhmCcOg1szI+dOy/ae4M989EDSE3Fi7TBA6LIiS4S2uM/iuTM4b0M4jQ==
X-Received: from dybpi6.prod.google.com ([2002:a05:7301:4206:b0:386:e8d2:1d75])
 (user=svv job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:160c:b0:382:c1cf:163b
 with SMTP id 5a478bee46e88-38571419d38mr37916741eec.32.1796263819330; Wed, 02
 Dec 2026 18:10:19 -0800 (PST)
Date: Wed,  2 Dec 2026 18:10:04 -0800
In-Reply-To: <20261203021005.1106826-1-svv@google.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203021005.1106826-1-svv@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203021005.1106826-3-svv@google.com>
Subject: [PATCH v3 2/3] HID: input: map Digitizers Twist usage to ABS_TWIST
From: Siarhei Vishniakou <svv@google.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, Ping Cheng <ping.cheng@wacom.com>, 
	Jason Gerecke <jason.gerecke@wacom.com>
Cc: Peter Hutterer <peter.hutterer@who-t.net>, Jason Gerecke <killertofu@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Henrik Rydberg <rydberg@bitmath.org>, linux-input@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Siarhei Vishniakou <svv@google.com>
Content-Type: text/plain; charset="UTF-8"

The axis ABS_TWIST is used to report the "twist" (or barrel) rotation
of a stylus.

Map the HID Digitizers Twist usage (0x000d0041) to ABS_TWIST
in hid-input, and calculate its axis resolution in units/radian.

Signed-off-by: Siarhei Vishniakou <svv@google.com>
---
Changes since v2:
- No changes.

Changes since v1:
- No changes (rebased cleanly onto v7.4-rc4).

 drivers/hid/hid-input-test.c | 87 ++++++++++++++++++++++++++++++++++++
 drivers/hid/hid-input.c      |  5 +++
 2 files changed, 92 insertions(+)

diff --git a/drivers/hid/hid-input-test.c b/drivers/hid/hid-input-test.c
index c92008dafddf..a78a769b60f5 100644
--- a/drivers/hid/hid-input-test.c
+++ b/drivers/hid/hid-input-test.c
@@ -67,9 +67,96 @@ static void hid_test_input_get_battery_property(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, val.intval, POWER_SUPPLY_STATUS_DISCHARGING);
 }
 
+static void hid_test_input_calc_abs_res_twist(struct kunit *test)
+{
+	struct hid_field field = {
+		.logical_minimum = 0,
+		.logical_maximum = 3599,
+		.physical_minimum = 0,
+		.physical_maximum = 3599,
+		.unit = 0x14, /* Degrees */
+		.unit_exponent = -1,
+	};
+
+	/* 0..3599 over 0..359.9 degrees -> ~573 units/radian */
+	KUNIT_EXPECT_EQ(test, hidinput_calc_abs_res(&field, ABS_TWIST), 573);
+
+	/* 0..359 over 0..359 degrees -> ~57 units/radian */
+	field.logical_maximum = 359;
+	field.physical_maximum = 359;
+	field.unit_exponent = 0;
+	KUNIT_EXPECT_EQ(test, hidinput_calc_abs_res(&field, ABS_TWIST), 57);
+
+	/* 0..628 over 0..6.28 radians -> 100 units/radian */
+	field.logical_maximum = 628;
+	field.physical_maximum = 628;
+	field.unit = 0x12; /* Radians */
+	field.unit_exponent = -2;
+	KUNIT_EXPECT_EQ(test, hidinput_calc_abs_res(&field, ABS_TWIST), 100);
+
+	/* Linear unit (centimeters) is invalid for ABS_TWIST */
+	field.unit = 0x11;
+	KUNIT_EXPECT_EQ(test, hidinput_calc_abs_res(&field, ABS_TWIST), 0);
+}
+
+static void hid_test_input_configure_twist_usage(struct kunit *test)
+{
+	struct hid_device *dev;
+	struct hid_driver *drv;
+	struct hid_input *hidinput;
+	struct input_dev *input;
+	struct hid_field *field;
+	struct hid_usage *usage;
+
+	dev = kunit_kzalloc(test, sizeof(*dev), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, dev);
+
+	drv = kunit_kzalloc(test, sizeof(*drv), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, drv);
+	dev->driver = drv;
+
+	input = kunit_kzalloc(test, sizeof(*input), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, input);
+	input->absinfo = kunit_kcalloc(test, ABS_CNT, sizeof(*input->absinfo), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, input->absinfo);
+	input_set_drvdata(input, dev);
+
+	hidinput = kunit_kzalloc(test, sizeof(*hidinput), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, hidinput);
+	hidinput->input = input;
+
+	field = kunit_kzalloc(test, sizeof(*field), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, field);
+	field->report_count = 1;
+	field->logical_minimum = 0;
+	field->logical_maximum = 3599;
+	field->physical_minimum = 0;
+	field->physical_maximum = 3599;
+	field->unit = 0x14; /* Degrees */
+	field->unit_exponent = -1;
+	field->usages_priorities = kunit_kzalloc(test, sizeof(int), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, field->usages_priorities);
+
+	usage = kunit_kzalloc(test, sizeof(*usage), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, usage);
+	usage->hid = HID_DG_TWIST;
+
+	hidinput_configure_usage(hidinput, field, usage, 0);
+
+	KUNIT_EXPECT_EQ(test, usage->type, EV_ABS);
+	KUNIT_EXPECT_EQ(test, usage->code, ABS_TWIST);
+	KUNIT_EXPECT_TRUE(test, test_bit(EV_ABS, input->evbit));
+	KUNIT_EXPECT_TRUE(test, test_bit(ABS_TWIST, input->absbit));
+	KUNIT_EXPECT_EQ(test, input_abs_get_min(input, ABS_TWIST), 0);
+	KUNIT_EXPECT_EQ(test, input_abs_get_max(input, ABS_TWIST), 3599);
+	KUNIT_EXPECT_EQ(test, input_abs_get_res(input, ABS_TWIST), 573);
+}
+
 static struct kunit_case hid_input_tests[] = {
 	KUNIT_CASE(hid_test_input_update_battery_charge_status),
 	KUNIT_CASE(hid_test_input_get_battery_property),
+	KUNIT_CASE(hid_test_input_calc_abs_res_twist),
+	KUNIT_CASE(hid_test_input_configure_twist_usage),
 	{ }
 };
 
diff --git a/drivers/hid/hid-input.c b/drivers/hid/hid-input.c
index a4d3536c7af2..d216bb44b108 100644
--- a/drivers/hid/hid-input.c
+++ b/drivers/hid/hid-input.c
@@ -291,6 +291,7 @@ __s32 hidinput_calc_abs_res(const struct hid_field *field, __u16 code)
 	case ABS_WHEEL:
 	case ABS_TILT_X:
 	case ABS_TILT_Y:
+	case ABS_TWIST:
 		if (field->unit == 0x14) {		/* If degrees */
 			/* Convert to radians */
 			prev = logical_extents;
@@ -1064,6 +1065,10 @@ static void hidinput_configure_usage(struct hid_input *hidinput, struct hid_fiel
 			map_abs_clear(ABS_TILT_Y);
 			break;
 
+		case 0x41: /* Twist */
+			map_abs_clear(ABS_TWIST);
+			break;
+
 		case 0x33: /* Touch */
 		case 0x42: /* TipSwitch */
 		case 0x43: /* TipSwitch2 */
-- 
2.56.1.911.g883d8bcb20-goog

