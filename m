Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798828524;
	b=yd+BTjKYQdxnUWh2aJvT+aVkVOeExmQIxuV5L93SXPMLcBI+3dZkhgYc5q0QbVbfMHbZ
	 b/mS2QysW3vVRhvalSKic2+a8V0QX2c3EeNV5pmXYa6ABd5lkyw2V6PYELq9/HPYUreB2
	 WPlcs6poawu8Msc9IiMrnN990p+vGdm3D5LSZAkf+P77XUytHCGBenFegcxwxWjNklxGy
	 5T2fGuws2LpxLiR8own2+83o9N9lburx/xyrIeFyJrv5jw7nkmgn6pD64+Tw0bg2WFgGG
	 3RmZzJpZxnfnaaLuJ096B71+TVs0ViUWbDs//A25bOO0jr9/JtY7MlU1aN3Ojrpy6Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798828524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xRTChf6mhzqH3Z40yrMefW0iIo+cnAcBy+R0oEeVbrw=;
	b=LidszgPZc8yyvwO4LTdGv0RDuHzI89DhiGowizPfQ1vElc65fcShnC0L8QPpl1J6jR/S
	 wUFVIOdySEflfi79STwVVidUSyjfhxaQPxQjYYCpd0AQqCx0IsXTg/bSWr99OK01FIq/M
	 wrSpSPVOIMOX3yYhP4ARuf6VlS1IreX9NSufWu67uENzFw/jB+0kQ2o9PYHWRr1+8SnOI
	 eay1hux54lzInoPKTYxUcZF/UFQpmOEVzFGmzGQs+K93pS9zlDr10p+CIhoYGqx3DVZh5
	 gPFoTpDM9yByiNIssT7Ldfs+reQO/wcoem1by7YtmdRNUh0vj3/QdZBlFShO+l6w5JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nryv1T4H;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD0A606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 18:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAD0A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nryv1T4H
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so63906895e9.0
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 10:35:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798828522; x=1799433322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xRTChf6mhzqH3Z40yrMefW0iIo+cnAcBy+R0oEeVbrw=;
        b=Nryv1T4HJyQ7uSD7L1VajeHikF9pmMF3jPIQj6kH07eUsA0UtFT9BmxIR8P/M9+ipi
         LOaHjKdmtteYBP97KPDX53HW87Cg8Zmt/F3HqnbN19R3AOsDntfqX1RTjEh6fJonAkHk
         mjSpDm1F2PvIsQMme6Np8cQczu+xCbYevSz+snj0ea1D5hlylcBXURnovx9WS7Z0OpjY
         BhZwjj26zai+N0KVDQMlYfsFrFqZ2yMrP8hoYrph5l9ykSIAeP7EDdzOh9aLsUUpPVUS
         pXq9uRzUHcYI7HRQ23t40ygcEdF9xhNrPxdBqI1tQarttKWEi75KRNjpSlQv0EUthGjc
         Dkvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798828522; x=1799433322;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xRTChf6mhzqH3Z40yrMefW0iIo+cnAcBy+R0oEeVbrw=;
        b=MLT3/k7dlioghgtzPia+tKhJQxTfvC2980tVHIJWPjvlpOK5DotLZPngvrP+P0Xc+P
         gsaS4ozTz0JIp+Z6t4RmVoVaEZ++aTSrgU0tO4t78ce+PeLy8eNG5/aGqGbubTyK97pV
         qfgDCSoXHr2M+Iwg9ozv0p4nT5WYWyDl7ggyZrTgI+YIOJHQ1Rysskf92004OhLw2Q1m
         CV2QDG+DDgksDyfb4P7UiPdUeYbF5xqR8snPMuP4UHkI2cgkOm4/A+McQ4ngVuv6vZ8L
         G3RUnzPAmSooYAqlozVVsGe+59JGkGwm8OEbE82plpMwB24W3VBRv3e+G4CnVzGlNc1g
         CTfA==
X-Forwarded-Encrypted: i=1; AL+hErHy46c508AZ+GblFmJMoy2Z3xz3+TS1DPGOOfMHA1nc/gY2x02vht9bg+X6W8rCPYpce8ifRp2fWEcb9g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGqU0spycQZai1Q1HTyNJGCHPyXr+drdmIF/gN4CYDdF+JBAgIt
	h4YOalAJzHLhSuTa8Ezmg2fccYuj9BBq239a4dJ7rvikRMsknUkDoDf9
X-Gm-Gg: AZFdTZfSBQA0549dwNFMoBDKzAKTgoe5NfmhN1KC3S7j4w79PqxOsGdhkaNPOk0vkbp
	A5uKzTcDCGQJrt2B7j8ytHagZ8iIgIZBuGD2tO27D5y0VMCet9iJBXSbWsuFlz4Z/PpMdabQTQa
	wT0M1bHLFf/QeTvYLiJ95f7l5gvSHzWHcM+OceJCevxgCAT8x8+BBsTr7eKUNc/dgAJN+3zWsK0
	vuzMnRyfGf6gK5uN2dRQJWmkyUUDa7CwjSL3vvxzCDq+p4lzwBj4nSrgBM1AUyE5bzM3iX5f/jn
	JjbtrCZXIrT1QNSph42Zol2xrU4ltJ+mlBMNnd86NiEa8P/oFytChVU6Xwi5Wkkb/dX3kciQ8Bd
	s7SS6frkcoY3AHMYY6qglREIf408+2bJTlKeTEvtZrQPf10PlYqiFPRL1eSuLOG/7AnU34iRgHy
	BFX8Up5++pJk+/HHLFsprnwGqdPPnIpHqbZnHr9RxSsVWR6egTVQG1M7lcMB0bcCV+ywv5tcnCr
	pvrXmroctY+m2dm2U/P9RXMJ9qiz+4LJfog0WXxTXZTprYpARLhRK2Ak/0TuZMZlD7v2v0As3Vb
	Ga4eNym3f/ZEsVZ/0ie19y0q5Y+oNkZaZR22uZ9ZsgGyv2o7bNQJVjHS06jJb3KCeAXXPqVQDSY
	iqzIg2IBDrcfPDndFbsLSsBZ6p/k=
X-Received: by 2002:a05:600c:1d04:b0:4bf:41d3:7491 with SMTP id 5b1f17b1804b1-4bf41d37500mr166780505e9.11.1798828522343;
        Fri, 01 Jan 2027 10:35:22 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1280600905e9.2.2027.01.01.10.35.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:35:21 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	dmitriy.geels@gmail.com
Subject: [PATCH v8 3/5] HID: logitech-hidpp: publish delayed input after registration
Date: Fri,  1 Jan 2027 19:35:15 +0100
Message-ID: <20270101183517.177324-4-dmitriy.geels@gmail.com>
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

Raw reports can arrive while hidpp_connect_event() sets up the input
device for a wireless touchpad or M560. Publishing the pointer in
hidpp_populate_input() lets a report handler use the device while it
is still being configured or after a failed registration frees it.

Leave the pointer unset until registration succeeds. Pair the release
store with acquire loads in both raw report handlers so they see the
initialized device. Keep the HID core path separate, since the core
owns registration for those devices.

Sashiko reported the registration race. This is an AI-assisted patch.

Fixes: c39e3d5fc9dd ("HID: logitech-hidpp: late bind the input device on wireless connection")
Signed-off-by: Dmitriy Geels <dmitriy.geels@gmail.com>
---
 drivers/hid/hid-logitech-hidpp.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index d911f431b514..719a53e8d8bd 100644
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
@@ -3241,8 +3242,8 @@ static int m560_raw_event(struct hid_device *hdev, u8 *data, int size)
 {
 	struct hidpp_device *hidpp = hid_get_drvdata(hdev);
 
-	/* sanity check */
-	if (!hidpp->input) {
+	/* Ignore reports until hidpp_connect_event() publishes the input. */
+	if (!smp_load_acquire(&hidpp->input)) {
 		hid_err(hdev, "error in parameter\n");
 		return -EINVAL;
 	}
@@ -4077,8 +4078,6 @@ static int hidpp_input_mapped(struct hid_device *hdev, struct hid_input *hi,
 static void hidpp_populate_input(struct hidpp_device *hidpp,
 				 struct input_dev *input)
 {
-	hidpp->input = input;
-
 	if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP)
 		wtp_populate_input(hidpp, input);
 	else if (hidpp->quirks & HIDPP_QUIRK_CLASS_M560)
@@ -4133,6 +4132,7 @@ static int hidpp_input_configured(struct hid_device *hdev, struct hid_input *hid
 	}
 
 	hidpp_populate_input(hidpp, input);
+	hidpp->input = input;
 
 	return 0;
 }
@@ -4605,12 +4605,13 @@ static void hidpp_connect_event(struct work_struct *work)
 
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

