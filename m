Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798271175;
	b=3nvatTp8/SyoMVI7zA41oq80R13a6mBSZN/ovBTPd5YxdjZtA3gDYTyXLAPDl/myagYy
	 pjJ6QrHsDOYcS6oFVhlbRir6+lYub9hZwp0DK2HF1cMPnHdiZOquhJm2rJOKARliWLFe2
	 3z+NSfc6zKcDZR/JNuh0B8NBoo3K/dPybC3YoSqbrXwjJhJDpLO6oCyA1JMNAOxsumOJW
	 ThramgZfRSuOVxcaNzp8pmqCcupAkeSz55uUas1vbnXs4j1u40eDDNtuHlDkt4NBKTXnt
	 kK3XpeKAyR4pDzIhflFp3HNKYmjiR9JXlM9JLTS6B4M0wHywv7Jhs1nVYDadhZ+tRcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798271175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AQjDYqXZ7PYEwyfY2chtr0lmCAhpXSUXfrPID5rYRdA=;
	b=cTwU49YXgXyjfHYwgxGuDLcYcsFTIivF1Qk61bAh6e/9Y7+czRH1e9qRY0Gr0gnbip2x
	 yZS5lf1R7TZF4JsXLb1s35ioO69h5hyBfw2wJlrKPxBDkgWVZyLg0F5uRBqbYcvtoooZr
	 Emffawm48mHdWIlt9TlqKzZpTM+6E8hk6rTigDsuF3N0/ekovw7dF7kfiMBOKNQjHSEWO
	 TvY8EvoxZzAuFq3T3gpXr1J7kw0RgHzZ4ZU5tvcjfZzsIEnFOxCITlGc23si7KkHXLW/v
	 gjeCW2VQgQpP4Mz0et8qgzNp4v3XKFKXREiNB39gB41NSSpRYUd1wXJii5WVUNqOZEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cDVfmusl;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A252606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 07:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A252606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cDVfmusl
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa42d64daso6460861eec.0
        for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 23:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798271174; x=1798875974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AQjDYqXZ7PYEwyfY2chtr0lmCAhpXSUXfrPID5rYRdA=;
        b=cDVfmusll04+KoVBU+09YxLDPcQI+dZ7YPYt5jVbwmVjC7uhhQr+ZIIMSdhzk40cdS
         dPFqTdVaV8r+3xanCy9lNh5vs9p4z0zXQm/aZzZ+QA9tizGjlBvuVVTt5Zw7MefQVxRV
         OwJk30XqKfO+2UeU92v/kxAWepDPNY34hjP6qX7Q0b8Wc7dB8loThZ2HvGD0lbTKNnZS
         xyBmZfWyRp3Lc7MdY6qxzR+A0hlZu8iPE1ybIPq1rMsmTBCZ8nw4qQBVyhxaqhk4H/UX
         zhP/Yhl7fGJO4b24VXMjfFwXjS2Qg2pWuRlMPHzQS8i++a0MvoMhNjGbM0yILX44jPne
         AHyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798271174; x=1798875974;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AQjDYqXZ7PYEwyfY2chtr0lmCAhpXSUXfrPID5rYRdA=;
        b=V0aYmVSL4XTHHvpuzOimLhMy1S5EJWGe7k/OnaRq8pEL87jXgnLywiPnfwRvXfO5RT
         VQaiDx4X3Be3goeVxreKuOtcNe8COebV65AkEdZoPk8Opdhn7hOYoJMYpTmT3fHkHOSt
         qJZjYkMyNqRufVMbdQVhkMbjxD+6TebvFEyDd2oqf6mrW4jjscoQ+DF+lqwK4cJJmOvh
         Od3Ms3p2oQqTZA2MmmYw0krHAkSGZaOmnvAKfn5yxgwIlfgQVnO6OAt8/jb31XIkqGS8
         gjk8aERhLqzK6Omxd4Ejsdi0sZslGKiIQEGVFilrljWCw7c6c+41i2yvdegMkakSdWpD
         BgbA==
X-Gm-Message-State: AB4q+uER7GEoTIJmHp86tg5RyUNGJfH81XV83iF5s+B4yCJiAvqxQAdh
	Z20QdAPeZZjStRMpp5sorT+hz9F08YjZBHFCvGEmfGMfSy8+2SY/PbFrmcDkAYX4Is4=
X-Gm-Gg: AZFdTZezIeBKD2v1CLaIIIG6Mb+zIYyC/3BzQk2l8FukXLoct0ZxZTBUbvLbFr946zL
	BM/LijdwjiI0c63asRPDPmpHGakhck086ixxM/wJug1XeOQkJz+JCD2JMJTIK7MR1zG/2RstwTX
	goUiQkTYs9he8rkCJONyNR+pb3fSofdfen89uYgCGwTApb9PDiSQFI0XsHIgtbhnFe0U/s9lRVs
	lqaSMawcfUQAGlR0OC4vrEqvMXsXRqdAZmCVq33B0yCg9m6BSG5zS3ozo+OuXV0qSclh8ilKA2l
	46MMT+KWrDTNERyNbLbT08hMd+GaOpCjC98b+SH7c8W9uW5mfaWBeb16hofJOGT8y+FtAGLO+Cy
	L7ioKJqMvrghd+U0QlUUcib+hDLD08VPzohGAqwbgazK5GJsZzrTfiLF3GhGQnJwJReI7s7bedl
	anvdSMDJJtHCZBL2XhfhLeUVvD18x3GCNqsj1AjLHzWo5j601MM3VCDu0AVkPFahb7BpapisiMx
	oacbOzyjI4F/hLTwtalO6VIwCmKaDS7DhwLzdqdLnUmRDLEUeaXmDX4GgUKPDGwEVZ/FI9yV9cp
	IXtsqPt1NDK3tiHg/fz+VMV2tfWCp/Bdb5dIP+htcoTG6y8/i3GyS1Ir3e5o4H1Y7gWWB0cU8KT
	s1Czvyndas8bDCTw+Rj3D+rnu9/17gdGjfZ+LjKNntmtM7ivKh2iI6+OEBDapa/my7lWDJlpBkP
	/doPYIrQDUdhZwvorz/RFx6E5lNFufw1hRCdb1yXqzgGZt4qglCgk+svVq2j87Nva3IlYNGkve7
	q8pJv+IB+lFDfBDRMo/4IzyqIB5NdNRrL7cMt9ocN1c
X-Received: by 2002:a05:701a:cc86:10b0:191:444:425 with SMTP id a92af1059eb24-1c9b38321ffmr11297226c88.2.1798271174080;
        Fri, 25 Dec 2026 23:46:14 -0800 (PST)
Received: from desktop-murilo ([177.34.164.82])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm54289801c88.4.2026.12.25.23.46.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:46:13 -0800 (PST)
From: Murilo Scolari <murilo.v.scolari@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] Input: xpad - add GameSir Tegenaria Lite support
Date: Sat, 26 Dec 2026 04:46:02 -0300
Message-ID: <20261226074602.10511-1-murilo.v.scolari@gmail.com>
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
input_dev->open/close callbacks, start polling in xpad_init_input() and
xpad_resume(), and stop polling in xpad_deinit_input() and
xpad_suspend().

Signed-off-by: Murilo Scolari <murilo.v.scolari@gmail.com>
---
Changes in v3:
- Store u8 flags directly in struct usb_xpad and convert delay_init to
  check FLAG_DELAY_INIT instead of adding per-flag booleans.
- Move xpad_start_input() into xpad_init_input() before
  input_register_device() and xpad_stop_input() into xpad_deinit_input()
  before input_unregister_device(), leaving xpad_probe() and
  xpad_disconnect() untouched.
- Fold FLAG_ALWAYS_POLL checks into the existing wired branches of
  xpad_suspend() and xpad_resume().

Changes in v2:
- Dropped FLAG_RESET_RESUME / udev->quirks mutation from xpad_probe() per
  Sashiko AI review; USB_QUIRK_RESET_RESUME for 0x3537:0x1093 is submitted
  separately to drivers/usb/core/quirks.c.

 drivers/input/joystick/xpad.c | 39 +++++++++++++++++++++++++++--------
 1 file changed, 30 insertions(+), 9 deletions(-)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 969f6b5..5668d28 100644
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
@@ -2044,13 +2050,28 @@ static int xpad_init_input(struct usb_xpad *xpad)
 	if (error)
 		goto err_destroy_ff;
 
+	if (xpad->xtype != XTYPE_XBOX360W &&
+	    (xpad->flags & FLAG_ALWAYS_POLL)) {
+		/*
+		 * Some controllers reset their USB stack if the host
+		 * stops polling the interrupt IN endpoint.
+		 */
+		error = xpad_start_input(xpad);
+		if (error)
+			goto err_disconnect_led;
+	}
+
 	error = input_register_device(xpad->dev);
 	if (error)
-		goto err_disconnect_led;
+		goto err_stop_input;
 
 	xpad->input_created = true;
 	return 0;
 
+err_stop_input:
+	if (xpad->xtype != XTYPE_XBOX360W &&
+	    (xpad->flags & FLAG_ALWAYS_POLL))
+		xpad_stop_input(xpad);
 err_disconnect_led:
 	xpad_led_disconnect(xpad);
 err_destroy_ff:
@@ -2101,8 +2122,7 @@ static int xpad_probe(struct usb_interface *intf, const struct usb_device_id *id
 	xpad->mapping = xpad_device[i].mapping;
 	xpad->xtype = xpad_device[i].xtype;
 	xpad->name = xpad_device[i].name;
-	if (xpad_device[i].flags & FLAG_DELAY_INIT)
-		xpad->delay_init = true;
+	xpad->flags = xpad_device[i].flags;
 
 	xpad->packet_type = PKT_XB;
 	INIT_WORK(&xpad->work, xpad_presence_work);
@@ -2289,7 +2309,8 @@ static int xpad_suspend(struct usb_interface *intf, pm_message_t message)
 	} else {
 		guard(mutex)(&input->mutex);
 
-		if (input_device_enabled(input))
+		if ((xpad->flags & FLAG_ALWAYS_POLL) ||
+		    input_device_enabled(input))
 			xpad_stop_input(xpad);
 	}
 
@@ -2309,7 +2330,7 @@ static int xpad_resume(struct usb_interface *intf)
 
 	guard(mutex)(&input->mutex);
 
-	if (input_device_enabled(input))
+	if ((xpad->flags & FLAG_ALWAYS_POLL) || input_device_enabled(input))
 		return xpad_start_input(xpad);
 
 	if (xpad->xtype == XTYPE_XBOXONE) {
-- 
2.98.0

