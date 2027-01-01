Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798831375;
	b=jLZfBqzos+BBsWmNeIfPuUYgMSgx/BWVVuWiyRxqJwo4x+lAG2hKLz4bNyQ4rNKRLPcq
	 TvVN1uEwDSkcZfGRnqdivMlxxKs9UtBVN5vsR2FAP7THCog0kCzQY6rWLOm4rVj+7ThdQ
	 iHxQT+QxEerVlVQy7FgFCLvJvNd/zOem/Q+WY+0rIjpNqDNsEUwDd6HaaQdmr5PtKzz9W
	 fby1Bq9ZPA9sv0pizbVMmMpIJYE4oCiRXlykY5P57HLoCYPfYF//JHihZEy2W44SKnM1a
	 bW07kNygo0+bUJao1WBCffITwX7LQQ3whF9O9wYE3v09hWDBJ6rtHGxwtGoRs+nYCAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798831375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9pyyMORw6jC+mp060hSdDxu1UqNDUlz0081E8CGlHj4=;
	b=QNo5TckwiWYUybZXTkjStfkRybD+SbVX+QbWRF8Ul5hCBl9fcYVGTVfaWOESZnPH4KAz
	 qqAm8bOiqFFijg8+GIqw8VfpJSTTpykIidxZWLBHAAPGakF1DRy2Nke29M2KygJgEme8i
	 Yl1RGA0Ut9+2UKEy5DJykHyVbK5i7df7v7ba/zH1tuZCrdoCYKzzUVmDcj/bOpc/5sdLa
	 j7Iv0o6sguyigRHSfuI3yThdkM08Ih/rsBK4e3JT0FGqbnUE3LWfhy5ky+D6ZJfbxoENg
	 FWmjl8LgFk0Zuip0npprEz/p61hfILF2PK5f7j1/2txnStGpRr3hhFG2Y04E+Prpyiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJQx6oBp;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17EAF606A683
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 19:22:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17EAF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJQx6oBp
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so55518625e9.2
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 11:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798831373; x=1799436173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9pyyMORw6jC+mp060hSdDxu1UqNDUlz0081E8CGlHj4=;
        b=gJQx6oBpUd8lt8nnDZS/qiM3gUQMJJlOrAqfEn77jNf3q3KFHZ/ugtPkIC7fsrzBt9
         teF+MZHuKl3kw7mmSzspUiE7uEOrOTMrFcYLGoYgT6GjHJQ/8KbMnYASFQVWLtZZFOkO
         zOZOqIxEkDMrOErJ0NoZIzaeanPr4zBldGyr24WyqVQ/tcef3xVtufXJUb7B1tpl9tgU
         lCuGxD/vvqNvosogf9IsOpGXdGqU7ctIbq2n8yT3lN2ctcfJSvH7BuI/EcTGUqL3Tk4B
         8uaDxlKNBVUUEl1eRjmrgO+OEKAhWOIDIQNo6Zkh7BRsVGns9FqHmhOciIcoMaDGjo/0
         mCtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798831373; x=1799436173;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9pyyMORw6jC+mp060hSdDxu1UqNDUlz0081E8CGlHj4=;
        b=Vu+zyY/TLIWNjulDx4o5zqeb16bgaiwsRIH2N7de91X6+WzzxZqFW0aHmAyEyBaPYj
         qVPut3LAEtf0EVuDK+5eEDDNGeeYrRyxDwFYKxH/qaOEd6WIkoKh9mrLHHqwv1cJbppo
         SfU8aKDWwTRxHgWMGhkm47ShaRvVzALh+DBQEMYAZ7pMUnlrn9LVc3HhNJA1UyaYkstU
         1eg3eJly+ogc7xnK4anTL+s6InbcJ1973cRUGV5c6p8ucJQSz+GIRm6/l5FYCg/KNKDb
         2dl2vf/c9C9G7weYSD/OUNmDEoZv7Tm4yok2gi5p6FvzgguOkkwmTVRBWjK/PclRbASU
         zmUw==
X-Forwarded-Encrypted: i=1; AL+hErEMEnk07fTsotVCEKeQkzlCLUjotmMM6QcPDFWbnfIr6A44X3WWAnlU/oX8B8tREZPqxfDNpC1E8v8qRw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFgBmPWXr/NPDKNqGqq6mRS69uWl1ab0bF+ikNpUqFIKIdwVyl7
	haUmg8BYsqVcOgRM9LgHt4Fq6PtirYkmlMMN7VPJspFdgl+rWxvoEx3a
X-Gm-Gg: AZFdTZe5Ryf4fEyFWOtaV14Ree/TrEThbpAZeBZqgX0axSxulV7cGdjBV97/O174YwQ
	JUo4duEBbIyudnI1gtFmBolob/06OZOUKPZtxrlUVXPPF0ziLS0uS8I/lG+i9m9L/iyzUtRqo5/
	zrxZICnPPLEiN47ookTDb7hzIucECe4gp6T7Y52LQsxJF0z9ZT332kkCqKit0g/0SZyAZGc9Oaq
	qApEmqBa49Ukjvzixn3qKLHNQ6C09IKmz+FTQDNYxxfWMSuIARUbrAupcnGyrvOS/+PFTh+CuHe
	uUxOwAURKgxPX8EEPAwgEPk+MRTSHldJZLR33ihcjixpl+jEtmdKiL0kRutBk+TFznRJsyWJs+E
	iJrj4rr64x/j0VCAqgcoacffmE2XPRsQQ8evfvfeZaTYjvQt1TvL1Q4Mo+3x2JtBc6hWDZlYFOc
	weZxxENeb+4CYTF9DBsTSbwH7to4edvBum0xdiB5VY7LDZB6Fkvjfp4R344oEEzMOb+1Q8PmA67
	0LaCKQHU4Wq8x7HfS8SSzsfMuSD315F3Y32AJ2YnuLgMHCqgvVZR8gTMr9JuFGBbm0LvRnZt0cj
	Fs1l2/op2gIDZ1fFppb/nfGzPCnP7IlRMxDf69n6Jo2lHkjqHh/cz4o9ksibPTEBvnQj6ChWSnI
	RnsrKUpeYuiM+kLDPYsSqH1qU8wAyUXABt/TJL+kmNfYbSisCVA==
X-Received: by 2002:a05:600c:310e:b0:4bc:3ac7:ad24 with SMTP id 5b1f17b1804b1-4bdcf8cc5f5mr546157465e9.19.1798831373422;
        Fri, 01 Jan 2027 11:22:53 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm1062620485e9.5.2027.01.01.11.22.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:22:53 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	dmitriy.geels@gmail.com
Subject: [PATCH v9 5/5] HID: logitech-hidpp: add native touchpad support for K400 Plus
Date: Fri,  1 Jan 2027 20:22:42 +0100
Message-ID: <20270101192242.191405-6-dmitriy.geels@gmail.com>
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

The Logitech K400 Plus (WPID 0x404d) normally reports touchpad motion
as mouse events. Use HID++ TouchpadRawXY to expose a separate multitouch
input device so userspace can handle two-finger scrolling and gestures.
Keep the keyboard and physical buttons on the original HID input and
continue keyboard setup even if touchpad initialization fails.

The K400 Plus reports a zero contact area range. Omit ABS_MT_PRESSURE
in this case since a permanently zero pressure value can make userspace
treat touches as hovering. Preserve pressure on standalone touchpads.

Sashiko pointed out that enabling raw mode after registration can
leave a nonfunctional touchpad exposed. Enable raw mode first and
try to restore mouse mode if the reply times out or registration
fails. Publish the input pointer only after successful registration.

Keep the touchpad registered across wireless reconnects. Release active
slots on link changes even if the keyboard reconnects before the driver
checks its status. Accept only complete single-report contact frames
from this two-finger touchpad. Keep empty reports as releases.

This is an AI-assisted patch.

Signed-off-by: Dmitriy Geels <dmitriy.geels@gmail.com>
---
 drivers/hid/hid-logitech-hidpp.c | 219 ++++++++++++++++++++++++-------
 1 file changed, 173 insertions(+), 46 deletions(-)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index 4f6d4bb84fb4..fefaee3662b5 100644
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
 
+static int wtp_set_raw_mode(struct hidpp_device *hidpp, bool enable)
+{
+	struct wtp_data *wd = hidpp->private_data;
+
+	return hidpp_touchpad_set_raw_report_state(hidpp,
+						  wd->mt_feature_index,
+						  enable, enable);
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
+	return wtp_set_raw_mode(hidpp, true);
 }
 
 /* ------------------------------------------------------------------------- */
@@ -4310,6 +4362,9 @@ static int hidpp_raw_event(struct hid_device *hdev, struct hid_report *report,
 
 	if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP)
 		return wtp_raw_event(hdev, data, size);
+	else if ((hidpp->quirks & HIDPP_QUIRK_CLASS_KBD_WTP) &&
+		 data[0] == REPORT_ID_HIDPP_LONG)
+		return wtp_raw_event(hdev, data, size);
 	else if (hidpp->quirks & HIDPP_QUIRK_CLASS_M560)
 		return m560_raw_event(hdev, data, size);
 
@@ -4497,6 +4552,65 @@ static struct input_dev *hidpp_allocate_input(struct hid_device *hdev)
 	return input_dev;
 }
 
+static int k400_plus_connect(struct hidpp_device *hidpp)
+{
+	struct wtp_data *wd = hidpp->private_data;
+	struct input_dev *input;
+	int ret;
+
+	if (wd->input)
+		return wtp_set_raw_mode(hidpp, true);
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
+	if (ret)
+		goto err_free_input;
+
+	ret = wtp_set_raw_mode(hidpp, true);
+	/* A lost reply can leave the touchpad in raw mode. */
+	if (ret == -ETIMEDOUT)
+		goto err_restore_mouse;
+	if (ret)
+		goto err_free_input;
+
+	ret = input_register_device(input);
+	if (ret)
+		goto err_restore_mouse;
+
+	/* Publish the configuration together with the input device. */
+	smp_store_release(&wd->input, input);
+
+	return 0;
+
+err_restore_mouse:
+	if (wtp_set_raw_mode(hidpp, false))
+		hid_warn(hidpp->hid_dev, "cannot restore K400 Plus mouse mode\n");
+err_free_input:
+	input_free_device(input);
+	return ret;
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
@@ -4505,6 +4619,10 @@ static void hidpp_connect_event(struct work_struct *work)
 	char *name, *devm_name;
 	int ret;
 
+	/* A disconnect and a quick reconnect can share one work item. */
+	if (hidpp->quirks & HIDPP_QUIRK_CLASS_KBD_WTP)
+		k400_plus_release_contacts(hidpp);
+
 	/* Get device version to check if it is connected */
 	ret = hidpp_root_get_protocol_version(hidpp);
 	if (ret) {
@@ -4518,7 +4636,12 @@ static void hidpp_connect_event(struct work_struct *work)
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
@@ -4751,7 +4874,8 @@ static int hidpp_probe(struct hid_device *hdev, const struct hid_device_id *id)
 	    hidpp_application_equals(hdev, HID_GD_KEYBOARD))
 		hidpp->quirks |= HIDPP_QUIRK_HIDPP_CONSUMER_VENDOR_KEYS;
 
-	if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP) {
+	if (hidpp->quirks &
+	    (HIDPP_QUIRK_CLASS_WTP | HIDPP_QUIRK_CLASS_KBD_WTP)) {
 		ret = wtp_allocate(hdev, id);
 		if (ret)
 			return ret;
@@ -4909,6 +5033,9 @@ static const struct hid_device_id hidpp_devices[] = {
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

