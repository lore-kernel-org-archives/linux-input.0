Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798154989;
	b=ZkK2ZxUAEsPPpEhDOY5u8d9T/zc/kJZFcB/dFBhETZ4o+hJvFGPHOsvvWjcLDx9+OC5r
	 cWd+Xr2OBelt2dbMKE7wrmkMZQUyHxdA0dV+xIwU0RSe2M/HIesWuhKDY4A4mUrU0Wbcl
	 btyjyto90WxDd4BWqRSkmhbzuXo/YurVrwGTTVttSiZKMpVvliV6/EynRerzwsCdXvVyb
	 2PS75dRwA1yyE/crYrJr8dBy0lgeAyQ4ik2dw4hOlqb4zBrrk8kJ5F/hy+hdcZ2mza4DN
	 skM183k6h9eiy2Fspy2T+CcgjE0lN4//ZqHRSrnQEaJFIPCbxMWLJgLbAOhJVtb1vVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798154989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lM3/D3Hh2Bpwi/X+eKZeHIlNXxWjlImuDd10ga0OgP8=;
	b=XTCqYLoQg8/PVVg1/APGHsmbJVij2/rSqH+y9G/dEOuxo5nTkfemyTmtcoKcq0J3Nw2A
	 Y9C5AAPJh9vJZ9Z0EVW3fOxvgbpssswHAhsIPq0tC6D5nQRVtxr+9W8bycDZW8YaLiGjy
	 A83PT3R9pQsSvmn8kT3uGYO1R0eW6HYrOjuzmZBQRIq3Tl9OVKimsb/GTqbHZJ8tbHYf+
	 e+x4Nq62fKzR0/CeTfUQN0H5ZCqUdaYo112XFgmRQIdTizcjNsm2ssJZL9ffrXN1mwdUw
	 zlKmp986hAbAui7Otb99rrbbyOidESzIyQE+MWrAAY3Wj9H+b35YiGxtZABE81GUjOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IkGU47uO;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA907606A326
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 23:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA907606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IkGU47uO
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f13c94e364so1410329f8f.0
        for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 15:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798154987; x=1798759787; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lM3/D3Hh2Bpwi/X+eKZeHIlNXxWjlImuDd10ga0OgP8=;
        b=IkGU47uOsDxdkDRIRNGy/hf9GhPXJiAWZ4lmjmMBBzQlt+Zq77boGztHtbOwZOt/wi
         PdhrciUzqV7NoaNYAxsWeV6Bnzf1EeJmViBQvDbVCmtdme/pctuIdbmgGfq2KaKp53vU
         cWTnwStqd58JtpfiFixivOohbV1EcACQBDX9ohkVc0/YpwEGz5UP1EMsUZKBogUffwl8
         6FGIgpWz485IodOzdpPbgVregvYDzzXISYIjMhVPsxv6hgySiGwqEZQMNFe1b8FYX+dv
         euWlTkrNjJvlM+c1HZjAocZdyANfgGTdMPn5QFyIvpf70znPZBGi8G6ksurK9brq6ymr
         AklA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798154987; x=1798759787;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lM3/D3Hh2Bpwi/X+eKZeHIlNXxWjlImuDd10ga0OgP8=;
        b=V+UIiXB12aydJucUvzHltIzke89hm22daEy+ufKL5LF4zbhhiO9r4zkE9SZrAxWXK3
         GmlUZWwLNhzlvZv8SrK7m9GbTaTvBN13dF6qSmTVe2R5dk3hBTkEq5hLKqx1tx/aJG2u
         7V3IN2UshF2bOI5JppGIf9LtVvh/SzS1R9yKQ82ngnyvf+d0RWrKkdZvZ2lZo7q2pMRe
         Z/982XOW8dGJAxD2nTmDrLAeSsSYlFyBRweiI+RxkZTKKgmH03+3NUbDTFJ/yImfJRSz
         VXgIZTVQDuRvtfBClpBfCCSSy1C8OZoTcFGyrl1MH3z43QxHRk2rlmy+Vj3bRfgg5o/U
         QdWw==
X-Forwarded-Encrypted: i=1; AL+hErFjK35gi4uJs8y54PIDOweJR5xoB/RvKfSjPUPY39luVSvc4chJ5mnip/fpck72SvkBxdNxgQDDk/PmFA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHZdaL8yhyooRQYuHS6r4rFxyW2mXLcNjSnbc/0H4z6qlRYux0r
	KVv3vebMXbXtqJOYVMwLZGcsfL/ng0FebyCDDT3x8uYJwAqWFPGQI3qp
X-Gm-Gg: AZFdTZfXo18Fnxa3goXy97NRD4JQxJ0qy+xchJ+T/VfilfJ3jcRXPJFzYG32TW1MzwE
	n27CG5ToNj+ysL/lVsJfGl010TxJiMH8gD3pXLRfqmmRpQy/Bn8zUp4UhFQTAz44zy0naATDKUX
	2rNnIlUX/kO2wCYH9ay59tptcmIVud3ShWJY2j2PVLb+Bq7byAk+lIkmhyReykFTZpMVCJ1gA5V
	WqqExSbVjUcc7JLtitWiK4C0l6hi4H4G8yQfN3ScWco/geXSA6pYIfvMsC+MuyJJUJBAdWDYIkC
	mpf8IMkY4yhj+okctU0nqpqY3agU2fn8hNlmwWlO0WTXiw4y9Una7W1xaIfJcUs3Qg+VfD8rjYD
	b0GO2lVKYdVAmXi9VTI5V/fa0S2QJbyJ0vdjoO8BD1bbPotQF9XpYpT1ymbDZFz79uf1zigAsXO
	bOBIXtTX1/FFWkY71au0HfTJ1033KRS3vjfSsfL1a58zMqz5ZMTSkdxboYbilvfWymL9IKofq7/
	o95bEUjoAGaVyZMBLL5xeOZ+CYeXTjLBf2DJpRwMoUQHeeO6dQsasY08vahxZBphMSShDYyzIBg
	Qu2loka3r5sLbjIX0bgFDP5EWMM/sbdU1KSLXLfdRFp34hSHozb/9xr7mMistufTRMCZWahTKde
	OqSBsg48EAin7I+pbLZTkEUsun8UwoH0gO8Y=
X-Received: by 2002:a5d:59c1:0:b0:4bc:38c7:aad6 with SMTP id ffacd0b85a97d-4effbcc9eb6mr17015171f8f.36.1798154987252;
        Thu, 24 Dec 2026 15:29:47 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm24695550f8f.34.2026.12.24.15.29.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:29:46 -0800 (PST)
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
Subject: [PATCH v7 3/3] platform/x86: lenovo: Supply Yoga Book actuator properties before probe
Date: Fri, 25 Dec 2026 00:29:35 +0100
Message-ID: <20261224232935.572695-4-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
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
The bus removes its name symlink before the final removal notice.
Key each borrowed provider reference by the client address so a
replacement with the same name cannot take over the old slot.
The I2C core removes the software node before the final notifier.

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
 .../platform/x86/lenovo/yogabook-haptics.c    | 114 ++++++++++++++++++
 3 files changed, 126 insertions(+)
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
index 0000000000000..35bd67fa61874
--- /dev/null
+++ b/drivers/platform/x86/lenovo/yogabook-haptics.c
@@ -0,0 +1,114 @@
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
+#include <linux/xarray.h>
+
+#include <dt-bindings/input/ti-drv260x.h>
+
+struct yb1_actuator {
+	const char *name;
+	const char *controller;
+	unsigned int pin;
+};
+
+/* A replacement client can reuse the name before the old removal completes. */
+static DEFINE_XARRAY(yb1_providers);
+
+static const struct yb1_actuator yb1_actuators[] = {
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
+	struct fwnode_handle *node __free(fwnode_handle) =
+		fwnode_create_software_node(props, NULL);
+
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
+	const struct yb1_actuator *act;
+	int ret;
+
+	if (action != BUS_NOTIFY_ADD_DEVICE && action != BUS_NOTIFY_REMOVED_DEVICE)
+		return NOTIFY_DONE;
+
+	if (!i2c_verify_client(dev))
+		return NOTIFY_DONE;
+
+	for (act = yb1_actuators; act < yb1_actuators + ARRAY_SIZE(yb1_actuators); act++)
+		if (!strcmp(dev_name(dev), act->name))
+			break;
+	if (act == yb1_actuators + ARRAY_SIZE(yb1_actuators))
+		return NOTIFY_DONE;
+
+	if (action == BUS_NOTIFY_REMOVED_DEVICE) {
+		put_device(xa_erase(&yb1_providers, (unsigned long)dev));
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
+	/* Keep the borrowed GPIO reference alive for this particular client. */
+	ret = xa_insert(&yb1_providers, (unsigned long)dev, provider, GFP_KERNEL);
+	if (!ret) {
+		ret = yb1_add_properties(dev, acpi_fwnode_handle(to_acpi_device(provider)),
+					 act->pin);
+		if (ret)
+			xa_erase(&yb1_providers, (unsigned long)dev);
+	}
+	if (ret) {
+		put_device(provider);
+		dev_err(dev, "failed to add actuator properties: %d\n", ret);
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
