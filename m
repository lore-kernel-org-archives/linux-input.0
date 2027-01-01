Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798831371;
	b=2xoBRjXpat32XzE5TdzUPbqV8OVAhSfXoUKhTWVj2xFfn0EjLNTq9EN0kZD8pj6Vs50/
	 hOF8nzI6PrpBIp6+gu3Xmf7aT7+pc4TegEHlL/5oBvHWZCH74ED1LJv82/nwSYbMv1NJU
	 wOHo4kHP5bRq4SzdEoZPP441Xte27wzOl2pLI9PbeAcFTCq7XgZ8B4F85S/sPvMSVwniN
	 5ux3z6qTCcw72Ff7d/UBK55YKYhMmPhx7YhStCUjC9W474OiNQ93oDQcFw1tG3rCwX/CT
	 XpO4jDR7v3UXp2m7O/eOs0F+ngoD53fReGih9ZG6PqFttGcYd7mfF+scimDnAT4fyWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798831371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HNb66I5QIjhZbd9L2VYQPxUyDdFmFzQcXiTCu6GhYpw=;
	b=IFGLkJ7a4eNo7KPhJvIFEBFhkMujFjwSG2u6N6oV80ZMwF2lMVewPBZb4su3k+0i4v4q
	 tRYfbH1VkddnViq3XZFgjeRVFUWrl1hz39JPGwxrGOjCbCAyKsvFo4P8WatPngCUt5ud8
	 yd2yKMg+UEdJdJtHOicVSZZ5lSzS3pwt0YLKhHnH7DrCLqv7NfBq7jpx/YqclyAcrIdbv
	 VM9b70s6gbtSCAi534ddSKESDl30dudYEZjiL5QJKQsIDErHrSmZNH1YcjFXTfZ28llGq
	 LittuUYB2k6iqVyxSZPb/QP6XV1zEl5EX+xPH5xIrZLvdpZBtqP5o1cMSqcS8RSPFsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FzL61Zqy;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4364C606A683
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 19:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4364C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FzL61Zqy
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f13c94e364so3998297f8f.0
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 11:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798831370; x=1799436170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HNb66I5QIjhZbd9L2VYQPxUyDdFmFzQcXiTCu6GhYpw=;
        b=FzL61Zqy2b4u5BnjYUyjanJKzgisUn/OPteBwK848FxeRrR/rfP8UeiyQLw3b84HOi
         1/TpGhN61aqHR56/szRdIJmYnDczqgJ748tDF0UfGKnwaxOgpDln+JFJ8V4AqPOmnkpP
         FJcH/CPI/w8kGgQQqzKuQwg9m9erWq0ioCnBFYIUkXrDGle9EwPuP74iBor3kh9tBHfl
         tYQO0zo8EpAVtJGlEyI+g5ncjkJzOGcL4c9588PO9n10GNFAt0XhtOjR9wlG83SbgdhB
         rTe4a/NVMMHXhIy9rfGT/uSeE4bM5H7h84YRg9L0MxY87YTqkZoTpbPashm3QV49vl+p
         4cjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798831370; x=1799436170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HNb66I5QIjhZbd9L2VYQPxUyDdFmFzQcXiTCu6GhYpw=;
        b=Vb8fXQBcBZ4OVS3KFn2qTkZtaj0yUKtSAb9h5ufHZF4wyZvfWH+0Fm+qH9BhzRNco+
         /zAjC1A+AapiZlGGUN8UurotfoFvu7TUwkIXgrZpaJU9Af4AGFadGBuunMhWkiBsgjcg
         dqLc/k+irhESCmEsjislad15i/6TOKC/aZK7i9Gq60oj1vKNBDjDZar4TVycnpNytH/N
         89GGe7KY84LFnpj4fw/lxkzQs2TnaZsx8Shzbl8liy/Qd70SoBmYSxqXr1MVQhQMqr5i
         s2lJK+bVD+tdcilhy0wIjyvdY7jZQ5eiwB/xvjEEaA8wMk1IV2RP800a5RAH+/4PUWbs
         F4VQ==
X-Forwarded-Encrypted: i=1; AL+hErGJhDrV6hWfE8cK47RD6X6ZBZq0KQuU0C6hWog3JWfblLiHIaLYZZ/JHzHGaj01/JqmUg1Yh9H0h6QUyQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHA1q9FLg+sUwkhRTvxti0W3HVE14GsKB89AZOM3oknNLKufjEs
	atHJHGeYuQohHZaz49zCnaO1cmdnp7cF2kAfwtModdyyhfpPJS/LgMxC
X-Gm-Gg: AZFdTZd+7s0OSk6aV+sKIOdC0qNMlNFS4HOY8nBTKb+qR8xImgwrC45im0yC//l3kyP
	Rqj4WgW66Rv3fN51B1I+u/ye7P5VNfgkgNvIMeBsx+olqkm3gcY9POZ60V0VMcNRmFqexUWGAxd
	qA+Udr0fRunUwryB9LP/QsOgNNpBvaCERHgLhiXEg4KzRDc4tvyPu8SEk72sS9z8ShGMbiSFWTJ
	DL/47CedIXl2i6TvY+Lb7bbRf2Y1xUpqMYtramV7FTpFQmUKtPpkqWTjdUIFRuQged9njfcgJw/
	u1g/wfiBsZCG1dxnUN3bK8vtpF4MlfvtAVWWYQ10CryvRFQh30zF8EgiRe2d/oLSi5Fez5yEMjE
	674WBIFJbjptWP5M9Jmxgr5iO/SYGLIQZ6W4+iFva8myc63KHgbBg99Wl4uMd1O2is95SOrNLvJ
	7QPWeJ7tR3caMyUZaOgM6KNNa8zYKxvcJlfL9v1tmqBNgJ7MckwzUyU1TH3lJ2cxWEWQai1g3IR
	E6vkThnCod5arY2Jir7w6Iep95HxsmMkCBdKcCvrDFazRtQ6tn+LhbyoDOQj7wAzpjOtHKb3h2z
	AGDhJZi0mu/X9k3aRlKP82yFmREM+oTvz15zczQIqD2Ej900SlAby/ya0bOPeZdDXZZcMWXk11n
	F+NbcYjWIHliHap1f7WUUrOEO0Dk=
X-Received: by 2002:a05:600c:c16e:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bdcf8e49f4mr505502535e9.31.1798831369486;
        Fri, 01 Jan 2027 11:22:49 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm1062620485e9.5.2027.01.01.11.22.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:22:49 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	dmitriy.geels@gmail.com
Subject: [PATCH v9 3/5] HID: logitech-hidpp: publish delayed input after registration
Date: Fri,  1 Jan 2027 20:22:40 +0100
Message-ID: <20270101192242.191405-4-dmitriy.geels@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101192242.191405-1-dmitriy.geels@gmail.com>
References: <20270101192242.191405-1-dmitriy.geels@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Raw reports can arrive while hidpp_connect_event() sets up the input
device for a wireless touchpad or M560. Publishing the pointer in
hidpp_populate_input() lets a report handler use the device while it
is still being configured or after a failed registration frees it.

Leave the pointer unset until registration succeeds. Pair the release
store with acquire loads in both raw report handlers so they see the
initialized device. Keep the HID core path separate, since the core
owns registration for those devices.

Treat early M560 reports as normal during setup. Return 1 like the
touchpad handler so HID core can still deliver them to hidraw without
logging an error for each report.

Sashiko reported the registration race. This is an AI-assisted patch.

Fixes: c39e3d5fc9dd ("HID: logitech-hidpp: late bind the input device on wireless connection")
Signed-off-by: Dmitriy Geels <dmitriy.geels@gmail.com>
---
 drivers/hid/hid-logitech-hidpp.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index d911f431b514..857c27497129 100644
--- a/drivers/hid/hid-logitech-hidpp.c
+++ b/drivers/hid/hid-logitech-hidpp.c
@@ -3079,7 +3079,8 @@ static int wtp_raw_event(struct hid_device *hdev, u8 *data, int size)
 	struct hidpp_report *report = (struct hidpp_report *)data;
 	struct hidpp_touchpad_raw_xy raw;
 
-	if (!wd || !hidpp->input)
+	/* Ignore reports until hidpp_connect_event() publishes the input. */
+	if (!wd || !smp_load_acquire(&hidpp->input))
 		return 1;
 
 	switch (data[0]) {
@@ -3241,11 +3242,9 @@ static int m560_raw_event(struct hid_device *hdev, u8 *data, int size)
 {
 	struct hidpp_device *hidpp = hid_get_drvdata(hdev);
 
-	/* sanity check */
-	if (!hidpp->input) {
-		hid_err(hdev, "error in parameter\n");
-		return -EINVAL;
-	}
+	/* Leave early reports to HID core until the input is registered. */
+	if (!smp_load_acquire(&hidpp->input))
+		return 1;
 
 	if (size < 7) {
 		hid_err(hdev, "error in report\n");
@@ -4077,8 +4076,6 @@ static int hidpp_input_mapped(struct hid_device *hdev, struct hid_input *hi,
 static void hidpp_populate_input(struct hidpp_device *hidpp,
 				 struct input_dev *input)
 {
-	hidpp->input = input;
-
 	if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP)
 		wtp_populate_input(hidpp, input);
 	else if (hidpp->quirks & HIDPP_QUIRK_CLASS_M560)
@@ -4133,6 +4130,7 @@ static int hidpp_input_configured(struct hid_device *hdev, struct hid_input *hid
 	}
 
 	hidpp_populate_input(hidpp, input);
+	hidpp->input = input;
 
 	return 0;
 }
@@ -4605,12 +4603,13 @@ static void hidpp_connect_event(struct work_struct *work)
 
 	ret = input_register_device(input);
 	if (ret) {
-		hidpp->input = NULL;
 		input_free_device(input);
 		return;
 	}
 
 	hidpp->delayed_input = input;
+	/* Raw reports can arrive before registration completes. */
+	smp_store_release(&hidpp->input, input);
 }
 
 static void hidpp_reset_hi_res_handler(struct work_struct *work)
-- 
2.98.0

