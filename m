Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798387068;
	b=Frm5caDpYKUfFjaLdYRmpxHD62JFiadcm2ChuRshYkjqiLoZcn4/haoY8/6lNaJZHOTA
	 RhtDKaiSqxMp+y+12G6Erw2SKP7uvGiuO5y2utI5vKuAFvGGWo18HC1LpjlotKA2y62Qb
	 woLmRaHwFslUjRm8xIH7qm9HifpM/EQR2crsfbkBkZNLs/a4cgyF7VrDvH+vmmwfgIaf/
	 vvD9Lqz8krmboR7kz2ycBPlNocsFsJZEZnzZK82yLnVsCoLR0hu0EFBHLcJ6WM6YKDc7E
	 rGdIo0mVuX+Pit2Hg3yF6hWFemIDf2WC7Vjns6wrkTBGKOoPO2ywDdgB09Jg8U7tVzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798387068;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=HvmGCxxh/a4Rsim1kT5ra7p292XMy31dkCR0GRhSuNk=;
	b=t3ZLEZLHPjPpaHylDLCetrDsYfN6VT3+02rAYtI+jKeCnkq36z91mh3tivD/Zy1yjJN8
	 js7bXu1D1AOuuDfeUXrCG+fbpqDpZZ4zCvBpZ4ph1WH+WCPJhx15O9MPnX6jMAu9OBbeK
	 NAVcd6ou6L9s+OBnHokZTibg6w5GurtciZvLCxHv8T3NBNi41kXd5L77DNMZqqpHW7hQ3
	 HVcFHzC4Q3nFF746H0d5QHDITojwUt/u/2ryKKBn9Ce1PITtYQJNRJKx8guiWJgZZ8n/d
	 ZZmPaSx+VXONDsqeK7n4CxJm1YXGa1ceylrky6scUQBRxY3bcC479PGOVSV7WLsesMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ac8o8WIX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 573B2606A336;
	Sun, 27 Dec 2026 15:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ac8o8WIX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798387068;
	b=pexndEqKeRcFmF7qTTYL/skNrr/0tJeg0ljAtf0DKoEH2YIuUDdnxDlT1OX//Oy+XlA8
	 XM5JT4nAgCqLjc6MUPFDyk2ONL55LsqJyltbQeNSFmWKz5PCQ5vKotacP2TZMCxRFIhex
	 6Hlyje57FbaaRhUtp7iCy32HepfJuvDwR2zlTBiwuVG9OK+giq/coGx/LRuJcR38/cZ+1
	 leqhCjQdmwl9tBNFc+2xTuBbokySWNA48gmDalwUNqG+62gPd5KM3ZqWM/uw4OJ+QXpLY
	 LyEEkdPtV0VbBEeVqkQ5gILIp7G6BYZQRkTKPYmkgRb1AHa5qqWYoZlfhrLvRfRA8HQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798387068;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=HvmGCxxh/a4Rsim1kT5ra7p292XMy31dkCR0GRhSuNk=;
	b=hYgGYtLlXZegPGPJfP6Pl7JcSbPlx1Aa7lDqH/Ipww5YCR4RMIKDMbpbZaZElv70CMdY
	 z/sVSbYJR4gRU0LYjvnu8G8WihevAtmKP8dg3Lq4Y/9nGkTCyppjlL6d56JjmyXCJFEpz
	 iYqFqPzOcqeQOUmOJ9SrF4zNB4H6EGALzku+tKipIawm8Benm2+GVaayf1K5FYIcMH2bz
	 q0V5cWIUazcboNgoDIqQpemYc0MzE9akCu6IB7T/Z3okQ9TGHr68HYMTlmxCve/1dCDxA
	 nRU26Lw0IYaT7UkUAfNyG/SBjWVv/A+UbipB7ovFJjjQFr/a6ezLFyJSga5ZiiQYn0A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9BFE11F000DD;
	Sun, 27 Dec 2026 15:57:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798387068;
	bh=HvmGCxxh/a4Rsim1kT5ra7p292XMy31dkCR0GRhSuNk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ac8o8WIXglZzq+17qSf7XggBinSesEIgbpi/VL/VBEWhXNxttPeq2B508uwY0y5b/
	 Jl6jSRBGRQMKaT9sKZCf0BQBlnvKDd7cBGUtzvI1vZXuMNxO8yh4X5FBjMaczKSZjn
	 zeaq+DlCEL3KaCh4TTO1Wwl/SY/SngF7EK6J6xZm0UbNYyEGh5DxM06D+rja89aLr0
	 ZA4k6Ug8Kl9/x+hAYX9vy0zcAYxds8KK2/gFiXiszgcKtABEBjZEmZml8bPPDuxGlX
	 5l2HpQLEIwS/3Wjj1F+0SgubOnZHRGqUQfkP9awQPupGL9zJIqLG6pAGpAp/LVB7g2
	 cI3q6ITKdtM2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2BF3D5813B;
	Sun, 27 Dec 2026 15:57:47 +0000 (UTC)
From: Jesse Guo via B4 Relay <devnull+jesseguocn.qq.com@kernel.org>
Date: Sun, 27 Dec 2026 23:57:44 +0800
Subject: [PATCH 3/3] Input: xpad - keep the Beitong BTP-KP20 in XInput mode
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-xpad-kp20-v1-3-25261902da5a@outlook.com>
References: <20261227-xpad-kp20-v1-0-25261902da5a@outlook.com>
In-Reply-To: <20261227-xpad-kp20-v1-0-25261902da5a@outlook.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Jesse Guo <JesseGuoTech@outlook.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3827; i=jesseguocn@qq.com;
 h=from:subject:message-id;
 bh=YnHc3fj5l/vG9IEXOcOQaHQgi2lZBdfH37b50uUbPFk=;
 b=owEBbQKS/ZANAwAKAdI5FmzbxivyAcsmYgBrMTV48+XC/ZVWB/0eltM1lvTppPyCcEzK1IP2c
 nmuSz6587SJAjMEAAEKAB0WIQQC4Tk8UXS6Y0KWYg3SORZs28Yr8gUCazE1eAAKCRDSORZs28Yr
 8i1kD/958i68CvR18NZHs5JZkp+jlWGrnGGkpOGMB/ogomEydUtjXewvNI+Ic8/VSBfxXYnm6P5
 XLCjrQByQ8bSOL9J4t46U4zIx3WZKGn9n66ucOLwevGymw1fdm3Zj4KL+a+5z12RqAbqrrSoHKX
 RkTZBrS6dJ5GEJI7nHpQSjJwcSqsuAGbTKUnoLGYtWk80iFvWpcOdX3a6TvnCqUVIFnY5AL9LoY
 iq7GVswNqYeNF1pW+ewoavqcKh6l7mARx5NAeV3bk3jkpSdENUnvUy4RyYWxwKWGEACcgBUUsmB
 KzLSUIpyIVRfMQSp2ud6NV/AnP/rneqzO63KDSz/G4BYhfglkdIeUo0igGckqacZq8g0BO71/as
 PsYq4J67FgAPR38iCOaaws0yjvZ5OqqAikZIza1rztfzwtCUN+oWIrTIPYrDfhDgSpwNnKhPiuv
 hk0KgLYxYzVL4oy5tsW95nHANXxib6mT3nErr4H7vDQ+BEgqPE1UFe9aMg3yBKT8GhYH+EX7vFZ
 nlmUDavaFZJTQEidrerBmnl5u1weGgQu0jWqnSWFUDHymPBzDMxrr7YGI6eNrKyIRoJd20xoazH
 OU+tO+jEuu6Y003XGLHQ+dNuXL1i/BDT1zvt89tL2twEDes+tZHu2fr6prW6uC6RJ53SOHKcu7p
 WT/AKvJ2UQyKZ/A==
X-Developer-Key: i=jesseguocn@qq.com; a=openpgp;
 fpr=99FD0EC891CAE80A011478EB24068CA03442C4B1
X-Endpoint-Received: by B4 Relay for jesseguocn@qq.com/default with
 auth_id=2015
X-Original-From: Jesse Guo <jesseguocn@qq.com>
Reply-To: jesseguocn@qq.com

From: Jesse Guo <JesseGuoTech@outlook.com>

The Beitong BTP-KP20 disconnects approximately one second
after enumerating in XInput mode both over USB wired mode
(20bc:5126) and via 2.4G wireless receiver (20bc:5128).
It retries once, then falls back to Nintendo Switch
mode (057e:2009).

Testing all Xbox 360 LED commands on the receiver showed that
only the steady player one LED command (01 03 06) keeps it
in XInput mode. The default blink-then-on player LED command
does not suffice. The command also proved to be effective
in wired mode.

Introduce FLAG_KP20_INIT and send the required command as soon as
the output URB is ready during probe. Use the command slot
(XPAD_OUT_CMD_IDX) to prevent subsequent LED updates from overwriting
a pending initialization packet. This also preserves normal player
identification and allows initialization regardless of
CONFIG_JOYSTICK_XPAD_LEDS.

Also move xpad_stop_output() into the shared err_deinit_output path so
any active output URB is stopped before freeing output resources if
later probe steps fail. All paths reaching this label have called
xpad_init_output().

Signed-off-by: Jesse Guo <JesseGuoTech@outlook.com>
---
 drivers/input/joystick/xpad.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 753b4fba7e2f..045177ad024d 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -72,6 +72,7 @@
 #define PKT_XBE2_FW_5_11    4
 
 #define FLAG_DELAY_INIT BIT(0)
+#define FLAG_KP20_INIT BIT(1)
 
 static bool dpad_to_buttons;
 module_param(dpad_to_buttons, bool, S_IRUGO);
@@ -343,6 +344,8 @@ static const struct xpad_device {
 	{ 0x1bad, 0xfd00, "Razer Onza TE", 0, XTYPE_XBOX360 },
 	{ 0x1bad, 0xfd01, "Razer Onza", 0, XTYPE_XBOX360 },
 	{ 0x1ee9, 0x1590, "ZOTAC Gaming Zone", 0, XTYPE_XBOX360 },
+	{ 0x20bc, 0x5126, "BEITONG BTP-KP20", 0, XTYPE_XBOX360, FLAG_KP20_INIT }, /* wired */
+	{ 0x20bc, 0x5128, "BEITONG BTP-KP20", 0, XTYPE_XBOX360, FLAG_KP20_INIT }, /* receiver */
 	{ 0x20bc, 0x5134, "BETOP BTP-KP50B Xinput Dongle", 0, XTYPE_XBOX360 },
 	{ 0x20bc, 0x514a, "BETOP BTP-KP50C Xinput Dongle", 0, XTYPE_XBOX360 },
 	{ 0x20d6, 0x2001, "BDA Xbox Series X Wired Controller", 0, XTYPE_XBOXONE },
@@ -1486,6 +1489,13 @@ static int xpad_send_command(struct usb_xpad *xpad, const u8 *data, size_t len)
 	return xpad_try_sending_next_out_packet(xpad);
 }
 
+static int xpad_kp20_init(struct usb_xpad *xpad)
+{
+	static const u8 led_p1[] = { 0x01, 0x03, 0x06 };
+
+	return xpad_send_command(xpad, led_p1, sizeof(led_p1));
+}
+
 static int xpad_inquiry_pad_presence(struct usb_xpad *xpad)
 {
 	static const u8 inquiry[12] = { 0x08, 0x00, 0x0f, 0xc0 };
@@ -2140,6 +2150,16 @@ static int xpad_probe(struct usb_interface *intf, const struct usb_device_id *id
 	if (error)
 		goto err_free_in_urb;
 
+	/*
+	 * The KP20 needs the steady P1 LED on command to stay
+	 * in XInput mode. Send it as soon as output is ready.
+	 */
+	if (xpad->flags & FLAG_KP20_INIT) {
+		error = xpad_kp20_init(xpad);
+		if (error)
+			goto err_deinit_output;
+	}
+
 	usb_fill_int_urb(xpad->irq_in, udev,
 			 usb_rcvintpipe(udev, ep_irq_in->bEndpointAddress),
 			 xpad->idata, XPAD_PKT_LEN, xpad_irq_in,
@@ -2192,7 +2212,6 @@ static int xpad_probe(struct usb_interface *intf, const struct usb_device_id *id
 		error = xpad360w_start_input(xpad);
 		if (error) {
 			xpad_deinit_input(xpad);
-			xpad_stop_output(xpad);
 			goto err_deinit_output;
 		}
 		/*
@@ -2211,6 +2230,7 @@ static int xpad_probe(struct usb_interface *intf, const struct usb_device_id *id
 	return 0;
 
 err_deinit_output:
+	xpad_stop_output(xpad);
 	xpad_deinit_output(xpad);
 err_free_in_urb:
 	usb_free_urb(xpad->irq_in);

-- 
2.98.0


