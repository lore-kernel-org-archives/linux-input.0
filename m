Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079028;
	b=rVmvy+rOOY0RvQ2HOSKC5F6+WVYZYG/XR6f4M9uYmQxBvV8WbEmK0osfIZZvL7/LvzP3
	 Cp56j8b77dcr89T4oOj+HOl/zZHG93WLZVuPiOhde1vWdwG2/zTIxx/ELwvMa8F2LT3DV
	 7l35qD4kxbIIEt9sj09rU7rUUNPlmW11WIjwCmd88BO1U5ELKTO8n0QGdvZij5LyG8AJC
	 8dnOKooRYSCrywqBIaqgvH+6OjM+WV0gLr72osKeu0EthCPTyWfJW9Z4rmXlRV66SVp1V
	 XSva5cOQj7M7iiCbO15U0Bc1mab9UKIL0ZQ3rhNSpt9bwCiR3h5Qp1zQ8Z+tfsbrGrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=QjxyOzZ91albXHPW30nnsU91fKydJF2K6jA5VKUlUH0=;
	b=SPKXKNia8tDtCC8/2cAHVN8N/92Vw9IhHHOUj6NzlfEQuUgB5EgTzi9auAZiUl0hiqZY
	 vBSsWH9Bp40EoWveDBi64BuKqdNQ+l11vhF9YdplO51ol/S8dQuJMe4xFwpDDZ24lBAtp
	 6yPkax8BWacqdeEakQxfyuonxW+RV32034PY16PDAVQeZH6P56GDi9G3Mk3CqC1QvHbll
	 3oTrqvpht15bWXaHHPCekgAlOK0l5iANi4VtXOSLbHY6KUW/q1UrQmjf5G7klEgHYeQby
	 k9nuxJ5DJpHvSpPJmyfHF3BmXT6VUdYu2k3eLEtq3k82HO6xo0/E8TakX9ISTSaxmhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hwqdsYTP;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69463606A31A
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 02:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69463606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hwqdsYTP
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so1363837f8f.0
        for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 18:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798079027; x=1798683827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QjxyOzZ91albXHPW30nnsU91fKydJF2K6jA5VKUlUH0=;
        b=hwqdsYTPMPrtghzNfnoWhoyqstm0X7IANAARCOLFUQOiNWRHJD+RYvS9pK8p92m0t2
         0XLrXdiMoLrjy5IaFJUPYjdO8laGjmcvdZqBXg98reidJpFFtAyGcOiKYxwVxZjwY/FI
         NCrfzdErq50XAW57ruf7Zu9/efKJHc3DsbeBEXB5oXZ2M4JDq+Lgz96u9SMvKeekaNrM
         vEbczfUXzHqO+/ap8aHH7uuozmoRLAmVwFiUNb2hUlqo4LjNnO+6dq0FSWWoqrCukk9j
         cb7/c2GTeTbjIVCcecwxo1JvbdLp091G1stKw2VwVv1sDe3EcQ23LI1XFu0TcfY+EGva
         HDpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798079027; x=1798683827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QjxyOzZ91albXHPW30nnsU91fKydJF2K6jA5VKUlUH0=;
        b=B52tEyr/gOxVsqcLBOW+bkwowcv5YCs4X6DRioecI8xrJpVNNkQKWApLFipZeskfas
         FE6NSVzppUziJ5b7oYkrDqbXrezjXeilfWTBtOf/mWKHkW7ejeFMCp/5W8n/loyetxqC
         YM31crAldpfoe9nul6EL2slyIf2WOSxXbUYCrF+rOQz8ELpevlOUgZHJ9Y84XXi7oxjV
         yF+n6aYnLlNP8tycfXpkbCUEkiCQocb2sV11wcgTK3O45GuXXOjBy2m49ZR65GyrCCqn
         Jw6v1uksW7z6p/5z9aWUDeV7S8dUOC/i+fAOfcPVjaGDe5IDJJAJZDpmM9DpV6abxrHP
         KMOg==
X-Gm-Message-State: AB4q+uHNG3o9VHPsL1PMtW8hxXeEMDwUnVx7ItywU2uzXsuMOFkhW/gq
	BTZYvtQVY6HSrDjD+mak5Rco9ww95YeTMSWU/VeFFPRQZoDexUDPRVoI
X-Gm-Gg: AZFdTZfmXQawA3K1RvUIhUDeqP0MdVRp0nsWoldjRd4PwHsZZVab9RraPeGYwxKI52e
	AJHDDz36cQNB2LDzRCwSIKBnoW+iznXBKseOdRs+AmohzbgW864O2KwaKMaGL94A5/0xd3z5iKb
	B1tGmRhCLk9HFSbGlv+BB016bCU5+0nFdqemaklZLWK/H+JJGUl1cUdrm+iaFTyoSHuCKYYMnYJ
	zS92bQnDsHxhWklOCtGqZQEJEE0kykCLyYnvETPLPU9C6hKJ9FexxlyNFScLQ25ADfi4ZXac/mH
	f0JbNwK+XlhovZeQ/9lIAGJ8bcJjkes3vs33MCgN0kLccnlBNcJzY7qBWK8Zm7z/d5mIm4ZbbXp
	sGOOqJ0KHMPhgq+NlAUwGXk/Jq1tItxElkHc4WSvrrDVtn26329PMX3nCGYi57Et5Uc6axESTag
	ukZBpmMD6PpdAnQoY/NbKdJs8p59JPC91GqlmR5yjuyuorGWE4WDbXyLDOuRfUSdghdtFpkJfwp
	vI4BUDnf6BiwjUp4Lf+B0B57N3a9xWEdfPMICj9EmaaAjXsfv0EJOChU3mPSyUwIdo3g9XXLOTR
	tYmoAu8wgvCEF0vdobuz0SWlZpMM6xkvat9+6YvhwO8I64hS2TolmcXz9gO3YfFfvpggRLX0kYt
	3T7vrq0L9SUvg+VENxmo1Tq/5GWjRmE2lAqwBCuvULYN+nyO48I8RJXAn
X-Received: by 2002:a05:6000:26c1:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4effe7c3938mr12151547f8f.45.1798079026672;
        Wed, 23 Dec 2026 18:23:46 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm19047600f8f.34.2026.12.23.18.23.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:23:45 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org,
	hansg@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Input: drv260x - supply missing Yoga Book actuator properties at probe
Date: Thu, 24 Dec 2026 03:23:39 +0100
Message-ID: <20261224022339.1755098-1-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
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

YB1-X91F/L firmware enumerates both DRV2604 devices without mode,
library or enable properties. Resolve the Cherryview GPIO provider
for each actuator and use private properties only when firmware
does not describe the mode.

Do this at client probe to cover late adapters and rebinding. Avoid
modifying a live client or reprobe from the tablet driver. A missing
GPIO provider cannot interfere with fuel gauge registration.

Sashiko identified the original registration and removal races.
OpenAI Codex assisted with the code, tests and description.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
This replaces the haptics portion of platform/x86 v4. The earlier
approach needed to find and reprobe already enumerated devices.
https://lore.kernel.org/r/20261223231945.1332841-1-mauriziocasciano7@gmail.com/

Both DRV2604 devices bound and registered input devices on a
YB1-X91L running a local Linux 7.4 build. Both used the dummy
vbat regulator. I did not test vibration or the X91F.

Base commit d23ce7cdbec182e4f6f4c80847b7e386c9caf587

With Best Regards,
Maurizio Casciano

 drivers/input/misc/drv260x.c | 75 ++++++++++++++++++++++++++++++++++--
 1 file changed, 71 insertions(+), 4 deletions(-)

diff --git a/drivers/input/misc/drv260x.c b/drivers/input/misc/drv260x.c
index 49dc84245..06b3d09fa 100644
--- a/drivers/input/misc/drv260x.c
+++ b/drivers/input/misc/drv260x.c
@@ -10,7 +10,10 @@
 #include <linux/acpi.h>
 #include <linux/delay.h>
 #include <linux/device/devres.h>
+#include <linux/dmi.h>
 #include <linux/gpio/consumer.h>
+#include <linux/gpio/machine.h>
+#include <linux/gpio/property.h>
 #include <linux/i2c.h>
 #include <linux/input.h>
 #include <linux/module.h>
@@ -441,9 +444,60 @@ static void drv260x_power_off(void *data)
 	regulator_disable(haptics->regulator);
 }
 
+#ifdef CONFIG_ACPI
+static struct fwnode_handle *drv260x_create_node(struct fwnode_handle *gpio, unsigned int pin)
+{
+	const struct property_entry props[] = {
+		PROPERTY_ENTRY_U32("mode", DRV260X_LRA_MODE),
+		PROPERTY_ENTRY_U32("library-sel", DRV260X_LIB_EMPTY),
+		PROPERTY_ENTRY_GPIO("enable-gpios", gpio, pin, GPIO_ACTIVE_HIGH),
+		{ }
+	};
+
+	return fwnode_create_software_node(props, NULL);
+}
+
+/* ACPI enumerates the two actuators but omits their configuration. */
+static struct fwnode_handle *drv260x_yoga_book_node(struct device *dev)
+{
+	struct device *provider __free(put_device) = NULL;
+	struct fwnode_handle *gpio;
+	unsigned int pin;
+
+	if (!ACPI_COMPANION(dev) ||
+	    (!dmi_match(DMI_PRODUCT_NAME, "Lenovo YB1-X91L") &&
+	     !dmi_match(DMI_PRODUCT_NAME, "Lenovo YB1-X91F")))
+		return NULL;
+
+	if (!strcmp(dev_name(dev), "i2c-DRV2604:00")) {
+		provider = acpi_bus_find_device_by_name("INT33FF:00");
+		pin = 79;
+	} else if (!strcmp(dev_name(dev), "i2c-DRV2604:01")) {
+		provider = acpi_bus_find_device_by_name("INT33FF:01");
+		pin = 47;
+	} else {
+		return NULL;
+	}
+
+	if (!provider)
+		return ERR_PTR(-ENODEV);
+
+	gpio = acpi_fwnode_handle(to_acpi_device(provider));
+
+	return drv260x_create_node(gpio, pin);
+}
+#else
+static struct fwnode_handle *drv260x_yoga_book_node(struct device *dev)
+{
+	return NULL;
+}
+#endif
+
 static int drv260x_probe(struct i2c_client *client)
 {
 	struct device *dev = &client->dev;
+	struct fwnode_handle *node __free(fwnode_handle) = NULL;
+	struct fwnode_handle *config = dev_fwnode(dev);
 	struct drv260x_data *haptics;
 	u32 voltage;
 	int error;
@@ -452,7 +506,16 @@ static int drv260x_probe(struct i2c_client *client)
 	if (!haptics)
 		return -ENOMEM;
 
-	error = device_property_read_u32(dev, "mode", &haptics->mode);
+	if (!device_property_present(dev, "mode")) {
+		node = drv260x_yoga_book_node(dev);
+		if (IS_ERR(node))
+			return dev_err_probe(dev, PTR_ERR(node),
+					     "getting haptic properties failed\n");
+		if (node)
+			config = node;
+	}
+
+	error = fwnode_property_read_u32(config, "mode", &haptics->mode);
 	if (error) {
 		dev_err(dev, "Can't fetch 'mode' property: %d\n", error);
 		return error;
@@ -464,7 +527,7 @@ static int drv260x_probe(struct i2c_client *client)
 		return -EINVAL;
 	}
 
-	error = device_property_read_u32(dev, "library-sel", &haptics->library);
+	error = fwnode_property_read_u32(config, "library-sel", &haptics->library);
 	if (error) {
 		dev_err(dev, "Can't fetch 'library-sel' property: %d\n", error);
 		return error;
@@ -516,8 +579,12 @@ static int drv260x_probe(struct i2c_client *client)
 	if (error)
 		return error;
 
-	haptics->enable_gpio = devm_gpiod_get_optional(dev, "enable",
-						       GPIOD_OUT_HIGH);
+	if (node)
+		haptics->enable_gpio = devm_fwnode_gpiod_get(dev, node, "enable",
+							     GPIOD_OUT_HIGH, "enable");
+	else
+		haptics->enable_gpio = devm_gpiod_get_optional(dev, "enable",
+							       GPIOD_OUT_HIGH);
 	if (IS_ERR(haptics->enable_gpio))
 		return PTR_ERR(haptics->enable_gpio);
 
