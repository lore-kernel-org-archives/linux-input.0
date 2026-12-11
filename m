Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959501;
	b=1XVOFQe8xV5oGtgzxWAHsoh57IORZSXPc+uBs6Fiuo40w0seQ2l19XwxsHMhTKGZQzGz
	 Px9x2CPCzmsyC6sH2hNN+xv9RRSlBhnkwq/XB8iS7XYwprqMITmLocTZtNOP8TZfnphkd
	 DqAzsASsLqlMnjbgZVycCkICRQq3CzOPaw3qMQ7Q0m+PST4N53uLjO30ouvxEZzm7TdkF
	 fvoI0koSQkU0gFPt2zFfbqqUnSgyaGOlbUhqrJqwF/jYp8dFUlVQgq0bbFYAloGUlEoA2
	 DucYEynUzFJ8LzE9n8f5u84uoyuB29fD2I4dtkj5IVp3dyTzHRdhZ4a276i4R1ag2Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959501;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cxpUn6KqKirqYGSsBrm8g9TOYofiJC9ca4LMpbiCejU=;
	b=AJU+BbF4haCqdZw2jzcYl0huzPZ3snuaBhlUewv4vAmkNbRhZR4l+aBazzCVSkUD+BaM
	 SXFKJoTCqW1V9jbG4wJ069LlFq+BRSX8mWFEIFyuZioFZRBXyIjHK4UPqks55BOt1fT2x
	 RlV/U0amvkDwke+l3Jnx6EKQkkgO6KGys4jHzKQrOrb68DSwKp4PzPJrpwqtPRFT3uS52
	 1qRV8WjKolaxMFLTMTwN8bnlFyLX64SmmzT4daBa+0lfeF22Xqz/eHL9e3rJFFBFBWKYP
	 swrLgJyzX0VfGbxc8aSpy1CfJVKOWCnBSiqPxyZOV/AQ4EeG71cGVRBsP8uZKoelcoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=w1D+SdPV;
	arc=none smtp.remote-ip=203.205.221.205
Received: from out203-205-221-205.mail.qq.com (out203-205-221-205.mail.qq.com [203.205.221.205])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD18F606A32D;
	Fri, 11 Dec 2026 03:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD18F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=w1D+SdPV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796959492; bh=cxpUn6KqKirqYGSsBrm8g9TOYofiJC9ca4LMpbiCejU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=w1D+SdPVWkhCK9y1m+VDnfn8bu/N599a3qAm5ktwh+Ax5F/rHdzLp1/zv3lN2Oggh
	 9ahgfyLwsyNLedn1xAsYgCutKzYtDrgtv5SYcUzCfKr5Jb90YVqdmMWz4WNOq7aCKu
	 U1gb9RG/oyMuhuMPeP17JhPZyM1AECVWBr6n+9Qo=
Received: from HF ([183.15.201.1])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 620234AE; Fri, 11 Dec 2026 11:24:32 +0800
X-QQ-mid: xmsmtpt1796959487tzcnrq97g
Message-ID: <tencent_73EF500BC6613EEEAD74BE2309B39EA67E09@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5jzpVBdqnRs+/hrAccFFR0Jv6yEQQ1uL5M3O6yHIY8+drrvz8qR
	 OPJcbpUpYOBoLKSY63hghdpF1Q6YFGbldNfeC85WsLgDnv62k/Is2iI1/y/0JjF6i6yl2El5cCPj
	 TFHmpF57dXoA7b0R/+K1eDrQN46IM0UTgJBGdxQDWqr0exNL2BhTCy9pA8abmUegjjeWXxtI+NPF
	 JduTgKPiVVhCVCokbmqIYXPMd0Ra6+t3pFbjhskJSsbe5vRb6KVju18sYlEHc460Pnqr5tSaXWID
	 25qGKzllShaEhRLsU52yzH3ASdKQDy5O76NDNsuA7dSO6FvxVwvFfmGj1LVeA91VprTYwrWaVHWP
	 ln5Fc1e4yuqJY4MGpss3rDnYm4ZlVH+TcT2uvlDun0vBlK2R+F4DNxEHn7FFLRCC4Rdr8VLsJ+tQ
	 YtTmPxvKCC58Ob8WwY41gvKmgPsHOZ9sTr5FPaRi/PsHQUoq++AnZWebeRmpgUoYcI9fB4Ssgu5V
	 6AmLBbLWRgu8UzNJvCjjEQB2tNAM57bZiOdzXeJxte4SRZwfQ7f6M5zcSTVzNaCW6BF9RyjWqYzU
	 GyLJVobOnMzkSC1CWwiohMBKz1mlBXzZZOwMTZTBV6/6NdmYFzfYNDuo5z5LDz5XzM1onzpubc/3
	 5jebbL3Yk3nZQ9fIYxxk+R4ho9XoLad8T39JIDue10QYxIxqHLak9yt9JJCb9QfU6P+1obkLkoer
	 EAguzqmE6PBiJEwuM20MIOt/M/R14xoH9uQml+CK2P0OyRLyFXWkEgUTCF7muHkd7NKD9uGVSVTg
	 8hIWUN/2znsbbKyXIrFXHb1O4JsQCfuOMlnBOzI40zDzuOn4F5e9XuJEOo27o/yXKI+ZXfWV+vw7
	 EmDPSNsas1hS8tAQEM76pX2+9QkhnytGkd7RPYCz+Em7qI+2Ov6oGoku6fNIptNYvk8YCPW6E2CE
	 VjkAif/dPo04YsVetneep3b82zPPzGeZ/yuOfFOrj9GikB3iAgNHC26JCXw7bnJFauu9SU6cg9jT
	 RYWyG7OXPNx7YgzOMm0W4QyP7nZWqSk2WccGs1mr7THkkTlV4lTGJfB4nXGivIaCAOF/m4aiMdBv
	 D8e+iu
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Hefei <3066883572@qq.com>
To: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-fbdev@vger.kernel.org
Cc: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	airlied@gmail.com,
	simona@ffwll.ch,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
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
Subject: [PATCH v7 6/6] backlight: add VIEWE 7KF82 I2C backlight driver
Date: Fri, 11 Dec 2026 11:24:31 +0800
X-OQ-MSGID: <20261211032431.586-6-3066883572@qq.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261211032431.586-1-3066883572@qq.com>
References: <tencent_C93E80ACC0BEB9083D9EE87E575073C67D09@qq.com>
 <20261211032431.586-1-3066883572@qq.com>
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

