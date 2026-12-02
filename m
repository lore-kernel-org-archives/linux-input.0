Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171542;
	b=k4jA7KWu1fx+laDZzYKgl/9cLN16IoonmXAULXu1pICno3mVUY6sF7aKWoVp2G39Rygk
	 sHnMdQ7c5jCRTpMJas7Q+jHde+fogHynSzzrREIvSiMSPuxAHSGLZ20ORxZ73xtoedYQA
	 ebdmRONkzTs339kf3WV9sFXsFuAo5KBkTX2iBipvxdu3u370jnke1HoOW5AA/6yEXfnR3
	 kpCXaHfm0YTcKEHJ5h5E8R5HPW/swDkP0f+u2z7LC11ImZJyGsnPJNXEKH63+Q3dyOVY2
	 +jOAGspPNYQlyFY5i3UFdNoB2BSXeGyA5ZOoT9uyMWfMaIroXn/qB28W32rUuo5f2Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171542;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=CRpwtzMU6SW90E9lv6bdWD7ZGgkoYkicLnO3YOjt9Ds=;
	b=xFSxmiTXOitrQwrjSrdQNkR43PdS3Fs3i9RYMuVlQhcyg+yKBsxFn1z5Nofm/mSsO2ZX
	 HCE5ggtcJj1QuI4pSGPJAd1wieERamNYugi4f8vk/P0K4TNov7gaYkSaXkaFNfaNmrW7r
	 ohjJJMSsjbI4bRadrcTGkeOEmUY73oWNSFZrFSSsW3FAhZxtKbwUNeuvVcfGDMfGJIe29
	 yjUQjFxdKxEDKIo7cDs1JXOjtoRjxV5CRb+gppD3wKXJtfyKt1c1rdiGZdDggHQzYgphe
	 kfBWjxfN+PPinWMUXU0bZoCMpQltmrJRg6ccG7tdLdQs+MLGu6/DwQQaslSAfrUET/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=WuhfvU61;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89A2B606A330;
	Wed,  2 Dec 2026 00:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89A2B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=WuhfvU61
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=CRpwtzMU6SW90E9lv6bdWD7ZGgkoYkicLn
	O3YOjt9Ds=; b=WuhfvU61U06VR5iKNmmr8ZWEqM+1UUCtB4hmfuqwIwmWEAw29p
	WZ+nUjbgREU/slVbheULwzEU2sggWFYpfP4rxP5jIuSqgy0wShRzl3oWHfBHjUjX
	OffztqiWRHFLOsuZ2DZuklY5ovOZLxAxYdz6U4Xu7aFzgZk14rAXHQD64=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgC3Q0j_Zg9rb3wZAQ--.2047S4;
	Wed, 02 Dec 2026 08:32:10 +0800 (CST)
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
Subject: [PATCH 3/7] Input: novatek-nvt-ts - add SPI bus support
Date: Wed,  2 Dec 2026 08:31:55 +0800
Message-ID: <20261202003159.1321846-3-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202003159.1321846-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261202003159.1321846-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgC3Q0j_Zg9rb3wZAQ--.2047S4
X-Coremail-Antispam: 1UD129KBjvJXoW3GryktFy5KF4UWrW7Zw4kCrg_yoWxKFy8pF
	W5WF12kr4DWa1FgFZrJ34DZa45Kay8JFy5Kas5J34rZ34DuFs5AFs2vFyDJr95K3y7GF1a
	qFy5ZryxGrs5AF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPKb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280
	aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4
	CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMcvj
	eVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxw
	CY1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8
	JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1V
	AFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4
	A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU
	0xZFpf9x07b0uciUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sPWKIDYAAFsm

Some boards wire the same controllers to SPI instead of I2C. Add an
spi_driver that reuses the bus independent core: the register address byte
is followed
by one dummy byte and the payload is clocked out afterwards, so a read is a
single spi_write_then_read() message.

Since the core is now shared between the I2C and the SPI module, build it
as a separate hidden Kconfig symbol (TOUCHSCREEN_NOVATEK_NVT_TS_CORE) that
is selected
by both, and export the probe, the PM callbacks and the per chip data.

The I2C module name and its Kconfig symbol are unchanged.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

---
 drivers/input/touchscreen/Kconfig             | 16 +++++
 drivers/input/touchscreen/Makefile            |  4 +-
 .../input/touchscreen/novatek-nvt-ts-core.c   |  9 +++
 .../input/touchscreen/novatek-nvt-ts-spi.c    | 71 +++++++++++++++++++
 4 files changed, 99 insertions(+), 1 deletion(-)
 create mode 100644 drivers/input/touchscreen/novatek-nvt-ts-spi.c

diff --git a/drivers/input/touchscreen/Kconfig b/drivers/input/touchscreen/Kconfig
index 9b9ae8ac3f7fd..9a276729a1630 100644
--- a/drivers/input/touchscreen/Kconfig
+++ b/drivers/input/touchscreen/Kconfig
@@ -691,9 +691,13 @@ config TOUCHSCREEN_MTOUCH
 	  To compile this driver as a module, choose M here: the
 	  module will be called mtouch.
 
+config TOUCHSCREEN_NOVATEK_NVT_TS_CORE
+	tristate
+
 config TOUCHSCREEN_NOVATEK_NVT_TS
 	tristate "Novatek NT11205 touchscreen support"
 	depends on I2C
+	select TOUCHSCREEN_NOVATEK_NVT_TS_CORE
 	help
 	  Say Y here if you have a Novatek NT11205 touchscreen.
 	  If unsure, say N.
@@ -701,6 +705,18 @@ config TOUCHSCREEN_NOVATEK_NVT_TS
 	  To compile this driver as a module, choose M here: the
 	  module will be called novatek-nvt-ts.
 
+config TOUCHSCREEN_NOVATEK_NVT_TS_SPI
+	tristate "Novatek NVT touchscreen SPI interface"
+	depends on SPI_MASTER
+	select TOUCHSCREEN_NOVATEK_NVT_TS_CORE
+	help
+	  Say Y here if you have a Novatek NVT touchscreen controller
+	  connected to your system over SPI.
+	  If unsure, say N.
+
+	  To compile this driver as a module, choose M here: the
+	  module will be called novatek-nvt-ts-spi.
+
 config TOUCHSCREEN_IMAGIS
 	tristate "Imagis touchscreen support"
 	depends on I2C
diff --git a/drivers/input/touchscreen/Makefile b/drivers/input/touchscreen/Makefile
index d7b4bae24c409..9656a21759865 100644
--- a/drivers/input/touchscreen/Makefile
+++ b/drivers/input/touchscreen/Makefile
@@ -68,8 +68,10 @@ obj-$(CONFIG_TOUCHSCREEN_MIGOR)		+= migor_ts.o
 obj-$(CONFIG_TOUCHSCREEN_MMS114)	+= mms114.o
 obj-$(CONFIG_TOUCHSCREEN_MSG2638)	+= msg2638.o
 obj-$(CONFIG_TOUCHSCREEN_MTOUCH)	+= mtouch.o
+obj-$(CONFIG_TOUCHSCREEN_NOVATEK_NVT_TS_CORE)	+= novatek-nvt-ts-core.o
 obj-$(CONFIG_TOUCHSCREEN_NOVATEK_NVT_TS)	+= novatek-nvt-ts.o
-novatek-nvt-ts-y := novatek-nvt-ts-core.o novatek-nvt-ts-i2c.o
+novatek-nvt-ts-y := novatek-nvt-ts-i2c.o
+obj-$(CONFIG_TOUCHSCREEN_NOVATEK_NVT_TS_SPI)	+= novatek-nvt-ts-spi.o
 obj-$(CONFIG_TOUCHSCREEN_HP600)		+= hp680_ts_input.o
 obj-$(CONFIG_TOUCHSCREEN_HP7XX)		+= jornada720_ts.o
 obj-$(CONFIG_TOUCHSCREEN_IPAQ_MICRO)	+= ipaq-micro-ts.o
diff --git a/drivers/input/touchscreen/novatek-nvt-ts-core.c b/drivers/input/touchscreen/novatek-nvt-ts-core.c
index 522b5e6131c9e..227dc7eaed929 100644
--- a/drivers/input/touchscreen/novatek-nvt-ts-core.c
+++ b/drivers/input/touchscreen/novatek-nvt-ts-core.c
@@ -121,6 +121,7 @@ int nvt_ts_suspend(struct device *dev)
 
 	return 0;
 }
+EXPORT_SYMBOL_GPL(nvt_ts_suspend);
 
 int nvt_ts_resume(struct device *dev)
 {
@@ -133,6 +134,7 @@ int nvt_ts_resume(struct device *dev)
 
 	return 0;
 }
+EXPORT_SYMBOL_GPL(nvt_ts_resume);
 
 int nvt_ts_probe(struct device *dev, const struct nvt_ts_bus_ops *bus_ops,
 		 int irq, unsigned int bustype, const char *name)
@@ -252,11 +254,18 @@ int nvt_ts_probe(struct device *dev, const struct nvt_ts_bus_ops *bus_ops,
 
 	return 0;
 }
+EXPORT_SYMBOL_GPL(nvt_ts_probe);
 
 const struct nvt_ts_i2c_chip_data nvt_nt11205_ts_data = {
 	.chip_id = 0x05,
 };
+EXPORT_SYMBOL_GPL(nvt_nt11205_ts_data);
 
 const struct nvt_ts_i2c_chip_data nvt_nt36672a_ts_data = {
 	.chip_id = 0x08,
 };
+EXPORT_SYMBOL_GPL(nvt_nt36672a_ts_data);
+
+MODULE_DESCRIPTION("Novatek NVT touchscreen core driver");
+MODULE_AUTHOR("Hans de Goede <hdegoede@redhat.com>");
+MODULE_LICENSE("GPL");
diff --git a/drivers/input/touchscreen/novatek-nvt-ts-spi.c b/drivers/input/touchscreen/novatek-nvt-ts-spi.c
new file mode 100644
index 0000000000000..42c02f99f50cd
--- /dev/null
+++ b/drivers/input/touchscreen/novatek-nvt-ts-spi.c
@@ -0,0 +1,71 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Novatek NVT touchscreen controller - SPI bus glue
+ *
+ * The controller is reachable over SPI on boards that wire the interrupt and
+ * reset lines to the SoC instead of using an I2C bus; the register space and
+ * the touch packet format are the same, only the read framing differs: the
+ * register address byte is followed by one dummy byte, then the data is
+ * clocked out.
+ */
+
+#include <linux/module.h>
+#include <linux/spi/spi.h>
+
+#include "novatek-nvt-ts.h"
+
+static int nvt_ts_spi_read(struct nvt_ts_data *data, u8 reg, u8 *buf,
+			   size_t count)
+{
+	struct spi_device *spi = to_spi_device(data->dev);
+	u8 cmd[2] = { reg & 0x7f, 0 };
+
+	/*
+	 * One message so that the chip select stays asserted between the
+	 * address/dummy bytes and the payload; spi_write_then_read() bounces
+	 * the buffers when the controller cannot DMA from them.
+	 */
+	return spi_write_then_read(spi, cmd, sizeof(cmd), buf, count);
+}
+
+static const struct nvt_ts_bus_ops nvt_ts_spi_bus_ops = {
+	.read = nvt_ts_spi_read,
+};
+
+static int nvt_ts_spi_probe(struct spi_device *spi)
+{
+	return nvt_ts_probe(&spi->dev, &nvt_ts_spi_bus_ops, spi->irq, BUS_SPI,
+			    dev_name(&spi->dev));
+}
+
+static const struct of_device_id nvt_ts_spi_of_match[] = {
+	{ .compatible = "novatek,nt11205-ts", .data = &nvt_nt11205_ts_data },
+	{ .compatible = "novatek,nt36672a-ts", .data = &nvt_nt36672a_ts_data },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, nvt_ts_spi_of_match);
+
+static const struct spi_device_id nvt_ts_spi_id[] = {
+	{ .name = "nt11205-ts", .driver_data = (unsigned long)&nvt_nt11205_ts_data },
+	{ .name = "nt36672a-ts", .driver_data = (unsigned long)&nvt_nt36672a_ts_data },
+	{ }
+};
+MODULE_DEVICE_TABLE(spi, nvt_ts_spi_id);
+
+static DEFINE_SIMPLE_DEV_PM_OPS(nvt_ts_spi_pm_ops, nvt_ts_suspend, nvt_ts_resume);
+
+static struct spi_driver nvt_ts_spi_driver = {
+	.driver = {
+		.name		= "novatek-nvt-ts-spi",
+		.pm		= pm_sleep_ptr(&nvt_ts_spi_pm_ops),
+		.of_match_table	= nvt_ts_spi_of_match,
+	},
+	.probe		= nvt_ts_spi_probe,
+	.id_table	= nvt_ts_spi_id,
+};
+
+module_spi_driver(nvt_ts_spi_driver);
+
+MODULE_DESCRIPTION("Novatek NVT touchscreen SPI driver");
+MODULE_AUTHOR("Hans de Goede <hdegoede@redhat.com>");
+MODULE_LICENSE("GPL");
-- 
2.53.0

