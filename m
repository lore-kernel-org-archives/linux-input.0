Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796463911;
	b=Pe787NhoPZ0Y77D97sPIUAjxJ/EAN+aEy0wzOeZSYKUx8U+ncdzgyoVpA8NsMgDKsjnC
	 g4VTkUZWzM8UIlF5EGPumOpW6lnz1Uw350UdCDWpOXz9i5dGkLuaX1k+nU5cfItqbjvEQ
	 CJ9NTlUcEhVOd9KQsI3JBrOA2fGsnhMPtKLT/BAYHngDVh9gsBauWi2ic45FzjimUJCun
	 TdEnyNNjP2NMoYSSZ5icD34Lw1ZTU/lJ7qvj9/HBUFe7dCb5XnHtQ3p8TrZctdm6xUaA0
	 H+9X4GnYnsJmnmy7xePRKW0D5xq3teUp+8ljva7bHVUkHYz+LFka45bS2hjcbHuMcxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796463911;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YVkjBNOiWbjMLiiEilNYJyP4ME1nV+JsrOxWiws6kpU=;
	b=yq9rv5LhXpNFtdZOAC4jyhRobBIAK0f4tAp6gzsp6CqA9CiQmXHL83FlMqcO26rQ+mIK
	 ySCNhCrwBWlDFHjTDKVWUPAY8ZfJ78IMlnLBpAM7GtmuetH+amwI5vtJmc600M2VlaFIY
	 nVX4Oxqkmbz1PZ5QyfCl4TK3kmA2bzkGciHCW5qKObjWHKudRk33VSumKfJaiZ1zNJtb4
	 9u3yFaQwE4vod2u5Yhk9vtN8B1lZy/b2Z45E4kMP4XKuwDmBfrenj4n+2lBHuTRFXDyi0
	 ABtYXcny4qXdHPsd2q4lc+CZAx8Hn5bpqD1/Ok4QPfeC4HQjFN4eJTA0kUfZmWBNfAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7Dfg1OC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C78606A322
	for <linux-input@vger.kernel.org>; Sat,  5 Dec 2026 09:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7Dfg1OC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796463910;
	b=vLQsrhwPW1V+DJGn4BrLWNzEs5XYEBj9FctMLf+O3AjJNX8qaTOSXFTOug1UEreeiHMt
	 gGibCMfGp1XoG4C/5qVZGZhc1W8PbwcO4AtHZS1iLeqKw2/V8VuCAdttHGO1n4j0/SeBJ
	 g6Lgdb8gk3CWlvKqYM5w0FtajTFdJnnKiCm81KhboyLegdh8tGFjY26Lnx4T6GpWT/Liy
	 4KohLtimOdxRQzUZ2oimkXwgFODT5gsCMCD4q2YERqfLZshTKTAjDDV7W+ELYpRu3TEGu
	 QuXjAbaBbg0HaSqS0WOCxdgXe8TF6hE0c46pvfeCfiOk+052UyBQbZ6xceg7HplY27Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796463910;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YVkjBNOiWbjMLiiEilNYJyP4ME1nV+JsrOxWiws6kpU=;
	b=ZKgP6TI2u3K8NJH6Rrs6c0NmHhPdWics5mgNPm56kQqIxml1R/iY/VFztPE+hSGFmIBg
	 G3iehRq/8IizL6CbtIxZjYLX6U7notXxQek6Ot4WjqJ7qkgEOIO3zvyxWujJS+lcqyX+1
	 I0hPnfOLHGEwbKrMGj1+YsCx9jPsBeL0mSl5pG95goWFNnm2me2r5QhUNBv+mu30QY/g7
	 TrB4Z+6ZxFSXiFIaQzWBLEmOOOJUV7VqRoP1DPNecyBhTZefY2BfJ72gXpzYfnAKR/hic
	 t8Iz9BvoHTD99+ERYAhvfxr7Kavo6lJKXf5IgRQRU3k1vozhkkXXNO12MvfzAxgD52w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 23CA01F0092B;
	Sat,  5 Dec 2026 09:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796463910;
	bh=YVkjBNOiWbjMLiiEilNYJyP4ME1nV+JsrOxWiws6kpU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=T7Dfg1OCzuDxI+PzIAAODVuNwVPvnuhMBir5xrAfmzta+tpZ7o6pGEdGy4i+emsQ3
	 6m8gXgfu1jswHK9CQzW3WYUWAXtTMh9eLkWHOKn2bbhxCBgecIZ8tQovwENN50ilvW
	 +RRa1JkbklhH0KT8eNg8DWIwf+VCC1Ncx+HfbkHdsaOMd7XIIRhopkXWpCBUAhzON+
	 WY/NMcx3FFf5HUPEpODct8+MrmuVi0BpgCp/C4IitJwGmU/83arE7ZSXkBb55LATbq
	 2Vb9lih23LClPteRbtnSFDeKn2WpWXbSAVDJOXvazcaCynmGVerHKgjxJp4e20ARI/
	 zOMG9hZvnAEKA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7CFBA5027A;
	Sat,  5 Dec 2026 09:45:09 +0000 (UTC)
From: Damiano Ognissanti via B4 Relay <devnull+damiano.chalmers.se@kernel.org>
Date: Sat, 05 Dec 2026 10:45:08 +0100
Subject: [PATCH] HID: logitech-hidpp: add raw touchpad support for the K400
 Plus
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-k400plus-v1-1-d829edf99f6b@chalmers.se>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNT3WwTA4OCnNJiXQNLA1PjRAtjQ0vTNCWg8oKi1LTMCrBR0bEQfnF
 pUlZqcglIv1JtLQAnYwFLbAAAAA==
X-Change-ID: 20261205-k400plus-09053a83195f
To: =?utf-8?q?Filipe_La=C3=ADns?= <lains@riseup.net>, 
 Bastien Nocera <hadess@hadess.net>, Jiri Kosina <jikos@kernel.org>, 
 Benjamin Tissoires <bentiss@kernel.org>, 
 Henrik Rydberg <rydberg@bitmath.org>
Cc: linux-input@vger.kernel.org, Damiano Ognissanti <damiano@chalmers.se>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796463909; l=10589;
 i=damiano@chalmers.se; s=20261205; h=from:subject:message-id;
 bh=UVVEnKGXvub6qqTIsdZGPr03OtPG/MbL7Vb6ngOLzGw=;
 b=jfY958PozzLP1wd5ip7fvIpHtjOUKS0Sucd+DpzAZwWdVGVnKud9kK7ILuCQEcIBi1vLuJknT
 +zjgnU+GlrEApXUDuI26gDDT8QT+A/Tsqh7ntRw31DYnXNdRtXKPZjd
X-Developer-Key: i=damiano@chalmers.se; a=ed25519;
 pk=3BpW3Piuhg4Pz9TjRVIU12+5pqFh2d1E0p3SSmpu6q4=
X-Endpoint-Received: by B4 Relay for damiano@chalmers.se/20261205 with
 auth_id=1753
X-Original-From: Damiano Ognissanti <damiano@chalmers.se>
Reply-To: damiano@chalmers.se
Content-Transfer-Encoding: 7bit

From: Damiano Ognissanti <damiano@chalmers.se>

The Logitech K400 Plus (0x404d) is a keyboard with an embedded
touchpad. By default the touchpad is exposed as a relative mouse and
all touch handling (tapping, two-finger scrolling) is done in firmware.
The firmware scrolling only reports whole wheel detents, only starts
after the fingers have moved some distance and ignores slow finger
movements, which makes it hard to control.

The keyboard also supports the HID++ feature 0x6100 (TouchPad Raw XY),
the same feature that is used by the wireless touchpads handled by the
WTP class. In raw mode it reports the absolute position of up to two
fingers (3570x2040 units at 1390 dpi) at about 83 Hz.

The WTP class cannot be reused as is, because it turns the whole HID
device into a touchpad and drops all other usages, while the K400 Plus
also needs its keyboard. Add a K400 Plus class instead, which:

 - keeps the regular HID inputs (keyboard and mouse) untouched,
 - creates a separate multitouch input node for the touchpad,
 - enables raw reporting on connect and on every reconnect,
 - hands the touchpad back to the firmware when the driver is removed.

The configuration query and the raw report parsing are shared with the
WTP code. The physical buttons keep being reported through the regular
mouse input.

With this, userspace (libinput) handles the touchpad like any other
touchpad, including smooth two-finger scrolling, tapping and gestures.

Tested on a K400 Plus (firmware RQK 63.02.B0016) paired to a Unifying
receiver (046d:c52b), on v7.3.1: pointer motion, tapping, two-finger
scrolling, the keyboard, and unloading the module (the touchpad goes
back to firmware mode). Also builds without warnings (W=1) on v7.4-rc5.

The code and this changelog were written with an AI coding assistant
(Claude Opus 5.5, by Anthropic), which also analysed raw report dumps
from my keyboard to work out the report format. I reviewed the result
and tested it on my hardware as described above.

Signed-off-by: Damiano Ognissanti <damiano@chalmers.se>
---
This is my first kernel patch, feedback welcome.
---
 drivers/hid/hid-logitech-hidpp.c | 182 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 182 insertions(+)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index a170aaf63..ea3a9b094 100644
--- a/drivers/hid/hid-logitech-hidpp.c
+++ b/drivers/hid/hid-logitech-hidpp.c
@@ -64,6 +64,7 @@ MODULE_PARM_DESC(disable_tap_to_click,
 #define HIDPP_QUIRK_CLASS_K400			BIT(2)
 #define HIDPP_QUIRK_CLASS_G920			BIT(3)
 #define HIDPP_QUIRK_CLASS_K750			BIT(4)
+#define HIDPP_QUIRK_CLASS_K400_PLUS		BIT(5)
 
 /* bits 2..20 are reserved for classes */
 /* #define HIDPP_QUIRK_CONNECT_EVENTS		BIT(21) disabled */
@@ -180,6 +181,7 @@ struct hidpp_scroll_counter {
 };
 
 struct hidpp_reprog_control_mapping;
+static struct input_dev *hidpp_allocate_input(struct hid_device *hdev);
 
 struct hidpp_device {
 	struct hid_device *hid_dev;
@@ -2938,6 +2940,8 @@ struct wtp_data {
 	u8 maxcontacts;
 	bool flip_y;
 	unsigned int resolution;
+	/* separate touchpad input node, only used by the K400 Plus */
+	struct input_dev *tp_input;
 };
 
 static int wtp_input_mapping(struct hid_device *hdev, struct hid_input *hi,
@@ -3409,6 +3413,169 @@ static int k400_connect(struct hid_device *hdev)
 	return k400_disable_tap_to_click(hidpp);
 }
 
+/* ------------------------------------------------------------------------- */
+/* Logitech K400 Plus: keyboard with a raw touchpad                          */
+/* ------------------------------------------------------------------------- */
+
+/*
+ * The K400 Plus normally reports its touchpad as a relative mouse, with
+ * tap, scroll and gesture handling done in firmware. It also supports the
+ * HID++ feature 0x6100 (TouchPad Raw XY), like the T650/T651 touchpads.
+ *
+ * Unlike those, the K400 Plus is a keyboard too, so the regular HID inputs
+ * are kept as they are and the raw touch data is reported on a separate
+ * multitouch input node, so that userspace (libinput) can treat it as a
+ * real touchpad.
+ */
+
+static void k400p_populate_input(struct wtp_data *wd, struct input_dev *input)
+{
+	__set_bit(EV_ABS, input->evbit);
+	__set_bit(EV_KEY, input->evbit);
+
+	input_set_abs_params(input, ABS_MT_POSITION_X, 0, wd->x_size, 0, 0);
+	input_abs_set_res(input, ABS_MT_POSITION_X, wd->resolution);
+	input_set_abs_params(input, ABS_MT_POSITION_Y, 0, wd->y_size, 0, 0);
+	input_abs_set_res(input, ABS_MT_POSITION_Y, wd->resolution);
+
+	/* the physical buttons are reported by the regular mouse input */
+	input_set_capability(input, EV_KEY, BTN_LEFT);
+	input_set_capability(input, EV_KEY, BTN_RIGHT);
+}
+
+static int k400p_create_touchpad(struct hidpp_device *hidpp)
+{
+	struct hid_device *hdev = hidpp->hid_dev;
+	struct wtp_data *wd = hidpp->private_data;
+	struct input_dev *input;
+	int ret;
+
+	input = hidpp_allocate_input(hdev);
+	if (!input)
+		return -ENOMEM;
+
+	input->name = devm_kasprintf(&hdev->dev, GFP_KERNEL, "%s Touchpad",
+				     hidpp->name);
+	if (!input->name)
+		return -ENOMEM;
+
+	k400p_populate_input(wd, input);
+
+	ret = input_mt_init_slots(input, wd->maxcontacts,
+				  INPUT_MT_POINTER | INPUT_MT_DROP_UNUSED);
+	if (ret)
+		return ret;
+
+	ret = input_register_device(input);
+	if (ret)
+		return ret;
+
+	wd->tp_input = input;
+	return 0;
+}
+
+static int k400p_connect(struct hid_device *hdev)
+{
+	struct hidpp_device *hidpp = hid_get_drvdata(hdev);
+	struct wtp_data *wd = hidpp->private_data;
+	int ret;
+
+	if (!wd->x_size) {
+		ret = wtp_get_config(hidpp);
+		if (ret) {
+			hid_err(hdev, "Can not get touchpad config: %d\n", ret);
+			return ret;
+		}
+	}
+
+	if (!wd->tp_input) {
+		ret = k400p_create_touchpad(hidpp);
+		if (ret) {
+			hid_err(hdev, "Can not create touchpad input: %d\n", ret);
+			return ret;
+		}
+	}
+
+	return hidpp_touchpad_set_raw_report_state(hidpp, wd->mt_feature_index,
+			true, true);
+}
+
+static void k400p_touch_event(struct wtp_data *wd,
+			      struct hidpp_touchpad_raw_xy_finger *finger)
+{
+	struct input_dev *input = wd->tp_input;
+	bool touching = finger->contact_status == 1;
+	int slot;
+
+	if (!finger->finger_id || finger->contact_type)
+		/* no actual data */
+		return;
+
+	slot = input_mt_get_slot_by_key(input, finger->finger_id);
+	if (slot < 0)
+		return;
+
+	input_mt_slot(input, slot);
+	input_mt_report_slot_state(input, MT_TOOL_FINGER, touching);
+	if (touching) {
+		input_event(input, EV_ABS, ABS_MT_POSITION_X, finger->x);
+		input_event(input, EV_ABS, ABS_MT_POSITION_Y,
+			    wd->flip_y ? wd->y_size - finger->y : finger->y);
+	}
+}
+
+static int k400p_raw_event(struct hid_device *hdev, u8 *data, int size)
+{
+	struct hidpp_device *hidpp = hid_get_drvdata(hdev);
+	struct wtp_data *wd = hidpp->private_data;
+	struct hidpp_report *report = (struct hidpp_report *)data;
+	struct hidpp_touchpad_raw_xy raw;
+	int i;
+
+	if (!wd || !wd->tp_input || !wd->mt_feature_index)
+		return 0;
+
+	/* size is already checked in hidpp_raw_event. */
+	if (data[0] != REPORT_ID_HIDPP_LONG ||
+	    report->fap.feature_index != wd->mt_feature_index ||
+	    report->fap.funcindex_clientid != EVENT_TOUCHPAD_RAW_XY)
+		return 0;
+
+	hidpp_touchpad_raw_xy_event(hidpp, data + 4, &raw);
+
+	for (i = 0; i < 2; i++)
+		k400p_touch_event(wd, &raw.fingers[i]);
+
+	/* fingers not reported in this frame have been lifted */
+	input_mt_sync_frame(wd->tp_input);
+	input_sync(wd->tp_input);
+
+	return 1;
+}
+
+/* Hand the touchpad back to the firmware, e.g. when the module is unloaded. */
+static void k400p_stop_raw(struct hidpp_device *hidpp)
+{
+	struct wtp_data *wd = hidpp->private_data;
+	struct hidpp_report *message;
+
+	if (!wd || !wd->mt_feature_index)
+		return;
+
+	message = kzalloc_obj(struct hidpp_report);
+	if (!message)
+		return;
+
+	/* fire and forget: no answers are received while being removed */
+	message->report_id = REPORT_ID_HIDPP_LONG;
+	message->fap.feature_index = wd->mt_feature_index;
+	message->fap.funcindex_clientid = CMD_TOUCHPAD_SET_RAW_REPORT_STATE |
+					  LINUX_KERNEL_SW_ID;
+	message->fap.params[0] = 0;
+	__hidpp_send_report(hidpp->hid_dev, message);
+	kfree(message);
+}
+
 /* ------------------------------------------------------------------------- */
 /* Logitech G920 Driving Force Racing Wheel for Xbox One                     */
 /* ------------------------------------------------------------------------- */
@@ -4273,6 +4440,8 @@ static int hidpp_raw_event(struct hid_device *hdev, struct hid_report *report,
 		return wtp_raw_event(hdev, data, size);
 	else if (hidpp->quirks & HIDPP_QUIRK_CLASS_M560)
 		return m560_raw_event(hdev, data, size);
+	else if (hidpp->quirks & HIDPP_QUIRK_CLASS_K400_PLUS)
+		return k400p_raw_event(hdev, data, size);
 
 	return 0;
 }
@@ -4491,6 +4660,9 @@ static void hidpp_connect_event(struct work_struct *work)
 		ret = k400_connect(hdev);
 		if (ret)
 			return;
+	} else if (hidpp->quirks & HIDPP_QUIRK_CLASS_K400_PLUS) {
+		/* the keyboard keeps working even if this fails */
+		k400p_connect(hdev);
 	}
 
 	if (hidpp->quirks & HIDPP_QUIRK_HIDPP_WHEELS) {
@@ -4719,6 +4891,10 @@ static int hidpp_probe(struct hid_device *hdev, const struct hid_device_id *id)
 		ret = k400_allocate(hdev);
 		if (ret)
 			return ret;
+	} else if (hidpp->quirks & HIDPP_QUIRK_CLASS_K400_PLUS) {
+		ret = wtp_allocate(hdev, id);
+		if (ret)
+			return ret;
 	}
 
 	INIT_WORK(&hidpp->work, hidpp_connect_event);
@@ -4830,6 +5006,9 @@ static void hidpp_remove(struct hid_device *hdev)
 
 	sysfs_remove_group(&hdev->dev.kobj, &ps_attribute_group);
 
+	if (hidpp->quirks & HIDPP_QUIRK_CLASS_K400_PLUS)
+		k400p_stop_raw(hidpp);
+
 	hid_hw_stop(hdev);
 	cancel_work_sync(&hidpp->work);
 	cancel_work_sync(&hidpp->reset_hi_res_work);
@@ -4868,6 +5047,9 @@ static const struct hid_device_id hidpp_devices[] = {
 	{ /* Keyboard logitech K400 */
 	  LDJ_DEVICE(0x4024),
 	  .driver_data = HIDPP_QUIRK_CLASS_K400 },
+	{ /* Keyboard Logitech K400 Plus */
+	  LDJ_DEVICE(0x404d),
+	  .driver_data = HIDPP_QUIRK_CLASS_K400_PLUS },
 	{ /* Solar Keyboard Logitech K750 */
 	  LDJ_DEVICE(0x4002),
 	  .driver_data = HIDPP_QUIRK_CLASS_K750 },

---
base-commit: 47d0d5ce3cfca63a04eabcbeef7086d06240ff97
change-id: 20261205-k400plus-09053a83195f

Best regards,
--  
Damiano Ognissanti <damiano@chalmers.se>


