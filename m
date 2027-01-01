Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820409;
	b=hW69juS8tc3x70/1ZtgVgaaysJk/9mmV3VylfeKwX6xytbukJA84jTAcvvwAcQgQ2PFv
	 o8A4v1XR1T4k4w/YnKn0PQh6gz6PbwNtq2//RC9ct70hhiuwb6u6T6D/YjzicLf9FcSz4
	 TxMzKMvxRY/eHrf/JrkCTlondoIN3COf2K7vTV30mQrOp3KYWiKntarg63RyEuHBR9wf7
	 zRyBqh7c5W6NXQhGfE0/6PXtY1neUBPWmAxpnMqF0r4QPnfCvabmzpTnpo2k/M1F57/IA
	 70rzut74LTXF4JEDsr/XmP0aGZfDj3eMQEofc5bJ1djnqhwyv2Cvn1j5/x1fya9TvJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iGeaSjjg6Q1FEaRIhfGn/S34pguWSDxqldVi9aGWGJs=;
	b=sevZjHr0nCAOb8zi5TpUyHv00nGjFIH6Zzjcz2+bfpDU3MjMUSRI0vzoxmrL12kiFmfH
	 RqXk54tyvZfOOwJXaTLcMGkl3UzsR3Vru4LYXXSFPYaF9jhdMLQqS+HXLkVZRueXyod8l
	 QWu4LqJbDbrjga3YXBo1s8cSCMmrTfkybhzrIOqR3Qu7kh32d4zYJgl4XdWpO3v3LaYBO
	 Nt2VqGMPAnpfQtlvTn+s+AU7DAZONBEe08iFdw2l1ypmYTdbmUPK/fiYFPF14Yh4s/ICG
	 qRmV0w9W9MSZ56D0amKjQfUseZdygAkfYliXalZzWAj6SD8fmp2cqNGq5YdEy18WBGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zFdgk3Wm;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104AC606A684
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 16:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 104AC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zFdgk3Wm
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bf4c07bef1so4682365e9.3
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 08:20:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798820407; x=1799425207; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iGeaSjjg6Q1FEaRIhfGn/S34pguWSDxqldVi9aGWGJs=;
        b=zFdgk3WmDbJRJk/zts0ZysGCSY/Aya8BAaR2pKagpnUo7g8WkACH+/cxY58dopUxTg
         3ksYSZzdEEphjXARaehimGrHJVYr+UIo1RfB8aH08vQeLKFVHRzY2Fg98fk/ebeGPwkd
         40oCPkmREtUxIUxZRolN6MWlm9HMk4cbuRw9wA/130HS3R2CzRlCJyxonfoposJfFj6T
         aVXSbAqPIrf2cwmDHM3fOQyq0n0YLs/NxBuUs996lyB6tbKjqUwH7rIKuwN0T1c2B9do
         LzFpm4W729vOd6kvr6IwKPb6/xlDjH5ZHXtodhVK6+nCfm94O15a3H6+DIS9RQ6qjXf7
         g7aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798820407; x=1799425207;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iGeaSjjg6Q1FEaRIhfGn/S34pguWSDxqldVi9aGWGJs=;
        b=x/Nrb3WkCo1EzxTqaxUO+Q/4G/Uo/42Nl01qZxkYi43QL27maYESLiKebn5vLmt3sX
         tPVgiLdyiRNkoi0Ue112w9QQEwFRW/yN7aT6BJmq/cA6DYeJBs+DL0VZdTcRoFCLs7+6
         F6bVKn6/wTObiUcVMT84+mgEtf12Xcjk8B8f8nBjWSOCwmxXuFTttoHx00dFNFRpH6JS
         dSU7M9T4nOw0gk9IhXd27u+SN5fGa5toI2DXxCyKQmYPpCKHHduZ2ztCMuY1Ow8a6m8d
         rLovKq5CdWJ7cbzJ441Irv/GRUXKUZthd0P90tGAKTgMKcg+9cq9Rt8e9fzbKm919R4E
         BzgA==
X-Forwarded-Encrypted: i=1; AL+hErHWtehr2J8vLgNJpxizHYTTp+ZkOQIDCmZBbz617b3dfHYR5MM/iWoYany6c4wBGHnGVyukwEjwNeOLvA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHsmyRb1JYfJvL+g80jaFKCwLt/OQiWRLahymgNsz44cz1eA9y3
	PFSG8XXyWF42gie4AOfYC6SxZ6doL58VlwsEhyk93UjRAY382xp7hMTq
X-Gm-Gg: AZFdTZeQckKo6ZlyjsAQmEPWNNYZ5Eg/7bsC/zbeXRQI91UZeAeAhVJmNWtnijn9mqw
	YJ3OkNFocF+n6LeqUSRoFHYtdD+HMAgcH0cPrhFlaD2Rr2omyj8B/bjBQKs2VC7NcrHyO96hVqx
	WJ/c/Wkz1ehYNhsgYWfFpT3j1gltGf0Mn7c5qEglV6YQUUhkvFtGRwGZDk2cD1p312Fe32l5OOp
	pA43H5IqsAAC+yA276GdAjtTiNX5i90SH27vQcFnQs0cOF+0LCo8DzDGs8NCHYH0oVObvj5cHP7
	XXuonJgSiCXTLRaPCLZ7fofZuv0QawJjCby4kj8s7zgCaE9FgeNjv/46rexahexn39Sv9L6KmhY
	HR7mEfohD9KaJpmivc/TIzUPly0Ynw0Dzs7bHwGoif+eOPvplBmiz+Kdbep0C20Pz7mI3wczYrd
	HnONW5oKzNcri+S7rPxqTp5NAGeDpcda3DBcOGX0WMH57Jz1YWPNzWBLh0nTLNlHjJRIATNLiz7
	lxK/F14RHnPMBhjIqUANI/KHd7B/vyEiJQekBgtrRIKE4ut9GaefGKWuT9ndDUF7UKxF1uUwqKq
	C6UqzwjXelZKvGAY8eIMSx/M9Ki1NWY2eTYupuf28b3DbXuYF40PnDm7QMB1ufo+ira88SSM3nA
	VG6xr1da07A8bQqTo+Vb89PnFZ2c=
X-Received: by 2002:a05:600d:8:b0:4bd:b2e4:9892 with SMTP id 5b1f17b1804b1-4bdcf85ea62mr411152145e9.2.1798820407113;
        Fri, 01 Jan 2027 08:20:07 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm57809595f8f.39.2027.01.01.08.20.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:20:05 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	dmitriy.geels@gmail.com
Subject: [PATCH v6 3/3] HID: logitech-hidpp: add native touchpad support for K400 Plus
Date: Fri,  1 Jan 2027 17:19:56 +0100
Message-ID: <20270101161956.110928-4-dmitriy.geels@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101161956.110928-1-dmitriy.geels@gmail.com>
References: <20270101161956.110928-1-dmitriy.geels@gmail.com>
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
Keep the keyboard and physical buttons on the original HID input.

The K400 Plus reports a zero contact area range. Omit ABS_MT_PRESSURE
when area is unavailable, since a permanently zero pressure value can
make userspace treat touches as hovering.

Keep the touchpad registered across wireless reconnects. Release active
slots on link changes even if the keyboard reconnects before the driver
checks its status. Accept only complete single-report contact frames
from this two-finger touchpad. Keep empty reports as releases.

This is an AI-assisted patch.

Signed-off-by: Dmitriy Geels <dmitriy.geels@gmail.com>
---
 drivers/hid/hid-logitech-hidpp.c | 245 +++++++++++++++++++++++--------
 1 file changed, 187 insertions(+), 58 deletions(-)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index d911f431b514..d56852cfd11e 100644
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
+	u8 area_range;
 	bool flip_y;
 	unsigned int resolution;
 };
@@ -2958,8 +2963,8 @@ static int wtp_input_mapping(struct hid_device *hdev, struct hid_input *hi,
 	return -1;
 }
 
-static void wtp_populate_input(struct hidpp_device *hidpp,
-			       struct input_dev *input_dev)
+static int wtp_populate_input(struct hidpp_device *hidpp,
+			      struct input_dev *input_dev)
 {
 	struct wtp_data *wd = hidpp->private_data;
 
@@ -2973,22 +2978,31 @@ static void wtp_populate_input(struct hidpp_device *hidpp,
 	input_set_abs_params(input_dev, ABS_MT_POSITION_Y, 0, wd->y_size, 0, 0);
 	input_abs_set_res(input_dev, ABS_MT_POSITION_Y, wd->resolution);
 
-	/* Max pressure is not given by the devices, pick one */
-	input_set_abs_params(input_dev, ABS_MT_PRESSURE, 0, 50, 0, 0);
+	/*
+	 * The driver exposes contact area as pressure.  Do not advertise a
+	 * pressure axis when the device does not report contact area; userspace
+	 * may otherwise interpret a permanently-zero pressure value as hover.
+	 */
+	if (wd->area_range)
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
 
-	input_mt_init_slots(input_dev, wd->maxcontacts, INPUT_MT_POINTER |
-		INPUT_MT_DROP_UNUSED);
+	return input_mt_init_slots(input_dev, wd->maxcontacts, INPUT_MT_POINTER |
+				   INPUT_MT_DROP_UNUSED);
 }
 
 static void wtp_touch_event(struct hidpp_device *hidpp,
-	struct hidpp_touchpad_raw_xy_finger *touch_report)
+			    struct input_dev *input,
+			    struct hidpp_touchpad_raw_xy_finger *touch_report)
 {
 	struct wtp_data *wd = hidpp->private_data;
 	int slot;
@@ -2997,43 +3011,49 @@ static void wtp_touch_event(struct hidpp_device *hidpp,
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
+		if (wd->area_range)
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
@@ -3067,7 +3087,7 @@ static int wtp_mouse_raw_xy_event(struct hidpp_device *hidpp, u8 *data)
 		.button = data[0] & 0x01,
 	};
 
-	wtp_send_raw_xy_event(hidpp, &raw);
+	wtp_send_raw_xy_event(hidpp, input, &raw);
 
 	return 1;
 }
@@ -3078,8 +3098,18 @@ static int wtp_raw_event(struct hid_device *hdev, u8 *data, int size)
 	struct wtp_data *wd = hidpp->private_data;
 	struct hidpp_report *report = (struct hidpp_report *)data;
 	struct hidpp_touchpad_raw_xy raw;
+	struct input_dev *input;
+
+	if (!wd)
+		return 1;
 
-	if (!wd || !hidpp->input)
+	if (hidpp->quirks & HIDPP_QUIRK_CLASS_KBD_WTP) {
+		/* Read the configuration published with the input device. */
+		input = smp_load_acquire(&wd->input);
+	} else {
+		input = hidpp->input;
+	}
+	if (!input)
 		return 1;
 
 	switch (data[0]) {
@@ -3090,16 +3120,16 @@ static int wtp_raw_event(struct hid_device *hdev, u8 *data, int size)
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
@@ -3108,7 +3138,18 @@ static int wtp_raw_event(struct hid_device *hdev, u8 *data, int size)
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
 
@@ -3121,6 +3162,9 @@ static int wtp_get_config(struct hidpp_device *hidpp)
 	struct hidpp_touchpad_raw_info raw_info = {0};
 	int ret;
 
+	if (wd->x_size)
+		return 0;
+
 	ret = hidpp_root_get_feature(hidpp, HIDPP_PAGE_TOUCHPAD_RAW_XY,
 		&wd->mt_feature_index);
 	if (ret)
@@ -3135,6 +3179,7 @@ static int wtp_get_config(struct hidpp_device *hidpp)
 	wd->x_size = raw_info.x_size;
 	wd->y_size = raw_info.y_size;
 	wd->maxcontacts = raw_info.maxcontacts;
+	wd->area_range = raw_info.area_range;
 	wd->flip_y = raw_info.origin == TOUCHPAD_RAW_XY_ORIGIN_LOWER_LEFT;
 	wd->resolution = raw_info.res;
 	if (!wd->resolution)
@@ -3152,27 +3197,33 @@ static int wtp_allocate(struct hid_device *hdev, const struct hid_device_id *id)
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
@@ -4074,15 +4125,20 @@ static int hidpp_input_mapped(struct hid_device *hdev, struct hid_input *hi,
 }
 
 
-static void hidpp_populate_input(struct hidpp_device *hidpp,
-				 struct input_dev *input)
+static int hidpp_populate_input(struct hidpp_device *hidpp,
+				struct input_dev *input)
 {
+	int ret;
+
 	hidpp->input = input;
 
-	if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP)
-		wtp_populate_input(hidpp, input);
-	else if (hidpp->quirks & HIDPP_QUIRK_CLASS_M560)
+	if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP) {
+		ret = wtp_populate_input(hidpp, input);
+		if (ret)
+			return ret;
+	} else if (hidpp->quirks & HIDPP_QUIRK_CLASS_M560) {
 		m560_populate_input(hidpp, input);
+	}
 
 	if (hidpp->quirks & HIDPP_QUIRK_HIDPP_WHEELS)
 		hidpp10_wheel_populate_input(hidpp, input);
@@ -4092,6 +4148,8 @@ static void hidpp_populate_input(struct hidpp_device *hidpp,
 
 	if (hidpp->quirks & HIDPP_QUIRK_HIDPP_REPROG_CONTROLS_BTNS)
 		hidpp20_reprog_controls_populate_input(hidpp, input);
+
+	return 0;
 }
 
 static int hidpp_input_configured(struct hid_device *hdev, struct hid_input *hidinput)
@@ -4132,9 +4190,7 @@ static int hidpp_input_configured(struct hid_device *hdev, struct hid_input *hid
 		}
 	}
 
-	hidpp_populate_input(hidpp, input);
-
-	return 0;
+	return hidpp_populate_input(hidpp, input);
 }
 
 static int hidpp_raw_hidpp_event(struct hidpp_device *hidpp, u8 *data,
@@ -4302,6 +4358,9 @@ static int hidpp_raw_event(struct hid_device *hdev, struct hid_report *report,
 
 	if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP)
 		return wtp_raw_event(hdev, data, size);
+	else if ((hidpp->quirks & HIDPP_QUIRK_CLASS_KBD_WTP) &&
+		 data[0] == REPORT_ID_HIDPP_LONG)
+		return wtp_raw_event(hdev, data, size);
 	else if (hidpp->quirks & HIDPP_QUIRK_CLASS_M560)
 		return m560_raw_event(hdev, data, size);
 
@@ -4489,6 +4548,19 @@ static struct input_dev *hidpp_allocate_input(struct hid_device *hdev)
 	return input_dev;
 }
 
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
@@ -4497,6 +4569,10 @@ static void hidpp_connect_event(struct work_struct *work)
 	char *name, *devm_name;
 	int ret;
 
+	/* A disconnect and a quick reconnect can share one work item. */
+	if (hidpp->quirks & HIDPP_QUIRK_CLASS_KBD_WTP)
+		k400_plus_release_contacts(hidpp);
+
 	/* Get device version to check if it is connected */
 	ret = hidpp_root_get_protocol_version(hidpp);
 	if (ret) {
@@ -4510,7 +4586,51 @@ static void hidpp_connect_event(struct work_struct *work)
 		return;
 	}
 
-	if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP) {
+	if (hidpp->quirks & HIDPP_QUIRK_CLASS_KBD_WTP) {
+		struct wtp_data *wd = hidpp->private_data;
+
+		if (!wd->input) {
+			ret = wtp_get_config(hidpp);
+			if (ret) {
+				hid_err(hdev, "cannot get WTP config: %d\n", ret);
+				return;
+			}
+
+			input = hidpp_allocate_input(hdev);
+			if (!input) {
+				hid_err(hdev, "cannot allocate touchpad input device\n");
+				return;
+			}
+
+			/* This quirk is specific to the K400 Plus (WPID 0x404d). */
+			input->name = "Logitech K400 Plus Touchpad";
+
+			ret = wtp_populate_input(hidpp, input);
+			if (ret) {
+				hid_err(hdev,
+					"cannot initialize touchpad input device: %d\n",
+					ret);
+				input_free_device(input);
+				return;
+			}
+
+			ret = input_register_device(input);
+			if (ret) {
+				hid_err(hdev,
+					"cannot register touchpad input device: %d\n",
+					ret);
+				input_free_device(input);
+				return;
+			}
+
+			/* Publish the configuration together with the input device. */
+			smp_store_release(&wd->input, input);
+		}
+
+		ret = wtp_enable_raw_mode(hidpp);
+		if (ret)
+			return;
+	} else if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP) {
 		ret = wtp_connect(hdev);
 		if (ret)
 			return;
@@ -4601,7 +4721,12 @@ static void hidpp_connect_event(struct work_struct *work)
 		return;
 	}
 
-	hidpp_populate_input(hidpp, input);
+	ret = hidpp_populate_input(hidpp, input);
+	if (ret) {
+		hidpp->input = NULL;
+		input_free_device(input);
+		return;
+	}
 
 	ret = input_register_device(input);
 	if (ret) {
@@ -4742,7 +4867,8 @@ static int hidpp_probe(struct hid_device *hdev, const struct hid_device_id *id)
 	    hidpp_application_equals(hdev, HID_GD_KEYBOARD))
 		hidpp->quirks |= HIDPP_QUIRK_HIDPP_CONSUMER_VENDOR_KEYS;
 
-	if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP) {
+	if (hidpp->quirks &
+	    (HIDPP_QUIRK_CLASS_WTP | HIDPP_QUIRK_CLASS_KBD_WTP)) {
 		ret = wtp_allocate(hdev, id);
 		if (ret)
 			return ret;
@@ -4900,6 +5026,9 @@ static const struct hid_device_id hidpp_devices[] = {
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

