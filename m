Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757507;
	b=aRXjckYoTGr03ORUt+/U6hlitscK9z7pmIaHCkMAODLqX6uCS2ztNlz6HGLc4uDh6dok
	 5+tV8+Y/6Xjq8SO4NAAQrvSjPzGWF2njYartWjR/tQAGL6NErJrEzsZkcIXd6ZCjR5pe6
	 M8GlM+NfI3rjqdODI6ZiZ5qsS+FunfgVH+ym2IzoEfY6kDQXLY00vXz842aFGM67X2saH
	 /+jK5rUiCR9abJR/7wzobsNXDDSeUiiiLi49Me04RoNR+kvQg0LI/TuGrhunDZ7FO5QTS
	 weeedVWkaYYe/gHyM7R13ZJlpXxhanX2tSy1M7kaHaYn1/Ae85dzhRbvZNepGxo0HBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757507;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=14T39PYYnujlnI8Qy/kfLdHG2PwzeMSdAAOnVLZE+0Y=;
	b=Iqr+Djr0KkGxEO6OBdKKS1Fwpox4YSPXsRGeNIbM8YA8sGucEXGAhl/A7nzKsW4nMfxn
	 nC6QCkAt11QHNZxsygMkvmaMWvWLNKOQGeqGsSUdA6glwaJBCP0FymcHLKiLPHRjHrO7F
	 QBvFjd2b+m6tUQKpqYNfQ5bka6TxL+0GyfEAulbG3ceqaPVOPoawt/o5MhbgUFo3J0tIb
	 67Eu5AfTJIIcvleRhY89+GscgNHHU+gK5yAo6rNPJaltiuQAk1zpvk9iM6WYTzDUeQGsQ
	 SkNH93hkTLmli3hvAcLx89QbeayWTGo8gvE829TumHwlFlxu/kYNSAVGXQxPNvsPs4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCTE3BGU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B33E606A337;
	Sun, 20 Dec 2026 09:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCTE3BGU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757507;
	b=PqZi2WLplpQHggqL/31v+33h6zauYJR7CGCF0KMgU2rLQ+lwJYHjcJK+y+OezB5lMwuh
	 ERKZywN2L5j6oiJT/jJU49KXl9HutB1abi3J8GBYVkeyFeGk9W0QSSb1DJ70jn2Ilals+
	 J2GqRpys3Q6cpfxNGCelu0cbXWYW6DjaCauKMvAuTp+HmkLdXh7aB5yQAlrDaUwcS8aCX
	 jDb5mNVfu6sfIIBXuxz8UVI0qtroFo1vJpT6tUlS4L8xmiT2/wOWrFQXkYk63QaZoPIu0
	 ZPYKw9fl0ed32vFjIUFM4KYBS0cqU0VVGmoMNhNzMnRdzzqkbEDjZfl28NSZbKAyILQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757507;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=14T39PYYnujlnI8Qy/kfLdHG2PwzeMSdAAOnVLZE+0Y=;
	b=vgYQR7rFwPCcUBBhQUF2dgdvVUik28ucIPjFfkGuGW8wlIsEbXxUWC5ZPOrWPl1ZpPYT
	 p3o0sYPd+Swp3VAGs8+Z23S2XfP/l9p16Fh8Md8zgAcqu2XlWwpt9EbMvem1VEl9PCjY1
	 wEv1ppyGt/L1pcmzOtl7zuKmVvWFveoPsul2vyLK+IDuAd+xSAuofcmEjkeqq12FfSMKU
	 9LGP8RLS6DIAuvmwXAxhxo5K7h+bcvTYYARRB1hz5WZlxNXd8d09K+U9myl/NLhtSUeYP
	 vyumpGiybVxPZlYMkoldd9CTc/3wJN8omlEfB4YqCRcQnj++2bKTDhao030520i2K3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4A7321F000D9;
	Sun, 20 Dec 2026 09:05:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757506;
	bh=14T39PYYnujlnI8Qy/kfLdHG2PwzeMSdAAOnVLZE+0Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bCTE3BGUypIDB5lPfsd4t8J2vuCXwf78aZ/Zy76VgSmL3H5YuvU6Els3yTtZPLSef
	 t690HWsg4I09t0jvLIdOrlyrvh2VgdZVTQvKWG4daDJ/4jQGd6YtrxYXkLllA7qUti
	 7zCvG5rnzguO/coCGKwqQKjDqz1G2fD6oO62CR1NFDHJoBqajqa6bLI6hH0bCjEl3P
	 NSuqI2IzqvUOOehVnwHhyG7t0YaLpjU3bPM0zng3Vhzj0+Fe2tPg4Yt9+LxrTi3zro
	 IpDIfS9zZzuPSRp6l4+rJCEcgPcp2IhOv3LXV3nMphLACV6Wl3sgVIgQApaKw5Y/QV
	 7psTBgSPgGw1A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C697E55BEE;
	Sun, 20 Dec 2026 09:05:05 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 09:05:05 +0000
Subject: [PATCH v3 2/2] Input: tm2-touchkey - add support for
 cypress,zeroflte-touchkey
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
Message-Id: <20261220-input-tm2-touchkey-zeroflte-v3-2-bffffa0a47f3@gmail.com>
References: <20261220-input-tm2-touchkey-zeroflte-v3-0-bffffa0a47f3@gmail.com>
In-Reply-To: <20261220-input-tm2-touchkey-zeroflte-v3-0-bffffa0a47f3@gmail.com>
To: conor+dt@kernel.org, stephan@gerhold.net, krzk+dt@kernel.org, 
 robh@kernel.org, dmitry.torokhov@gmail.com
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757504; l=3922;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=k2Ej9APlXWLbe8E7PKs1kbwlA7ByGfosU/NFdXq3rEM=;
 b=ea+hih5PDmkg4BL9kWLOTZzdoBBIRVU4org8oucytl5KU5VA9htVnaFDu5gE0d/Hx5u9Bz9eO
 KBjPgnoiiW5DTdGePhv8weQpPpI1WB7IhxeV8gp9EJM6f90Y+LLAdj5
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Samsung Galaxy S6 (zeroflte) boards use a Cypress capacitive touchkey
controller that shares the same I2C keycode register (0x03), regulator
power-up sequencing, and keycode mapping as the TM2 touchkey controller,
but encodes events in register 0x03 as a two-bit status field per key:

  0b00 - no event
  0b01 - key pressed
  0b10 - key released

It also does not implement the TM2 I2C LED control protocol.

Decode the two-bit events, ignoring reserved values, and skip LED
registration for this variant. Let the input core filter duplicate
key transitions and release held keys on suspend.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/input/keyboard/tm2-touchkey.c | 53 +++++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/drivers/input/keyboard/tm2-touchkey.c b/drivers/input/keyboard/tm2-touchkey.c
index 2f5ea04..094ce89 100644
--- a/drivers/input/keyboard/tm2-touchkey.c
+++ b/drivers/input/keyboard/tm2-touchkey.c
@@ -33,12 +33,24 @@
 #define TM2_TOUCHKEY_LED_VOLTAGE_MIN	2500000
 #define TM2_TOUCHKEY_LED_VOLTAGE_MAX	3300000
 
+/*
+ * Zeroflte Cypress touchkey register 0x03 uses a 2-bit status field per key:
+ *   0b00: no event
+ *   0b01: key pressed
+ *   0b10: key released
+ */
+#define ZEROFLTE_TOUCHKEY_KEY_MASK	GENMASK(1, 0)
+#define ZEROFLTE_TOUCHKEY_KEY_PRESS	0x1
+#define ZEROFLTE_TOUCHKEY_KEY_RELEASE	0x2
+
 struct touchkey_variant {
 	u8 keycode_reg;
 	u8 base_reg;
 	u8 cmd_led_on;
 	u8 cmd_led_off;
 	bool no_reg;
+	bool no_led;
+	bool bitmask_events;
 	bool fixed_regulator;
 };
 
@@ -82,6 +94,12 @@ static const struct touchkey_variant tc360_touchkey_variant = {
 	.cmd_led_off = TM2_TOUCHKEY_CMD_LED_OFF,
 };
 
+static const struct touchkey_variant zeroflte_touchkey_variant = {
+	.keycode_reg = 0x03,
+	.no_led = true,
+	.bitmask_events = true,
+};
+
 static int tm2_touchkey_led_brightness_set(struct led_classdev *led_dev,
 					    enum led_brightness brightness)
 {
@@ -130,6 +148,30 @@ static void tm2_touchkey_power_disable(void *data)
 			       touchkey->regulators);
 }
 
+static void tm2_touchkey_report_bitmask(struct tm2_touchkey_data *touchkey,
+					u8 data)
+{
+	struct input_dev *input = touchkey->input_dev;
+	bool reported = false;
+	unsigned int state;
+	int i;
+
+	for (i = 0; i < touchkey->num_keycodes; i++) {
+		state = (data >> (2 * i)) & ZEROFLTE_TOUCHKEY_KEY_MASK;
+		if (state != ZEROFLTE_TOUCHKEY_KEY_PRESS &&
+		    state != ZEROFLTE_TOUCHKEY_KEY_RELEASE)
+			continue;
+
+		input_event(input, EV_MSC, MSC_SCAN, i);
+		input_report_key(input, touchkey->keycodes[i],
+				 state == ZEROFLTE_TOUCHKEY_KEY_PRESS);
+		reported = true;
+	}
+
+	if (reported)
+		input_sync(input);
+}
+
 static irqreturn_t tm2_touchkey_irq_handler(int irq, void *devid)
 {
 	struct tm2_touchkey_data *touchkey = devid;
@@ -148,6 +190,11 @@ static irqreturn_t tm2_touchkey_irq_handler(int irq, void *devid)
 		goto out;
 	}
 
+	if (touchkey->variant->bitmask_events) {
+		tm2_touchkey_report_bitmask(touchkey, data);
+		return IRQ_HANDLED;
+	}
+
 	index = (data & TM2_TOUCHKEY_BIT_KEYCODE) - 1;
 	if (index < 0 || index >= touchkey->num_keycodes) {
 		dev_warn(&touchkey->client->dev,
@@ -276,6 +323,9 @@ static int tm2_touchkey_probe(struct i2c_client *client)
 		return error;
 	}
 
+	if (touchkey->variant->no_led)
+		return 0;
+
 	/* led device */
 	touchkey->led_dev.name = TM2_TOUCHKEY_DEV_NAME;
 	touchkey->led_dev.brightness = LED_ON;
@@ -341,6 +391,9 @@ static const struct of_device_id tm2_touchkey_of_match[] = {
 	}, {
 		.compatible = "cypress,aries-touchkey",
 		.data = &aries_touchkey_variant,
+	}, {
+		.compatible = "cypress,zeroflte-touchkey",
+		.data = &zeroflte_touchkey_variant,
 	}, {
 		.compatible = "coreriver,tc360-touchkey",
 		.data = &tc360_touchkey_variant,

-- 
2.56.1


