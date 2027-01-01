Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798828525;
	b=iK2vvY6FKj1WKesA7vN/EZ/NNAIFPvoJMt5vTC20uSsna5woV//eeAIqIlSxjXMToH0L
	 4CgPc+sxEpv2eibp+p6Ht/y+Zu6xxxmxfOLoHmcOVWlgVPd8fr46gpcrDGNepUOHGXDAT
	 +kTAMX0VVD7jwi1iZFaiQWxNUh9j62icpsjXWcbJ10VOVPSkBK87dRt5lwgIc/eBGLV4X
	 TpateWKErefHtHqPuL1nUIfjNBkFeIlqPafSuKg3t/Op/qJhnU9eGbcQzq3Uc9cp/68Ot
	 DrShazOFBNXxIYwxcmiADfXnh+wh2i1FiXRXHC/j+hJR0FCosVsbJ6WDUlcOImhFwwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798828525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=64d/Nwfe+a0oO4VuC3+v7lCJsERM/XaYHnQ66nuJaC0=;
	b=MsLs/EZybSKtF2onGK6FfMrxXoIDdSokflyN5qGcDjPK0TG1DvcJC5Wjt4LqqLdaDaIj
	 aA0zrhy90JrfH0JuxXLsNlz7Q/49Blsheww/LuweFye8qnf/bJ+CftKCk0EyHaXtojz0L
	 wj07tAo3Bjn2sXy2YASq5/2DHN0rfz4Xotz1ru7j1vbm2vKQBva3ZM2L08Xs7JXV6wErD
	 Y2mdCZ8eA2LY5UoomcvZ5kVG8rSInv4DoJ5q+4kOaZHFYre+sJv7bJiIoeJPKBElfzwNY
	 PPkv5Nu2j2TEa3C0709u4wj1U2ZTnrX/dKDDruW2JRKJbNEemFPO4AP7BJjzzu5xtnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n38tMuDL;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA44606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 18:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBA44606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n38tMuDL
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so57137655e9.1
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 10:35:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798828523; x=1799433323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=64d/Nwfe+a0oO4VuC3+v7lCJsERM/XaYHnQ66nuJaC0=;
        b=n38tMuDLquO182Ge6lVvItVsA+G6JsPb7K4tmG4tU0bfHqsgMZ6BRwchgYYGYG6m9h
         NYLoYNBr1NzuVk/9GjjEAR67HQkrFYPzd8mCGRV0Kqwvq7SEBwtZqF88MgVzJy/y/tTg
         5oESBnfg1hy+nzEWAX/gInf+FLOCfLtaGxVPs7rv/3Vh/GZPysdEEIW+6szOC5U5nbhQ
         2uguBFbHrqEur5Em3Y7Rh/mU1DH7Pg353z4UlaCYQ0pZMeA2aswNP0TEb8KeS98DiExf
         b1wLb9IOjkY/Xwv9nb3cZLonWea3WQ+8LBFICYyFFQIxL6prWZem9dQmYFg6INzQd9Xt
         Ah6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798828523; x=1799433323;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=64d/Nwfe+a0oO4VuC3+v7lCJsERM/XaYHnQ66nuJaC0=;
        b=moH45b9Val+xeHHrb2gQJKUyUsGsshZNPDl6VF/d3lWFlsWw2iVJf8xzVutqhSgKjk
         GSOz7PVtTnQGP+wjfNexdZbJMRP0ctOJdLHggSmLnrp9NEgN10lx3y3O7aD7bX4EUefA
         E5qEfYn98hcRhl8gXXbE7XeV2Ghht+M59xvJ7tqT9cfdfks/4XYcF41oW/Z+u6gs0OD4
         Ighh7vsoiA4dhyfmw5bKgAp4XXWQPRAGP5X+BImI56c62Wid4oVbbYOy7ZUPSXwYKXpo
         z4QPD8M7W75s+ZOVfRNoFX8l5Ijwntmx27JVtDzcscyzy9zbwnuGqqi7KyNu23QQOW65
         QWKA==
X-Forwarded-Encrypted: i=1; AL+hErHoxUWv20VHDMAK56/FY+8iuB7e+OUydjFx1tSJwDjN5bj7pZyA2dgMq+i+qjjQP0f73GmAW1rKTw6syQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF03lINe+ycKZXIf77Nv2f5R0Fp0WnTQiPMcMRBjQhOLdLKS91M
	sz3H5fBG79HSY8jnhKQ3epVOT524kOOUqGYSccHQt2QeOIhDCc3pNAXq
X-Gm-Gg: AZFdTZcCKJDL+tT1i2ghX8aaoGdWKm3k1I7yks54Rpz2Z4I4AkRkRxBE2NEScU080OG
	z9JKXHxaTyJNWEtJZKmDvmkXNk8NOxM6o790aL/+NYGh5biJgievKQ3HBvdhQSmu5qPKiKqhnfW
	CAWZ44FoM+Z/7YJ+J4/T8ZhE35JCAAKCOwsKJfTGDC588Jtqoo0TNO23nQAyV2oaVajjNxOTTlT
	UvHcPmNOSNdlNadlzsyLoN/jGzh8DURuoxoR3TotEDfXCCS2T8wGEMXZ2gtG6O+q5KI/csBZbxr
	lpf/VusS1qgXDLZcRP5wWEgW20NjsdaGIo7fZNfCiPjQKDaJsGzmUD+BddrIinBnBsAt8xrAfej
	V913G8ycoIPMRlW7RE+FW02aLKOU1xR1HghKyVH54AFjWfIe2wBGwWmCM2yFYwSsS/lzB0mwb2X
	7D8CtsMf/AsaGgl9vhXBXp40lUR34AirYVjmP+VtVkW23bsnTI2cAtUq+pU/LJpbp+ENG2h599r
	kWO+tCGINzGS07TambHcT03w+khv1fttUkyDeds/hBRro+CwipdhQxJZxIm6bp9nr6pZttbso8K
	ebDSFuTtWQNyyOawvpQ4DQGfDfxSEF8gSkAC/PxoyJSaXI280wXixIB0bDcW9giCYX1GBhayAIy
	yc2tgbb+G7OxyRtuqgvyAnMm5cwE=
X-Received: by 2002:a05:600c:6287:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bdcf80af8bmr524895515e9.0.1798828523254;
        Fri, 01 Jan 2027 10:35:23 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1280600905e9.2.2027.01.01.10.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:35:22 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	dmitriy.geels@gmail.com
Subject: [PATCH v8 4/5] HID: logitech-hidpp: propagate touchpad slot initialization errors
Date: Fri,  1 Jan 2027 19:35:16 +0100
Message-ID: <20270101183517.177324-5-dmitriy.geels@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101183517.177324-1-dmitriy.geels@gmail.com>
References: <20270101183517.177324-1-dmitriy.geels@gmail.com>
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

If input_mt_init_slots() fails, the driver still registers a touchpad
that cannot track contacts. Propagate the error through input setup
and free the unregistered device so a later connection can retry.

This is an AI-assisted patch.

Fixes: 2f31c5252910 ("HID: Introduce hidpp, a module to handle Logitech hid++ devices")
Signed-off-by: Dmitriy Geels <dmitriy.geels@gmail.com>
---
 drivers/hid/hid-logitech-hidpp.c | 36 ++++++++++++++++++++------------
 1 file changed, 23 insertions(+), 13 deletions(-)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index 719a53e8d8bd..0fc8ca4618fe 100644
--- a/drivers/hid/hid-logitech-hidpp.c
+++ b/drivers/hid/hid-logitech-hidpp.c
@@ -2958,8 +2958,8 @@ static int wtp_input_mapping(struct hid_device *hdev, struct hid_input *hi,
 	return -1;
 }
 
-static void wtp_populate_input(struct hidpp_device *hidpp,
-			       struct input_dev *input_dev)
+static int wtp_populate_input(struct hidpp_device *hidpp,
+			      struct input_dev *input_dev)
 {
 	struct wtp_data *wd = hidpp->private_data;
 
@@ -2983,8 +2983,8 @@ static void wtp_populate_input(struct hidpp_device *hidpp,
 	else
 		__set_bit(INPUT_PROP_BUTTONPAD, input_dev->propbit);
 
-	input_mt_init_slots(input_dev, wd->maxcontacts, INPUT_MT_POINTER |
-		INPUT_MT_DROP_UNUSED);
+	return input_mt_init_slots(input_dev, wd->maxcontacts, INPUT_MT_POINTER |
+				   INPUT_MT_DROP_UNUSED);
 }
 
 static void wtp_touch_event(struct hidpp_device *hidpp,
@@ -4075,13 +4075,18 @@ static int hidpp_input_mapped(struct hid_device *hdev, struct hid_input *hi,
 }
 
 
-static void hidpp_populate_input(struct hidpp_device *hidpp,
-				 struct input_dev *input)
+static int hidpp_populate_input(struct hidpp_device *hidpp,
+				struct input_dev *input)
 {
-	if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP)
-		wtp_populate_input(hidpp, input);
-	else if (hidpp->quirks & HIDPP_QUIRK_CLASS_M560)
+	int ret;
+
+	if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP) {
+		ret = wtp_populate_input(hidpp, input);
+		if (ret)
+			return ret;
+	} else if (hidpp->quirks & HIDPP_QUIRK_CLASS_M560) {
 		m560_populate_input(hidpp, input);
+	}
 
 	if (hidpp->quirks & HIDPP_QUIRK_HIDPP_WHEELS)
 		hidpp10_wheel_populate_input(hidpp, input);
@@ -4091,6 +4096,8 @@ static void hidpp_populate_input(struct hidpp_device *hidpp,
 
 	if (hidpp->quirks & HIDPP_QUIRK_HIDPP_REPROG_CONTROLS_BTNS)
 		hidpp20_reprog_controls_populate_input(hidpp, input);
+
+	return 0;
 }
 
 static int hidpp_input_configured(struct hid_device *hdev, struct hid_input *hidinput)
@@ -4131,7 +4138,10 @@ static int hidpp_input_configured(struct hid_device *hdev, struct hid_input *hid
 		}
 	}
 
-	hidpp_populate_input(hidpp, input);
+	ret = hidpp_populate_input(hidpp, input);
+	if (ret)
+		return ret;
+
 	hidpp->input = input;
 
 	return 0;
@@ -4601,9 +4611,9 @@ static void hidpp_connect_event(struct work_struct *work)
 		return;
 	}
 
-	hidpp_populate_input(hidpp, input);
-
-	ret = input_register_device(input);
+	ret = hidpp_populate_input(hidpp, input);
+	if (!ret)
+		ret = input_register_device(input);
 	if (ret) {
 		input_free_device(input);
 		return;
-- 
2.98.0

