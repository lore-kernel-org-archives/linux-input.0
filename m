Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796902319;
	b=cILAcK1aInBnXesCteMaUtGkD/JbyQZY1NPCcKnvSnPvRzxm8xA+kO4H/T5ueVvEk7eY
	 qkt/Kt8+NDRuw+x+mpnb77GXUBRbj/aEUD8gdW2oCLtW1xj2Dt7mK6+Xt2RubvYG0vRxL
	 83GbmjcwaR0Qw39woMzuByPKWVBG5sUj4qiTpKMm30vNrbKQ036dV1FzYiqSL30hLMa98
	 AJYNCFKHXvqL5ko7fqwLT/yEb/0k32T92vJGhTItIQRf45k0nWd3N8cUDYp+OSjR3KGuh
	 rYhAMgDm2GEbu2vFBwNGSzW7arM30xlK42APwZuBxEL8JOONsqxh8WS5wfmjqrKd4lA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902319;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NmssGftHcx8XU7EtnicjR6GnHkpIvw5jo2qnyfSR91Y=;
	b=q/YFMpxfGjDCerF7TVkleMLJO8a16lcrwjUWUgEq/gP4Y0XDychR0BOlcks+FdK22t0W
	 XJ4Jql1w4gceEK71bCtEzfiIb7C9GluSIL40Jh+uUfCoBfm2GY0/6nG6uuM0UtyFNgIjk
	 5s7qLB5CIFS0FLWf7OhsngvSNsXPj9JesNLMiiDa+HoekpVDE7d/9oq3IUPyY4bOZ0p4E
	 ezWKUf+luu1Hqc9xI3PlojVfjeC6AbfSLSeZi+Y4oyQrKilRaWqFqUjDAWVrMhHiTThmA
	 onoztTC8y2aRDCVwz7LF2xksyYizb+EFrssR6vyVqlptW8pipBfJlNIkKcxCQIh8JXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPSbSRMp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED74606A32F;
	Thu, 10 Dec 2026 11:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPSbSRMp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796902319;
	b=V7YF796NfsItu/UpymKCWZO1UZR7k41c0miCelbNUR6s29Y8ZFKPc6dDcP9A7xnjcWCw
	 dfo203uYG8lHP59/Ktp7i5glFV2Pv79cEb06VPC6iM8ycS1P8KgRAJMnTtviVOCqhU+il
	 CdWoxDvjJe47GjVKc/ilXZtXBjxR8VFWUdhwDOx3Vw/e/Bb4C9ONKQ3RUw8L94zgurlsH
	 sYwpNTZrJxf3A2RZIbIfY7KZ4qncXhos70PYFSw7LD1jFfuA+LFC4CBTnR+cxfI3Bk8Xu
	 vlfr8vzPRExO3btMC6y/pvKtpvK7ektaNtUJEPuh4AAAZAfpsfh4uWxT7lIA5dSrSXA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902319;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NmssGftHcx8XU7EtnicjR6GnHkpIvw5jo2qnyfSR91Y=;
	b=LpltzsaJgfzu6+D7IgqsnyGjkAQRaau91CoQ4Gy1sf0tbGtXvvsdT2Hwnst58BbVHeDS
	 R/u4VA8uPH18GUC1tjDyYr7OMIQj2KDsiI/DXwVGwe73udX9GU4gX+i77VetSk2kTChdh
	 Aj6E39eWMRpxe/C/ZbfQxYmeyp7mDEFf+qb3+RILHYh1W0jAuAXYCD45ki5e6AUmqnbCD
	 z+GJyxTIPIyXXf/FgqhXyLEfbRSjac6WLdRAieZldZfIaAo7X+58LWf1rAxjUt84ag493
	 JFL5rcSYbciHdh6FGyLW3i6HsmC+ULVusu6RKua7PxvCXMRAe00zmFGJppOFR+vuWug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EA3DE1F0092B;
	Thu, 10 Dec 2026 11:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902319;
	bh=NmssGftHcx8XU7EtnicjR6GnHkpIvw5jo2qnyfSR91Y=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=NPSbSRMpDFDIwt5Gu8Y0QPCU0kPBgZGbtdce/zrFu4FOvd6xkFmGoLjGl0i5RuO+A
	 rz2xj2oupOB8noqZimrKWEoFgHMkOynkUs3MRkEciUfJzY+od2fD9qZHVNXqN5pI3q
	 bu6uW+Cl5eQLEqiRG8YjCawJtIxAL49HqieidRI2AG5OlMH4mXrGSdQWbbg11j/319
	 Abna4AVquiB8uJ9I9mhkPdgE2MvG4G9W3HyO3x9EWbV+1KCKuOM84Ybbiy/iFXc3o2
	 i141jNRVtJvhs97tDvf5rU/RsDxUVRYCS2y9VwoXuLqjVwJZvi1zDqwoUKsfgPjyLR
	 KtQ0xseJDIaOQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 49DA151F71;
	Thu, 10 Dec 2026 11:31:57 +0000 (UTC)
From: Stoicoci Mihaita via B4 Relay <devnull+stoicoci.mihaita.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 13:31:57 +0200
Subject: [PATCH] HID: add driver for the Lenovo Tab P12 Pro keyboard dock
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
Message-Id: <20261210-q706f-kbd-upstream-v1-1-c296bac08d03@gmail.com>
X-B4-Tracking: v=1; b=H4sIAKyNGmsC/yXMywqEMAyF4VeRrCeQFlHwVWQWbY0axcs0OgyI7
 24dlx+H8x+gHIUVquyAyF9RWeYE88og9G7uGKVJBku2MNYQfkoqWhx9g/uqW2Q3YUibzx1ZMiW
 k4xq5ld8/Wr8f6+4HDttdgvO8AMAun7d2AAAA
X-Change-ID: 20261210-q706f-kbd-upstream-c026b4a02017
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-input@vger.kernel.org, 
 Stoicoci Mihaita <stoicoci.mihaita@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796902316; l=19887;
 i=stoicoci.mihaita@gmail.com; s=20261123; h=from:subject:message-id;
 bh=qdr+UVH6RWIE2pmk4QRM4XXtSO1XoBVBacY8W2KTGLI=;
 b=AA7DzxoM7bKVrkl44sPhWn7YTByLa+VjehsHVp6Awc3GCuWNfzXqc2VeUyLWp0p1Cm0plp+hU
 E3nSd6aCkpoAQRcO6oSAaXzqw3T0Sg7uxE5u+1FeTpJp4voK1KolRQ+
X-Developer-Key: i=stoicoci.mihaita@gmail.com; a=ed25519;
 pk=IZ3PTCsOlRAC9RPQEB2Kk12DHzDz+pP3FWH8V6OqGto=
X-Endpoint-Received: by B4 Relay for stoicoci.mihaita@gmail.com/20261123
 with auth_id=1623
X-Original-From: Stoicoci Mihaita <stoicoci.mihaita@gmail.com>
Reply-To: stoicoci.mihaita@gmail.com
Content-Transfer-Encoding: 7bit

From: Stoicoci Mihaita <stoicoci.mihaita@gmail.com>

The detachable keyboard of the Lenovo Tab P12 Pro (TB-Q706F, SM8250)
attaches through a pogo connector. On the tablet side it is served by a
host MCU that is always present as an I2C-HID device (17EF:6127), with or
without a keyboard, and there is no detect GPIO. The touchpad of the
keyboard is a second I2C-HID device (Elan 04F3:31F3) behind the same MCU
and works with hid-multitouch.

The MCU reports its state in the vendor defined input report 6: online,
keyboard state, touchpad suspended by the keyboard's own touchpad key,
and the keyboard battery level. Expose them as SW_TABLET_MODE, a power
supply and KEY_TOUCHPAD_ON/OFF, and drive the speaker-mute and mic-mute
key LEDs with output report 4, as the Lenovo Android HAL does. The state
at probe is read with GET_REPORT, because the MCU sends the report on its
own only on changes and once right after reset, while i2c-hid is still
probing.

i2c-hid resets the MCU when it probes the keyboard device. The touchpad
then forgets its Windows Precision Touchpad mode and stays silent,
interrupt included, until the host sends the PTP start sequence again,
which hid-multitouch only does when the touchpad itself is probed or
opened. After probe and resume, send the sequence the stock Android stack
sends: read the contact count maximum and the PTP certificate, then set
normal latency, touchpad input mode and the surface and button switches.

Tested on a TB-Q706F with the Lenovo Keyboard Pack (KB-Q704-1): tablet
mode switch on attach and detach, keyboard battery, both LEDs, touchpad
key notifications, and the touchpad after an MCU reset (rebinding the
keyboard device), detach/attach and suspend/resume.

This driver was written with the help of an AI coding assistant; I have
reviewed it and tested it on the hardware.

Signed-off-by: Stoicoci Mihaita <stoicoci.mihaita@gmail.com>
---
 MAINTAINERS                    |   6 +
 drivers/hid/Kconfig            |  14 ++
 drivers/hid/Makefile           |   1 +
 drivers/hid/hid-ids.h          |   2 +
 drivers/hid/hid-lenovo-q706f.c | 493 +++++++++++++++++++++++++++++++++++++++++
 5 files changed, 516 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82..4ee24af3d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15187,6 +15187,12 @@ F:	drivers/hid/hid-lenovo-go-s.c
 F:	drivers/hid/hid-lenovo-go.c
 F:	drivers/hid/hid-lenovo.c
 
+LENOVO TAB P12 PRO KEYBOARD DOCK DRIVER
+M:	Stoicoci Mihaita <stoicoci.mihaita@gmail.com>
+L:	linux-input@vger.kernel.org
+S:	Maintained
+F:	drivers/hid/hid-lenovo-q706f.c
+
 LENOVO YOGA BOOK 9 KEYBOARD DOCK DRIVER
 M:	Dave Carey <carvsdriver@gmail.com>
 L:	platform-driver-x86@vger.kernel.org
diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
index 2481bc01c..ff36e80ba 100644
--- a/drivers/hid/Kconfig
+++ b/drivers/hid/Kconfig
@@ -630,6 +630,20 @@ config HID_LENOVO
 	- ThinkPad Compact Bluetooth Keyboard with TrackPoint (supports Fn keys)
 	- ThinkPad Compact USB Keyboard with TrackPoint (supports Fn keys)
 
+config HID_LENOVO_Q706F
+	tristate "Lenovo Tab P12 Pro keyboard dock"
+	depends on I2C_HID_CORE
+	depends on LEDS_CLASS
+	select POWER_SUPPLY
+	help
+	  Support for the detachable pogo keyboard of the Lenovo Tab P12 Pro
+	  (TB-Q706F): tablet mode switch, keyboard battery, mute key LEDs,
+	  touchpad on/off notifications, and restarting the keyboard touchpad
+	  after its host MCU has been reset.
+
+	  To compile this driver as a module, choose M here: the module will
+	  be called hid-lenovo-q706f.
+
 config HID_LENOVO_GO
 	tristate "HID Driver for Lenovo Legion Go Series Controllers"
 	depends on USB_HID
diff --git a/drivers/hid/Makefile b/drivers/hid/Makefile
index 43a8eb0f3..e6a63714c 100644
--- a/drivers/hid/Makefile
+++ b/drivers/hid/Makefile
@@ -78,6 +78,7 @@ obj-$(CONFIG_HID_LCPOWER)	+= hid-lcpower.o
 obj-$(CONFIG_HID_LENOVO)	+= hid-lenovo.o
 obj-$(CONFIG_HID_LENOVO_GO)	+= hid-lenovo-go.o
 obj-$(CONFIG_HID_LENOVO_GO_S)	+= hid-lenovo-go-s.o
+obj-$(CONFIG_HID_LENOVO_Q706F)	+= hid-lenovo-q706f.o
 obj-$(CONFIG_HID_LETSKETCH)	+= hid-letsketch.o
 obj-$(CONFIG_HID_LOGITECH)	+= hid-logitech.o
 obj-$(CONFIG_HID_LOGITECH)	+= hid-lg-g15.o
diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 85902527f..945a91791 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -471,6 +471,7 @@
 #define USB_DEVICE_ID_EDIFIER_QR30	0xa101	/* EDIFIER Hal0 2.0 SE */
 
 #define USB_VENDOR_ID_ELAN		0x04f3
+#define I2C_DEVICE_ID_ELAN_Q706F_TOUCHPAD	0x31f3
 #define I2C_DEVICE_ID_ELAN_LENOVO_T14S_KEYBOARD	0x000d
 #define USB_DEVICE_ID_SB974D            0x0400
 #define USB_DEVICE_ID_TOSHIBA_CLICK_L9W	0x0401
@@ -887,6 +888,7 @@
 #define USB_DEVICE_ID_LD_HEATCONTROL	0x20A0
 
 #define USB_VENDOR_ID_LENOVO		0x17ef
+#define I2C_DEVICE_ID_LENOVO_Q706F_KEYBOARD	0x6127
 #define USB_DEVICE_ID_LENOVO_TPKBD	0x6009
 #define USB_DEVICE_ID_LENOVO_CUSBKBD	0x6047
 #define USB_DEVICE_ID_LENOVO_TPIIUSBKBD	0x60ee
diff --git a/drivers/hid/hid-lenovo-q706f.c b/drivers/hid/hid-lenovo-q706f.c
new file mode 100644
index 000000000..5ca03639a
--- /dev/null
+++ b/drivers/hid/hid-lenovo-q706f.c
@@ -0,0 +1,493 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * HID driver for the Lenovo Tab P12 Pro (TB-Q706F) keyboard dock
+ *
+ * The detachable keyboard of the Lenovo Tab P12 Pro attaches through a pogo
+ * connector. On the tablet side it is served by a host MCU that is always
+ * present as an I2C-HID device (17EF:6127), whether or not a keyboard is
+ * attached; there is no detect GPIO. The keyboard touchpad is a second
+ * I2C-HID device (Elan 04F3:31F3) behind the same MCU and is handled by
+ * hid-multitouch.
+ *
+ * The MCU reports its state in a vendor defined input report (ID 6). Byte 1
+ * is a status bitmap, as used by the Lenovo downstream kernel:
+ *
+ *   bit 0    keyboard online
+ *   bit 3    charging cradle connected
+ *   bit 4-5  keyboard state (0 working, 1 sleeping, 2 stopped)
+ *   bit 6    touchpad suspended
+ *   bit 7    keyboard cover closed
+ *
+ * Byte 7 is the battery level of the keyboard in percent (the keyboard has
+ * its own battery and also works detached, over Bluetooth).
+ *
+ * This driver exposes:
+ *  - "keyboard not attached or stopped" as SW_TABLET_MODE,
+ *  - the keyboard battery as a power supply,
+ *  - the touchpad state, which the keyboard switches itself with its
+ *    touchpad key, as KEY_TOUCHPAD_ON / KEY_TOUCHPAD_OFF,
+ *  - the speaker-mute and mic-mute key LEDs. They are driven, like the
+ *    Lenovo Android HAL does, with the undeclared output report 4: one byte,
+ *    bit 0 speaker mute, bit 1 mic mute.
+ *
+ * The touchpad forgets its Windows Precision Touchpad mode whenever the MCU
+ * is reset, which i2c-hid does when it probes this device, and then stays
+ * silent, interrupt included, until the host sends the PTP start sequence
+ * again. hid-multitouch only does that when the touchpad itself is probed or
+ * opened, so after probe and resume this driver sends the sequence the stock
+ * Android stack sends: read the contact count maximum and the PTP
+ * certificate, then set normal latency, touchpad input mode and the surface
+ * and button switches.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/device.h>
+#include <linux/device/bus.h>
+#include <linux/hid.h>
+#include <linux/input.h>
+#include <linux/leds.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/power_supply.h>
+#include <linux/slab.h>
+#include <linux/workqueue.h>
+
+#include "hid-ids.h"
+
+#define Q706F_STATUS_REPORT		0x06
+#define Q706F_STATUS_SIZE		14
+#define Q706F_STATUS_ONLINE		BIT(0)
+#define Q706F_STATUS_STATE		GENMASK(5, 4)
+#define Q706F_STATUS_TP_OFF		BIT(6)
+#define Q706F_STATE_STOPPED		2
+#define Q706F_BATTERY_BYTE		7
+#define Q706F_LED_REPORT		0x04
+#define Q706F_LED_MUTE			BIT(0)
+#define Q706F_LED_MICMUTE		BIT(1)
+
+#define Q706F_TP_INIT_DELAY_MS		1000
+#define Q706F_TP_INIT_TRIES		15
+
+struct q706f_kbd {
+	struct hid_device *hdev;
+	struct input_dev *input;
+	struct power_supply *battery;
+	struct power_supply_desc battery_desc;
+	struct led_classdev led_mute;
+	struct led_classdev led_micmute;
+	struct mutex led_lock;		/* led_bits and the output report */
+	u8 led_bits;
+	struct work_struct led_work;
+	struct delayed_work tp_work;
+	int tp_tries;
+	bool online;
+	int tp_off;			/* -1: unknown */
+	int capacity;			/* -1: not reported yet */
+};
+
+static int q706f_leds_write(struct q706f_kbd *kbd)
+{
+	u8 *buf;
+	int ret;
+
+	buf = kmalloc(2, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+	buf[0] = Q706F_LED_REPORT;
+	buf[1] = kbd->led_bits;
+	ret = hid_hw_output_report(kbd->hdev, buf, 2);
+	kfree(buf);
+
+	return ret < 0 ? ret : 0;
+}
+
+static int q706f_led_set(struct q706f_kbd *kbd, u8 bit,
+			 enum led_brightness value)
+{
+	guard(mutex)(&kbd->led_lock);
+
+	if (value)
+		kbd->led_bits |= bit;
+	else
+		kbd->led_bits &= ~bit;
+
+	/* Detached: the bits are sent again when the keyboard comes back. */
+	return kbd->online ? q706f_leds_write(kbd) : 0;
+}
+
+static int q706f_led_mute_set(struct led_classdev *cdev,
+			      enum led_brightness value)
+{
+	struct q706f_kbd *kbd = container_of(cdev, struct q706f_kbd, led_mute);
+
+	return q706f_led_set(kbd, Q706F_LED_MUTE, value);
+}
+
+static int q706f_led_micmute_set(struct led_classdev *cdev,
+				 enum led_brightness value)
+{
+	struct q706f_kbd *kbd = container_of(cdev, struct q706f_kbd,
+					     led_micmute);
+
+	return q706f_led_set(kbd, Q706F_LED_MICMUTE, value);
+}
+
+static void q706f_led_work(struct work_struct *work)
+{
+	struct q706f_kbd *kbd = container_of(work, struct q706f_kbd, led_work);
+
+	guard(mutex)(&kbd->led_lock);
+
+	if (kbd->online)
+		q706f_leds_write(kbd);
+}
+
+static int q706f_tp_match(struct device *dev, const void *data)
+{
+	struct hid_device *hdev = to_hid_device(dev);
+
+	return hdev->bus == BUS_I2C && hdev->vendor == USB_VENDOR_ID_ELAN &&
+	       hdev->product == I2C_DEVICE_ID_ELAN_Q706F_TOUCHPAD;
+}
+
+static int q706f_tp_start(struct hid_device *tp)
+{
+	static const struct {
+		u8 id;
+		u16 len;
+		u8 val;
+		bool set;
+	} seq[] = {
+		{ 0x02, 2, 0, false },		/* contact count maximum */
+		{ 0x06, 257, 0, false },	/* PTP certificate */
+		{ 0x07, 2, 0x00, true },	/* latency mode: normal */
+		{ 0x03, 2, 0x03, true },	/* input mode: touchpad */
+		{ 0x05, 2, 0x03, true },	/* surface and button switch on */
+	};
+	u8 *buf;
+	int i, ret = 0;
+
+	buf = kmalloc(257, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	for (i = 0; i < ARRAY_SIZE(seq); i++) {
+		buf[0] = seq[i].id;
+		buf[1] = seq[i].val;
+		ret = hid_hw_raw_request(tp, seq[i].id, buf, seq[i].len,
+					 HID_FEATURE_REPORT,
+					 seq[i].set ? HID_REQ_SET_REPORT :
+						      HID_REQ_GET_REPORT);
+		/* Only the writes have to succeed. */
+		if (ret < 0 && seq[i].set)
+			break;
+		ret = 0;
+	}
+	kfree(buf);
+
+	return ret;
+}
+
+static void q706f_tp_work(struct work_struct *work)
+{
+	struct q706f_kbd *kbd = container_of(to_delayed_work(work),
+					     struct q706f_kbd, tp_work);
+	struct device *dev;
+	int ret = -ENODEV;
+
+	dev = bus_find_device(&hid_bus_type, NULL, NULL, q706f_tp_match);
+	if (dev) {
+		device_lock(dev);
+		/* Only once hid-multitouch has started it. */
+		if (dev->driver)
+			ret = q706f_tp_start(to_hid_device(dev));
+		device_unlock(dev);
+		put_device(dev);
+	}
+
+	if (!ret)
+		hid_dbg(kbd->hdev, "touchpad started\n");
+	else if (++kbd->tp_tries < Q706F_TP_INIT_TRIES)
+		schedule_delayed_work(&kbd->tp_work,
+				      msecs_to_jiffies(Q706F_TP_INIT_DELAY_MS));
+	else
+		hid_warn(kbd->hdev, "touchpad not started: %d\n", ret);
+}
+
+static void q706f_tp_schedule(struct q706f_kbd *kbd)
+{
+	kbd->tp_tries = 0;
+	/* The touchpad does not answer for a moment after an MCU reset. */
+	mod_delayed_work(system_wq, &kbd->tp_work,
+			 msecs_to_jiffies(Q706F_TP_INIT_DELAY_MS));
+}
+
+static const enum power_supply_property q706f_battery_props[] = {
+	POWER_SUPPLY_PROP_PRESENT,
+	POWER_SUPPLY_PROP_CAPACITY,
+	POWER_SUPPLY_PROP_SCOPE,
+	POWER_SUPPLY_PROP_MODEL_NAME,
+};
+
+static int q706f_battery_get(struct power_supply *psy,
+			     enum power_supply_property psp,
+			     union power_supply_propval *val)
+{
+	struct q706f_kbd *kbd = power_supply_get_drvdata(psy);
+
+	switch (psp) {
+	case POWER_SUPPLY_PROP_PRESENT:
+		val->intval = kbd->online && kbd->capacity >= 0;
+		return 0;
+	case POWER_SUPPLY_PROP_CAPACITY:
+		if (!kbd->online || kbd->capacity < 0)
+			return -ENODATA;
+		val->intval = kbd->capacity;
+		return 0;
+	case POWER_SUPPLY_PROP_SCOPE:
+		val->intval = POWER_SUPPLY_SCOPE_DEVICE;
+		return 0;
+	case POWER_SUPPLY_PROP_MODEL_NAME:
+		val->strval = "Lenovo Tab P12 Pro keyboard";
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
+static void q706f_report_key(struct input_dev *input, unsigned int key)
+{
+	input_report_key(input, key, 1);
+	input_sync(input);
+	input_report_key(input, key, 0);
+	input_sync(input);
+}
+
+static void q706f_handle_status(struct q706f_kbd *kbd, const u8 *data,
+				int size)
+{
+	bool online, was_online;
+	int capacity = -1;
+	u8 state;
+
+	if (size < 2)
+		return;
+
+	online = data[1] & Q706F_STATUS_ONLINE;
+	state = FIELD_GET(Q706F_STATUS_STATE, data[1]);
+	if (online && size > Q706F_BATTERY_BYTE &&
+	    data[Q706F_BATTERY_BYTE] <= 100)
+		capacity = data[Q706F_BATTERY_BYTE];
+
+	input_report_switch(kbd->input, SW_TABLET_MODE,
+			    !online || state == Q706F_STATE_STOPPED);
+	input_sync(kbd->input);
+
+	if (online) {
+		int tp_off = !!(data[1] & Q706F_STATUS_TP_OFF);
+
+		/* Only changes: nothing to show at attach or probe. */
+		if (kbd->tp_off >= 0 && tp_off != kbd->tp_off)
+			q706f_report_key(kbd->input, tp_off ? KEY_TOUCHPAD_OFF :
+							      KEY_TOUCHPAD_ON);
+		kbd->tp_off = tp_off;
+	}
+
+	scoped_guard(mutex, &kbd->led_lock) {
+		was_online = kbd->online;
+		kbd->online = online;
+	}
+	if (capacity >= 0 || !online)
+		kbd->capacity = capacity;
+	power_supply_changed(kbd->battery);
+
+	/* This can run in atomic context, the LED update sleeps. */
+	if (online && !was_online && kbd->led_bits)
+		schedule_work(&kbd->led_work);
+}
+
+static int q706f_raw_event(struct hid_device *hdev, struct hid_report *report,
+			   u8 *data, int size)
+{
+	struct q706f_kbd *kbd = hid_get_drvdata(hdev);
+
+	if (report->id == Q706F_STATUS_REPORT)
+		q706f_handle_status(kbd, data, size);
+
+	return 0;
+}
+
+/*
+ * The MCU sends the status report on its own only on changes and once after
+ * reset, i.e. while i2c-hid is still probing. Ask for it.
+ */
+static void q706f_read_status(struct q706f_kbd *kbd)
+{
+	u8 *buf;
+	int ret;
+
+	buf = kzalloc(Q706F_STATUS_SIZE, GFP_KERNEL);
+	if (!buf)
+		return;
+
+	ret = hid_hw_raw_request(kbd->hdev, Q706F_STATUS_REPORT, buf,
+				 Q706F_STATUS_SIZE, HID_INPUT_REPORT,
+				 HID_REQ_GET_REPORT);
+	if (ret > 0)
+		q706f_handle_status(kbd, buf, ret);
+	else
+		hid_warn(kbd->hdev, "cannot read the keyboard status: %d\n",
+			 ret);
+	kfree(buf);
+}
+
+static int q706f_register_led(struct q706f_kbd *kbd, struct led_classdev *led,
+			      const char *function, const char *trigger,
+			      int (*set)(struct led_classdev *,
+					 enum led_brightness))
+{
+	struct device *dev = &kbd->hdev->dev;
+
+	led->name = devm_kasprintf(dev, GFP_KERNEL, "%s::%s", dev_name(dev),
+				   function);
+	if (!led->name)
+		return -ENOMEM;
+	led->default_trigger = trigger;
+	led->max_brightness = 1;
+	led->flags = LED_HW_PLUGGABLE;
+	led->brightness_set_blocking = set;
+
+	return devm_led_classdev_register(dev, led);
+}
+
+static int q706f_probe(struct hid_device *hdev, const struct hid_device_id *id)
+{
+	struct power_supply_config psy_cfg = {};
+	struct q706f_kbd *kbd;
+	int ret;
+
+	kbd = devm_kzalloc(&hdev->dev, sizeof(*kbd), GFP_KERNEL);
+	if (!kbd)
+		return -ENOMEM;
+
+	kbd->hdev = hdev;
+	kbd->capacity = -1;
+	kbd->tp_off = -1;
+	ret = devm_mutex_init(&hdev->dev, &kbd->led_lock);
+	if (ret)
+		return ret;
+	INIT_WORK(&kbd->led_work, q706f_led_work);
+	INIT_DELAYED_WORK(&kbd->tp_work, q706f_tp_work);
+	hid_set_drvdata(hdev, kbd);
+
+	kbd->input = devm_input_allocate_device(&hdev->dev);
+	if (!kbd->input)
+		return -ENOMEM;
+
+	kbd->input->name = "Lenovo Tab P12 Pro keyboard dock";
+	kbd->input->phys = hdev->phys;
+	kbd->input->id.bustype = hdev->bus;
+	kbd->input->id.vendor = hdev->vendor;
+	kbd->input->id.product = hdev->product;
+	kbd->input->id.version = hdev->version;
+	input_set_capability(kbd->input, EV_SW, SW_TABLET_MODE);
+	input_set_capability(kbd->input, EV_KEY, KEY_TOUCHPAD_ON);
+	input_set_capability(kbd->input, EV_KEY, KEY_TOUCHPAD_OFF);
+	/* No keyboard until the MCU says otherwise. */
+	__set_bit(SW_TABLET_MODE, kbd->input->sw);
+
+	ret = input_register_device(kbd->input);
+	if (ret)
+		return ret;
+
+	kbd->battery_desc.name = devm_kasprintf(&hdev->dev, GFP_KERNEL,
+						"lenovo-q706f-keyboard-%s",
+						dev_name(&hdev->dev));
+	if (!kbd->battery_desc.name)
+		return -ENOMEM;
+	kbd->battery_desc.type = POWER_SUPPLY_TYPE_BATTERY;
+	kbd->battery_desc.properties = q706f_battery_props;
+	kbd->battery_desc.num_properties = ARRAY_SIZE(q706f_battery_props);
+	kbd->battery_desc.get_property = q706f_battery_get;
+	psy_cfg.drv_data = kbd;
+	kbd->battery = devm_power_supply_register(&hdev->dev,
+						  &kbd->battery_desc, &psy_cfg);
+	if (IS_ERR(kbd->battery))
+		return PTR_ERR(kbd->battery);
+
+	ret = hid_parse(hdev);
+	if (ret)
+		return ret;
+
+	ret = hid_hw_start(hdev, HID_CONNECT_DEFAULT);
+	if (ret)
+		return ret;
+
+	/* Keep the device open so that status reports are always delivered. */
+	ret = hid_hw_open(hdev);
+	if (ret)
+		goto err_stop;
+
+	q706f_read_status(kbd);
+
+	ret = q706f_register_led(kbd, &kbd->led_mute, "mute", "audio-mute",
+				 q706f_led_mute_set);
+	if (!ret)
+		ret = q706f_register_led(kbd, &kbd->led_micmute, "micmute",
+					 "audio-micmute",
+					 q706f_led_micmute_set);
+	if (ret)
+		goto err_close;
+
+	q706f_tp_schedule(kbd);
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
+static void q706f_remove(struct hid_device *hdev)
+{
+	struct q706f_kbd *kbd = hid_get_drvdata(hdev);
+
+	/* The LEDs are unregistered (devm) after this: no more output reports. */
+	scoped_guard(mutex, &kbd->led_lock)
+		kbd->online = false;
+	cancel_work_sync(&kbd->led_work);
+	cancel_delayed_work_sync(&kbd->tp_work);
+	hid_hw_close(hdev);
+	hid_hw_stop(hdev);
+}
+
+static int q706f_resume(struct hid_device *hdev)
+{
+	q706f_tp_schedule(hid_get_drvdata(hdev));
+
+	return 0;
+}
+
+static const struct hid_device_id q706f_devices[] = {
+	{ HID_I2C_DEVICE(USB_VENDOR_ID_LENOVO,
+			 I2C_DEVICE_ID_LENOVO_Q706F_KEYBOARD) },
+	{ }
+};
+MODULE_DEVICE_TABLE(hid, q706f_devices);
+
+static struct hid_driver q706f_driver = {
+	.name = "lenovo-q706f",
+	.id_table = q706f_devices,
+	.probe = q706f_probe,
+	.remove = q706f_remove,
+	.raw_event = q706f_raw_event,
+	.resume = pm_ptr(q706f_resume),
+	.reset_resume = pm_ptr(q706f_resume),
+};
+module_hid_driver(q706f_driver);
+
+MODULE_DESCRIPTION("HID driver for the Lenovo Tab P12 Pro keyboard dock");
+MODULE_LICENSE("GPL");

---
base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
change-id: 20261210-q706f-kbd-upstream-c026b4a02017

Best regards,
--  
Stoicoci Mihaita <stoicoci.mihaita@gmail.com>


