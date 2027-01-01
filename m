Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812561;
	b=NQYScu4Emi7NfNH7syb23WHAJ6mzxcnkwlyttrg+ZtBv42ggxqz/7dfUs6pxvuK1yUno
	 uNe6kgbBXBaZVJSzhI/TkAYeVQr6AeMr8qq7U8bA+CjjI0iPB4TSYw9/5I0En2fwLWjIq
	 Q7hjmYI8MtCMKMqYx8w0e1iV8g82YreG/qK1fxtWuEorR9QBaYc8526PiPAgS/sGjQK59
	 Lf843FV+/FHqxD+0G3ZFCmQyXURg3skutLjavOZ/jq8BEvSPoaEA/b3psUv0gFbNfGgsB
	 KJsvknsqbJPGC1CeXqbdLiUy5HQr1QWSrS0CoM0zLJ9gszAAfVfzcDNcGG/VCsu4zAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZpPsYIX6SierGXljTwcLdNFqG7hTNgcdXX6CXc/Pd1Q=;
	b=CI+wRTwWR6l/o76RBqbqw4b43qpyLCtkcp1Na1Yx1quAZDq5UvCzAXz0yigJXtdflyhT
	 YDraJWFtvVuhTQcDV8i7/V+wyzajTyXtK/4zPOAgvx/j4jJHFOUipwVW5YA+E6HoMXnSf
	 XtMjqa4noJ+UfhhStekDZ3PxAXMzGflSh8kyifUdV9Oo/hjhLfNIHRdGEita7N2ZO1xgD
	 mcw6MwTHFhsbuIVjIJ4aGEJnalBPEmXBsqUcFUDNH2W5VYcwIvgfG1JBOEFIxP5YJO9Gy
	 +6isrW8M9Pae6ekIaYk8GWpsLYbdnrM8kLX18OzT3JXVgsSy7wb7o+jM9U9S68n0qyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QMXKzxLf;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B6B606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35B6B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QMXKzxLf
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bf4d6d11e4so2409005e9.2
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 06:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798812559; x=1799417359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZpPsYIX6SierGXljTwcLdNFqG7hTNgcdXX6CXc/Pd1Q=;
        b=QMXKzxLfuuvvQIh+QZ5vfVyhz5laffIRoso/hnnu7hoJwq4wRGwk7qSHXSKDNY0fnC
         8neKgKTnrG/H1da5wpNWK5NrVXPrZMbxqJy954Ia5vqWlQqTvoVkG3U8FEu728yuRAcR
         079J0p6ZDM/6l/xwLcRpNdBSU+uXc6rAw1IjoY2ev0dVB960QE1lp7XdXIVkGiL1M1SY
         PbpOGijLCWLW0AXzzlcJ5RdUZkiIw1x0e8OwJHOw7cMLHvsQhW3R/mZzw0v5ZMZFEOgi
         HA9Z/3Zq2GhscjfKav77cjW4SSmXOroo/KDV9nawGJvPMiqcQf+99j5FliANI/yG9IVO
         pOnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812559; x=1799417359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZpPsYIX6SierGXljTwcLdNFqG7hTNgcdXX6CXc/Pd1Q=;
        b=UhB/bBJL2HQ0GrFx/09XVg7mfBuVlMjeDl8JOUev6zvkgxCMALdJPBMbwCsTCud9LL
         E6dRyHb/EFd4M8uKVLHB0DH9/ZvLcrZ6I+fRCswciPJeA3uY3G4NGxSmZt2L/m2ktxl/
         Lc0zE8TBrDCrTB1OmwnePZdV31+9mYBgK5XvKv2pVRaIOWS8L9ZTdkxGgOhYohOBrw7o
         C/ahoea0USFFcMSCv3haUeOl1uz3C69sSEB3G75zWiR3NRp5dhGlP+XAhkBhqcl7lDTb
         gknG4AJ0V3s3Vdf6vnSSoEPVQXFTDBW1nPajTwTRtU9bIEmZbCY/37Sn1cMiU3cdXlHY
         rx3g==
X-Forwarded-Encrypted: i=1; AL+hErEziS+w+RPrbWi4gUInuVxGCIWTJBMJb1gzq+wg64LsM0TY/5lGjUHF5BjUqL66DdQ9t7UbumGAkn3DPQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4J+CbC6ulT35zfsEsgZ1SgH1MtpwJivB0DLEROEt9SAtZwvRt
	cisIQgZ+dh1/7JEPsuo0Jid7+7h6M+1ML/0d8TYmN0o7lJzcw5rqIugf
X-Gm-Gg: AZFdTZf9AB94/5eR7Ry9PhB2+d5Bse9dOGQFBxwAvnDeUehBNRyuQmU191o7K4V+FRr
	7BCuzRKVPyQr4yrsRC6uWm6Jc2p2aJuDEFcaszEGv8yjyvZNlo3rTC8DSDRXXA9/K4MucCSnqqo
	J5A0TmgQYDUp6i8mXB+T885MvkmPKoe+JFm7L/1pydVR/iDWw8UwAoFs9ADx+e/ULkQ12DF5fB+
	oLYEZcZ7ZH9/rY5mwRVnNVlH13Nau+Sf+HtF+76EdQlMZ88taH6uuny60yiEPS71LzLcIyuqTTI
	iqL8S5+f3d9p+cr1n35FF/W5hOBZx4CzPhOMDaOYzEb78n0I7Wk167KuU7LC31edZvE1ppU8PBf
	tTrgtT+Fg92pTrDD/KkgUtTEjySxLfqjlzyqMBhMVs+yYxaaymhHygk9XAUPoIGx2AX8B/C83y6
	lmKldyvwRSRE8CcYb3MUXY8ZSHfoWE98zaXMvPobsp+ONp/0wKW0K9i96LUqq/txNE/w9TU0sCn
	yKUE0NzupVv/W2rx9jcPHkvtSHusvNvfE2hViJdE9NIuOfF44IHQZAkSs6X+KBy3rLsGz6OQ2ax
	TgvfaUpM7xb97Cj71Bf6D6ZonHT4otaHVRcaHoBI8atr4GU9g+fH3S781Ydw/Oa6IlHZVNEPTji
	WvtTdIMTS4Q6mulJyEQ1Dj7NNkBM=
X-Received: by 2002:a05:600c:6287:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bdcf80af8bmr516709685e9.0.1798812559456;
        Fri, 01 Jan 2027 06:09:19 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm692539475e9.10.2027.01.01.06.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:09:19 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	Dmitriy Geels <dmitriy.geels@gmail.com>
Subject: [PATCH v5 3/3] HID: logitech-hidpp: add native touchpad support for K400 Plus
Date: Fri,  1 Jan 2027 15:09:11 +0100
Message-ID: <20270101140911.72570-4-dmitriy.geels@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101140911.72570-1-dmitriy.geels@gmail.com>
References: <20270101140911.72570-1-dmitriy.geels@gmail.com>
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
slots on disconnect so a power-off mid-gesture cannot leave contacts
down. Ignore spurious contact samples while allowing empty frames to
release the last contact.

This is an AI-assisted patch.

Signed-off-by: Dmitriy Geels <dmitriy.geels@gmail.com>
---
 drivers/hid/hid-logitech-hidpp.c | 234 +++++++++++++++++++++++--------
 1 file changed, 176 insertions(+), 58 deletions(-)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index d911f431b514..3bec72ca6307 100644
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
@@ -3078,8 +3098,16 @@ static int wtp_raw_event(struct hid_device *hdev, u8 *data, int size)
 	struct wtp_data *wd = hidpp->private_data;
 	struct hidpp_report *report = (struct hidpp_report *)data;
 	struct hidpp_touchpad_raw_xy raw;
+	struct input_dev *input;
 
-	if (!wd || !hidpp->input)
+	if (!wd)
+		return 1;
+
+	if (hidpp->quirks & HIDPP_QUIRK_CLASS_KBD_WTP)
+		input = READ_ONCE(wd->input);
+	else
+		input = hidpp->input;
+	if (!input)
 		return 1;
 
 	switch (data[0]) {
@@ -3090,16 +3118,16 @@ static int wtp_raw_event(struct hid_device *hdev, u8 *data, int size)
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
@@ -3108,7 +3136,16 @@ static int wtp_raw_event(struct hid_device *hdev, u8 *data, int size)
 			return 1;
 		hidpp_touchpad_raw_xy_event(hidpp, data + 4, &raw);
 
-		wtp_send_raw_xy_event(hidpp, &raw);
+		if (hidpp->quirks & HIDPP_QUIRK_CLASS_KBD_WTP) {
+			/* Keep empty frames so the last contact can be released. */
+			if (raw.spurious_flag && raw.finger_count)
+				return 0;
+
+			guard(spinlock_irqsave)(&wd->frame_lock);
+			wtp_send_raw_xy_event(hidpp, input, &raw);
+		} else {
+			wtp_send_raw_xy_event(hidpp, input, &raw);
+		}
 		return 0;
 	}
 
@@ -3121,6 +3158,9 @@ static int wtp_get_config(struct hidpp_device *hidpp)
 	struct hidpp_touchpad_raw_info raw_info = {0};
 	int ret;
 
+	if (wd->x_size)
+		return 0;
+
 	ret = hidpp_root_get_feature(hidpp, HIDPP_PAGE_TOUCHPAD_RAW_XY,
 		&wd->mt_feature_index);
 	if (ret)
@@ -3135,6 +3175,7 @@ static int wtp_get_config(struct hidpp_device *hidpp)
 	wd->x_size = raw_info.x_size;
 	wd->y_size = raw_info.y_size;
 	wd->maxcontacts = raw_info.maxcontacts;
+	wd->area_range = raw_info.area_range;
 	wd->flip_y = raw_info.origin == TOUCHPAD_RAW_XY_ORIGIN_LOWER_LEFT;
 	wd->resolution = raw_info.res;
 	if (!wd->resolution)
@@ -3152,27 +3193,33 @@ static int wtp_allocate(struct hid_device *hdev, const struct hid_device_id *id)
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
@@ -4074,15 +4121,20 @@ static int hidpp_input_mapped(struct hid_device *hdev, struct hid_input *hi,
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
@@ -4092,6 +4144,8 @@ static void hidpp_populate_input(struct hidpp_device *hidpp,
 
 	if (hidpp->quirks & HIDPP_QUIRK_HIDPP_REPROG_CONTROLS_BTNS)
 		hidpp20_reprog_controls_populate_input(hidpp, input);
+
+	return 0;
 }
 
 static int hidpp_input_configured(struct hid_device *hdev, struct hid_input *hidinput)
@@ -4132,9 +4186,7 @@ static int hidpp_input_configured(struct hid_device *hdev, struct hid_input *hid
 		}
 	}
 
-	hidpp_populate_input(hidpp, input);
-
-	return 0;
+	return hidpp_populate_input(hidpp, input);
 }
 
 static int hidpp_raw_hidpp_event(struct hidpp_device *hidpp, u8 *data,
@@ -4302,6 +4354,9 @@ static int hidpp_raw_event(struct hid_device *hdev, struct hid_report *report,
 
 	if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP)
 		return wtp_raw_event(hdev, data, size);
+	else if ((hidpp->quirks & HIDPP_QUIRK_CLASS_KBD_WTP) &&
+		 data[0] == REPORT_ID_HIDPP_LONG)
+		return wtp_raw_event(hdev, data, size);
 	else if (hidpp->quirks & HIDPP_QUIRK_CLASS_M560)
 		return m560_raw_event(hdev, data, size);
 
@@ -4501,6 +4556,17 @@ static void hidpp_connect_event(struct work_struct *work)
 	ret = hidpp_root_get_protocol_version(hidpp);
 	if (ret) {
 		hid_dbg(hidpp->hid_dev, "Disconnected\n");
+		if (hidpp->quirks & HIDPP_QUIRK_CLASS_KBD_WTP) {
+			struct wtp_data *wd = hidpp->private_data;
+
+			if (wd->input) {
+				guard(spinlock_irqsave)(&wd->frame_lock);
+				/* An empty frame releases all unused slots. */
+				input_mt_sync_frame(wd->input);
+				input_sync(wd->input);
+			}
+		}
+
 		if (hidpp->battery.ps) {
 			hidpp->battery.online = false;
 			hidpp->battery.status = POWER_SUPPLY_STATUS_UNKNOWN;
@@ -4510,7 +4576,50 @@ static void hidpp_connect_event(struct work_struct *work)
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
+			WRITE_ONCE(wd->input, input);
+		}
+
+		ret = wtp_enable_raw_mode(hidpp);
+		if (ret)
+			return;
+	} else if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP) {
 		ret = wtp_connect(hdev);
 		if (ret)
 			return;
@@ -4601,7 +4710,12 @@ static void hidpp_connect_event(struct work_struct *work)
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
@@ -4742,7 +4856,8 @@ static int hidpp_probe(struct hid_device *hdev, const struct hid_device_id *id)
 	    hidpp_application_equals(hdev, HID_GD_KEYBOARD))
 		hidpp->quirks |= HIDPP_QUIRK_HIDPP_CONSUMER_VENDOR_KEYS;
 
-	if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP) {
+	if (hidpp->quirks &
+	    (HIDPP_QUIRK_CLASS_WTP | HIDPP_QUIRK_CLASS_KBD_WTP)) {
 		ret = wtp_allocate(hdev, id);
 		if (ret)
 			return ret;
@@ -4900,6 +5015,9 @@ static const struct hid_device_id hidpp_devices[] = {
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

