Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798601211;
	b=Ts24WyL6FUpFPim9LwXbJWAzxhYt1h/Q9YjwTx6M/OkfK+ScxGMYscrUG6wsszj3rmOc
	 yi00vvQaHyjCSoTvlW8vQfEmz83Ry+Dhpd6JP77BWBkfiCv49BP9uFPyv1MEH7vbNc0bi
	 4MrQ7PgyrXuw7LO/Mc0qQxN9CCMCQTynrb3NyZzlQ03aUDuZwEnRKoCI4bJJ1RwmYuNEd
	 Pbe7Z0sQBhJp/ojSt4XvaSxv5ZjXAlBcB9nkDsRhZM9R7fDI9Zd0FYNVFG7Uz+GfrP56r
	 RZ1PygxdKieWiVKSWwwyvh3EjX5U5KYqk1q6io2qXHppfYo5eo+fk89pTIbf/vNH2aA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798601211;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Zbs8fiBlCdFxNm0HSkqPNnvU2tROQoGVNzk7I7GmHo8=;
	b=ItGtMDGPI5wKyaqyLwRYAMLJVM8xee7Jq6J6TOVp4noub6fIbaM3VvL1wdnHY2SeQ0WH
	 gE0pbPmoP8g7wLuH5ACoTyDX2BEvBvVQz8mDRlC72ioMxieYibIgJ7HwgH7vb+O0vAxuG
	 CixhQMk9VGzU6i1koFpv4kam8B0mqfK7WFvV0XAkcrYJ3mCVuDe+cYq66kFzOM+Rw0o6R
	 3g7M0Il2FF4uj7MIiOP+E2ARn5BhyVkzynVsuNW3heWAFJ3Kz9DHw4e5g8h2p5DLt450U
	 vFbGG/XQuwkioJf1eWBGEZXNglTtpDC0p2sWAonxC09T4J/1ZlJDrK5JhhTSV960QvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+4uvvzb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB567606A688;
	Wed, 30 Dec 2026 03:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+4uvvzb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798601211;
	b=MkRe46nO3jylJ5j6QtcpqGsl2M1IlmGkdwvgFQOZgJVyQA3G6oR3U3OUNHErSV2QAFFx
	 83gmS7fZK4MGURP/qq6DyHSAUWF+6sLHcRPqt5MQ+sUsmRatT80xwQvadVX0dL9NHGIiG
	 a4h8tt4/SFR7RsAIprEYZwhtyHjkPpVXxCPEayMHa8BsDI2PpI2ot4evmtKAKioXMf1HW
	 AZ1o68U3k7dU834Kuw+L8K1BTOgiBIOzruDmdqKsNcomHS9ercVJNoIh03Lg3h38PGUkE
	 4g4amPLC5Usu1s6tqAjJloP4ad+pqUGNXsVq6f8DyV5xvVNlvlpKr+TG9Ok8lqEORQQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798601211;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Zbs8fiBlCdFxNm0HSkqPNnvU2tROQoGVNzk7I7GmHo8=;
	b=giTtnXWaZz5QWpZTVwWjUUNMcwAkW8Ai91WzxQuJqKRlYDUgoWzzb9N2OzXe5fIvxwm8
	 fl5tmKISg21+M3hAVsedRM46A+Zk8bT/pFK2kOObCTpPcO7ts2N7LYONp3cQVGhTFTWZR
	 Z3AZ9Nfacububbfr4JwJLpjUL9gYkjeg0qQsUJRtsFHsmL7wAfmSUMevbGPpipQuHDs7G
	 NEdv92jPjiaPbsMxi6W99mtzIDME0MhqZzVuQO0uPlKLV4bv19UUyYO16WJa6fzxKTv1a
	 AzonLyQ3Fg4F+xxt541VwK0xN+pbBSe75yAebhrPhj7KiQZsvn6hVEo7roWBjF3tnfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6FEBA1F000DB;
	Wed, 30 Dec 2026 03:26:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798601211;
	bh=Zbs8fiBlCdFxNm0HSkqPNnvU2tROQoGVNzk7I7GmHo8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=K+4uvvzbJTiCn92k021y35gt9NzD/YZlqOKGZsUnW8qwj5PpVckev6LlpWFFiIvKa
	 syGw1Uuha7NGhdR/3AuSMDW2K9Pxwvf3/0KNZ1YN2on5DSE32DRQEzR074X2apRaF2
	 gNPu/xMoqAxVEGVl6eSEIeZjE1r/Nd7BXR0tj0FABPB+F8WdSxOKmnruq6MKqFL4AE
	 kyj54c/379VLHx6rIRENAyRNFFy4M80u1VTtjDP4XukKOFS1M0DBtZHA3yiK7JZpyy
	 TTrYK9nFYqQPLBqrN2bnf/up29RicuFszzQ9+PTrHc6kwDLirwbiq9JMyxSLREPK/E
	 Jcmx9dU+ugGMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F01E7589A5;
	Wed, 30 Dec 2026 03:26:49 +0000 (UTC)
From: Harpreet Saini via B4 Relay <devnull+sainiharpreet29.yahoo.com@kernel.org>
Date: Tue, 29 Dec 2026 22:26:38 -0500
Subject: [PATCH v7 2/2] input: misc: Add PixArt PAJ7620 gesture sensor
 driver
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
Message-Id: <20261229-paj7620-v7-2-346b8d6e3b83@yahoo.com>
References: <20261229-paj7620-v7-0-346b8d6e3b83@yahoo.com>
In-Reply-To: <20261229-paj7620-v7-0-346b8d6e3b83@yahoo.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Harpreet Saini <sainiharpreet29@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798601209; l=12136;
 i=sainiharpreet29@yahoo.com; s=20260427; h=from:subject:message-id;
 bh=t5K2QxZjagcV8UYPsyMlwMvoZw8RhPHZFQvcmoRwdAY=;
 b=Eydq/CY+iF7Vdiymm1eK/asbvVp7BEtBxNvgH3wcO3UxOtzmlSjkKmrLyjR1c/96NFVqYEPxL
 dLpSUw+svppCtSMEh1vXY4Cg2if3txHHKu9ogKNmSwhGWM15KqPZUxp
X-Developer-Key: i=sainiharpreet29@yahoo.com; a=ed25519;
 pk=xht+vKyGRLShWSTBYoH2qBaDzKUL90zr77TVwj1ra9s=
X-Endpoint-Received: by B4 Relay for sainiharpreet29@yahoo.com/20260427
 with auth_id=754
X-Original-From: Harpreet Saini <sainiharpreet29@yahoo.com>
Reply-To: sainiharpreet29@yahoo.com
Content-Transfer-Encoding: 7bit

From: Harpreet Saini <sainiharpreet29@yahoo.com>

This driver adds support for the PixArt PAJ7620 gesture sensor.
It implements hand gesture recognition (up, down, left, right,
etc.) and reports them as standard input key events. The driver
includes power management support via Runtime PM.

Signed-off-by: Harpreet Saini <sainiharpreet29@yahoo.com>
---
 drivers/input/misc/Kconfig   |  12 ++
 drivers/input/misc/Makefile  |   1 +
 drivers/input/misc/paj7620.c | 333 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 346 insertions(+)

diff --git a/drivers/input/misc/Kconfig b/drivers/input/misc/Kconfig
index 94a753fcb64f..de4206c297f2 100644
--- a/drivers/input/misc/Kconfig
+++ b/drivers/input/misc/Kconfig
@@ -453,6 +453,18 @@ config INPUT_KXTJ9
 	  To compile this driver as a module, choose M here: the module will
 	  be called kxtj9.
 
+config INPUT_PAJ7620
+	tristate "PixArt PAJ7620 Gesture Sensor"
+	depends on I2C
+	select REGMAP_I2C
+	help
+	  Say Y here if you want to support the PixArt PAJ7620 gesture
+	  sensor. This sensor supports 9 hand gestures and communicates
+	  over the I2C bus.
+
+	  To compile this driver as a module, choose M here: the
+	  module will be called paj7620.
+
 config INPUT_POWERMATE
 	tristate "Griffin PowerMate and Contour Jog support"
 	depends on USB_ARCH_HAS_HCD
diff --git a/drivers/input/misc/Makefile b/drivers/input/misc/Makefile
index 415fc4e2918b..964e4835ada7 100644
--- a/drivers/input/misc/Makefile
+++ b/drivers/input/misc/Makefile
@@ -59,6 +59,7 @@ obj-$(CONFIG_INPUT_MAX8925_ONKEY)	+= max8925_onkey.o
 obj-$(CONFIG_INPUT_MAX8997_HAPTIC)	+= max8997_haptic.o
 obj-$(CONFIG_INPUT_MC13783_PWRBUTTON)	+= mc13783-pwrbutton.o
 obj-$(CONFIG_INPUT_MMA8450)		+= mma8450.o
+obj-$(CONFIG_INPUT_PAJ7620) 		+= paj7620.o
 obj-$(CONFIG_INPUT_PALMAS_PWRBUTTON)	+= palmas-pwrbutton.o
 obj-$(CONFIG_INPUT_PCAP)		+= pcap_keys.o
 obj-$(CONFIG_INPUT_PCF8574)		+= pcf8574_keypad.o
diff --git a/drivers/input/misc/paj7620.c b/drivers/input/misc/paj7620.c
new file mode 100644
index 000000000000..ca48ffc11a23
--- /dev/null
+++ b/drivers/input/misc/paj7620.c
@@ -0,0 +1,333 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * PixArt PAJ7620 Gesture Sensor - Input driver
+ *
+ * Copyright (C) 2026 Harpreet Saini <sainiharpreet29@yahoo.com>
+ */
+
+#include <linux/delay.h>
+#include <linux/i2c.h>
+#include <linux/input.h>
+#include <linux/interrupt.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/pm_runtime.h>
+#include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
+
+/* Registers */
+#define PAJ7620_REG_PART_ID_L		0x00
+#define PAJ7620_PART_ID_L_VAL		0x20
+#define PAJ7620_REG_GES_RESULT1		0x43
+#define PAJ7620_REG_GES_RESULT2		0x44
+#define PAJ7620_REG_SLEEP_BANK0		0x65
+#define PAJ7620_REG_SLEEP_BANK1		0x05
+#define PAJ7620_REG_BANK_SEL		0xEF
+
+#define PAJ_MAX_GESTURES		9
+
+struct paj7620_data {
+	struct i2c_client *client;
+	struct regmap *regmap;
+	struct input_dev *idev;
+	struct regulator_bulk_data supplies[3];
+	struct mutex lock; /* Protects register bank switching */
+	u32 keymap[PAJ_MAX_GESTURES];
+};
+
+static const u32 paj7620_default_keymap[PAJ_MAX_GESTURES] = {
+	KEY_UP,
+	KEY_DOWN,
+	KEY_LEFT,
+	KEY_RIGHT,
+	KEY_ENTER,
+	KEY_BACK,
+	KEY_NEXT,
+	KEY_PREVIOUS,
+	KEY_MENU,
+};
+
+/*
+ * Register sequences required to initialize the sensor's
+ * internal DSP and gesture engine, derived from vendor reference code.
+ */
+static const struct reg_sequence init_register[] = {
+	{ 0xEF, 0x00 }, { 0x37, 0x07 }, { 0x38, 0x17 }, { 0x39, 0x06 },
+	{ 0x41, 0x00 }, { 0x42, 0x00 }, { 0x46, 0x2D }, { 0x47, 0x0F },
+	{ 0x48, 0x3C }, { 0x49, 0x00 }, { 0x4A, 0x1E }, { 0x4C, 0x20 },
+	{ 0x51, 0x10 }, { 0x5E, 0x10 }, { 0x60, 0x27 }, { 0x80, 0x42 },
+	{ 0x81, 0x44 }, { 0x82, 0x04 }, { 0x8B, 0x01 }, { 0x90, 0x06 },
+	{ 0x95, 0x0A }, { 0x96, 0x0C }, { 0x97, 0x05 }, { 0x9A, 0x14 },
+	{ 0x9C, 0x3F }, { 0xA5, 0x19 }, { 0xCC, 0x19 }, { 0xCD, 0x0B },
+	{ 0xCE, 0x13 }, { 0xCF, 0x64 }, { 0xD0, 0x21 }, { 0xEF, 0x01 },
+	{ 0x02, 0x0F }, { 0x03, 0x10 }, { 0x04, 0x02 }, { 0x25, 0x01 },
+	{ 0x27, 0x39 }, { 0x28, 0x7F }, { 0x29, 0x08 }, { 0x3E, 0xFF },
+	{ 0x5E, 0x3D }, { 0x65, 0x96 }, { 0x67, 0x97 }, { 0x69, 0xCD },
+	{ 0x6A, 0x01 }, { 0x6D, 0x2C }, { 0x6E, 0x01 }, { 0x72, 0x01 },
+	{ 0x73, 0x35 }, { 0x74, 0x00 }, { 0x77, 0x01 },
+};
+
+static const struct reg_sequence init_gesture_array[] = {
+	{ 0xEF, 0x00 }, { 0x41, 0x00 }, { 0x42, 0x00 },
+	{ 0x48, 0x3C }, { 0x49, 0x00 }, { 0x51, 0x10 }, { 0x83, 0x20 },
+	{ 0x9F, 0xF9 }, { 0xEF, 0x01 }, { 0x01, 0x1E }, { 0x02, 0x0F },
+	{ 0x03, 0x10 }, { 0x04, 0x02 }, { 0x41, 0x40 }, { 0x43, 0x30 },
+	{ 0x65, 0x96 }, { 0x66, 0x00 }, { 0x67, 0x97 }, { 0x68, 0x01 },
+	{ 0x69, 0xCD }, { 0x6A, 0x01 }, { 0x6B, 0xB0 }, { 0x6C, 0x04 },
+	{ 0x6D, 0x2C }, { 0x6E, 0x01 }, { 0x74, 0x00 }, { 0xEF, 0x00 },
+	{ 0x41, 0xFF }, { 0x42, 0x01 },
+};
+
+static const struct reg_sequence paj7620_suspend_regs[] = {
+	{ PAJ7620_REG_BANK_SEL, 0x00 },
+	{ PAJ7620_REG_SLEEP_BANK0, 0x01 },
+	{ PAJ7620_REG_BANK_SEL, 0x01 },
+	{ PAJ7620_REG_SLEEP_BANK1, 0x01 },
+};
+
+static void paj7620_report_keys(struct paj7620_data *data, unsigned int gesture)
+{
+	int i;
+
+	for (i = 0; i < PAJ_MAX_GESTURES; i++) {
+		if (gesture & BIT(i)) {
+			unsigned int key = data->keymap[i];
+
+			input_report_key(data->idev, key, 1);
+			input_sync(data->idev);
+			input_report_key(data->idev, key, 0);
+			input_sync(data->idev);
+		}
+	}
+}
+
+static irqreturn_t paj7620_irq_thread(int irq, void *ptr)
+{
+	struct paj7620_data *data = ptr;
+	unsigned int g1, g2;
+	int error;
+
+	guard(mutex)(&data->lock);
+
+	error = regmap_write(data->regmap, PAJ7620_REG_BANK_SEL, 0x00);
+	if (error)
+		return IRQ_NONE;
+
+	error = regmap_read(data->regmap, PAJ7620_REG_GES_RESULT1, &g1);
+	if (error)
+		return IRQ_NONE;
+
+	error = regmap_read(data->regmap, PAJ7620_REG_GES_RESULT2, &g2);
+	if (error)
+		return IRQ_NONE;
+
+	if (g1 || g2)
+		paj7620_report_keys(data, (g2 << 8) | g1);
+
+	return IRQ_HANDLED;
+}
+
+static int paj7620_init(struct paj7620_data *data)
+{
+	unsigned int state = 0, dummy;
+	int error, i;
+
+	/* Select Bank 0 and clear sleep registers in case supplies stayed on */
+	error = regmap_write(data->regmap, PAJ7620_REG_BANK_SEL, 0x01);
+	if (!error)
+		regmap_write(data->regmap, PAJ7620_REG_SLEEP_BANK1, 0x00);
+
+	error = regmap_write(data->regmap, PAJ7620_REG_BANK_SEL, 0x00);
+	if (error)
+		return error;
+
+	regmap_write(data->regmap, PAJ7620_REG_SLEEP_BANK0, 0x00);
+
+	/* Poll part ID register 0x00 until it returns 0x20 */
+	for (i = 0; i < 10; i++) {
+		error = regmap_read(data->regmap, PAJ7620_REG_PART_ID_L, &state);
+		if (!error && state == PAJ7620_PART_ID_L_VAL)
+			break;
+		usleep_range(1000, 2000);
+	}
+
+	if (state != PAJ7620_PART_ID_L_VAL) {
+		dev_err(&data->client->dev, "Sensor wake-up failed (0x%02x)\n", state);
+		return -ENODEV;
+	}
+
+	error = regmap_multi_reg_write(data->regmap, init_register,
+				       ARRAY_SIZE(init_register));
+	if (error) {
+		dev_err(&data->client->dev, "Init register write failed (%d)\n", error);
+		return error;
+	}
+
+	error = regmap_multi_reg_write(data->regmap, init_gesture_array,
+				       ARRAY_SIZE(init_gesture_array));
+	if (error) {
+		dev_err(&data->client->dev, "Gesture register write failed (%d)\n", error);
+		return error;
+	}
+
+	/* Clear any stale latched gesture flags so edge-triggered IRQs fire */
+	regmap_read(data->regmap, PAJ7620_REG_GES_RESULT1, &dummy);
+	regmap_read(data->regmap, PAJ7620_REG_GES_RESULT2, &dummy);
+
+	return 0;
+}
+
+static int paj7620_input_open(struct input_dev *idev)
+{
+	struct paj7620_data *data = input_get_drvdata(idev);
+	int error;
+
+	error = pm_runtime_resume_and_get(&data->client->dev);
+	if (error < 0)
+		return error;
+
+	enable_irq(data->client->irq);
+
+	return 0;
+}
+
+static void paj7620_input_close(struct input_dev *idev)
+{
+	struct paj7620_data *data = input_get_drvdata(idev);
+
+	disable_irq(data->client->irq);
+	pm_runtime_put_sync_suspend(&data->client->dev);
+}
+
+static int paj7620_runtime_suspend(struct device *dev)
+{
+	struct paj7620_data *data = dev_get_drvdata(dev);
+	int error;
+
+	guard(mutex)(&data->lock);
+
+	error = regmap_multi_reg_write(data->regmap, paj7620_suspend_regs,
+				       ARRAY_SIZE(paj7620_suspend_regs));
+	if (error)
+		dev_warn(dev, "Failed to write suspend registers (%d)\n", error);
+
+	return regulator_bulk_disable(ARRAY_SIZE(data->supplies), data->supplies);
+}
+
+static int paj7620_runtime_resume(struct device *dev)
+{
+	struct paj7620_data *data = dev_get_drvdata(dev);
+	int error;
+
+	guard(mutex)(&data->lock);
+
+	error = regulator_bulk_enable(ARRAY_SIZE(data->supplies), data->supplies);
+	if (error)
+		return error;
+
+	error = paj7620_init(data);
+	if (error) {
+		regulator_bulk_disable(ARRAY_SIZE(data->supplies), data->supplies);
+		return error;
+	}
+
+	return 0;
+}
+
+static DEFINE_RUNTIME_DEV_PM_OPS(paj7620_pm_ops,
+				 paj7620_runtime_suspend,
+				 paj7620_runtime_resume,
+				 NULL);
+
+static const struct regmap_config paj7620_reg_config = {
+	.reg_bits = 8,
+	.val_bits = 8,
+	.max_register = 0xEF,
+};
+
+static int paj7620_probe(struct i2c_client *client)
+{
+	struct paj7620_data *data;
+	int error, i;
+
+	if (client->irq <= 0)
+		return dev_err_probe(&client->dev, -EINVAL, "Missing IRQ\n");
+
+	data = devm_kzalloc(&client->dev, sizeof(*data), GFP_KERNEL);
+	if (!data)
+		return -ENOMEM;
+
+	data->client = client;
+	i2c_set_clientdata(client, data);
+	mutex_init(&data->lock);
+
+	data->supplies[0].supply = "vdd";
+	data->supplies[1].supply = "vbus";
+	data->supplies[2].supply = "vled";
+
+	error = devm_regulator_bulk_get(&client->dev, ARRAY_SIZE(data->supplies),
+					data->supplies);
+	if (error)
+		return dev_err_probe(&client->dev, error, "Failed to get regulators\n");
+
+	error = device_property_read_u32_array(&client->dev, "linux,keycodes",
+					       data->keymap, ARRAY_SIZE(data->keymap));
+	if (error == -EINVAL)
+		memcpy(data->keymap, paj7620_default_keymap, sizeof(data->keymap));
+	else if (error)
+		return dev_err_probe(&client->dev, error, "Invalid linux,keycodes\n");
+
+	data->regmap = devm_regmap_init_i2c(client, &paj7620_reg_config);
+	if (IS_ERR(data->regmap))
+		return PTR_ERR(data->regmap);
+
+	data->idev = devm_input_allocate_device(&client->dev);
+	if (!data->idev)
+		return -ENOMEM;
+
+	data->idev->name = "PAJ7620 Gesture Sensor";
+	data->idev->id.bustype = BUS_I2C;
+	data->idev->open = paj7620_input_open;
+	data->idev->close = paj7620_input_close;
+	data->idev->keycode = data->keymap;
+	data->idev->keycodemax = ARRAY_SIZE(data->keymap);
+	data->idev->keycodesize = sizeof(u32);
+
+	for (i = 0; i < ARRAY_SIZE(data->keymap); i++)
+		input_set_capability(data->idev, EV_KEY, data->keymap[i]);
+
+	input_set_drvdata(data->idev, data);
+
+	error = devm_request_threaded_irq(&client->dev, client->irq,
+					  NULL, paj7620_irq_thread,
+					  IRQF_ONESHOT | IRQF_NO_AUTOEN,
+					  "paj7620", data);
+	if (error)
+		return dev_err_probe(&client->dev, error, "Failed to request IRQ\n");
+
+	error = devm_pm_runtime_enable(&client->dev);
+	if (error)
+		return dev_err_probe(&client->dev, error, "Failed to enable runtime PM\n");
+
+	return input_register_device(data->idev);
+}
+
+static const struct of_device_id paj7620_of_match[] = {
+	{ .compatible = "pixart,paj7620" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, paj7620_of_match);
+
+static struct i2c_driver paj7620_driver = {
+	.driver = {
+		.name = "paj7620",
+		.of_match_table = paj7620_of_match,
+		.pm = pm_ptr(&paj7620_pm_ops),
+	},
+	.probe = paj7620_probe,
+};
+module_i2c_driver(paj7620_driver);
+
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Harpreet Saini <sainiharpreet29@yahoo.com>");
+MODULE_DESCRIPTION("PAJ7620 Gesture Input Driver");

-- 
2.43.0


