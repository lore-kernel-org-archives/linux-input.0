Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798252370;
	b=dD1495aLdQvygA/RAtJ3LXWeHoyAfdaJhgGikgcee3uZvqSN/KTianUpzutWcSKnbw9n
	 SNS6yVe5yh0Rc75+jbAXLOrcGB0biSbgAtK3a5xdAeWZ+ZKwKPuIplWqpKtwZeVuf96KG
	 e+wzIbQnXz0JtxZLCUQ1AnGvGrpxk+4QHvO8PCcC0Oish6O/yAYTmVpOFcXFQ23j4guwz
	 EQC9OURkKpjl0JnVCTSGBM8ElFuUabefGcqICrEdBURKZOJf7t6t5fdYz0ztIvpbANEqO
	 tCRpjZvYTYylDaC59fLX1LaFMjjAzQUWge+Jm0gsp22y3V3HGpHAud2DkviX6fCtgGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798252370;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=Hj3SM5hHtiYx2fg98fQTiC4qvG7vTzV9jBHHB91tZyg=;
	b=GkxZZQeq4jMgRPtEMZPjznuMXGjTBmpZrWYoIPXcIQp95AYeTg2MRhnVjiyi5E+4pwIo
	 vowSs+97xjApIYQHZeKmxA/lOPCrs+2/XKqnsD1YToitoUbFLi9W8DkIU4QNP6TAL5jBY
	 WSwRTwq7C3ujAKOAbo31POj2A49e/2C/GdracZXUIUlGKl3QU2qUO2dvkBMWIG2V24EQB
	 eJQfRd2fB8m32/UcnvCzvxk+hDNlucHV17HGpI3RhyEVH60lcFrz10NW64VTZ/ZkiPnL5
	 IiAW2o5fq7OUANu596GCB2/zMY0v2cUmx9qw8w1P8PNlXc4IQZFNi8LS0jBqQMAIjgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2FAB606A31A;
	Sat, 26 Dec 2026 02:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2FAB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jx68C6Nc8z8vCn;
	Sat, 26 Dec 2026 03:32:43 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=listout@listout.xyz
From: Brahmajit Das <listout@listout.xyz>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] HID: add Lenovo Legion M600s battery driver
Date: Sat, 26 Dec 2026 08:02:31 +0530
Message-ID: <20261226023231.514759-1-listout@listout.xyz>
X-Mailer: git-send-email 2.98.0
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
X-Rspamd-Queue-Id: 4jx68C6Nc8z8vCn

The Lenovo Legion M600s Wireless Gaming Mouse does not describe its
battery in its HID report descriptors, so hid-input cannot expose it.
Instead the battery is read through a vendor-defined collection on USB
interface 2 of the 2.4 GHz receiver (17ef:6135), which carries
unnumbered 64-byte input and output reports.

Sending command 0x0b on the interrupt OUT endpoint makes the mouse
reply on the interrupt IN endpoint with:

  byte 0:   0x0b (command echo)
  byte 1:   0x01 (status ok)
  byte 2-3: battery voltage in mV, little endian
  byte 4:   bit 7 set while charging, bits 6-0 capacity in percent

The query was taken from a USB capture of Lenovo Legion Accessory
Central reading the battery, and is the only command the driver sends.

Add a driver that binds to the receiver, leaves the mouse and keyboard
interfaces to the generic HID code, and registers a power_supply for
the vendor interface. The mouse is queried at most once every 30
seconds; when it is asleep or out of range the query times out and the
last known values are reported instead.

Tested on a Legion M600s (receiver bcdDevice 0.33) on v7.4: capacity,
voltage and charging/full/discharging status match the device, and
UPower picks up the battery.

This patch was developed with the help of an AI coding assistant
(Claude Code, Claude Opus 5.5). It decoded the USB capture and wrote
the initial driver; I reviewed the code and tested it on my hardware.

Link: https://github.com/krisgfx9/Wireless-Device-Battery-Monitor/issues/4548
Signed-off-by: Brahmajit Das <listout@listout.xyz>
---
Changes in v2 (from the Sashiko review of v1):
- Resume the receiver with hid_hw_power() around battery queries;
  usbhid does not take an autopm reference for output reports, so
  queries would fail while the receiver is runtime suspended.
- Set HID_QUIRK_INPUT_PER_APP and add .reset_resume, matching
  hid-generic for the mouse and keyboard interfaces this driver now
  binds. Without it, the consumer control collection was merged into
  the mouse input device. (A .match callback rejecting those interfaces
  would not help: hid-generic yields based on the id_table alone, so
  they would be left without a driver.)
- Use spin_lock_irqsave() in raw_event.
- Store an index into a model name table in driver_data instead of a
  string pointer, since driver_data can come from userspace via new_id.

v1: https://lore.kernel.org/r/20261225180121.490637-1-listout@listout.xyz
 MAINTAINERS                           |   6 +
 drivers/hid/Kconfig                   |  13 +
 drivers/hid/Makefile                  |   1 +
 drivers/hid/hid-ids.h                 |   1 +
 drivers/hid/hid-lenovo-legion-mouse.c | 388 ++++++++++++++++++++++++++
 5 files changed, 409 insertions(+)
 create mode 100644 drivers/hid/hid-lenovo-legion-mouse.c

diff --git a/MAINTAINERS b/MAINTAINERS
index f5e41ccacbdb..793a87d1cb2b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15357,6 +15357,12 @@ F:	drivers/hid/hid-lenovo-go-s.c
 F:	drivers/hid/hid-lenovo-go.c
 F:	drivers/hid/hid-lenovo.c
 
+LENOVO LEGION MOUSE HID DRIVER
+M:	Brahmajit Das <listout@listout.xyz>
+L:	linux-input@vger.kernel.org
+S:	Maintained
+F:	drivers/hid/hid-lenovo-legion-mouse.c
+
 LENOVO YOGA BOOK 9 KEYBOARD DOCK DRIVER
 M:	Dave Carey <carvsdriver@gmail.com>
 L:	platform-driver-x86@vger.kernel.org
diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
index 7c4c47afba92..0706d87a61b9 100644
--- a/drivers/hid/Kconfig
+++ b/drivers/hid/Kconfig
@@ -655,6 +655,19 @@ config HID_LENOVO_GO_S
 	S. Say M here to compile this driver as a module. The module will be called
 	hid-lenovo-go-s.
 
+config HID_LENOVO_LEGION_MOUSE
+	tristate "Lenovo Legion gaming mouse battery support"
+	depends on USB_HID
+	select POWER_SUPPLY
+	help
+	  Support for reporting the battery level and charging state of
+	  Lenovo Legion wireless gaming mice through the power supply
+	  framework:
+	  - Lenovo Legion M600s Wireless Gaming Mouse (2.4 GHz receiver)
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called hid-lenovo-legion-mouse.
+
 config HID_LETSKETCH
 	tristate "Letsketch WP9620N tablets"
 	depends on USB_HID
diff --git a/drivers/hid/Makefile b/drivers/hid/Makefile
index 895919dcbce9..5ff058e4319d 100644
--- a/drivers/hid/Makefile
+++ b/drivers/hid/Makefile
@@ -79,6 +79,7 @@ obj-$(CONFIG_HID_LCPOWER)	+= hid-lcpower.o
 obj-$(CONFIG_HID_LENOVO)	+= hid-lenovo.o
 obj-$(CONFIG_HID_LENOVO_GO)	+= hid-lenovo-go.o
 obj-$(CONFIG_HID_LENOVO_GO_S)	+= hid-lenovo-go-s.o
+obj-$(CONFIG_HID_LENOVO_LEGION_MOUSE)	+= hid-lenovo-legion-mouse.o
 obj-$(CONFIG_HID_LETSKETCH)	+= hid-letsketch.o
 obj-$(CONFIG_HID_LOGITECH)	+= hid-logitech.o
 obj-$(CONFIG_HID_LOGITECH)	+= hid-lg-g15.o
diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 9ff3b4fa5a27..7419a4bf4688 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -927,6 +927,7 @@
 #define USB_DEVICE_ID_LENOVO_PIXART_USB_MOUSE_6019	0x6019
 #define USB_DEVICE_ID_LENOVO_PIXART_USB_MOUSE_602E	0x602e
 #define USB_DEVICE_ID_LENOVO_PIXART_USB_MOUSE_6093	0x6093
+#define USB_DEVICE_ID_LENOVO_LEGION_M600S_RECEIVER	0x6135
 #define USB_DEVICE_ID_LENOVO_LEGION_GO_DUAL_DINPUT	0x6184
 #define USB_DEVICE_ID_LENOVO_LEGION_GO2_XINPUT		0x61eb
 #define USB_DEVICE_ID_LENOVO_LEGION_GO2_DINPUT		0x61ec
diff --git a/drivers/hid/hid-lenovo-legion-mouse.c b/drivers/hid/hid-lenovo-legion-mouse.c
new file mode 100644
index 000000000000..62b548a54be0
--- /dev/null
+++ b/drivers/hid/hid-lenovo-legion-mouse.c
@@ -0,0 +1,388 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * HID driver for Lenovo Legion gaming mice battery reporting
+ *
+ * Supported devices:
+ *  - Lenovo Legion M600s Wireless Gaming Mouse (2.4 GHz receiver)
+ *
+ * The mouse exposes a vendor-defined collection on USB interface 2 with
+ * unnumbered 64-byte input and output reports. The battery is queried by
+ * sending command 0x0b on the interrupt OUT endpoint; the mouse answers on
+ * the interrupt IN endpoint with:
+ *
+ *   byte 0: command echo (0x0b)
+ *   byte 1: status (0x01 = ok)
+ *   byte 2-3: battery voltage in mV, little endian
+ *   byte 4: bit 7 set while charging, bits 6-0 battery capacity in percent
+ *
+ * The protocol was derived from USB captures of Lenovo Legion Accessory
+ * Central.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/completion.h>
+#include <linux/hid.h>
+#include <linux/jiffies.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/power_supply.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+#include <linux/unaligned.h>
+#include <linux/usb.h>
+
+#include "hid-ids.h"
+
+#define LEGION_VENDOR_INTERFACE		2
+#define LEGION_REPORT_LEN		64
+
+#define LEGION_CMD_BATTERY		0x0b
+#define LEGION_STATUS_OK		0x01
+#define LEGION_BATT_CHARGING		BIT(7)
+#define LEGION_BATT_CAPACITY		GENMASK(6, 0)
+
+#define LEGION_CMD_TIMEOUT_MS		500
+#define LEGION_CACHE_TIME		(30 * HZ)
+
+enum legion_mouse_model {
+	LEGION_M600S,
+};
+
+static const char * const legion_mouse_model_names[] = {
+	[LEGION_M600S] = "Legion M600s Wireless Gaming Mouse",
+};
+
+struct legion_mouse {
+	struct hid_device *hdev;
+	const char *model;
+
+	struct power_supply *battery;
+	struct power_supply_desc battery_desc;
+	char battery_name[64];
+
+	/* serialises device commands and protects the cached battery state */
+	struct mutex lock;
+
+	/* protects pending_cmd and resp, which are touched from raw_event */
+	spinlock_t rx_lock;
+	struct completion resp_done;
+	u8 pending_cmd;
+	u8 resp[8];
+
+	bool valid;
+	bool charging;
+	u8 capacity;
+	u16 voltage_mv;
+	bool queried;
+	unsigned long last_query;
+};
+
+static int legion_mouse_cmd(struct legion_mouse *lm, u8 cmd, u8 *resp)
+{
+	unsigned long flags;
+	u8 *buf;
+	int ret;
+
+	lockdep_assert_held(&lm->lock);
+
+	/* leading 0 = unnumbered report, stripped by the transport */
+	buf = kzalloc(LEGION_REPORT_LEN + 1, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+	buf[1] = cmd;
+
+	/* usbhid does not resume an autosuspended device for output reports */
+	ret = hid_hw_power(lm->hdev, PM_HINT_FULLON);
+	if (ret < 0) {
+		kfree(buf);
+		return ret;
+	}
+
+	spin_lock_irqsave(&lm->rx_lock, flags);
+	reinit_completion(&lm->resp_done);
+	lm->pending_cmd = cmd;
+	spin_unlock_irqrestore(&lm->rx_lock, flags);
+
+	ret = hid_hw_output_report(lm->hdev, buf, LEGION_REPORT_LEN + 1);
+	kfree(buf);
+	if (ret < 0)
+		goto out;
+
+	if (!wait_for_completion_timeout(&lm->resp_done,
+					 msecs_to_jiffies(LEGION_CMD_TIMEOUT_MS))) {
+		ret = -ETIMEDOUT;
+		goto out;
+	}
+
+	spin_lock_irqsave(&lm->rx_lock, flags);
+	memcpy(resp, lm->resp, sizeof(lm->resp));
+	spin_unlock_irqrestore(&lm->rx_lock, flags);
+	ret = 0;
+
+out:
+	spin_lock_irqsave(&lm->rx_lock, flags);
+	lm->pending_cmd = 0;
+	spin_unlock_irqrestore(&lm->rx_lock, flags);
+	hid_hw_power(lm->hdev, PM_HINT_NORMAL);
+	return ret;
+}
+
+static void legion_mouse_update_battery(struct legion_mouse *lm)
+{
+	u8 resp[8];
+	int ret;
+
+	lockdep_assert_held(&lm->lock);
+
+	/*
+	 * Rate-limit queries rather than successes: a sleeping mouse does not
+	 * answer, and every property read would otherwise wait for the timeout.
+	 */
+	if (lm->queried && time_before(jiffies, lm->last_query + LEGION_CACHE_TIME))
+		return;
+
+	lm->queried = true;
+	lm->last_query = jiffies;
+
+	ret = legion_mouse_cmd(lm, LEGION_CMD_BATTERY, resp);
+	if (ret) {
+		/* mouse asleep or out of range: keep the last known values */
+		hid_dbg(lm->hdev, "battery query failed: %d\n", ret);
+		return;
+	}
+
+	hid_dbg(lm->hdev, "battery response: %*ph\n", (int)sizeof(resp), resp);
+
+	if (resp[1] != LEGION_STATUS_OK ||
+	    FIELD_GET(LEGION_BATT_CAPACITY, resp[4]) > 100)
+		return;
+
+	lm->charging = resp[4] & LEGION_BATT_CHARGING;
+	lm->capacity = FIELD_GET(LEGION_BATT_CAPACITY, resp[4]);
+	lm->voltage_mv = get_unaligned_le16(&resp[2]);
+	lm->valid = true;
+}
+
+static const enum power_supply_property legion_mouse_battery_props[] = {
+	POWER_SUPPLY_PROP_PRESENT,
+	POWER_SUPPLY_PROP_STATUS,
+	POWER_SUPPLY_PROP_CAPACITY,
+	POWER_SUPPLY_PROP_VOLTAGE_NOW,
+	POWER_SUPPLY_PROP_SCOPE,
+	POWER_SUPPLY_PROP_MODEL_NAME,
+	POWER_SUPPLY_PROP_MANUFACTURER,
+};
+
+static int legion_mouse_battery_get_property(struct power_supply *psy,
+					     enum power_supply_property psp,
+					     union power_supply_propval *val)
+{
+	struct legion_mouse *lm = power_supply_get_drvdata(psy);
+	int ret = 0;
+
+	switch (psp) {
+	case POWER_SUPPLY_PROP_PRESENT:
+		val->intval = 1;
+		return 0;
+	case POWER_SUPPLY_PROP_SCOPE:
+		val->intval = POWER_SUPPLY_SCOPE_DEVICE;
+		return 0;
+	case POWER_SUPPLY_PROP_MODEL_NAME:
+		val->strval = lm->model;
+		return 0;
+	case POWER_SUPPLY_PROP_MANUFACTURER:
+		val->strval = "Lenovo";
+		return 0;
+	default:
+		break;
+	}
+
+	mutex_lock(&lm->lock);
+	legion_mouse_update_battery(lm);
+
+	switch (psp) {
+	case POWER_SUPPLY_PROP_STATUS:
+		if (!lm->valid)
+			val->intval = POWER_SUPPLY_STATUS_UNKNOWN;
+		else if (!lm->charging)
+			val->intval = POWER_SUPPLY_STATUS_DISCHARGING;
+		else if (lm->capacity == 100)
+			val->intval = POWER_SUPPLY_STATUS_FULL;
+		else
+			val->intval = POWER_SUPPLY_STATUS_CHARGING;
+		break;
+	case POWER_SUPPLY_PROP_CAPACITY:
+		if (lm->valid)
+			val->intval = lm->capacity;
+		else
+			ret = -ENODATA;
+		break;
+	case POWER_SUPPLY_PROP_VOLTAGE_NOW:
+		if (lm->valid)
+			val->intval = lm->voltage_mv * 1000;
+		else
+			ret = -ENODATA;
+		break;
+	default:
+		ret = -EINVAL;
+		break;
+	}
+	mutex_unlock(&lm->lock);
+	return ret;
+}
+
+static int legion_mouse_raw_event(struct hid_device *hdev,
+				  struct hid_report *report, u8 *data, int size)
+{
+	struct legion_mouse *lm = hid_get_drvdata(hdev);
+	unsigned long flags;
+
+	if (!lm || size != LEGION_REPORT_LEN)
+		return 0;
+
+	spin_lock_irqsave(&lm->rx_lock, flags);
+	if (lm->pending_cmd && data[0] == lm->pending_cmd) {
+		memcpy(lm->resp, data, sizeof(lm->resp));
+		lm->pending_cmd = 0;
+		complete(&lm->resp_done);
+	}
+	spin_unlock_irqrestore(&lm->rx_lock, flags);
+
+	/* let hidraw users see the report too */
+	return 0;
+}
+
+static bool legion_mouse_is_vendor_intf(struct hid_device *hdev)
+{
+	struct usb_interface *intf = to_usb_interface(hdev->dev.parent);
+	struct hid_report *in, *out;
+
+	if (intf->cur_altsetting->desc.bInterfaceNumber != LEGION_VENDOR_INTERFACE)
+		return false;
+
+	in = hdev->report_enum[HID_INPUT_REPORT].report_id_hash[0];
+	out = hdev->report_enum[HID_OUTPUT_REPORT].report_id_hash[0];
+
+	return in && out &&
+	       hid_report_len(in) == LEGION_REPORT_LEN &&
+	       hid_report_len(out) == LEGION_REPORT_LEN;
+}
+
+static int legion_mouse_probe(struct hid_device *hdev,
+			      const struct hid_device_id *id)
+{
+	struct power_supply_config cfg = {};
+	struct legion_mouse *lm;
+	int ret;
+
+	if (!hid_is_usb(hdev))
+		return -ENODEV;
+
+	/*
+	 * hid-generic yields every interface of the receiver to this driver;
+	 * keep its behaviour of one input device per application collection.
+	 */
+	hdev->quirks |= HID_QUIRK_INPUT_PER_APP;
+
+	ret = hid_parse(hdev);
+	if (ret)
+		return ret;
+
+	if (!legion_mouse_is_vendor_intf(hdev))
+		return hid_hw_start(hdev, HID_CONNECT_DEFAULT);
+
+	lm = devm_kzalloc(&hdev->dev, sizeof(*lm), GFP_KERNEL);
+	if (!lm)
+		return -ENOMEM;
+
+	lm->hdev = hdev;
+	/* driver_data may come from userspace through new_id: validate it */
+	if (id->driver_data < ARRAY_SIZE(legion_mouse_model_names))
+		lm->model = legion_mouse_model_names[id->driver_data];
+	else
+		lm->model = hdev->name;
+	mutex_init(&lm->lock);
+	spin_lock_init(&lm->rx_lock);
+	init_completion(&lm->resp_done);
+	hid_set_drvdata(hdev, lm);
+
+	ret = hid_hw_start(hdev, HID_CONNECT_DEFAULT);
+	if (ret)
+		return ret;
+
+	/* keep the interrupt IN endpoint running to receive responses */
+	ret = hid_hw_open(hdev);
+	if (ret)
+		goto err_stop;
+
+	hid_device_io_start(hdev);
+
+	snprintf(lm->battery_name, sizeof(lm->battery_name),
+		 "legion_mouse_%s_battery", dev_name(&hdev->dev));
+	lm->battery_desc.name = lm->battery_name;
+	lm->battery_desc.type = POWER_SUPPLY_TYPE_BATTERY;
+	lm->battery_desc.properties = legion_mouse_battery_props;
+	lm->battery_desc.num_properties = ARRAY_SIZE(legion_mouse_battery_props);
+	lm->battery_desc.get_property = legion_mouse_battery_get_property;
+
+	cfg.drv_data = lm;
+	lm->battery = power_supply_register(&hdev->dev, &lm->battery_desc, &cfg);
+	if (IS_ERR(lm->battery)) {
+		ret = PTR_ERR(lm->battery);
+		hid_err(hdev, "failed to register battery: %d\n", ret);
+		goto err_close;
+	}
+
+	power_supply_powers(lm->battery, &hdev->dev);
+
+	return 0;
+
+err_close:
+	hid_hw_close(hdev);
+err_stop:
+	hid_hw_stop(hdev);
+	return ret;
+}
+
+static void legion_mouse_remove(struct hid_device *hdev)
+{
+	struct legion_mouse *lm = hid_get_drvdata(hdev);
+
+	if (lm) {
+		/* no more property reads, hence no more device commands */
+		power_supply_unregister(lm->battery);
+		hid_hw_close(hdev);
+	}
+
+	hid_hw_stop(hdev);
+}
+
+static int legion_mouse_reset_resume(struct hid_device *hdev)
+{
+	if (hdev->claimed & HID_CLAIMED_INPUT)
+		hidinput_reset_resume(hdev);
+
+	return 0;
+}
+
+static const struct hid_device_id legion_mouse_devices[] = {
+	{ HID_USB_DEVICE(USB_VENDOR_ID_LENOVO,
+			 USB_DEVICE_ID_LENOVO_LEGION_M600S_RECEIVER),
+	  .driver_data = LEGION_M600S },
+	{ }
+};
+MODULE_DEVICE_TABLE(hid, legion_mouse_devices);
+
+static struct hid_driver legion_mouse_driver = {
+	.name = "lenovo-legion-mouse",
+	.id_table = legion_mouse_devices,
+	.probe = legion_mouse_probe,
+	.remove = legion_mouse_remove,
+	.raw_event = legion_mouse_raw_event,
+	.reset_resume = legion_mouse_reset_resume,
+};
+module_hid_driver(legion_mouse_driver);
+
+MODULE_DESCRIPTION("HID driver for Lenovo Legion gaming mice battery reporting");
+MODULE_LICENSE("GPL");
-- 
2.98.0

