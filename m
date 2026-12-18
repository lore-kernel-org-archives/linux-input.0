Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797607348;
	b=U76NZZJ3rA6RhNwfR9++LCX5saxz6T54UwrvOPKE3VQ3tOHwkosujZkEIvwtHfp63xp/
	 72sQCRlt41RcXub/pLTALZDcYoLcrug1k+w8zfLXesS0b/ox559WsA51cWXfec2s9Lxmp
	 a/M8gegqKvrnq9C7RSSWQfRf0j492baK2CNOY2VD0hk/ogg1LEKs4kYTKvCynUc4lh5Sv
	 SmI3u/bv+40umiIE/prj4Mgyd9VJ97ukxGcoRYU/Jcy7MxNXuvW0czdJMfX5EWc7CnDhA
	 BPAfLUoB54/zpz1UWMI0/e9MBQojDbKSSI4eFGuUMCVPmQFPwAKepHIozyC5GKklCWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607348;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IiyqsmkOoFEWxt7+JLijSIQXfVSFI5a/FE+7b7iYHoE=;
	b=k0q7eb+sO7y8AGgLhitgO/PaFOHR2jqSoxD5DIhz2ALPwOXYmYWfTcN8OWTrbkXAbRCG
	 Vp2XDMlutSIMu2NBVycbM8mMfIQ0lXmR6uY3t550/+aUkqICCvY6KPvWqY19fZ2Cm+Kxu
	 ySUbQ9Rlt9ygvJbCGLHDDY3H0rtII3dz3WyXSvNZ5pFKc39QM5dxqZL25Z6hdZHr/1DCt
	 GecD73Q9p3iC/byQBb15+jLEhAEOofqpliMVqiimcw4WY+sfdj0cel+GrPerW2C105nyw
	 R1Tm89y3CwpPE7jcVwGBkWk15PaXQR8LjMyO0NP057/Uj3rlCt3qWR+WZzWjy7jSzzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KesSodPr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8258606A32D;
	Fri, 18 Dec 2026 15:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KesSodPr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797607348;
	b=ujTcu2oJjWkG4k5Q78E+mM2L9ELDJP827fZtG86XQn02po51MR/3aJqshpRfMwPpmfZ8
	 2MiXkznlT1mA5JM26dxOONoPQkwXHP0pn1O5frDSo4b9naQuKX2KMyHRszfxm2+7gsmCX
	 P63Qg24/xQqZDVPDCZhTRAkAF5ItHA2WgCeGOv0CZ5pQ0kpfrv+Hq/tkOorIA8ODe8jXE
	 vpP9gk1eUgrdtq3+PfoUcfrVft+E1AcnN/ryGopOv4BQrIxu1B1J0AZC2uPqJXBIM3lTD
	 frRpNRAcYuqaukA8wdnAl7F956/8ocv9akk8chtrl9nbk2Nm2CDOalyr/enWNN7AQwg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797607348;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IiyqsmkOoFEWxt7+JLijSIQXfVSFI5a/FE+7b7iYHoE=;
	b=u7IbEPUyiiW4co/hrJMGHQBDCy0n4aJIpViv5JBJ0pbnT9+N0v1q9UrC4h03hTYfKXHM
	 Lp7GnTp/0gMGohpovE025RKqDwyr5Sc9+MmZNB19qgakTWl+M7AAomsrfDkQF/VKWP+MB
	 13sI2u+MP8oD6FyB3x7X+Jcrp0OTTDLZFZHK1IoETwfSssX9KS+y8zzb4aDyzMfYgd7m3
	 VwnK30CEEc6KbpGsAO/X4btwrV2XItAIIbjU4KErphipxRn/xIBBBFLynpVyMrL0WDcKR
	 eKqgJA8Vjr5baZLLj4b2boEB/B3yjl9powCrGaG2BVueYym2thvLAi75rELNQv9AJTg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 315261F000DE;
	Fri, 18 Dec 2026 15:22:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607348;
	bh=IiyqsmkOoFEWxt7+JLijSIQXfVSFI5a/FE+7b7iYHoE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KesSodPrVTVbiQXUq1J59yjKsNvYNrIxHLCSeUUZ2m32w2+2Evzko59BSSeWjpedy
	 /hGeNh3/Aip6npVniDfbH5DHSe7UK+u1wGba79M6uKwy7sq7UW766c6px6M4r9gCIs
	 U2lOUJGpRALg+LA6GCpFusZnPIgjM7ZZbRzeQ/vGWeEfJaVGKwTzEUo+0tLIbRjAiv
	 rRWZcBfPGmTXBNeJlI5MtQqh0bYU6N0gjv1Lg6+RycvGLldPL+K4dnPuuenZsXtEdA
	 3ahP0pczU4wGCJVK+Zf6ajQ2xSSmWJMNM2SC2FjZ1G9PwWGxUPwXTwfkJrG/hz+Hj7
	 NwFxyR9GvWhOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AF6B355399;
	Fri, 18 Dec 2026 15:22:27 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 15:22:27 +0000
Subject: [PATCH 2/2] Input: tm2-touchkey - add support for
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
Message-Id: <20261218-input-tm2-touchkey-zeroflte-v1-2-b3bba093bcc6@gmail.com>
References: <20261218-input-tm2-touchkey-zeroflte-v1-0-b3bba093bcc6@gmail.com>
In-Reply-To: <20261218-input-tm2-touchkey-zeroflte-v1-0-b3bba093bcc6@gmail.com>
To: dmitry.torokhov@gmail.com, conor+dt@kernel.org, stephan@gerhold.net, 
 robh@kernel.org, krzk+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-input@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797607345; l=4880;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=zzMhoCbxP47u7dAQb3/eGc6DFICVgAWe6L2/utuXEBo=;
 b=2M7/6KnY63+EtkbH62+bLFibKtNhGFRxiaVG/acIxhTudgNFtC9sPKv7eiFV2QKCKbD39fx9I
 qS1lma9aBKzC4Xjij4W7P30DPTHQUBj+7doKjAycAQnrmxiGuvvgryz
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

Extend struct touchkey_variant with bitmask_events and no_led flags,
track per-key pressed state (releasing any held keys on suspend), and
add the "cypress,zeroflte-touchkey" match entry.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/input/keyboard/tm2-touchkey.c | 70 ++++++++++++++++++++++++++++++++++-
 1 file changed, 69 insertions(+), 1 deletion(-)

diff --git a/drivers/input/keyboard/tm2-touchkey.c b/drivers/input/keyboard/tm2-touchkey.c
index 2f5ea04..560dde4 100644
--- a/drivers/input/keyboard/tm2-touchkey.c
+++ b/drivers/input/keyboard/tm2-touchkey.c
@@ -32,6 +32,16 @@
 #define TM2_TOUCHKEY_BIT_KEYCODE	GENMASK(2, 0)
 #define TM2_TOUCHKEY_LED_VOLTAGE_MIN	2500000
 #define TM2_TOUCHKEY_LED_VOLTAGE_MAX	3300000
+#define TM2_TOUCHKEY_MAX_KEYS		4
+
+/*
+ * Zeroflte Cypress touchkey register 0x03 uses a 2-bit status field per key:
+ *   0b00: no event
+ *   0b01: key pressed
+ *   0b10: key released
+ */
+#define ZEROFLTE_TOUCHKEY_KEY_MASK	GENMASK(1, 0)
+#define ZEROFLTE_TOUCHKEY_KEY_PRESS	BIT(0)
 
 struct touchkey_variant {
 	u8 keycode_reg;
@@ -39,6 +49,8 @@ struct touchkey_variant {
 	u8 cmd_led_on;
 	u8 cmd_led_off;
 	bool no_reg;
+	bool no_led;
+	bool bitmask_events;
 	bool fixed_regulator;
 };
 
@@ -49,7 +61,8 @@ struct tm2_touchkey_data {
 	struct regulator *vdd;
 	struct regulator_bulk_data regulators[3];
 	const struct touchkey_variant *variant;
-	u32 keycodes[4];
+	u32 keycodes[TM2_TOUCHKEY_MAX_KEYS];
+	bool pressed[TM2_TOUCHKEY_MAX_KEYS];
 	int num_keycodes;
 };
 
@@ -82,6 +95,12 @@ static const struct touchkey_variant tc360_touchkey_variant = {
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
@@ -130,6 +149,31 @@ static void tm2_touchkey_power_disable(void *data)
 			       touchkey->regulators);
 }
 
+static void tm2_touchkey_report_bitmask(struct tm2_touchkey_data *touchkey,
+					int data)
+{
+	unsigned int state;
+	bool press;
+	int i;
+
+	for (i = 0; i < touchkey->num_keycodes; i++) {
+		state = (data >> (2 * i)) & ZEROFLTE_TOUCHKEY_KEY_MASK;
+		if (!state)
+			continue;
+
+		press = state & ZEROFLTE_TOUCHKEY_KEY_PRESS;
+		if (press == touchkey->pressed[i])
+			continue;
+
+		touchkey->pressed[i] = press;
+		input_event(touchkey->input_dev, EV_MSC, MSC_SCAN, i);
+		input_report_key(touchkey->input_dev, touchkey->keycodes[i],
+				 press);
+	}
+
+	input_sync(touchkey->input_dev);
+}
+
 static irqreturn_t tm2_touchkey_irq_handler(int irq, void *devid)
 {
 	struct tm2_touchkey_data *touchkey = devid;
@@ -148,6 +192,11 @@ static irqreturn_t tm2_touchkey_irq_handler(int irq, void *devid)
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
@@ -276,6 +325,9 @@ static int tm2_touchkey_probe(struct i2c_client *client)
 		return error;
 	}
 
+	if (touchkey->variant->no_led)
+		return 0;
+
 	/* led device */
 	touchkey->led_dev.name = TM2_TOUCHKEY_DEV_NAME;
 	touchkey->led_dev.brightness = LED_ON;
@@ -300,8 +352,21 @@ static int tm2_touchkey_suspend(struct device *dev)
 {
 	struct i2c_client *client = to_i2c_client(dev);
 	struct tm2_touchkey_data *touchkey = i2c_get_clientdata(client);
+	int i;
 
 	disable_irq(client->irq);
+
+	if (touchkey->variant->bitmask_events) {
+		for (i = 0; i < touchkey->num_keycodes; i++) {
+			if (!touchkey->pressed[i])
+				continue;
+			touchkey->pressed[i] = false;
+			input_report_key(touchkey->input_dev,
+					 touchkey->keycodes[i], 0);
+		}
+		input_sync(touchkey->input_dev);
+	}
+
 	tm2_touchkey_power_disable(touchkey);
 
 	return 0;
@@ -341,6 +406,9 @@ static const struct of_device_id tm2_touchkey_of_match[] = {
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


