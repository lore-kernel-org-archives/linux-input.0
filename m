Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308353;
	b=J9sfEvuCl9SKnOJZkyNX/dUmc/HudopksVfWrmyVRFW714R4JTq7Hb3UzgQ4/eZlSaBF
	 sW9YlM5FClxpCPzNOK3qPybYvGy33Ur905cwuIPmw1ljA6erFKBO0DRWvRdc1+rS5KHba
	 pE+Shr0d2UYfv7GDnVL/qoqX+lvZK9QEDm7T9dtcQCqJuTSNjKDsOBaLmpJJHdpvQhmEN
	 5xpmgfv/6okI8/qAsrfecgKAkqdz6bluOYBihh4Odp1TMIrguiD1YmGZiuRBuYKGeMjTi
	 iJE9G9pfSqNpNK647ddfucX0x45g4sWkTbWoj6mqnIIROYlIhGauGKqatZ7m4BJL45Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9jtbyVUfaEx2hqRQW8V8N/XL5llbreD1Je0t9GrhBog=;
	b=mHy2dSd5CDIQrpaxH8TOeaxP/PovAzVLah5lGOCD1Eg9JXrSBYRwOaG0Rwy67PArWtK5
	 Vm82Hsi0hn551g4IPBIWRtT4mNW+UUjI4tVRodXcTeXMe/HmpqX/eQ7OcV2SBXl29TwrT
	 l5QtcAo70BXMDF22O2WTcpdgcv1ZzSDR5topNAiliWRskteHj4zqZSMx7khApSWJkqURH
	 6xuBh4g6s+Bo95YtW0/6WlGJY+ROq/Y9GAHIKz78DsR2dFlWIcrL5XBwGSQs03+BEkCzH
	 2fu1clgBAiVtGhGmXAr4xh2bhOjkOe7ezHZP4fqi/29U/TW7V4QYaeht8IxUoGzTz8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPVbtxbA;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C920A606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 18:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C920A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPVbtxbA
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38abd922fc3so6385323eec.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 10:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798308352; x=1798913152; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9jtbyVUfaEx2hqRQW8V8N/XL5llbreD1Je0t9GrhBog=;
        b=iPVbtxbAmM8QXG99X73RkjzPhd8F54fG5I7iSQ4S/TyxNJT3eL/PVtawUdw35MBZ2W
         a4c6Ij83ybR0ZxAKpqvwZENfeK+bBq465glprd/NgXXNzSbANjGkHPkNxhhIe04A/7XS
         nRWU+6G5teSxt+xjG0JaNRpxarJhc3eHrdLafV2fN6/rHY+/8ZzHE6JoROCr/SM47G9G
         dc+1Cyz6Naou9HsSzQwqxBGRgLH1BJvSezPzxsasEXPnKnPOag53dEQ21obMipyjQMRp
         nkAIRfDE9Qufsi0rm5Kaere83+JfwJuiIaksTo8ex56ofTEkeVWvQJRmj8A3xnsL+6pK
         KMeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308352; x=1798913152;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9jtbyVUfaEx2hqRQW8V8N/XL5llbreD1Je0t9GrhBog=;
        b=HgtIMrhsqeBettYpWOjdd8pALewVirr1pW9VFs78/YLiFWRQ14a0fLNmEz2Z1xhBh6
         Ik0rEUqxTioHMoNZ6NtKSNR2Rh8ffd1KgB9Gnspr+/xPO+H/V6TW7RFAbXAsjnJCun41
         LzD8SuNQiX8nnpEA0pv0U4nWDddlhLzHgjBLnzIL63aRkslhVT6BcszCwxX3w9EZZ/LY
         xjuYAZ3O0Rf/I3Lyby+sk3Dj2woV5DZ3AObNRMsfYoY6DYZQm2Q6d/ygmWobAaX3uKQQ
         WNvNhOCtJD0SqS9pN7NOcLOlLtJNLtcpC6L27DgHORtKCrp+wXq0ZxL8BjHD0emSSQfN
         4bEg==
X-Gm-Message-State: AB4q+uGc1tN36/E32cG6WwipqDot4Eukw/CjPzbOgkAx8eURp1nBCbPK
	9upynMCVtsKlBHRx8Tdi7TOzQLTroyZZyXxdD2FPa0PermMZy6S/JAiJkt85JxmgWZc6/g==
X-Gm-Gg: AZFdTZf1Ur9FE4HkA5QMtlmLLvQ3UEAmZC1mYcFP8C4EaZ5UJYwk1rO9NY1vOpcvwka
	kwYrCPSWcYQXV9dz3f1/Tj6oc9j4WgTwcd1XAAMAaIZPaNxKHK9ZJBOWHEWH8B8lmOWvurXUL8e
	t+TzHUbGi+v6ev0f2HBIMvymqxujR0f6UYebzphdeNJsUmLb9JFC9ucHg17Wi+NPUQgzCRD+8Bt
	99maFRYdWwjujt1h3UW/9or/YHX0PqAbb1DPx9U/07Sc5oz6Nz5paTmfYgJ7v8ASyo/9RK5FAv6
	t35fCUxJtjhnNC+Kz2YKfgWulixODF5QL2wbq0HCTyLTk0xPcEbnG5ssKhxysbNR0HHa+17A1yx
	ntb2YjMHDAD9Tc2uovCXoZ4AmNPt+4T2eza2mcxLnX38ZS2nmIOf5mDBwVks8t2Qwnpk+cU4LQG
	OdtrJLvLsRIC9XPS/sANFPkEfKmDOPWRntd1mlWP8P4fPr8ANjWUKZfpOn6OwzOYsRSeOH7OUgv
	Ha50ArpfUQCRvRzUDdBPDsQ77+rH7Ooqr7t/9cpuE+kiT6cpbOqoHqvWBQw0SDEjhWdqMhN4lcD
	jqGNkJbtA0hDvoj+YX4gRASU9umsiQdiVz9NWKvyIv0axgQlqiIvaExM0nKYuJmcjvwIxU0TKlv
	oDkNSa/EUwbeanmssYpbYbHv+suEO0CIpOtkGzBQpssJNEkjFpenV6+Jr9CN4aV4RCzjrIC0U3i
	S2qicVhOutt7tX+5AhBXxIyggky1fALsfnR1O3+qxsC/IUzOEk6/46tfby1OEj2APYZddl7xTJZ
	HQNKOoWhKNiekIZe2rmFcLHmWZf6GJXXpMDVwHoZiw/ZSOUG87slVfbElFDzFAIf0o=
X-Received: by 2002:a05:7300:7312:b0:38a:bdf8:e70b with SMTP id 5a478bee46e88-38b278c53e8mr19524891eec.24.1798308351590;
        Sat, 26 Dec 2026 10:05:51 -0800 (PST)
Received: from desktop-murilo ([177.34.164.82])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm36695907eec.25.2026.12.26.10.05.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:05:51 -0800 (PST)
From: Murilo Scolari <murilo.v.scolari@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] Input: xpad - add GameSir Tegenaria Lite support
Date: Sat, 26 Dec 2026 15:05:40 -0300
Message-ID: <20261226180540.67453-1-murilo.v.scolari@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Add the GameSir Tegenaria Lite wired controller (0x3537:0x1093) to
xpad_device[] and introduce FLAG_ALWAYS_POLL for devices whose firmware
requires continuous polling of the interrupt IN endpoint.

Unlike standard Xbox 360 controllers, the GameSir Tegenaria Lite firmware
resets its USB stack and enters a disconnect/reconnect loop every ~2-3
seconds whenever the host stops polling the interrupt IN endpoint
(EP 2 IN). Testing with usbmon confirmed that:
- Sending the Xbox 360 vendor init control message (bRequest 0x01,
  wValue 0x0100) and LED output packet alone does not prevent the reset.
- Keeping xpad->irq_in submitted continuously prevents resets even without
  any userspace process holding the input device open.
- Killing xpad->irq_in (as happens in xpad_close()) triggers a USB
  disconnect ~2 seconds later.

Store xpad_device[].flags directly in struct usb_xpad (converting
delay_init to use FLAG_DELAY_INIT). When FLAG_ALWAYS_POLL is set, omit
input_dev->open/close callbacks, start polling in xpad_init_input()
after input_register_device() and in xpad_resume(), and stop polling in
xpad_deinit_input() and xpad_suspend().

Signed-off-by: Murilo Scolari <murilo.v.scolari@gmail.com>
---
Changes in v4:
- Call xpad_start_input() in xpad_init_input() after
  input_register_device() succeeds (and unregister on failure) instead of
  before it, avoiding a potential NULL dev->absinfo dereference if
  input_alloc_absinfo() failed and an unlocked dev->evbit/keybit data race
  during input_register_device() (Sashiko).

Changes in v3:
- Store u8 flags directly in struct usb_xpad and convert delay_init to
  check FLAG_DELAY_INIT instead of adding per-flag booleans.
- Move xpad_start_input() into xpad_init_input() and xpad_stop_input()
  into xpad_deinit_input() before input_unregister_device(), leaving
  xpad_probe() and xpad_disconnect() untouched.
- Fold FLAG_ALWAYS_POLL checks into the existing wired branches of
  xpad_suspend() and xpad_resume().

Changes in v2:
- Dropped FLAG_RESET_RESUME / udev->quirks mutation from xpad_probe() per
  Sashiko AI review; USB_QUIRK_RESET_RESUME for 0x3537:0x1093 is submitted
  separately to drivers/usb/core/quirks.c.

 drivers/input/joystick/xpad.c | 38 +++++++++++++++++++++++++++--------
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 969f6b5..c446b7d 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -72,6 +72,7 @@
 #define PKT_XBE2_FW_5_11    4
 
 #define FLAG_DELAY_INIT BIT(0)
+#define FLAG_ALWAYS_POLL BIT(1)
 
 static bool dpad_to_buttons;
 module_param(dpad_to_buttons, bool, S_IRUGO);
@@ -414,6 +415,7 @@ static const struct xpad_device {
 	{ 0x3537, 0x100f, "GameSir Nova 2 Lite", 0, XTYPE_XBOX360 },
 	{ 0x3537, 0x1010, "GameSir G7 SE", 0, XTYPE_XBOXONE },
 	{ 0x3537, 0x1040, "GameSir Nova Lite", 0, XTYPE_XBOX360 },
+	{ 0x3537, 0x1093, "GameSir Tegenaria Lite", 0, XTYPE_XBOX360, FLAG_ALWAYS_POLL },
 	{ 0x3537, 0x109c, "GameSir G7 Pro", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x3651, 0x1000, "CRKD SG", 0, XTYPE_XBOX360 },
 	{ 0x366c, 0x0005, "ByoWave Proteus Controller", MAP_SHARE_BUTTON, XTYPE_XBOXONE, FLAG_DELAY_INIT },
@@ -797,7 +799,7 @@ struct usb_xpad {
 	const char *name;		/* name of the device */
 	struct work_struct work;	/* init/remove device from callback */
 	time64_t mode_btn_down_ts;
-	bool delay_init;		/* init packets should be delayed */
+	u8 flags;			/* device quirk flags */
 	bool delayed_init_done;
 };
 
@@ -1091,7 +1093,7 @@ static void xpadone_process_packet(struct usb_xpad *xpad, u16 cmd, unsigned char
 	} else if (data[0] == GIP_CMD_ANNOUNCE) {
 		int error;
 
-		if (xpad->delay_init && !xpad->delayed_init_done) {
+		if ((xpad->flags & FLAG_DELAY_INIT) && !xpad->delayed_init_done) {
 			xpad->delayed_init_done = true;
 			error = xpad_start_input(xpad);
 			if (error)
@@ -1282,7 +1284,7 @@ static bool xpad_prepare_next_init_packet(struct usb_xpad *xpad)
 	 * controller connects. In these cases, we need to wait until we get
 	 * an announce packet from them to send the init packet sequence.
 	 */
-	if (xpad->delay_init && !xpad->delayed_init_done)
+	if ((xpad->flags & FLAG_DELAY_INIT) && !xpad->delayed_init_done)
 		return false;
 
 	/* Perform initialization sequence for Xbox One pads that require it */
@@ -1945,6 +1947,9 @@ static void xpad_deinit_input(struct usb_xpad *xpad)
 	if (xpad->input_created) {
 		xpad->input_created = false;
 		xpad_led_disconnect(xpad);
+		if (xpad->xtype != XTYPE_XBOX360W &&
+		    (xpad->flags & FLAG_ALWAYS_POLL))
+			xpad_stop_input(xpad);
 		input_unregister_device(xpad->dev);
 	}
 }
@@ -1972,7 +1977,8 @@ static int xpad_init_input(struct usb_xpad *xpad)
 
 	input_set_drvdata(input_dev, xpad);
 
-	if (xpad->xtype != XTYPE_XBOX360W) {
+	if (xpad->xtype != XTYPE_XBOX360W &&
+	    !(xpad->flags & FLAG_ALWAYS_POLL)) {
 		input_dev->open = xpad_open;
 		input_dev->close = xpad_close;
 	}
@@ -2048,9 +2054,25 @@ static int xpad_init_input(struct usb_xpad *xpad)
 	if (error)
 		goto err_disconnect_led;
 
+	if (xpad->xtype != XTYPE_XBOX360W &&
+	    (xpad->flags & FLAG_ALWAYS_POLL)) {
+		/*
+		 * Some controllers reset their USB stack if the host
+		 * stops polling the interrupt IN endpoint.
+		 */
+		error = xpad_start_input(xpad);
+		if (error)
+			goto err_unregister_input;
+	}
+
 	xpad->input_created = true;
 	return 0;
 
+err_unregister_input:
+	xpad_led_disconnect(xpad);
+	input_unregister_device(input_dev);
+	return error;
+
 err_disconnect_led:
 	xpad_led_disconnect(xpad);
 err_destroy_ff:
@@ -2101,8 +2123,7 @@ static int xpad_probe(struct usb_interface *intf, const struct usb_device_id *id
 	xpad->mapping = xpad_device[i].mapping;
 	xpad->xtype = xpad_device[i].xtype;
 	xpad->name = xpad_device[i].name;
-	if (xpad_device[i].flags & FLAG_DELAY_INIT)
-		xpad->delay_init = true;
+	xpad->flags = xpad_device[i].flags;
 
 	xpad->packet_type = PKT_XB;
 	INIT_WORK(&xpad->work, xpad_presence_work);
@@ -2289,7 +2310,8 @@ static int xpad_suspend(struct usb_interface *intf, pm_message_t message)
 	} else {
 		guard(mutex)(&input->mutex);
 
-		if (input_device_enabled(input))
+		if ((xpad->flags & FLAG_ALWAYS_POLL) ||
+		    input_device_enabled(input))
 			xpad_stop_input(xpad);
 	}
 
@@ -2309,7 +2331,7 @@ static int xpad_resume(struct usb_interface *intf)
 
 	guard(mutex)(&input->mutex);
 
-	if (input_device_enabled(input))
+	if ((xpad->flags & FLAG_ALWAYS_POLL) || input_device_enabled(input))
 		return xpad_start_input(xpad);
 
 	if (xpad->xtype == XTYPE_XBOXONE) {
-- 
2.98.0

