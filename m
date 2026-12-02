Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192080;
	b=fc9YXz5DB7BB0PTbnoUTgMPpGKVXvZo0R8UuYx+lOJII9mI42tPTQgxY7SMnJJ+ctwMd
	 JAX3lEI3WELTTnG11H2LypYvW7Zj50QTVHXuwP3CUtK/CtWHLqAFwGLoySvR46B7/2uO3
	 8LDKlJw6m93NMBJasDE07+TklVCFRkSd5c5uxiH/M0xtiktTV4Syayam1h3i6dlsIGj0i
	 pGivdPTHQN13IjpiVF7RRHnT4lKA1yRjlAfN6rwr2BVyRkj7/t+lCswigmwndUBNK4icW
	 4YWyCsgKrRlBaIXvkR40n1z2qa0RiFnARSjnGmG+3cK6iYsaLNKbSG1MKNjDWYVQcEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192080;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=yP5Q6RbcXdn2gJ5eE7io0HN0HeHABagnCoxDIIqtJXk=;
	b=o8y1ARn4Vh+aGj5D7Rg4+mzkr7A5X29bF+jNUjPLurUOmgmoAlCEudDMLO6A2+wZ/XKL
	 TXbsXQdqnqX7MWSov/n0HeNolfNuYtbM1irl4d2jnJ9TiMfKk1TVVcwUo+6g4DehkogxX
	 E5U+qPViMFMKd6Cyje0X0qChH7HNzdriltQrxtHhjg2REFpel/Jaa0vJPuslfR015DJxz
	 OcjIk5WiZwtX4psfSnVNd8226Tp2mbIWXrcjfqabfJdYfhdxiIMLngT9dkpY3fcJbE46l
	 jq7jf8afGHIpWEzN3ypyxUg5GKmObGYGbITM4uK9Lbee1gbCixJ3nwZZkuDjLundVfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="mJF/++0Q";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48E7B606A322;
	Wed,  2 Dec 2026 06:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48E7B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=mJF/++0Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=yP5Q6RbcXdn2gJ5eE7io0HN0HeHABagnCo
	xDIIqtJXk=; b=mJF/++0QnXiLHMJmKH/o6K2404PCtiKu0s06egkLlbxXyPZiNC
	MuzIdhOlJ75SaLzRN3VmJEibfynNveuFnF2gJ/L37D0YohFfTN5S/Jl/vMNoYclF
	Y6z2PdCYxck7H4e962mYIlghopGPhwN4OuJrqgZbGsp2zEcaMr9UeFxeI=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCnJzw2tw9r4SkbAQ--.420S4;
	Wed, 02 Dec 2026 14:14:30 +0800 (CST)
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
Subject: [PATCH v4 3/7] Input: novatek-nvt-ts - add SPI bus support
Date: Wed,  2 Dec 2026 14:14:10 +0800
Message-ID: <20261202061414.548247-3-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202061414.548247-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261202061414.548247-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCnJzw2tw9r4SkbAQ--.420S4
X-Coremail-Antispam: 1UD129KBjvJXoW3Xr45CFW3JrykGF18Kw45KFg_yoWfJw4DpF
	W5Wr12kr4kX3WF9FsrJ34DZa4Ykay8JFy5Kas5J348Z34Durs5AFs2vFWDJF95K3y7GF1a
	qFy5ZryxGrZ5AaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c
	02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE
	4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7
	CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l
	x2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14
	v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IY
	x2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87
	Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU5qoGJUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sPWKIDYAAnsE

Some boards wire the same controllers to SPI instead of I2C. Add an
spi_driver that reuses the bus independent core: a read is one full-duplex
transfer that clocks out the register address byte and one dummy byte while
the payload is clocked in behind them.

Since the core is now shared between the I2C and the SPI module, build it
as a separate hidden Kconfig symbol (TOUCHSCREEN_NOVATEK_NVT_TS_CORE) that
is selected by both, and export the probe, the PM callbacks and the per
chip data.

The I2C module name and its Kconfig symbol are unchanged.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
Changes in v3:
- read with a single full-duplex transfer instead of spi_write_then_read():
  the address byte and one dummy byte are clocked out while the payload is
  clocked in.  Split into two transfers, the controller returns the bytes it
  was sent instead of the payload.

Changes in v2: use spi_get_device_match_data() in the SPI glue and pass the
result into the core; device_get_match_data() returns NULL for a device
matched through spi_device_id, so the probe failed with -EINVAL.

*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.

 drivers/input/touchscreen/Kconfig             |  16 +++
 drivers/input/touchscreen/Makefile            |   4 +-
 .../input/touchscreen/novatek-nvt-ts-core.c   |   9 ++
 .../input/touchscreen/novatek-nvt-ts-spi.c    | 103 ++++++++++++++++++
 4 files changed, 131 insertions(+), 1 deletion(-)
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
index aaa121d1f963b..d0e2c8bf22157 100644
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
 		 const struct nvt_ts_i2c_chip_data *chip, int irq,
@@ -254,11 +256,18 @@ int nvt_ts_probe(struct device *dev, const struct nvt_ts_bus_ops *bus_ops,
 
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
index 0000000000000..8840e764623d3
--- /dev/null
+++ b/drivers/input/touchscreen/novatek-nvt-ts-spi.c
@@ -0,0 +1,103 @@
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
+#include <linux/slab.h>
+#include <linux/spi/spi.h>
+
+#include "novatek-nvt-ts.h"
+
+static int nvt_ts_spi_read(struct nvt_ts_data *data, u8 reg, u8 *buf,
+			   size_t count)
+{
+	struct spi_device *spi = to_spi_device(data->dev);
+	struct spi_transfer xfer = { };
+	u8 *tx, *rx;
+	int error;
+
+	/*
+	 * The read has to be one full-duplex transfer: the address byte and one
+	 * dummy byte go out while the payload comes in.  Split into a write and
+	 * a read transfer the controller hands back the bytes it was sent
+	 * instead of the payload.
+	 *
+	 * Both buffers are mapped for DMA as is, so neither the caller's buffer
+	 * nor a stack buffer can be used.
+	 */
+	tx = kmalloc(count + 2, GFP_KERNEL);
+	rx = kmalloc(count + 2, GFP_KERNEL);
+	if (!tx || !rx) {
+		error = -ENOMEM;
+		goto out;
+	}
+
+	memset(tx, 0, count + 2);
+	tx[0] = reg & 0x7f;
+	xfer.tx_buf = tx;
+	xfer.rx_buf = rx;
+	xfer.len = count + 2;
+
+	error = spi_sync_transfer(spi, &xfer, 1);
+	if (!error)
+		memcpy(buf, rx + 2, count);
+out:
+	kfree(rx);
+	kfree(tx);
+
+	return error;
+}
+
+static const struct nvt_ts_bus_ops nvt_ts_spi_bus_ops = {
+	.read = nvt_ts_spi_read,
+};
+
+static int nvt_ts_spi_probe(struct spi_device *spi)
+{
+	const struct nvt_ts_i2c_chip_data *chip = spi_get_device_match_data(spi);
+
+	if (!chip)
+		return -EINVAL;
+
+	return nvt_ts_probe(&spi->dev, &nvt_ts_spi_bus_ops, chip, spi->irq,
+			    BUS_SPI, dev_name(&spi->dev));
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

