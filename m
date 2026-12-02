Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173553;
	b=wxTbGq4C/eqoUNn2WIOfMfCJdtVrcrpe4RYGCempvr/nBZB7/nv3H77cT7B+dwmrBrWO
	 F/euRl/hHfQrTPYyGNPl6i3wo10nKtheNTlbPznYJHPWN2+5DDivXhLo0pDmvTDcJhaZW
	 6JDYkv8nWq07xIqfdUjRIV+VZg1JeNLFgjggLyElARThxSFU8LIYGZSbzeFXNW7xGuLh6
	 lry4Vdo13D7MhOJzhegLbN6AkBp+6mF7rcIbq3qM0UDQU5sjZ/IAs8t+r2W2fX2yi3qz0
	 WTRG0x0KOAshx/iJIcxh32Psgy1k/be/Zf7V9C7Fx1bqmsPiurn80Fb0/ySRQDl4nBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173553;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=N6JtETIWa/JYgdGHHxC0Lq2fKKgbpR0wjd3p16oVvGg=;
	b=Bs/ZjhZlI0v7ebrNYZj5+p8mZTrUvz2W7pupOX6NzBwaguhmavaPZyMDzy97BsrYutGR
	 WXXPXHBEfL+rQETCpDpzOVb6M0ktiSTO+tOY7vntMsb5lH1T2j2W14NjlwDyEH1FcPFyx
	 n1KswTJl0mkZiqJinuPvJvdrFOsD17Pi/ZnERyc0lXB0KNvT8WPpIbWZdup22CqiDN8f3
	 XMm6E/+S2aHJ7nyTcKGkR/9rraQgWqbtsAYX5jcXxUkUSeFsllUuI2DZhQabmIjKLE9sr
	 RnJb08GXyjw7HgFa/HE/kIjgR1zNk3E1Wy1lB5NXKFY6OnKFiZKtcAPoII7vOTBrN5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=IVNNhxA4;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 861B4606A322;
	Wed,  2 Dec 2026 01:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 861B4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=IVNNhxA4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=N6JtETIWa/JYgdGHHxC0Lq2fKKgbpR0wjd
	3p16oVvGg=; b=IVNNhxA4zZennMfqozmpPOZhBONwd6zYi54vWj6enbQSq00RXt
	6eyQQ7fQ3Us/29jzyomhtvsAuVS4M4kVs0hx40h7AvaCbllsxDXd2MeSl9Ljh0Pj
	nsSsvndLpmV+6gy+js7+rx+jp66jSFp1LMavtqcC14u8oWREkntFapGHc=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAXo0fmbg9rY6QZAQ--.17S3;
	Wed, 02 Dec 2026 09:05:47 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: dmitry.torokhov@gmail.com,
	hansg@kernel.org
Cc: linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	kholk11@gmail.com,
	gchan9527@gmail.com
Subject: [PATCH v2 2/7] Input: novatek-nvt-ts - split bus independent core out
Date: Wed,  2 Dec 2026 09:05:37 +0800
Message-ID: <20261202010542.2508257-2-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202010542.2508257-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261202010542.2508257-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgAXo0fmbg9rY6QZAQ--.17S3
X-Coremail-Antispam: 1UD129KBjvAXoWfJw4kAF1UWw4DZw47Cr15Arb_yoW8Xw48Co
	WfXF17Z3W8trZrC392ywnxtFnrXw1xGr45Zan0yr4Dua47trWjga4xCa4UXF17Wr95Cr4U
	J347Xa45Aa1vkF1xn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUOz7k0a2IF6w4kM7kC6x804xWl14x267AKxVW5JVWrJwAFc2x0
	x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87
	I2jVAFwI0_Jr4l82xGYIkIc2x26xkF7I0E14v26r4j6ryUM28lY4IEw2IIxxk0rwA2F7IY
	1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20x
	vEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vEx4A2
	jsIEc7CjxVAFwI0_Cr1j6rxdM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI
	1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_
	Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17
	CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0
	I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I
	8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2Kfnx
	nUUI43ZEXa7IU5N2-5UUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sPWKIDYAATsw

Prepare for controllers that can be wired to SPI as well as I2C: move the
link independent part (parameter parsing, event decoding, open/close, PM)
into novatek-nvt-ts-core.c, keep the I2C message construction and the
i2c_driver in novatek-nvt-ts-i2c.c, and share the private data structure
through novatek-nvt-ts.h.

The module is still built as novatek-nvt-ts.ko from the same Kconfig
symbol, so existing users see no change.

Update the MAINTAINERS file pattern to cover the new files.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
Changes in v2:
- set the bus device driver data with dev_set_drvdata() so that
  dev_get_drvdata() in nvt_ts_suspend()/nvt_ts_resume() returns the private
  data.  v1 removed i2c_set_clientdata() here without a replacement and
  dereferenced NULL on system suspend and resume.
- resolve the per controller data in the bus glue and pass it to the core:
  device_get_match_data() only consults OF/ACPI match tables and returns
  NULL for a device matched through the i2c_device_id table.
 MAINTAINERS                                   |   2 +-
 drivers/input/touchscreen/Makefile            |   1 +
 ...novatek-nvt-ts.c => novatek-nvt-ts-core.c} | 159 +++---------------
 .../input/touchscreen/novatek-nvt-ts-i2c.c    |  87 ++++++++++
 drivers/input/touchscreen/novatek-nvt-ts.h    |  81 +++++++++
 5 files changed, 191 insertions(+), 139 deletions(-)
 rename drivers/input/touchscreen/{novatek-nvt-ts.c => novatek-nvt-ts-core.c} (60%)
 create mode 100644 drivers/input/touchscreen/novatek-nvt-ts-i2c.c
 create mode 100644 drivers/input/touchscreen/novatek-nvt-ts.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c498..3f04a46750971 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -19968,7 +19968,7 @@ M:	Hans de Goede <hansg@kernel.org>
 L:	linux-input@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/input/touchscreen/novatek,nvt-ts.yaml
-F:	drivers/input/touchscreen/novatek-nvt-ts.c
+F:	drivers/input/touchscreen/novatek-nvt-ts*
 
 NSDEPS
 M:	Matthias Maennich <maennich@google.com>
diff --git a/drivers/input/touchscreen/Makefile b/drivers/input/touchscreen/Makefile
index bfd9de83389d8..d7b4bae24c409 100644
--- a/drivers/input/touchscreen/Makefile
+++ b/drivers/input/touchscreen/Makefile
@@ -69,6 +69,7 @@ obj-$(CONFIG_TOUCHSCREEN_MMS114)	+= mms114.o
 obj-$(CONFIG_TOUCHSCREEN_MSG2638)	+= msg2638.o
 obj-$(CONFIG_TOUCHSCREEN_MTOUCH)	+= mtouch.o
 obj-$(CONFIG_TOUCHSCREEN_NOVATEK_NVT_TS)	+= novatek-nvt-ts.o
+novatek-nvt-ts-y := novatek-nvt-ts-core.o novatek-nvt-ts-i2c.o
 obj-$(CONFIG_TOUCHSCREEN_HP600)		+= hp680_ts_input.o
 obj-$(CONFIG_TOUCHSCREEN_HP7XX)		+= jornada720_ts.o
 obj-$(CONFIG_TOUCHSCREEN_IPAQ_MICRO)	+= ipaq-micro-ts.o
diff --git a/drivers/input/touchscreen/novatek-nvt-ts.c b/drivers/input/touchscreen/novatek-nvt-ts-core.c
similarity index 60%
rename from drivers/input/touchscreen/novatek-nvt-ts.c
rename to drivers/input/touchscreen/novatek-nvt-ts-core.c
index d1aa42533db2a..2f363f17e1462 100644
--- a/drivers/input/touchscreen/novatek-nvt-ts.c
+++ b/drivers/input/touchscreen/novatek-nvt-ts-core.c
@@ -1,44 +1,23 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 /*
- * Driver for Novatek NT11205 i2c touchscreen controller as found
- * on the Acer Iconia One 7 B1-750 tablet.
+ * Novatek NVT touchscreen controller - bus independent core
+ *
+ * The controllers this driver supports expose a flat register space and one
+ * touch event packet format; the bus attachments only provide the register
+ * read framing.
  *
  * Copyright (c) 2023 Hans de Goede <hdegoede@redhat.com>
  */
 
 #include <linux/delay.h>
-#include <linux/gpio/consumer.h>
 #include <linux/interrupt.h>
-#include <linux/i2c.h>
-#include <linux/input.h>
 #include <linux/input/mt.h>
-#include <linux/input/touchscreen.h>
 #include <linux/module.h>
+#include <linux/property.h>
 
 #include <linux/unaligned.h>
 
-#define NVT_TS_TOUCH_START		0x00
-#define NVT_TS_TOUCH_SIZE		6
-
-#define NVT_TS_PARAMETERS_START		0x78
-/* These are offsets from NVT_TS_PARAMETERS_START */
-#define NVT_TS_PARAMS_WIDTH		0x04
-#define NVT_TS_PARAMS_HEIGHT		0x06
-#define NVT_TS_PARAMS_MAX_TOUCH		0x09
-#define NVT_TS_PARAMS_MAX_BUTTONS	0x0a
-#define NVT_TS_PARAMS_IRQ_TYPE		0x0b
-#define NVT_TS_PARAMS_CHIP_ID		0x0e
-#define NVT_TS_PARAMS_SIZE		0x0f
-
-#define NVT_TS_MAX_TOUCHES		10
-#define NVT_TS_MAX_SIZE			4096
-
-#define NVT_TS_TOUCH_INVALID		0xff
-#define NVT_TS_TOUCH_SLOT_SHIFT		3
-#define NVT_TS_TOUCH_TYPE_MASK		GENMASK(2, 0)
-#define NVT_TS_TOUCH_NEW		1
-#define NVT_TS_TOUCH_UPDATE		2
-#define NVT_TS_TOUCH_RELEASE		3
+#include "novatek-nvt-ts.h"
 
 static const int nvt_ts_irq_type[4] = {
 	IRQF_TRIGGER_RISING,
@@ -47,67 +26,6 @@ static const int nvt_ts_irq_type[4] = {
 	IRQF_TRIGGER_HIGH
 };
 
-struct nvt_ts_data;
-
-/**
- * struct nvt_ts_bus_ops - transport specific operations
- * @read: read @count bytes of the controller into @buf
- *
- * The controller exposes a flat register space; transports differ only in
- * how a register read is framed on the wire.
- */
-struct nvt_ts_bus_ops {
-	int (*read)(struct nvt_ts_data *data, u8 reg, u8 *buf, size_t count);
-};
-
-struct nvt_ts_i2c_chip_data {
-	u8 chip_id;
-};
-
-struct nvt_ts_data {
-	struct device *dev;
-	const struct nvt_ts_bus_ops *bus_ops;
-	struct input_dev *input;
-	int irq;
-	struct gpio_desc *reset_gpio;
-	struct regulator_bulk_data regulators[2];
-	struct touchscreen_properties prop;
-	int max_touches;
-	u8 buf[NVT_TS_TOUCH_SIZE * NVT_TS_MAX_TOUCHES];
-};
-
-static int nvt_ts_i2c_read(struct nvt_ts_data *data, u8 reg, u8 *buf, size_t count)
-{
-	struct i2c_client *client = to_i2c_client(data->dev);
-
-	struct i2c_msg msg[2] = {
-		{
-			.addr = client->addr,
-			.len = 1,
-			.buf = &reg,
-		},
-		{
-			.addr = client->addr,
-			.flags = I2C_M_RD,
-			.len = count,
-			.buf = buf,
-		}
-	};
-	int ret;
-
-	ret = i2c_transfer(client->adapter, msg, ARRAY_SIZE(msg));
-	if (ret != ARRAY_SIZE(msg)) {
-		dev_err(&client->dev, "Error reading from 0x%02x: %d\n", reg, ret);
-		return (ret < 0) ? ret : -EIO;
-	}
-
-	return 0;
-}
-
-static const struct nvt_ts_bus_ops nvt_ts_i2c_bus_ops = {
-	.read = nvt_ts_i2c_read,
-};
-
 static int nvt_ts_read_data(struct nvt_ts_data *data, u8 reg, u8 *buf, size_t count)
 {
 	return data->bus_ops->read(data, reg, buf, count);
@@ -192,7 +110,7 @@ static void nvt_ts_stop(struct input_dev *dev)
 	regulator_bulk_disable(ARRAY_SIZE(data->regulators), data->regulators);
 }
 
-static int nvt_ts_suspend(struct device *dev)
+int nvt_ts_suspend(struct device *dev)
 {
 	struct nvt_ts_data *data = dev_get_drvdata(dev);
 
@@ -204,7 +122,7 @@ static int nvt_ts_suspend(struct device *dev)
 	return 0;
 }
 
-static int nvt_ts_resume(struct device *dev)
+int nvt_ts_resume(struct device *dev)
 {
 	struct nvt_ts_data *data = dev_get_drvdata(dev);
 
@@ -216,17 +134,15 @@ static int nvt_ts_resume(struct device *dev)
 	return 0;
 }
 
-static DEFINE_SIMPLE_DEV_PM_OPS(nvt_ts_pm_ops, nvt_ts_suspend, nvt_ts_resume);
-
-static int nvt_ts_probe(struct i2c_client *client)
+int nvt_ts_probe(struct device *dev, const struct nvt_ts_bus_ops *bus_ops,
+		 const struct nvt_ts_i2c_chip_data *chip, int irq,
+		 unsigned int bustype, const char *name)
 {
-	struct device *dev = &client->dev;
 	int error, width, height, irq_type;
 	struct nvt_ts_data *data;
-	const struct nvt_ts_i2c_chip_data *chip;
 	struct input_dev *input;
 
-	if (!client->irq) {
+	if (!irq) {
 		dev_err(dev, "Error no irq specified\n");
 		return -EINVAL;
 	}
@@ -235,14 +151,11 @@ static int nvt_ts_probe(struct i2c_client *client)
 	if (!data)
 		return -ENOMEM;
 
-	chip = device_get_match_data(&client->dev);
-	if (!chip)
-		return -EINVAL;
+	dev_set_drvdata(dev, data);
 
 	data->dev = dev;
-	data->bus_ops = &nvt_ts_i2c_bus_ops;
-	data->irq = client->irq;
-	i2c_set_clientdata(client, data);
+	data->bus_ops = bus_ops;
+	data->irq = irq;
 
 	/*
 	 * VCC is the analog voltage supply
@@ -303,8 +216,8 @@ static int nvt_ts_probe(struct i2c_client *client)
 	if (!input)
 		return -ENOMEM;
 
-	input->name = client->name;
-	input->id.bustype = BUS_I2C;
+	input->name = name;
+	input->id.bustype = bustype;
 	input->open = nvt_ts_start;
 	input->close = nvt_ts_stop;
 
@@ -323,7 +236,7 @@ static int nvt_ts_probe(struct i2c_client *client)
 	error = devm_request_threaded_irq(dev, data->irq, NULL, nvt_ts_irq,
 					  IRQF_ONESHOT | IRQF_NO_AUTOEN |
 						nvt_ts_irq_type[irq_type],
-					  client->name, data);
+					  name, data);
 	if (error) {
 		dev_err(dev, "failed to request irq: %d\n", error);
 		return error;
@@ -338,40 +251,10 @@ static int nvt_ts_probe(struct i2c_client *client)
 	return 0;
 }
 
-static const struct nvt_ts_i2c_chip_data nvt_nt11205_ts_data = {
+const struct nvt_ts_i2c_chip_data nvt_nt11205_ts_data = {
 	.chip_id = 0x05,
 };
 
-static const struct nvt_ts_i2c_chip_data nvt_nt36672a_ts_data = {
+const struct nvt_ts_i2c_chip_data nvt_nt36672a_ts_data = {
 	.chip_id = 0x08,
 };
-
-static const struct of_device_id nvt_ts_of_match[] = {
-	{ .compatible = "novatek,nt11205-ts", .data = &nvt_nt11205_ts_data },
-	{ .compatible = "novatek,nt36672a-ts", .data = &nvt_nt36672a_ts_data },
-	{ }
-};
-MODULE_DEVICE_TABLE(of, nvt_ts_of_match);
-
-static const struct i2c_device_id nvt_ts_i2c_id[] = {
-	{ .name = "nt11205-ts", .driver_data = (unsigned long)&nvt_nt11205_ts_data },
-	{ .name = "nt36672a-ts", .driver_data = (unsigned long)&nvt_nt36672a_ts_data },
-	{ }
-};
-MODULE_DEVICE_TABLE(i2c, nvt_ts_i2c_id);
-
-static struct i2c_driver nvt_ts_driver = {
-	.driver = {
-		.name	= "novatek-nvt-ts",
-		.pm	= pm_sleep_ptr(&nvt_ts_pm_ops),
-		.of_match_table = nvt_ts_of_match,
-	},
-	.probe = nvt_ts_probe,
-	.id_table = nvt_ts_i2c_id,
-};
-
-module_i2c_driver(nvt_ts_driver);
-
-MODULE_DESCRIPTION("Novatek NT11205 touchscreen driver");
-MODULE_AUTHOR("Hans de Goede <hdegoede@redhat.com>");
-MODULE_LICENSE("GPL");
diff --git a/drivers/input/touchscreen/novatek-nvt-ts-i2c.c b/drivers/input/touchscreen/novatek-nvt-ts-i2c.c
new file mode 100644
index 0000000000000..8991a0d531a45
--- /dev/null
+++ b/drivers/input/touchscreen/novatek-nvt-ts-i2c.c
@@ -0,0 +1,87 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Driver for Novatek NT11205 i2c touchscreen controller as found
+ * on the Acer Iconia One 7 B1-750 tablet.
+ *
+ * Copyright (c) 2023 Hans de Goede <hdegoede@redhat.com>
+ */
+
+#include <linux/i2c.h>
+#include <linux/module.h>
+
+#include "novatek-nvt-ts.h"
+
+static int nvt_ts_i2c_read(struct nvt_ts_data *data, u8 reg, u8 *buf, size_t count)
+{
+	struct i2c_client *client = to_i2c_client(data->dev);
+
+	struct i2c_msg msg[2] = {
+		{
+			.addr = client->addr,
+			.len = 1,
+			.buf = &reg,
+		},
+		{
+			.addr = client->addr,
+			.flags = I2C_M_RD,
+			.len = count,
+			.buf = buf,
+		}
+	};
+	int ret;
+
+	ret = i2c_transfer(client->adapter, msg, ARRAY_SIZE(msg));
+	if (ret != ARRAY_SIZE(msg)) {
+		dev_err(&client->dev, "Error reading from 0x%02x: %d\n", reg, ret);
+		return (ret < 0) ? ret : -EIO;
+	}
+
+	return 0;
+}
+
+static const struct nvt_ts_bus_ops nvt_ts_i2c_bus_ops = {
+	.read = nvt_ts_i2c_read,
+};
+
+static int nvt_ts_i2c_probe(struct i2c_client *client)
+{
+	const struct nvt_ts_i2c_chip_data *chip = i2c_get_match_data(client);
+
+	if (!chip)
+		return -EINVAL;
+
+	return nvt_ts_probe(&client->dev, &nvt_ts_i2c_bus_ops, chip, client->irq,
+			    BUS_I2C, client->name);
+}
+
+static const struct of_device_id nvt_ts_of_match[] = {
+	{ .compatible = "novatek,nt11205-ts", .data = &nvt_nt11205_ts_data },
+	{ .compatible = "novatek,nt36672a-ts", .data = &nvt_nt36672a_ts_data },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, nvt_ts_of_match);
+
+static const struct i2c_device_id nvt_ts_i2c_id[] = {
+	{ .name = "nt11205-ts", .driver_data = (unsigned long)&nvt_nt11205_ts_data },
+	{ .name = "nt36672a-ts", .driver_data = (unsigned long)&nvt_nt36672a_ts_data },
+	{ }
+};
+MODULE_DEVICE_TABLE(i2c, nvt_ts_i2c_id);
+
+static DEFINE_SIMPLE_DEV_PM_OPS(nvt_ts_pm_ops, nvt_ts_suspend, nvt_ts_resume);
+
+static struct i2c_driver nvt_ts_driver = {
+	.driver = {
+		.name	= "novatek-nvt-ts",
+		.pm	= pm_sleep_ptr(&nvt_ts_pm_ops),
+		.of_match_table = nvt_ts_of_match,
+	},
+	.probe = nvt_ts_i2c_probe,
+	.id_table = nvt_ts_i2c_id,
+};
+
+module_i2c_driver(nvt_ts_driver);
+
+MODULE_DESCRIPTION("Novatek NT11205 touchscreen driver");
+MODULE_AUTHOR("Hans de Goede <hdegoede@redhat.com>");
+MODULE_LICENSE("GPL");
diff --git a/drivers/input/touchscreen/novatek-nvt-ts.h b/drivers/input/touchscreen/novatek-nvt-ts.h
new file mode 100644
index 0000000000000..096f7ade4f513
--- /dev/null
+++ b/drivers/input/touchscreen/novatek-nvt-ts.h
@@ -0,0 +1,81 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * Novatek NVT touchscreen controller - shared definitions
+ *
+ * The controllers supported by this driver expose a flat register space and
+ * one touch event packet format; buses only differ in register read framing.
+ */
+
+#ifndef _NOVATEK_NVT_TS_H
+#define _NOVATEK_NVT_TS_H
+
+#include <linux/device.h>
+#include <linux/gpio/consumer.h>
+#include <linux/input.h>
+#include <linux/input/touchscreen.h>
+#include <linux/regulator/consumer.h>
+#include <linux/types.h>
+
+#define NVT_TS_TOUCH_START		0x00
+#define NVT_TS_TOUCH_SIZE		6
+
+#define NVT_TS_PARAMETERS_START		0x78
+/* These are offsets from NVT_TS_PARAMETERS_START */
+#define NVT_TS_PARAMS_WIDTH		0x04
+#define NVT_TS_PARAMS_HEIGHT		0x06
+#define NVT_TS_PARAMS_MAX_TOUCH		0x09
+#define NVT_TS_PARAMS_MAX_BUTTONS	0x0a
+#define NVT_TS_PARAMS_IRQ_TYPE		0x0b
+#define NVT_TS_PARAMS_CHIP_ID		0x0e
+#define NVT_TS_PARAMS_SIZE		0x0f
+
+#define NVT_TS_MAX_TOUCHES		10
+#define NVT_TS_MAX_SIZE			4096
+
+#define NVT_TS_TOUCH_INVALID		0xff
+#define NVT_TS_TOUCH_SLOT_SHIFT		3
+#define NVT_TS_TOUCH_TYPE_MASK		GENMASK(2, 0)
+#define NVT_TS_TOUCH_NEW		1
+#define NVT_TS_TOUCH_UPDATE		2
+#define NVT_TS_TOUCH_RELEASE		3
+
+struct nvt_ts_data;
+
+/**
+ * struct nvt_ts_bus_ops - transport specific operations
+ * @read: read @count bytes of the controller into @buf
+ *
+ * The controller exposes a flat register space; transports differ only in
+ * how a register read is framed on the wire.
+ */
+struct nvt_ts_bus_ops {
+	int (*read)(struct nvt_ts_data *data, u8 reg, u8 *buf, size_t count);
+};
+
+struct nvt_ts_i2c_chip_data {
+	u8 chip_id;
+};
+
+struct nvt_ts_data {
+	struct device *dev;
+	const struct nvt_ts_bus_ops *bus_ops;
+	struct input_dev *input;
+	int irq;
+	struct gpio_desc *reset_gpio;
+	struct regulator_bulk_data regulators[2];
+	struct touchscreen_properties prop;
+	int max_touches;
+	u8 buf[NVT_TS_TOUCH_SIZE * NVT_TS_MAX_TOUCHES];
+};
+
+int nvt_ts_probe(struct device *dev, const struct nvt_ts_bus_ops *bus_ops,
+		 const struct nvt_ts_i2c_chip_data *chip, int irq,
+		 unsigned int bustype, const char *name);
+
+int nvt_ts_suspend(struct device *dev);
+int nvt_ts_resume(struct device *dev);
+
+extern const struct nvt_ts_i2c_chip_data nvt_nt11205_ts_data;
+extern const struct nvt_ts_i2c_chip_data nvt_nt36672a_ts_data;
+
+#endif /* _NOVATEK_NVT_TS_H */
-- 
2.53.0

