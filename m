Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408391;
	b=PAUZExGYZmh6Iq3bJqqQyFhS9kkuB0i070/h+G2Z0scIvyqeNkJV0EmLF3hyT+oZPjzc
	 ovoZHczGUAzjLSCRJGQwk+oARSoSkCnxsaAaBLsBeeUfGbJOGjMPoGPWE+8ouXY1NYViw
	 rakT07IbM7L/X3bzrR5LQBUOfWrN5xa7Tw9nGacZb/buD16WqWsdNg5GbkPqplDY8cyqW
	 yEtl0ajQjgdmihr/6TVrZxfGRwbxX6sgn+YiP+bW35E2hCasWCL1G29VIjRZ+fr4ElBaJ
	 yjNaYAXGArXQhxe/e2l9/EBI8WEVrqxLud+DSw7wVg7i+6x2I3iaLfNVkDYEtxx5BOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408391;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cxpUn6KqKirqYGSsBrm8g9TOYofiJC9ca4LMpbiCejU=;
	b=sp/lXEem01ub/PQD3nyJRzNRWF4A0yqwIvpoy95GWZk7/EoT6ByEYcqp42EtHPTQS/6L
	 ta1uirmEMM6fyEv29MRi/T2D1XlbChmiyccjwvulrY24uXhS1IynslWv1r+87zVWdUS6j
	 vSCreen23aJsHG89WiG0LvGH5w6IV6qv/IRfL6fiQgKt5PlxYS17AICCHTQuDfUUGhoX7
	 p9zO0uJ7t9WTd+5vIaON4jEJ7MxyzDl6bP2CaudQBVxmimb7++er5sx+wUV48zCHeQ+Cg
	 RwdNoR8lG1GBhQqXiEPH9DcI/1Ni/AyfeUJQamA0Oy3SF+noFp/503hyHDMNb6ibt9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="EHsh0K/Z";
	arc=none smtp.remote-ip=203.205.221.210
Received: from out203-205-221-210.mail.qq.com (out203-205-221-210.mail.qq.com [203.205.221.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F85606A32F;
	Wed, 16 Dec 2026 08:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09F85606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=EHsh0K/Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797408382; bh=cxpUn6KqKirqYGSsBrm8g9TOYofiJC9ca4LMpbiCejU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EHsh0K/ZgDxZ8VCvzfrizVzNmZc4u73GntTFqNLHUr6cXGCaYu6FiBxnRgBh0D8Ac
	 3q2FBI9BqQZKgnMn6VvzCeS1qqBCpD334ALveq7B8AOpVPZvdDBf8p0U7MYBKo9tJi
	 JCPbAhoBSGWHsBrfb5IWxNUJsjHGXEc2J9OjU72A=
Received: from HF ([183.15.201.1])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 184A8ADC; Wed, 16 Dec 2026 16:06:04 +0800
X-QQ-mid: xmsmtpt1797408377tjyyk0842
Message-ID: <tencent_DD1F84AD4F79BF76A81DE34D1FDE5657DF08@qq.com>
X-QQ-XMAILINFO: MDn9VHkQNqMSLRVF2Esp9Rv16cdXKPpDWOkaiUvJS6X/uQPDkQJjXtXQ1qW0Iz
	 A48SHhuIXUuBTyYnXW2K4eLjVu8wPbxzvcSItloBiyDHQ9Af55MlDHIPdjIaV7f5JZeDxzmpx+rR
	 hFULlxhPIfC98Ur4bskiXrDUuVoSam0quTAtSIuhnaxbh5gVGM1WT6kDpLXfVRoRqZSIyihkxGV9
	 1A9MCTmC/NdPdpDNyeGBT42NrZBgiTiBTXsHKAHgYumgMFSbXlQW4eAd8mVbw5nTbAikXG+clhns
	 JB0Cz35iBQDBFWziM9Mu5RDNuY8osSONv2u+qWKm10WKdVE7hW7ZoPDHuyPIfOwzvDqHUqoysEuc
	 hyOdYAg0x6LLPWnKmDX6m/4KNlV8RMS8zEzepe2lDW1rv1JHlFSTLwMKrVRz4GYXrkdhVnJRH67e
	 EXh7JGtZ1rwJ4sybCwdxKhookoQAu0b8IAjMbLlZJAz+JokJnuBgyanJTTrn5xZ9EP+Hs5P7KwAs
	 CbWYKrhryzsEbkf3vRZhJm6CdkdYXSYQd4F+FqyesCnKiwPacdJue7ZydjQ+hDA4P6mSifFubrT7
	 81eT6KljY5GtQfIVlN7miKYXNLRuBhsptkFfBInDPveqRYRvreFUvQcEi1CZTACYrlYh90mpY236
	 NSssTkVkuQz8UsXfzaJLvX24VcuXVZU86r3nSgZO16lccJ/Pzduo5jollFf6xfFp8uHVc4JtVr/z
	 881be1VDP+FzDRYki6B0agGZiBQAV/MZGuyp4aPA2OFKIVzDv2lVgiNq/4y0zd1M74Se3u8lukFj
	 IuFSpG1HCevBM3DK1FU1MaOqQYPw3h7qBVGm7rtPsAU0gNzDoy+WitTFh2mYpJdftZtYFtQdNYv9
	 ozQsriXZ8ykMcPnfPDaLgeZs3cd4oh7dGTJggEcQn5VA41jGUVTjkLlVm5MDMLLCNcuU9xhiSXWs
	 ClY+dQE6gMonTZpxhy0oyPK1FXiyrpdTlqtAVoFP7MLUnJbrlQW5dyfVQ3eSHGYdmmK4C00ETfny
	 Qv6WH9BNok5LNSGl0leogsKHp8d+PQHASkUEZRcBypHaRy9Tuw6AbxTPESgcpax6XuijYrebSMCi
	 vBYIkqqpM/2G5OnEnrDCQmei8/xA==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Hefei <3066883572@qq.com>
To: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-fbdev@vger.kernel.org
Cc: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dmitry.torokhov@gmail.com,
	lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com,
	pavel@kernel.org,
	griffin@kroah.com,
	rydberg@bitmath.org,
	deller@gmx.de,
	3066883572@qq.com
Subject: [PATCH v8 6/6] backlight: add VIEWE 7KF82 I2C backlight driver
Date: Wed, 16 Dec 2026 16:06:04 +0800
X-OQ-MSGID: <20261216080604.1798-6-3066883572@qq.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <tencent_9D9FD0E629EBB713B56F5CE163C12AFFDB05@qq.com>
References: <tencent_9D9FD0E629EBB713B56F5CE163C12AFFDB05@qq.com>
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

Add an I2C backlight driver for the VIEWE 7KF82 module MCU at
address 0x45, register 0x86 (brightness 0..255).

Signed-off-by: Hefei <3066883572@qq.com>
---
 MAINTAINERS                            |  1 +
 drivers/video/backlight/Kconfig        | 11 ++++
 drivers/video/backlight/Makefile       |  1 +
 drivers/video/backlight/viewe_bl_i2c.c | 83 ++++++++++++++++++++++++++
 4 files changed, 96 insertions(+)
 create mode 100644 drivers/video/backlight/viewe_bl_i2c.c

diff --git a/MAINTAINERS b/MAINTAINERS
index e56c881..10e5fb6 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29594,6 +29594,7 @@ M:	Hefei <3066883572@qq.com>
 L:	dri-devel@lists.freedesktop.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml
+F:	drivers/video/backlight/viewe_bl_i2c.c
 
 VIRT LIB
 M:	Alex Williamson <alex@shazbot.org>
diff --git a/drivers/video/backlight/Kconfig b/drivers/video/backlight/Kconfig
index dbf4ca2..fbf02c1 100644
--- a/drivers/video/backlight/Kconfig
+++ b/drivers/video/backlight/Kconfig
@@ -529,6 +529,17 @@ config BACKLIGHT_LED
 	  If you have a LCD backlight adjustable by LED class driver, say Y
 	  to enable this driver.
 
+config BACKLIGHT_VIEWE_I2C
+	tristate "VIEWE I2C backlight"
+	depends on I2C
+	help
+	  Say Y here to enable the I2C backlight driver for VIEWE DSI
+	  modules such as 7KF82. Brightness 0..255 is written to the
+	  panel MCU at I2C address 0x45, register 0x86.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called viewe_bl_i2c.
+
 endif # BACKLIGHT_CLASS_DEVICE
 
 endmenu
diff --git a/drivers/video/backlight/Makefile b/drivers/video/backlight/Makefile
index 3446971..d716ffe 100644
--- a/drivers/video/backlight/Makefile
+++ b/drivers/video/backlight/Makefile
@@ -64,3 +64,4 @@ obj-$(CONFIG_BACKLIGHT_WM831X)		+= wm831x_bl.o
 obj-$(CONFIG_BACKLIGHT_ARCXCNN) 	+= arcxcnn_bl.o
 obj-$(CONFIG_BACKLIGHT_RAVE_SP)		+= rave-sp-backlight.o
 obj-$(CONFIG_BACKLIGHT_LED)		+= led_bl.o
+obj-$(CONFIG_BACKLIGHT_VIEWE_I2C)	+= viewe_bl_i2c.o
diff --git a/drivers/video/backlight/viewe_bl_i2c.c b/drivers/video/backlight/viewe_bl_i2c.c
new file mode 100644
index 0000000..bef7ab3
--- /dev/null
+++ b/drivers/video/backlight/viewe_bl_i2c.c
@@ -0,0 +1,83 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 VIEWE
+ *
+ * I2C backlight for VIEWE 7KF82 DSI modules (MCU @0x45, register 0x86, 0..255).
+ */
+
+#include <linux/backlight.h>
+#include <linux/i2c.h>
+#include <linux/module.h>
+#include <linux/property.h>
+
+#define VIEWE_BL_REG		0x86
+#define VIEWE_BL_MAX		255
+#define VIEWE_BL_DEFAULT	200
+
+static int viewe_bl_update_status(struct backlight_device *bd)
+{
+	struct i2c_client *client = bl_get_data(bd);
+
+	return i2c_smbus_write_byte_data(client, VIEWE_BL_REG,
+					 backlight_get_brightness(bd));
+}
+
+static const struct backlight_ops viewe_bl_ops = {
+	.options = BL_CORE_SUSPENDRESUME,
+	.update_status = viewe_bl_update_status,
+};
+
+static int viewe_bl_probe(struct i2c_client *client)
+{
+	struct backlight_properties props = {
+		.type = BACKLIGHT_RAW,
+		.max_brightness = VIEWE_BL_MAX,
+	};
+	struct backlight_device *bd;
+	u32 brightness = VIEWE_BL_DEFAULT;
+	int error;
+
+	device_property_read_u32(&client->dev, "default-brightness", &brightness);
+	if (brightness > VIEWE_BL_MAX)
+		brightness = VIEWE_BL_MAX;
+	props.brightness = brightness;
+
+	bd = devm_backlight_device_register(&client->dev,
+					    dev_name(&client->dev),
+					    &client->dev, client,
+					    &viewe_bl_ops, &props);
+	if (IS_ERR(bd))
+		return PTR_ERR(bd);
+
+	error = backlight_update_status(bd);
+	if (error)
+		return error;
+
+	return 0;
+}
+
+static const struct of_device_id viewe_bl_of_match[] = {
+	{ .compatible = "viewe,7kf82-backlight" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, viewe_bl_of_match);
+
+static const struct i2c_device_id viewe_bl_id[] = {
+	{ .name = "7kf82-backlight" },
+	{ }
+};
+MODULE_DEVICE_TABLE(i2c, viewe_bl_id);
+
+static struct i2c_driver viewe_bl_driver = {
+	.driver = {
+		.name = "viewe_bl_i2c",
+		.of_match_table = viewe_bl_of_match,
+	},
+	.probe = viewe_bl_probe,
+	.id_table = viewe_bl_id,
+};
+module_i2c_driver(viewe_bl_driver);
+
+MODULE_AUTHOR("Hefei <3066883572@qq.com>");
+MODULE_DESCRIPTION("VIEWE 7KF82 I2C backlight");
+MODULE_LICENSE("GPL");
-- 
2.55.0.windows.5

