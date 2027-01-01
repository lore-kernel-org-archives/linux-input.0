Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798822927;
	b=CXCj3FnjQe10Pu9faSoIS9TYQCbrUPZSthqgciCLWWhPWoGpR1UNvvHMSXZhFo7EyXrs
	 6gGvclc0uwJHi6sVx9/MhiuWoRzfe/xbTlV34F/FiPz+99XRIHEeD26yAH0yD28h62EHt
	 zwY0T7eelAyuywa8YaOsl7GThtSJQug/A3zfhflhM+90Jt50ZpTV0Y78ZljkkydNBpcBD
	 VKXkgHFuoqiwx2Zdi+5x5L2ddzoyq+RlWrlMuXGwqHE7ZZSoD1BmuDKwMHJ+XGGnklKqx
	 WAhrH6wg4l1G5RsmoZhoSH+SAzvDqWnEj88FM3tCESmB2Z5s/Slf5pWEwf8MNERkoNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798822927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xaxdsaJU/L3Qff3QUbh+qnjGe8jcaKRJzXc3xJFOFKA=;
	b=Z8DPA7zHYGTYVe56rYPl8jRe7fvq3vO3W/HXC3iVtTIna7varbc+JGLHIBNr0LYCJfSf
	 J7RyojZWd0W5HgtBSnOGsUjhFIYmILwnC8cRkeC9SmWI3iD8TChA0o7yAnHiYDR/JktuY
	 QxcnB5bM2zbF2okw7J4mEUZEw90PjQOjwHZJ3rNqDN/n92Snp2aPBawOlWz+wvCPy2Ot/
	 OEjc2RLM94j2wtzx6s13JJO0DFHm44nx2hvcZmK5OmyF/nOO/wyKjXzo3DeVq86Th1KUd
	 HLKa3e8t2x0Vl+mMvTkLrWJDH9s9cdQjX8GtJK89ZfA23I1ShOxeEWbzRswkP9tvSWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RrkSj6do;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC45606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 17:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBC45606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RrkSj6do
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so79392055e9.2
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 09:02:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798822925; x=1799427725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xaxdsaJU/L3Qff3QUbh+qnjGe8jcaKRJzXc3xJFOFKA=;
        b=RrkSj6do6w7GPhOwCfII4lOTtW8Jkg2emZ6XKJ2TxDzOf4z+PoU5Ydb0hxu2zPH9UG
         O0PyiAEXefb1NI+f1KHzlt3axI/jt8jyy5p5pWaC3ohtbXml6T8uLy1ndc0X4Rxsk2DA
         RaeT0RZkA1zJ1BB0GQllEx+feJsbTM+z3zT9M0XvmFZwEUq7n7o2dh1iYZ3n0zyQPKgk
         2JBaIoqOFg2DPCNmExQ2hoLOwKxxaZeNy2A3LR9fNj8GLqYwq7t+J1Xc4GKbOKacohaE
         J9gqwhTb/c74ZiijJoQB9q4R25wWGWW4RZYcl8ukkg0ss4zpeXqo3YVff/KmTzEVwAEe
         UiTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798822925; x=1799427725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xaxdsaJU/L3Qff3QUbh+qnjGe8jcaKRJzXc3xJFOFKA=;
        b=DoavGFj9ewMEioIdzd7+OxGGehNjeWeTRriCK2DmjCrMoC4x0rxihE5hV59F2uhLw0
         Cztf3j0RAYtCZ+TZxZWdLLTjfO1yWk/OWiiCIi/k/hrFYyKbIXyJmmbT0BTY0ch+g8Th
         obCxAocyVNsYWONCG173SBv6UCDmt4HuSp9tdafW0VSvKLP+xqehg2/ogbox8CHwy+kD
         YWsbG+ldnm8J7LQsfCtZcNodlVXJZJmPEeEplYBNrKXnQiJtXpzUFSBDz/hsSROY5Lhn
         qUYRK5ZQgw3njjvnzGCElDo+MYQ0NnIvPrLF/7MsWmPLauPbukYpAM5pQGyVA6/O+leW
         LjYg==
X-Forwarded-Encrypted: i=1; AL+hErGgE4824J6v0Vtihg1ioRh35vLOl/wBnAxaWzx1x9Qz7a5TSjYs/32redHkJM8pUnYUZkFAjN4k8TEZmg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG03UTo40smlv9S0eyT9Z0bDMoUsjXp/XAhCAlfzeOF6B9bbP3E
	ArqOuH680aFG8YuJJaub+nUN3nIY20Dd2F8PPmKbYa8XrLoKSlbVBidi
X-Gm-Gg: AZFdTZeD9F+Z2J2o8AvJHnwjBItAhKW2WwmopKY9a2VBYVLTr/LaxFRhtOKs+ozPMFg
	+ARMRtYufhkNEWZZrWvH8p7M3tY7JG4c7L31+vldqq6rxHsC6Yz0NB6K6swwNb5DzjV3Ql5zO/F
	+A3YA41xUc+yjFeioz02I1OkzKCTmy38NmMEy/BMn14mWeh7G3mrd73VIFTcC7LsQ8Z/qGAqs5w
	ByVU/TR/thNup7kqvq3uEzf0j0fp9ElQXIIDYfiV9EqJIN6C45t1q14VMfjhMp52rwUB7ypeFCN
	L4wBT14bPGSA0Z/VPcGGqND6iDToJD+xsdE5WfI9NSQaHo64/qp+hXlb049kDtkGCbea8nD61RH
	YT9AjZXill0vo2cUanu0YjWu4Y4Roz/pO9V65e9ccwRgm2AciW0OpNfJy7cQSG+ViqlqUrvj9Rs
	nnXDFoEqNHsrTNWeqiI01caKbZt1qTmyDGyloZLm7i8B23JjJ2NqWxf29S76yY3950Co7UTga43
	IpxlUKmlKLv38hT2LUJAGOnp1PyXjidbpW/W0NG87jTIV3FbOKyXNkuJ6CMURW9Jzg2wg862mCi
	/95gOL/H1oX3GGhl1da+nX1pySnGx/N/n9v+Dph3wsN+zIT/tT8FRXjFOg8cEhtD6zfZ7881yNb
	Q1NFo5zwk0v2h2Jld8UixHpSN5mY=
X-Received: by 2002:a05:600c:4688:b0:4bd:b775:74f7 with SMTP id 5b1f17b1804b1-4bdcf8b94ecmr530080445e9.5.1798822925071;
        Fri, 01 Jan 2027 09:02:05 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm701586285e9.10.2027.01.01.09.02.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:02:04 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	dmitriy.geels@gmail.com
Subject: [PATCH v7 5/5] HID: logitech-hidpp: add native touchpad support for K400 Plus
Date: Fri,  1 Jan 2027 18:01:58 +0100
Message-ID: <20270101170158.143198-6-dmitriy.geels@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101170158.143198-1-dmitriy.geels@gmail.com>
References: <20270101170158.143198-1-dmitriy.geels@gmail.com>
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

The Logitech K400 Plus (WPID 0x404d) normally reports touchpad motion
as mouse events. Use HID++ TouchpadRawXY to expose a separate multitouch
input device so userspace can handle two-finger scrolling and gestures.
Keep the keyboard and physical buttons on the original HID input and
continue keyboard setup even if touchpad initialization fails.

The K400 Plus reports a zero contact area range. Omit ABS_MT_PRESSURE
in this case since a permanently zero pressure value can make userspace
treat touches as hovering. Preserve pressure on standalone touchpads.

Keep the touchpad registered across wireless reconnects. Release active
slots on link changes even if the keyboard reconnects before the driver
checks its status. Accept only complete single-report contact frames
from this two-finger touchpad. Keep empty reports as releases.

This is an AI-assisted patch.

Signed-off-by: Dmitriy Geels <dmitriy.geels@gmail.com>
---
 drivers/hid/hid-logitech-hidpp.c | 205 ++++++++++++++++++++++++-------
 1 file changed, 159 insertions(+), 46 deletions(-)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index 0fc8ca4618fe..7570a0b6a157 100644
--- a/drivers/hid/hid-logitech-hidpp.c
+++ b/drivers/hid/hid-logitech-hidpp.c
@@ -65,6 +65,7 @@ MODULE_PARM_DESC(disable_tap_to_click,
 #define HIDPP_QUIRK_CLASS_K400			BIT(2)
 #define HIDPP_QUIRK_CLASS_G920			BIT(3)
 #define HIDPP_QUIRK_CLASS_K750			BIT(4)
+#define HIDPP_QUIRK_CLASS_KBD_WTP		BIT(5)
 
 /* bits 2..20 are reserved for classes */
 /* #define HIDPP_QUIRK_CONNECT_EVENTS		BIT(21) disabled */
@@ -2942,11 +2943,15 @@ static int hidpp_ff_init(struct hidpp_device *hidpp,
 #define WTP_MANUAL_RESOLUTION				39
 
 struct wtp_data {
+	/* Serialize complete touch frames with disconnect handling. */
+	spinlock_t frame_lock;
+	struct input_dev *input;
 	u16 x_size, y_size;
 	u8 finger_count;
 	u8 mt_feature_index;
 	u8 button_feature_index;
 	u8 maxcontacts;
+	bool report_pressure;
 	bool flip_y;
 	unsigned int resolution;
 };
@@ -2973,22 +2978,30 @@ static int wtp_populate_input(struct hidpp_device *hidpp,
 	input_set_abs_params(input_dev, ABS_MT_POSITION_Y, 0, wd->y_size, 0, 0);
 	input_abs_set_res(input_dev, ABS_MT_POSITION_Y, wd->resolution);
 
-	/* Max pressure is not given by the devices, pick one */
-	input_set_abs_params(input_dev, ABS_MT_PRESSURE, 0, 50, 0, 0);
+	/*
+	 * The K400 Plus reports no contact area. Advertising zero pressure
+	 * can make userspace treat touches as hovering.
+	 */
+	if (wd->report_pressure)
+		input_set_abs_params(input_dev, ABS_MT_PRESSURE, 0, 50, 0, 0);
 
-	input_set_capability(input_dev, EV_KEY, BTN_LEFT);
+	/* The K400 Plus reports its physical button on the HID input. */
+	if (!(hidpp->quirks & HIDPP_QUIRK_CLASS_KBD_WTP)) {
+		input_set_capability(input_dev, EV_KEY, BTN_LEFT);
 
-	if (hidpp->quirks & HIDPP_QUIRK_WTP_PHYSICAL_BUTTONS)
-		input_set_capability(input_dev, EV_KEY, BTN_RIGHT);
-	else
-		__set_bit(INPUT_PROP_BUTTONPAD, input_dev->propbit);
+		if (hidpp->quirks & HIDPP_QUIRK_WTP_PHYSICAL_BUTTONS)
+			input_set_capability(input_dev, EV_KEY, BTN_RIGHT);
+		else
+			__set_bit(INPUT_PROP_BUTTONPAD, input_dev->propbit);
+	}
 
 	return input_mt_init_slots(input_dev, wd->maxcontacts, INPUT_MT_POINTER |
 				   INPUT_MT_DROP_UNUSED);
 }
 
 static void wtp_touch_event(struct hidpp_device *hidpp,
-	struct hidpp_touchpad_raw_xy_finger *touch_report)
+			    struct input_dev *input,
+			    struct hidpp_touchpad_raw_xy_finger *touch_report)
 {
 	struct wtp_data *wd = hidpp->private_data;
 	int slot;
@@ -2997,43 +3010,49 @@ static void wtp_touch_event(struct hidpp_device *hidpp,
 		/* no actual data */
 		return;
 
-	slot = input_mt_get_slot_by_key(hidpp->input, touch_report->finger_id);
+	slot = input_mt_get_slot_by_key(input, touch_report->finger_id);
 	if (slot < 0)
 		return;
 
-	input_mt_slot(hidpp->input, slot);
-	input_mt_report_slot_state(hidpp->input, MT_TOOL_FINGER,
-					touch_report->contact_status);
+	input_mt_slot(input, slot);
+	input_mt_report_slot_state(input, MT_TOOL_FINGER,
+				   touch_report->contact_status);
 	if (touch_report->contact_status) {
-		input_event(hidpp->input, EV_ABS, ABS_MT_POSITION_X,
-				touch_report->x);
-		input_event(hidpp->input, EV_ABS, ABS_MT_POSITION_Y,
-				wd->flip_y ? wd->y_size - touch_report->y :
-					     touch_report->y);
-		input_event(hidpp->input, EV_ABS, ABS_MT_PRESSURE,
-				touch_report->area);
+		input_event(input, EV_ABS, ABS_MT_POSITION_X,
+			    touch_report->x);
+		input_event(input, EV_ABS, ABS_MT_POSITION_Y,
+			    wd->flip_y ? wd->y_size - touch_report->y :
+			    touch_report->y);
+
+		if (wd->report_pressure)
+			input_event(input, EV_ABS, ABS_MT_PRESSURE,
+				    touch_report->area);
 	}
 }
 
 static void wtp_send_raw_xy_event(struct hidpp_device *hidpp,
+		struct input_dev *input,
 		struct hidpp_touchpad_raw_xy *raw)
 {
 	int i;
 
 	for (i = 0; i < 2; i++)
-		wtp_touch_event(hidpp, &(raw->fingers[i]));
+		wtp_touch_event(hidpp, input, &raw->fingers[i]);
 
 	if (raw->end_of_frame &&
-	    !(hidpp->quirks & HIDPP_QUIRK_WTP_PHYSICAL_BUTTONS))
-		input_event(hidpp->input, EV_KEY, BTN_LEFT, raw->button);
+	    !(hidpp->quirks &
+	      (HIDPP_QUIRK_WTP_PHYSICAL_BUTTONS |
+	       HIDPP_QUIRK_CLASS_KBD_WTP)))
+		input_event(input, EV_KEY, BTN_LEFT, raw->button);
 
 	if (raw->end_of_frame || raw->finger_count <= 2) {
-		input_mt_sync_frame(hidpp->input);
-		input_sync(hidpp->input);
+		input_mt_sync_frame(input);
+		input_sync(input);
 	}
 }
 
-static int wtp_mouse_raw_xy_event(struct hidpp_device *hidpp, u8 *data)
+static int wtp_mouse_raw_xy_event(struct hidpp_device *hidpp,
+				  struct input_dev *input, u8 *data)
 {
 	struct wtp_data *wd = hidpp->private_data;
 	u8 c1_area = ((data[7] & 0xf) * (data[7] & 0xf) +
@@ -3067,7 +3086,7 @@ static int wtp_mouse_raw_xy_event(struct hidpp_device *hidpp, u8 *data)
 		.button = data[0] & 0x01,
 	};
 
-	wtp_send_raw_xy_event(hidpp, &raw);
+	wtp_send_raw_xy_event(hidpp, input, &raw);
 
 	return 1;
 }
@@ -3078,9 +3097,19 @@ static int wtp_raw_event(struct hid_device *hdev, u8 *data, int size)
 	struct wtp_data *wd = hidpp->private_data;
 	struct hidpp_report *report = (struct hidpp_report *)data;
 	struct hidpp_touchpad_raw_xy raw;
+	struct input_dev *input;
 
-	/* Ignore reports until hidpp_connect_event() publishes the input. */
-	if (!wd || !smp_load_acquire(&hidpp->input))
+	if (!wd)
+		return 1;
+
+	if (hidpp->quirks & HIDPP_QUIRK_CLASS_KBD_WTP) {
+		/* Read the configuration published with the input device. */
+		input = smp_load_acquire(&wd->input);
+	} else {
+		/* Ignore reports until hidpp_connect_event() publishes the input. */
+		input = smp_load_acquire(&hidpp->input);
+	}
+	if (!input)
 		return 1;
 
 	switch (data[0]) {
@@ -3091,16 +3120,16 @@ static int wtp_raw_event(struct hid_device *hdev, u8 *data, int size)
 			return 1;
 		}
 		if (hidpp->quirks & HIDPP_QUIRK_WTP_PHYSICAL_BUTTONS) {
-			input_event(hidpp->input, EV_KEY, BTN_LEFT,
-					!!(data[1] & 0x01));
-			input_event(hidpp->input, EV_KEY, BTN_RIGHT,
-					!!(data[1] & 0x02));
-			input_sync(hidpp->input);
+			input_event(input, EV_KEY, BTN_LEFT,
+				    !!(data[1] & 0x01));
+			input_event(input, EV_KEY, BTN_RIGHT,
+				    !!(data[1] & 0x02));
+			input_sync(input);
 			return 0;
 		} else {
 			if (size < 21)
 				return 1;
-			return wtp_mouse_raw_xy_event(hidpp, &data[7]);
+			return wtp_mouse_raw_xy_event(hidpp, input, &data[7]);
 		}
 	case REPORT_ID_HIDPP_LONG:
 		/* size is already checked in hidpp_raw_event. */
@@ -3109,7 +3138,18 @@ static int wtp_raw_event(struct hid_device *hdev, u8 *data, int size)
 			return 1;
 		hidpp_touchpad_raw_xy_event(hidpp, data + 4, &raw);
 
-		wtp_send_raw_xy_event(hidpp, &raw);
+		if (hidpp->quirks & HIDPP_QUIRK_CLASS_KBD_WTP) {
+			/* The K400 Plus sends one complete frame per report. */
+			if (raw.finger_count > ARRAY_SIZE(raw.fingers))
+				return 0;
+			if (raw.finger_count && (!raw.end_of_frame || raw.spurious_flag))
+				return 0;
+
+			guard(spinlock_irqsave)(&wd->frame_lock);
+			wtp_send_raw_xy_event(hidpp, input, &raw);
+		} else {
+			wtp_send_raw_xy_event(hidpp, input, &raw);
+		}
 		return 0;
 	}
 
@@ -3122,6 +3162,9 @@ static int wtp_get_config(struct hidpp_device *hidpp)
 	struct hidpp_touchpad_raw_info raw_info = {0};
 	int ret;
 
+	if (wd->x_size)
+		return 0;
+
 	ret = hidpp_root_get_feature(hidpp, HIDPP_PAGE_TOUCHPAD_RAW_XY,
 		&wd->mt_feature_index);
 	if (ret)
@@ -3136,6 +3179,9 @@ static int wtp_get_config(struct hidpp_device *hidpp)
 	wd->x_size = raw_info.x_size;
 	wd->y_size = raw_info.y_size;
 	wd->maxcontacts = raw_info.maxcontacts;
+	/* Standalone touchpads can derive area from packed dimensions. */
+	wd->report_pressure = !(hidpp->quirks & HIDPP_QUIRK_CLASS_KBD_WTP) ||
+			      raw_info.area_range;
 	wd->flip_y = raw_info.origin == TOUCHPAD_RAW_XY_ORIGIN_LOWER_LEFT;
 	wd->resolution = raw_info.res;
 	if (!wd->resolution)
@@ -3153,27 +3199,33 @@ static int wtp_allocate(struct hid_device *hdev, const struct hid_device_id *id)
 	if (!wd)
 		return -ENOMEM;
 
+	spin_lock_init(&wd->frame_lock);
 	hidpp->private_data = wd;
 
 	return 0;
 };
 
+static int wtp_enable_raw_mode(struct hidpp_device *hidpp)
+{
+	struct wtp_data *wd = hidpp->private_data;
+
+	return hidpp_touchpad_set_raw_report_state(hidpp,
+						  wd->mt_feature_index,
+						  true, true);
+}
+
 static int wtp_connect(struct hid_device *hdev)
 {
 	struct hidpp_device *hidpp = hid_get_drvdata(hdev);
-	struct wtp_data *wd = hidpp->private_data;
 	int ret;
 
-	if (!wd->x_size) {
-		ret = wtp_get_config(hidpp);
-		if (ret) {
-			hid_err(hdev, "Can not get wtp config: %d\n", ret);
-			return ret;
-		}
+	ret = wtp_get_config(hidpp);
+	if (ret) {
+		hid_err(hdev, "cannot get WTP config: %d\n", ret);
+		return ret;
 	}
 
-	return hidpp_touchpad_set_raw_report_state(hidpp, wd->mt_feature_index,
-			true, true);
+	return wtp_enable_raw_mode(hidpp);
 }
 
 /* ------------------------------------------------------------------------- */
@@ -4312,6 +4364,9 @@ static int hidpp_raw_event(struct hid_device *hdev, struct hid_report *report,
 
 	if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP)
 		return wtp_raw_event(hdev, data, size);
+	else if ((hidpp->quirks & HIDPP_QUIRK_CLASS_KBD_WTP) &&
+		 data[0] == REPORT_ID_HIDPP_LONG)
+		return wtp_raw_event(hdev, data, size);
 	else if (hidpp->quirks & HIDPP_QUIRK_CLASS_M560)
 		return m560_raw_event(hdev, data, size);
 
@@ -4499,6 +4554,51 @@ static struct input_dev *hidpp_allocate_input(struct hid_device *hdev)
 	return input_dev;
 }
 
+static int k400_plus_connect(struct hidpp_device *hidpp)
+{
+	struct wtp_data *wd = hidpp->private_data;
+	struct input_dev *input;
+	int ret;
+
+	if (wd->input)
+		return wtp_enable_raw_mode(hidpp);
+
+	ret = wtp_get_config(hidpp);
+	if (ret)
+		return ret;
+
+	input = hidpp_allocate_input(hidpp->hid_dev);
+	if (!input)
+		return -ENOMEM;
+
+	input->name = "Logitech K400 Plus Touchpad";
+	ret = wtp_populate_input(hidpp, input);
+	if (!ret)
+		ret = input_register_device(input);
+	if (ret) {
+		input_free_device(input);
+		return ret;
+	}
+
+	/* Publish the configuration together with the input device. */
+	smp_store_release(&wd->input, input);
+
+	return wtp_enable_raw_mode(hidpp);
+}
+
+static void k400_plus_release_contacts(struct hidpp_device *hidpp)
+{
+	struct wtp_data *wd = hidpp->private_data;
+
+	if (!wd->input)
+		return;
+
+	/* All accepted frames are complete, so an empty frame lifts every slot. */
+	guard(spinlock_irqsave)(&wd->frame_lock);
+	input_mt_sync_frame(wd->input);
+	input_sync(wd->input);
+}
+
 static void hidpp_connect_event(struct work_struct *work)
 {
 	struct hidpp_device *hidpp = container_of(work, struct hidpp_device, work);
@@ -4507,6 +4607,10 @@ static void hidpp_connect_event(struct work_struct *work)
 	char *name, *devm_name;
 	int ret;
 
+	/* A disconnect and a quick reconnect can share one work item. */
+	if (hidpp->quirks & HIDPP_QUIRK_CLASS_KBD_WTP)
+		k400_plus_release_contacts(hidpp);
+
 	/* Get device version to check if it is connected */
 	ret = hidpp_root_get_protocol_version(hidpp);
 	if (ret) {
@@ -4520,7 +4624,12 @@ static void hidpp_connect_event(struct work_struct *work)
 		return;
 	}
 
-	if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP) {
+	if (hidpp->quirks & HIDPP_QUIRK_CLASS_KBD_WTP) {
+		/* Touchpad failure must not prevent keyboard or battery setup. */
+		ret = k400_plus_connect(hidpp);
+		if (ret)
+			hid_warn(hdev, "cannot enable K400 Plus touchpad: %d\n", ret);
+	} else if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP) {
 		ret = wtp_connect(hdev);
 		if (ret)
 			return;
@@ -4753,7 +4862,8 @@ static int hidpp_probe(struct hid_device *hdev, const struct hid_device_id *id)
 	    hidpp_application_equals(hdev, HID_GD_KEYBOARD))
 		hidpp->quirks |= HIDPP_QUIRK_HIDPP_CONSUMER_VENDOR_KEYS;
 
-	if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP) {
+	if (hidpp->quirks &
+	    (HIDPP_QUIRK_CLASS_WTP | HIDPP_QUIRK_CLASS_KBD_WTP)) {
 		ret = wtp_allocate(hdev, id);
 		if (ret)
 			return ret;
@@ -4911,6 +5021,9 @@ static const struct hid_device_id hidpp_devices[] = {
 	{ /* Keyboard logitech K400 */
 	  LDJ_DEVICE(0x4024),
 	  .driver_data = HIDPP_QUIRK_CLASS_K400 },
+	{ /* Wireless Touch Keyboard Logitech K400 Plus */
+	  LDJ_DEVICE(0x404d),
+	  .driver_data = HIDPP_QUIRK_CLASS_KBD_WTP },
 	{ /* Solar Keyboard Logitech K750 */
 	  LDJ_DEVICE(0x4002),
 	  .driver_data = HIDPP_QUIRK_CLASS_K750 },
-- 
2.98.0

