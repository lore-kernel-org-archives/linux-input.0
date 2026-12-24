Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148069;
	b=jTNexCVKt31kZYlEsDCU0cSqNl8gR0EFAIy1RzpvVAAR3fuHjwGp4nUln+rTtRP9AsAS
	 K1YN8S0jj7n9SGXVqRQEGQrWF8E2RCux58V5+XjT4b/djj/GNnQrnqnHs7K8+y9uY0MfF
	 rTgFNOxT6qv3VpvCYD9BEKblN81GY7hPrUXoXmvsb/Q/3OwThbJdPO6AsUX6wmM1OLm03
	 tuPWb0RnMP06quGKQUtxk5bLAT9hYqctxik/vu+K12YRUthrkUnG4Lv/7V2Q9PYZdvNPA
	 IR9AI7DPTuUQfLvLpyzoAZHD5FegSsrex4LiToCXiQWpHLGaDEy4aZsOnSkY1XNHRCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c6XCCnvl5+vAgqfLb7cjjhXvsUaSJVgoSHP2iL43x1Y=;
	b=JF0I/NTbGpbWog9WpK034cxi+vzR4Qsf9NjwdrF0g543U87P3sxAG9PBF4zPLgMjfG23
	 qL+/8WEzucmju9QC7brGmETIcjDIUA0HO40ObCo3q5BJt0U/KvCF48rioICIIhOmm4Bjm
	 zp7AdCPG+ErhmIa3AqiDVwho1C95BcxAp/KHofS7QnZiSbwSjxcrcJiFkhZTImj1x9L6G
	 W17BfyV28d2cx39GgWia3GoTLGGYpmRZQGiHLnFvSA5n+u9sIicE6LXbXdeDPltVBRWmF
	 n8eBOKhpFKjReJ5Pwc9Cg2bak41vkGryxEab3c9YIyhhHOhB7dCJEWr9I0t7QUQ2MCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=emHUDdmy;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38BAB606A681
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 21:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38BAB606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=emHUDdmy
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso412328f8f.1
        for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 13:34:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148067; x=1798752867; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c6XCCnvl5+vAgqfLb7cjjhXvsUaSJVgoSHP2iL43x1Y=;
        b=emHUDdmyzo+ojSjUAKk+DRzqsW6BCROTaK74eq0qwJJvhYy/tmbrps3W0fVHF1LLq+
         Nh2orV8gqKPlWtMAHH0u4ufBcFgrXYUAkiP3OxFBIbgTOSm0m5zdLC+UsC/9OAB3PZlY
         lA/eh4xUz3xMLn6kWycc/QpsYNPcMbJ+Y0PyJFkFPHSJGCk+vO8cGVId3XyiJ1XKYest
         ybKhNSO+gE//Y1IWtH/rbqTgewaEwCjd4vrgYuFfpjLSsLc7mTBdQmVWIoHH7HN7OyH9
         zQpJrOBQw127/8fNAOOvV2jnaFtHzSlmV7sPS8Nffg2JurK9DTpDSbXLqSE01e5TyC04
         okCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148067; x=1798752867;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c6XCCnvl5+vAgqfLb7cjjhXvsUaSJVgoSHP2iL43x1Y=;
        b=TfdXzbBFdp3FRrrVqotT49hRtpoN5PgaHAWtncTUTKChT9AA8lWa/diAQ7OStDVeC4
         Q0leY96oNo8xERBzBja9MAqkKwUNR2ZSpMMiBpqhpbqYeiy5ozx62appdSVnDKHI9shp
         SFmatfbiOEE/x3X/7maqMDh2qOlS9TGaJ41DJ2UVf0WpdE6KZL8Z8ZpP5E9L4LNdXsBi
         B7eu+L2JSscX1b/dIsayc5fASqUnlXb8UMaLnxOdPdHieK23uwgbLU9UyR/zGjpxrC+G
         Mv3xtCgvmadxDCHNsZUrkfcbupaMv+ODXPBYIdLnMHgF3ltmYqykLNI7Wuo83HOQ3yhs
         58/Q==
X-Forwarded-Encrypted: i=1; AL+hErEhLeIjmSTeYAxnScubpg+eSQUBbDQ7JpYRz9Ma1hYkFJfdvnc8cMbkFtXL4VSFUbakt9w8AArRXYLakA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEQnTDPY4rzniSxEqY90YlcOmC3MrYfHzXz4r3a8egdUftI/XNd
	6tU1h5voIxRYtbmKldjdRoQQWCqkQXV9Ew8ayKpSgDsPTdqAtFcdOF17
X-Gm-Gg: AZFdTZf0+uwF0ki/G3vgv7+wGVhCmX9vvS4XkDfpGMi/b+wjlFwVbIpUtiQLPtHklle
	tLksyGoiQFEYgLDyTAE+jwQl9UvvtH8PzGqFuve6Vv4+YKdz2w4ORfAFvJIht7rd007gdRMqxvd
	opgqs2lmrvaiW85ygbjXySmMwSpiFJaisVCl9pCiOBcovhqir0TdphwkKpJ1zDLJE9XlOmt57ST
	dbY0qSudYm7wcZpk5yDY7x9hATy1ucl/nD8zDfBEJm0KShnEIh40sB1vUeGqX5Nbnv8onHaudqA
	hV1v8svCujL8xv/+B29V7ck+CHxaGKC8aMAjT4lzgehzw772/n/sOVOeIv0Uo6VIVAczoCaRip9
	vwV/yYY7qNG7Zq1fSA5pAj4VfyX/vf4uK5Ptvo8PWJChn91L5a6B4jyjKaUVOZFrmdTXLkU4RdA
	BGZxQx3s6xdH0BTThmJhsLW6qZ7S//pFnMsxZoPr9i6pgnmrqVsfFII8OSjJwbq5oBIk+bPnXAj
	7nCHrg24UPNuuYB6J58keY/EUSI37Gf9sFmk5sM8ur78AzYgiatMB80jAybBQHwMyuhGmmtheAn
	f44Sfmyxi/zGR8d2SxsVO+GLKCwGNIYmEDY0rnuLnPteMGQ8hylfB6gu/mgyDc82XGBb+84nKIz
	IcWj1Ue+BD93uddPmP9TvpiC0JkUPtgQ/7+I5JfSTQWq+DsZPbDd/6R8O
X-Received: by 2002:a05:6000:2512:b0:4f1:412e:ccc1 with SMTP id ffacd0b85a97d-4f1412ece73mr12136904f8f.14.1798148066593;
        Thu, 24 Dec 2026 13:34:26 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:8fab:8939:85a5:aa94:2f56])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm22703787f8f.48.2026.12.24.13.34.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:34:25 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org
Cc: mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	i@rong.moe,
	linux-input@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com,
	dmitry.torokhov@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 3/3] platform/x86: lenovo: Supply Yoga Book actuator properties before probe
Date: Thu, 24 Dec 2026 22:34:13 +0100
Message-ID: <20261224213413.404893-4-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224213413.404893-1-mauriziocasciano7@gmail.com>
References: <20261224213413.404893-1-mauriziocasciano7@gmail.com>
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

The YB1-X91F/L firmware enumerates two DRV2604 devices but omits
their mode, library, rated voltage and enable GPIOs. Register an
I2C bus notifier before ACPI enumeration and provide the missing
properties on client addition. This covers late adapters and
driver rebinds without detaching a working driver.

Keep the GPIO provider referenced until the client is removed.
The I2C core removes the software node before the final bus
notification, so the notifier only drops its provider reference.

With the default voltage settings, both DRV2604L controllers on
the YB1-X91L report failed auto-calibration even though the keys
vibrate. For the 205 Hz AAC ELV1030A actuators listed in the
maintenance manual, the default 0x90 rated voltage code requests
3.56 V RMS at the default 300 us sample time. The 0x90 overdrive
clamp limits the peak to 3.06 V (TI SLOS866F, equations 5 and 9).

The drv260x conversion maps 1800 mV to 0x51, one step below the
0x52 in Lenovo's vibrator driver. This targets about 2 V RMS on
the DRV2604L without raising the clamp.

Dmitry Torokhov requested keeping these quirks in board code.
Sashiko flagged the borrowed GPIO reference. OpenAI Codex assisted
with implementation, testing and the commit message.

Link: https://lore.kernel.org/r/ayys1-Mdc1o_huii@google.com/
Link: https://www.ti.com/lit/ds/symlink/drv2604l.pdf
Link: https://pcsupport.lenovo.com/us/en/products/tablets/yoga-series/yoga-book/downloads/ds119813
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 drivers/platform/x86/lenovo/Kconfig           |  11 ++
 drivers/platform/x86/lenovo/Makefile          |   1 +
 .../platform/x86/lenovo/yogabook-haptics.c    | 109 ++++++++++++++++++
 3 files changed, 121 insertions(+)
 create mode 100644 drivers/platform/x86/lenovo/yogabook-haptics.c

diff --git a/drivers/platform/x86/lenovo/Kconfig b/drivers/platform/x86/lenovo/Kconfig
index d0bfa6673bcd1..8ff8f31414651 100644
--- a/drivers/platform/x86/lenovo/Kconfig
+++ b/drivers/platform/x86/lenovo/Kconfig
@@ -242,6 +242,17 @@ config YOGABOOK
 	  To compile this driver as a module, choose M here: the module will
 	  be called lenovo-yogabook.
 
+config YOGABOOK_HAPTICS
+	bool "Lenovo Yoga Book YB1-X91F/L actuator configuration"
+	depends on ACPI && DMI && I2C=y && GPIOLIB
+	depends on INPUT_DRV260X_HAPTICS
+	default y if YOGABOOK || X86_ANDROID_TABLETS
+	help
+	  Provide the missing firmware properties of the DRV2604 haptic
+	  actuators before their I2C clients probe. The actuator driver
+	  itself can still be a module. Enable this for the Windows models
+	  of the first generation Lenovo Yoga Book.
+
 config YT2_1380
 	tristate "Lenovo Yoga Tablet 2 1380 fast charge driver"
 	depends on SERIAL_DEV_BUS
diff --git a/drivers/platform/x86/lenovo/Makefile b/drivers/platform/x86/lenovo/Makefile
index 12816d8d5e24a..fa962b12e85bb 100644
--- a/drivers/platform/x86/lenovo/Makefile
+++ b/drivers/platform/x86/lenovo/Makefile
@@ -11,6 +11,7 @@ lenovo-target-$(CONFIG_LENOVO_WMI_HOTKEY_UTILITIES)	+= wmi-hotkey-utilities.o
 lenovo-target-$(CONFIG_LENOVO_YB9_KBDOCK)	+= yb9-kbdock.o
 lenovo-target-$(CONFIG_LENOVO_YMC)	+= ymc.o
 lenovo-target-$(CONFIG_YOGABOOK)	+= yogabook.o
+lenovo-target-$(CONFIG_YOGABOOK_HAPTICS)	+= yogabook-haptics.o
 lenovo-target-$(CONFIG_YT2_1380)	+= yoga-tab2-pro-1380-fastcharger.o
 lenovo-target-$(CONFIG_LENOVO_WMI_CAMERA)	+= wmi-camera.o
 lenovo-target-$(CONFIG_LENOVO_WMI_CAPDATA)	+= wmi-capdata.o
diff --git a/drivers/platform/x86/lenovo/yogabook-haptics.c b/drivers/platform/x86/lenovo/yogabook-haptics.c
new file mode 100644
index 0000000000000..b754942b6a7eb
--- /dev/null
+++ b/drivers/platform/x86/lenovo/yogabook-haptics.c
@@ -0,0 +1,109 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/* Missing actuator properties on the Windows Lenovo Yoga Book. */
+
+#include <linux/acpi.h>
+#include <linux/device.h>
+#include <linux/dmi.h>
+#include <linux/gpio/machine.h>
+#include <linux/gpio/property.h>
+#include <linux/i2c.h>
+#include <linux/init.h>
+#include <linux/property.h>
+
+#include <dt-bindings/input/ti-drv260x.h>
+
+struct yb1_actuator {
+	const char *name;
+	const char *controller;
+	unsigned int pin;
+	struct device *provider;
+};
+
+static struct yb1_actuator yb1_actuators[] = {
+	{ "i2c-DRV2604:00", "INT33FF:00", 79 },
+	{ "i2c-DRV2604:01", "INT33FF:01", 47 },
+};
+
+static int yb1_add_properties(struct device *dev, struct fwnode_handle *gpio,
+			      unsigned int pin)
+{
+	const struct property_entry props[] = {
+		PROPERTY_ENTRY_U32("mode", DRV260X_LRA_MODE),
+		PROPERTY_ENTRY_U32("library-sel", DRV260X_LIB_EMPTY),
+		/* Keep the 205 Hz AAC ELV1030A below the overdrive clamp. */
+		PROPERTY_ENTRY_U32("vib-rated-mv", 1800),
+		PROPERTY_ENTRY_GPIO("enable-gpios", gpio, pin, GPIO_ACTIVE_HIGH),
+		{ }
+	};
+	struct fwnode_handle *node __free(fwnode_handle) = NULL;
+
+	node = fwnode_create_software_node(props, NULL);
+	if (IS_ERR(node))
+		return PTR_ERR(node);
+
+	/* i2c_unregister_device() removes the client's software node. */
+	return device_add_software_node(dev, to_software_node(node));
+}
+
+static int yb1_i2c_notify(struct notifier_block *nb, unsigned long action, void *data)
+{
+	struct device *dev = data;
+	struct device *provider;
+	struct yb1_actuator *act;
+	int ret;
+
+	if (action != BUS_NOTIFY_ADD_DEVICE && action != BUS_NOTIFY_REMOVED_DEVICE)
+		return NOTIFY_DONE;
+
+	if (!i2c_verify_client(dev))
+		return NOTIFY_DONE;
+
+	/* The I2C device name remains unique through BUS_NOTIFY_REMOVED_DEVICE. */
+	for (act = yb1_actuators; act < yb1_actuators + ARRAY_SIZE(yb1_actuators); act++)
+		if (!strcmp(dev_name(dev), act->name))
+			break;
+	if (act == yb1_actuators + ARRAY_SIZE(yb1_actuators))
+		return NOTIFY_DONE;
+
+	if (action == BUS_NOTIFY_REMOVED_DEVICE) {
+		put_device(act->provider);
+		act->provider = NULL;
+		return NOTIFY_DONE;
+	}
+
+	if (!has_acpi_companion(dev) || device_property_present(dev, "mode"))
+		return NOTIFY_DONE;
+
+	provider = acpi_bus_find_device_by_name(act->controller);
+	if (!provider) {
+		dev_err(dev, "missing GPIO controller %s\n", act->controller);
+		return NOTIFY_DONE;
+	}
+
+	ret = yb1_add_properties(dev, acpi_fwnode_handle(to_acpi_device(provider)), act->pin);
+	if (ret) {
+		put_device(provider);
+		dev_err(dev, "failed to add actuator properties: %d\n", ret);
+	} else {
+		/* The software node stores a borrowed ACPI GPIO reference. */
+		act->provider = provider;
+	}
+
+	return NOTIFY_DONE;
+}
+
+static struct notifier_block yb1_i2c_notifier = {
+	.notifier_call = yb1_i2c_notify,
+};
+
+static int __init yb1_haptics_init(void)
+{
+	if (!dmi_match(DMI_PRODUCT_NAME, "Lenovo YB1-X91L") &&
+	    !dmi_match(DMI_PRODUCT_NAME, "Lenovo YB1-X91F"))
+		return 0;
+
+	return bus_register_notifier(&i2c_bus_type, &yb1_i2c_notifier);
+}
+
+/* After I2C core initialization and before ACPI enumerates the adapters. */
+arch_initcall(yb1_haptics_init);
