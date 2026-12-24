Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139648;
	b=NV16BgS8lDgN2akEtiECIRojsQ+TWGPI6XvxGr72jbzT+nGtp6yG5Rkze5/ROR5wYDOA
	 RulXpGJvmjc7esymX0X0L+pkq00i1YG+DGqkaUmh4McV/wzwLVZpI35pN/Yj1AsTluPTM
	 6zhj0lXwuPXrffFBEoFe7tHQrdEOm+O6h9kaLlHrnpIXcTgcjHlKbnHx1NXwPEpv/bjD9
	 98wxElEgTpDi3ZwW0JrvO2LYFxWmcHOWjjMMZ8vZYmLxJxPEzfxlzTpnVpMd5mJAqPkEL
	 ehvuKwgCv/1IlhkEg3/3UsNRytgcOgUmO25aT8d2/K7+rWzxS9jMhgwkxKFZk7zzQTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hVcXpNl8jWDpc3utKEjJo45QJQXwDQ0rLx1VVa2dI+k=;
	b=faCAjWMGGKjFJ1uvYULLZhOipix8GNB3keCRv2Lx/5gG8fPDHGCIHJFet8UwzaT4btMz
	 19vwd70wxHQJYE28Z8CnF8bOnCQiO44TBv9UUCT4DsBxCnS24UQ2z9M/7yNXjV2OE+YTN
	 XaAzWK9NsDXKYPrFnfcYrG6RANMrTmqaQpeoQcsvQTCkkm3/VMM1cr4+XKqIMEKWxYFJj
	 X60NjHQGB5ZpIlHmemwQp+553R+NYlrJMTXszqWQo/x3Qmwp5fRJZJ2WvY8Il6LoNtiFF
	 tLQA6tVIm1H2DP6qQxhAxbxoA5JnCgnq7Tk4dZHCY26zDxOfRHbt/Ip0O826Q4a53yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DGfcX47L;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BC5606A320
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 19:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03BC5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DGfcX47L
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b7839816d1so2323037c88.1
        for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 11:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798139647; x=1798744447; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hVcXpNl8jWDpc3utKEjJo45QJQXwDQ0rLx1VVa2dI+k=;
        b=DGfcX47LfrNd3S6C9RGB2+NnDMwDW+o+rB9HGFZXArtaMLYnICoVu0MLO4sWf6ogFS
         xmTpkgFLvZxlPMl3wcTatIzi32+wJtsRC96uqJ4mFFBONOarzeqtTTU2sWxgVMH795AC
         YIFTCB224Wzs5SQRAZVuL0BQ4wEIwbLCgzm1SAgzTgnBby0EWUUAlzPYNkKACARx+q0p
         RHCTtSB2s4gqUO10cSX+kbirwL61Mnn5Iu2r+yWlLVLG5cBVqUvQO1B4XTUo5vDz6MMf
         VBLZawX4Uz8FK23O/3AsDnkFpH51qqfz5uckBfibVgiPdYDsplUYQwlDgBXO2WSuC8Mu
         SI4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798139647; x=1798744447;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hVcXpNl8jWDpc3utKEjJo45QJQXwDQ0rLx1VVa2dI+k=;
        b=Rqpfh2jBQS/YEKTpZQXZdYP1vsCnLcZVf2sQqUPnswYyKvfBvTviheSQ8y67ZHSkJU
         Z1aCyemGbNtyWjDjD3H8s/v8RDFj9w5xniyCbhX4nCmRUVZd29HbuJ0w9dlgJ+8ErMfk
         cF72NXWRJ5JoxWMY86nRSwwQyenIjSYWieWA71Co4LRt2N6wLFiRZejdV1eA93F+gSpg
         c3U/RXfxlgVpz29Zk4Bp68lJICc0/GCzW6bGwPyML7LRbhdrxfemcfLYaQxUjrI8roA+
         dwtD3p53T2AGTrmAXDVXTiI/AiZCHkt9LkJ8JFENpvDA4K7zEZAlMyIlXXs7NmmZ1U1p
         17cA==
X-Gm-Message-State: AB4q+uE2EYfMsrfrKuXCQgpNwtTxH8Dp1pgIQxLMi4DF6nQkKCEHIH9L
	m3GtmQ+Ypmh6xPKFuy9aBDBkikaPBxegxcxVbagGJPbOO1VWPikV8ump0A8q2RFQfxw=
X-Gm-Gg: AZFdTZcZxLV2+Ji8nuxvaSca1gka/lYUW5bVyVbDi/d4/ASXJmieTENpT83F7cbUTcn
	LoAddTzC/7yMLgEcO8rf1yffSmHY4xilHUWV6BeZj+6xJWFh/n3XmJ2D5eUjJ+GCa7f/R3sD3Lg
	71FLqvm2tjNNZn1OmFdB+c6E1YSHe9YnhFYbo35xJnth2GTT1HwO1/i7FAGxZiXdwlfjaPPdeSx
	FSXdnSXzvcjmQwIebOvF976xbw+m+ZpBe0eDUAXB/HZlo0ASN89fch0/GRysMj2xGotOOq/0Y6k
	teOs+hZmcO0ZbC7ls6AfvQU8yEucDAPQAmLHOH39Rg6ypdWwpISiKbW5cYFReoM03tgrf6gDLfW
	cwvOt+YvDBUW1MdCNpyNVXtI43hLLABg0ugsdDL92N/1viGpU76bFMJX5ZZxvIIeQi2CnmuTweY
	GHvpaTN3JZg6bwgNBDd+y8p9Rn7xKt3Ki0ADVYSadiQBEapCqt7QEBq4CyUIEr0lyGHTHC+oB8Z
	TRo2TdnwMjUPekhDb2Zq8e2ZHCXrOq6LlC3iQuUJ0zPNUPBl2nRcZw3HM4LyWRr69rAdYiId87n
	HTIOTQFdxyoMDFgGDG01ULgB4xjXIAidRy8m0dihETfoHSoTxZykvzoziA2rpT7qn84ww897xtF
	INzA9h9weGbbeisFegYs6Q1GndilxDYwhDJZILs3HAydVyEFW+W7vRQn5o2M45qCAOAz9Tnjejm
	+s7KdkWAH4NXnIH3vHNQ8gtsH+WoYA2aKE1O3Bq81e0pfslEKAQHj5ydlXcnPm6av6FjAVsjH/z
	NMdPEq1gy/S+gQ6m2gVrIjoMlTu4ecVXbA5BnXEiODf
X-Received: by 2002:a05:693c:2281:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38b181ec751mr13933222eec.3.1798139646892;
        Thu, 24 Dec 2026 11:14:06 -0800 (PST)
Received: from desktop-murilo ([177.34.164.82])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm52092337c88.7.2026.12.24.11.14.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:14:06 -0800 (PST)
From: Murilo Scolari <murilo.v.scolari@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] Input: xpad - add GameSir Tegenaria Lite support
Date: Thu, 24 Dec 2026 16:13:56 -0300
Message-ID: <20261224191356.165902-1-murilo.v.scolari@gmail.com>
X-Mailer: git-send-email 2.56.1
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

When FLAG_ALWAYS_POLL is set, mirror the XTYPE_XBOX360W lifecycle for the
interrupt IN URB: omit input_dev->open/close callbacks, start polling in
xpad_probe() and xpad_resume(), and stop polling in xpad_disconnect() and
xpad_suspend().

Signed-off-by: Murilo Scolari <murilo.v.scolari@gmail.com>
---
Changes in v2:
- Dropped FLAG_RESET_RESUME / udev->quirks mutation from xpad_probe() per
  Sashiko AI review; USB_QUIRK_RESET_RESUME for 0x3537:0x1093 is submitted
  separately to drivers/usb/core/quirks.c.

 drivers/input/joystick/xpad.c | 27 ++++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 969f6b5..f4b9bf9 100644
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
@@ -799,6 +801,7 @@ struct usb_xpad {
 	time64_t mode_btn_down_ts;
 	bool delay_init;		/* init packets should be delayed */
 	bool delayed_init_done;
+	bool always_poll;		/* keep interrupt IN URB active while bound */
 };
 
 static int xpad_init_input(struct usb_xpad *xpad);
@@ -1972,7 +1975,7 @@ static int xpad_init_input(struct usb_xpad *xpad)
 
 	input_set_drvdata(input_dev, xpad);
 
-	if (xpad->xtype != XTYPE_XBOX360W) {
+	if (xpad->xtype != XTYPE_XBOX360W && !xpad->always_poll) {
 		input_dev->open = xpad_open;
 		input_dev->close = xpad_close;
 	}
@@ -2103,6 +2106,8 @@ static int xpad_probe(struct usb_interface *intf, const struct usb_device_id *id
 	xpad->name = xpad_device[i].name;
 	if (xpad_device[i].flags & FLAG_DELAY_INIT)
 		xpad->delay_init = true;
+	if (xpad_device[i].flags & FLAG_ALWAYS_POLL)
+		xpad->always_poll = true;
 
 	xpad->packet_type = PKT_XB;
 	INIT_WORK(&xpad->work, xpad_presence_work);
@@ -2225,9 +2230,22 @@ static int xpad_probe(struct usb_interface *intf, const struct usb_device_id *id
 		error = xpad_init_input(xpad);
 		if (error)
 			goto err_deinit_output;
+
+		if (xpad->always_poll) {
+			/*
+			 * Some controllers reset their USB stack if the host
+			 * stops polling the interrupt IN endpoint.
+			 */
+			error = xpad_start_input(xpad);
+			if (error)
+				goto err_deinit_input;
+		}
 	}
 	return 0;
 
+err_deinit_input:
+	xpad_deinit_input(xpad);
+	xpad_stop_output(xpad);
 err_deinit_output:
 	xpad_deinit_output(xpad);
 err_free_in_urb:
@@ -2245,6 +2263,8 @@ static void xpad_disconnect(struct usb_interface *intf)
 
 	if (xpad->xtype == XTYPE_XBOX360W)
 		xpad360w_stop_input(xpad);
+	else if (xpad->always_poll)
+		xpad_stop_input(xpad);
 
 	xpad_deinit_input(xpad);
 
@@ -2286,6 +2306,8 @@ static int xpad_suspend(struct usb_interface *intf, pm_message_t message)
 		 */
 		if (auto_poweroff && xpad->pad_present)
 			xpad360w_poweroff_controller(xpad);
+	} else if (xpad->always_poll) {
+		xpad_stop_input(xpad);
 	} else {
 		guard(mutex)(&input->mutex);
 
@@ -2307,6 +2329,9 @@ static int xpad_resume(struct usb_interface *intf)
 	if (xpad->xtype == XTYPE_XBOX360W)
 		return xpad360w_start_input(xpad);
 
+	if (xpad->always_poll)
+		return xpad_start_input(xpad);
+
 	guard(mutex)(&input->mutex);
 
 	if (input_device_enabled(input))
-- 
2.56.1

