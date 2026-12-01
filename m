Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090995;
	b=ExqjWHAiftotAkohjBFKbUmKG0Z9/34c5OVZDa+y96OBtye0bahPvSw/Takbue6GXiGT
	 GI1wBNgH6D8sqSgae3/fszlVq1mUEM4O0UW7Mt/DfoqBFZiH/G7Gel+CLzZq6EO9zR6DB
	 m6lWGZxD1m4n6HS+PnlMOLskjtQUWj+ZCG94Phoe5myHMEkrhMQW82Q5UXmGyvqTulpEe
	 g4qvc70iaXx+osp7zmaWMGa5FTg6VjpDLJYxt/92EHMz4JeYCM1QnfbjI0dX2U7JemI0R
	 PXdge2ybHCvoWUihFpXJFzucYzONnCzPdYiBE8NnIxUXceQ+7YcZM0oQ7AvwMjPTslQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5faz7tl0zZ/0rgY4VZMOaVGbW7dKNwGZ8Kfr6MeGIIA=;
	b=mY173kiECtb7MS2YadTtswn9c7TkDMCamjy79x4MIlKHUMahkgzD9t2BMiU6R4/HDyRY
	 ViHY8n4n4FsHV6fXXEoe0Qg21Ub9il7ON/ErA8XVh/k5gGzbhYKEH7tK85LzcaAI2nV87
	 HRRRWOgKKsoCYZ714p3cKh/vGhBEQ5HKSHANDzkyVb2xTQNixCBu0kP7OSv9OaHEZd+TP
	 q3MFNLrpDDBhVeNz84mVmzTBu7FEfKYsWV2JSUxbLQZ4/K3IV8Fytg15QhNaU0R3xQmyj
	 uVwfxoxfp1fpaF58XTVxpaXAErBzav4FSyyz3agENyLcX+hklY5HF9xOIBHCxvhzE5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UY7N4L0N;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58474606A332
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 02:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58474606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UY7N4L0N
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a070781f63so5313928b3a.1
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 18:09:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090995; x=1796695795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5faz7tl0zZ/0rgY4VZMOaVGbW7dKNwGZ8Kfr6MeGIIA=;
        b=UY7N4L0N5xWIQncoa3MNAh1ZVAyv0ypy09nocaL3nUTv/DNdKbooI0LVF/NMOMcnqw
         WSpHfPIaB+WabxgGPfcctkjqhv/z75DQngbzCjz9jITdUlKCRImvnPl1NV0qVsFCpdjT
         HU+wKqICq9l8ncSnnMAPCcUS38cMYYtF9Yc6Hc4acwSZHwAGm1iOA9pic8Zzs3uvrcF3
         Q17GcIWSqcGwDv/XUWY8CAecwhrkKDeDNu+/ysrXZz8hrJC9fAayH0qr0Xr7CmhMTJsZ
         3rDWGwV4mjlwquqxGpVwxGX3p/7YabWIrFC7s3FbdHJauC0WVt0xz57gcEP1Htl+s0Rs
         6tEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090995; x=1796695795;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5faz7tl0zZ/0rgY4VZMOaVGbW7dKNwGZ8Kfr6MeGIIA=;
        b=ExbHkMmFBdud7LEeLYwq2PW9cpSptk4+xPkJ+/aYdRxSH1F4RZK1N0ZQXZZ/VxiaGQ
         CtsyDid7FTshAIB5zXhz2DnjVtqlakULiI6gRyq2JpbQiBDu4DhEmYshQMyxWkXXvrj6
         falN1hKJOv3MU/1xkUWd7f0Ry1PVbAVTkYxRC1h1eWogHOCITvajkHhR+qPdkiwzB5Oe
         sI2DgrhcLlOZIKKMAiGAyYZxbPjzi9nmfyUinvnMex2LniAurEt4Egc4calc4zgO4q+/
         wlXdXweiE/FLAOUdxzcsoFsPuQMGQ4J9bpwZYtAbQ41uyV2JXBCwhu6G2/gf/okkFZoX
         ux4A==
X-Forwarded-Encrypted: i=1; AL+hErHGbK3YM55le/Lc3Jo+OxoUK/ZeZjVdvOWbX44IXMozJsZA8yvLIQSrU9ug4dV+8f/TXKdcaTS6APbpCg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/w8mVl1fTNW1qD4FMSOOGkuwqVkpeB+Xp0FQ6geGVXBJWketUN
	JFUlOJjREgSdk0y5aPBrAmlXZfv0ElHYv0LO4QsNzmqhzPk3Bh53kCuz
X-Gm-Gg: AZFdTZfafeMf/k/QnVHGGRVtywv/QCgoWwg7iTQBjGVJ52GAhtI4SUTVr3OCN+nD2/e
	S7ZBxNPi6iztxo8vhZtaia2u/w4Kwkqgu71fdQOxScdoGFyTrRmU3lez0FOafjuUE4CH8cY0OsJ
	IwpNc42t2Dt4cv/0IT1E4ok4UFO+50qOph2q5Z3ZyRWj4X7JkGduR8sEK7Ma1++FbiFBgLXnz4J
	1fUE8kixkkVfy4/Tcsxa7jTYkeS9bQ4dgaRzrlRPYWJKtI4R+HDqZR9seRvDlyw72ZN62bEeLER
	2qUEI6HdCuDZvPHTWL3JLrHMxoVWEJuZX5nFCFlw6rHArAzA8X3hKiNzNeYrwKjHkXeUfr5wIzM
	pdLvdak/DQKIisWDy2Y1l2teBeTnGu92tGSNKi3Ez25dgANUbghiI097utvrCUdzPM1J2FBesBP
	QLX5iPVq+Ayz4nOMvm7WZOhn8BF72Fcpo6mL3iCnkXvvNwoObehRZNDZbAWWIstTnRAnQAsPFip
	8aAbmjeTA0q0YI+ZQqe78Nt204WvJ+Zzpqwt4qB1RkHiYDE3mNL1iqloHBpGKwwJPQrMVWDF4Ar
	bGrnSlT1yazj9r0+Dw2bcbpx89t9ZdWXjfyuyKHFBdTDQkpaUdThFTolpgTH0zEehVvjzSk4Jkb
	GXFFaGYlC1dX+ZsY5ipe4+jXdzQP6izoysBwmAT3gv3COKcAfhw1ms5iALMh4edG9JQ==
X-Received: by 2002:a17:90b:4ac5:b0:3ac:8af9:4a77 with SMTP id 98e67ed59e1d1-3b41c8d47d4mr32395565a91.10.1796090994357;
        Mon, 30 Nov 2026 18:09:54 -0800 (PST)
Received: from sanjays-pc.govzhome.govindz.co.nz ([139.180.95.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0a34asm54705463a91.3.2026.11.30.18.09.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:09:53 -0800 (PST)
From: Sanjay Govind <sanjay.govind9@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Sanjay Govind <sanjay.govind9@gmail.com>
Subject: [PATCH 2/4] HID: sony: add support for the Stage Tour drum kit
Date: Tue,  1 Dec 2026 15:09:21 +1300
Message-ID: <20261201020922.3552247-4-sanjay.govind9@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201020922.3552247-2-sanjay.govind9@gmail.com>
References: <20261201020922.3552247-2-sanjay.govind9@gmail.com>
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

The RedOctane Games Stage Tour drum kit has PS4 (3958:d500) and PS5
(3958:d600) modes, in which it emulates a Rock Band 4 drum kit.

Each pad and cymbal hit sets the face button of its colour, so a pad
and the cymbal of the same colour cannot be told apart from the buttons
alone. The kit also reports a velocity for each pad and cymbal, at byte
43 onwards on PS4 and byte 40 onwards on PS5, which hid-core does not
map because the report descriptor declares them as vendor defined.

Report these velocities on the hat axes, as hid-wiimote does for its
drums, using the same axes as hid-wiimote for the red, blue, yellow and
green pads. The cymbals are reported on the remaining hat axes. As the
hat axes are now used for the velocities, decode the D-pad into
BTN_DPAD_* buttons instead. The kick pedals are L1 and R1, and are
already mapped by the instrument mapping.

These events are not synced by the raw event handler, so that hid-input
reports them in the same frame as the face buttons of the same report.

Signed-off-by: Sanjay Govind <sanjay.govind9@gmail.com>
---

Notes:
    The report layouts come from the PlasticBand PS4 4-lane drums
    documentation and the Santroller PS5 drum report definition.
    
    Built hid-sony.ko with W=1 against the 7.3.6 headers, no warnings;
    checkpatch clean.
    
    Tested on a Stage Tour drum kit over USB in both modes:
    - PS5 (3958:d600): input report 0x01 is 64 bytes with the hat in the
      low nibble of byte 8 and the velocities at bytes 40-46.
    - PS4 (3958:d500): input report 0x01 is 64 bytes with the hat in the
      low nibble of byte 5 and the velocities at bytes 43-49.
    In both modes the report descriptor declares the velocities as vendor
    defined. Each pad and cymbal moves only its own hat axis with the
    expected velocity (0-255) together with its face button, the kick pedal
    reports BTN_TL, and the D-pad reports BTN_DPAD_*. Each hit reports its
    velocity and face button in the same frame.
    
    The patch and changelog were written with the help of an AI coding
    assistant (Claude Opus 5.5).

 drivers/hid/hid-ids.h    |  2 +
 drivers/hid/hid-quirks.c |  2 +
 drivers/hid/hid-sony.c   | 95 ++++++++++++++++++++++++++++++++++++++++
 3 files changed, 99 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 9678145c4a6a..ae543eb43a6b 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -1276,6 +1276,8 @@
 #define USB_VENDOR_ID_REDOCTANE_GAMES	0x3958
 #define USB_DEVICE_ID_REDOCTANE_PS4_KRAMER	0x5500
 #define USB_DEVICE_ID_REDOCTANE_PS5_KRAMER	0x5600
+#define USB_DEVICE_ID_REDOCTANE_PS4_STAGE_TOUR	0xd500
+#define USB_DEVICE_ID_REDOCTANE_PS5_STAGE_TOUR	0xd600
 
 #define USB_VENDOR_ID_RETROUSB		0xf000
 #define USB_DEVICE_ID_RETROUSB_SNES_RETROPAD	0x0003
diff --git a/drivers/hid/hid-quirks.c b/drivers/hid/hid-quirks.c
index a0a41dbe3545..1ee79d77c917 100644
--- a/drivers/hid/hid-quirks.c
+++ b/drivers/hid/hid-quirks.c
@@ -711,6 +711,8 @@ static const struct hid_device_id hid_have_special_driver[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_CRKD, USB_DEVICE_ID_CRKD_PS5_GIBSON_SG_2026_DONGLE) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_REDOCTANE_GAMES, USB_DEVICE_ID_REDOCTANE_PS4_KRAMER) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_REDOCTANE_GAMES, USB_DEVICE_ID_REDOCTANE_PS5_KRAMER) },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_REDOCTANE_GAMES, USB_DEVICE_ID_REDOCTANE_PS4_STAGE_TOUR) },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_REDOCTANE_GAMES, USB_DEVICE_ID_REDOCTANE_PS5_STAGE_TOUR) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_HARMONIX, USB_DEVICE_ID_HARMONIX_WII_RB1_DRUMS) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_HARMONIX, USB_DEVICE_ID_HARMONIX_WII_RB1_GUITAR) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_HARMONIX, USB_DEVICE_ID_HARMONIX_WII_RB2_DRUMS) },
diff --git a/drivers/hid/hid-sony.c b/drivers/hid/hid-sony.c
index a59470f80645..8f95df362850 100644
--- a/drivers/hid/hid-sony.c
+++ b/drivers/hid/hid-sony.c
@@ -71,6 +71,8 @@
 #define RB4_GUITAR_PS5            BIT(20)
 #define RB3_PRO_INSTRUMENT        BIT(21)
 #define DJH_TURNTABLE             BIT(22)
+#define RB4_DRUMS_PS4_USB         BIT(23)
+#define RB4_DRUMS_PS5             BIT(24)
 
 #define SIXAXIS_CONTROLLER (SIXAXIS_CONTROLLER_USB | SIXAXIS_CONTROLLER_BT)
 #define MOTION_CONTROLLER (MOTION_CONTROLLER_USB | MOTION_CONTROLLER_BT)
@@ -84,6 +86,8 @@
 #define SONY_BT_DEVICE (SIXAXIS_CONTROLLER_BT | MOTION_CONTROLLER_BT | NAVIGATION_CONTROLLER_BT)
 #define NSG_MRXU_REMOTE (NSG_MR5U_REMOTE_BT | NSG_MR7U_REMOTE_BT)
 #define RB4_GUITAR_PS4 (RB4_GUITAR_PS4_USB | RB4_GUITAR_PS4_BT)
+#define RB4_DRUMS_PS4 (RB4_DRUMS_PS4_USB)
+#define RB4_DRUMS (RB4_DRUMS_PS4 | RB4_DRUMS_PS5)
 
 #define MAX_LEDS 4
 #define NSG_MRXU_MAX_X 1667
@@ -444,6 +448,21 @@ static const unsigned int ps3_turntable_absmap[] = {
 	[0x35] = ABS_Y,
 };
 
+/*
+ * Rock Band 4 drum kits report a velocity for each pad and cymbal. These
+ * are reported on the hat axes, following the hid-wiimote drums, in the
+ * order the velocities appear in the input report.
+ */
+static const unsigned int rb4_drums_velocity_absmap[] = {
+	ABS_HAT0X, /* Red pad */
+	ABS_HAT0Y, /* Blue pad */
+	ABS_HAT2X, /* Yellow pad */
+	ABS_HAT1X, /* Green pad */
+	ABS_HAT3Y, /* Yellow cymbal */
+	ABS_HAT1Y, /* Blue cymbal */
+	ABS_HAT2Y, /* Green cymbal */
+};
+
 static const unsigned int instrument_keymap[] = {
 	[0x1] = BTN_WEST,
 	[0x2] = BTN_SOUTH,
@@ -744,6 +763,20 @@ static int rb4_guitar_mapping(struct hid_device *hdev, struct hid_input *hi,
 	return 0;
 }
 
+static int rb4_drums_mapping(struct hid_device *hdev, struct hid_input *hi,
+			  struct hid_field *field, struct hid_usage *usage,
+			  unsigned long **bit, int *max)
+{
+	/*
+	 * The hat axes carry the pad and cymbal velocities, so the D-pad is
+	 * decoded into buttons by rb4_drums_raw_event() instead.
+	 */
+	if (usage->hid == HID_GD_HATSWITCH)
+		return -1;
+
+	return 0;
+}
+
 static const u8 *motion_fixup(struct hid_device *hdev, u8 *rdesc,
 			      unsigned int *rsize)
 {
@@ -1199,6 +1232,56 @@ static int rb4_ps5_guitar_raw_event(struct sony_sc *sc, u8 *rd, int size)
 	return 0;
 }
 
+static int rb4_drums_raw_event(struct sony_sc *sc, u8 *rd, int size)
+{
+	struct input_dev *input = sc->input_dev;
+	int hat_offset, velocity_offset;
+	u8 hat;
+	int i;
+
+	if (unlikely(size != 64 || rd[0] != 0x01))
+		return 0;
+
+	if (sc->quirks & RB4_DRUMS_PS5) {
+		hat_offset = 8;
+		velocity_offset = 40;
+	} else {
+		hat_offset = 5;
+		velocity_offset = 43;
+	}
+
+	/* 0 is up, counting clockwise in steps of 45 degrees, 8 is centered */
+	hat = rd[hat_offset] & 0x0f;
+	input_report_key(input, BTN_DPAD_UP, hat == 7 || hat <= 1);
+	input_report_key(input, BTN_DPAD_RIGHT, hat >= 1 && hat <= 3);
+	input_report_key(input, BTN_DPAD_DOWN, hat >= 3 && hat <= 5);
+	input_report_key(input, BTN_DPAD_LEFT, hat >= 5 && hat <= 7);
+
+	for (i = 0; i < ARRAY_SIZE(rb4_drums_velocity_absmap); i++)
+		input_report_abs(input, rb4_drums_velocity_absmap[i],
+				 rd[velocity_offset + i]);
+
+	/*
+	 * hid-input syncs these events together with the buttons of the same
+	 * report, so that each hit arrives as a single frame.
+	 */
+	return 0;
+}
+
+static void rb4_drums_setup_input(struct input_dev *input)
+{
+	int i;
+
+	input_set_capability(input, EV_KEY, BTN_DPAD_UP);
+	input_set_capability(input, EV_KEY, BTN_DPAD_DOWN);
+	input_set_capability(input, EV_KEY, BTN_DPAD_LEFT);
+	input_set_capability(input, EV_KEY, BTN_DPAD_RIGHT);
+
+	for (i = 0; i < ARRAY_SIZE(rb4_drums_velocity_absmap); i++)
+		input_set_abs_params(input, rb4_drums_velocity_absmap[i],
+				     0, 255, 0, 0);
+}
+
 static int sony_raw_event(struct hid_device *hdev, struct hid_report *report,
 		u8 *rd, int size)
 {
@@ -1277,6 +1360,9 @@ static int sony_mapping(struct hid_device *hdev, struct hid_input *hi,
 	if (sc->quirks & RB4_GUITAR_PS5)
 		return rb4_guitar_mapping(hdev, hi, field, usage, bit, max);
 
+	if (sc->quirks & RB4_DRUMS)
+		return rb4_drums_mapping(hdev, hi, field, usage, bit, max);
+
 	/* Let hid-core decide for the others */
 	return 0;
 }
@@ -2308,6 +2394,9 @@ static int sony_input_configured(struct hid_device *hdev,
 		sony_init_raw_event_handler(sc, rb4_ps4_guitar_raw_event);
 	} else if (sc->quirks & RB4_GUITAR_PS5) {
 		sony_init_raw_event_handler(sc, rb4_ps5_guitar_raw_event);
+	} else if (sc->quirks & RB4_DRUMS) {
+		rb4_drums_setup_input(sc->input_dev);
+		sony_init_raw_event_handler(sc, rb4_drums_raw_event);
 	}
 
 	if (sc->quirks & SONY_LED_SUPPORT) {
@@ -2634,6 +2723,12 @@ static const struct hid_device_id sony_devices[] = {
 		.driver_data = RB4_GUITAR_PS5 | INSTRUMENT },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_REDOCTANE_GAMES, USB_DEVICE_ID_REDOCTANE_PS5_KRAMER),
 		.driver_data = RB4_GUITAR_PS5 | INSTRUMENT },
+	/* Rock Band 4 PS4 drums */
+	{ HID_USB_DEVICE(USB_VENDOR_ID_REDOCTANE_GAMES, USB_DEVICE_ID_REDOCTANE_PS4_STAGE_TOUR),
+		.driver_data = RB4_DRUMS_PS4_USB | INSTRUMENT },
+	/* Rock Band 4 PS5 drums */
+	{ HID_USB_DEVICE(USB_VENDOR_ID_REDOCTANE_GAMES, USB_DEVICE_ID_REDOCTANE_PS5_STAGE_TOUR),
+		.driver_data = RB4_DRUMS_PS5 | INSTRUMENT },
 	{ }
 };
 MODULE_DEVICE_TABLE(hid, sony_devices);
-- 
2.56.1

