Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603176;
	b=Q4vukeVeOJ10kcnR2HMA69lKdVetKai+qT8MmyRWmHe61K2wKpeuP1Yg5/BlbYwhfxCZ
	 JMtq3IyEbG2OMb9Yc5doZc6BYfBjoPjqJSt0Wi7OuQSjkGLfHiycC8Jl8NF4rrk5MSqUz
	 mxSYAu6RohqhsdrjORofd9PxR/0f8tdB8ZVKCmcyVEEwdHYCPHiXo6cb0YKA5irBVyU/Y
	 MnwdzOtVO/chIspOekKk6u/gkZsUwJWzAsSkrs/+I7PD2DFJxak5ID7n/MzIWPswwBqxu
	 kxowNoHLCI9LWM7wpleQM9Cb7vZ6fcMMqLxhR60hpxCczg1XPhjR3hPdaamdYGn01BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603176;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K8tydmjUEU2Hv3Hg8+3M90biZzP2TCCaPOEbJjFmztI=;
	b=AufIkwIYedOq/IpjmWEYG3zaJKi09humzF6+H7OhbmohXGKlskWCM454i66BYX58yXmq
	 RZ+9n0rEjeib7gCatUYCLYUeDE8t6I2r1p2XdEd2SB1U4ZdCPROwMWNXMd5QN1lcw1KJe
	 PhOjD1rEFjjZ57Rdj6otkYMVoLFriHoJXKbyf5UF28zb4r5p6RlPVqHOQszFH4Bu1tKMS
	 Xqh751sW/1a4joJ8LnEQc8sBixN9X2mcHG/+t8lBJJgyPMr6PbUFxglaj0UIfWuotAc+B
	 lBQeoexVGt28rtk8A/nPHAJ0n5xSykjZRsUTn93J2fpPrCDAINxxi5X5UZkQ4az/XIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="CWmInP/c";
	arc=none smtp.remote-ip=91.218.175.181
Received: from mta0.migadu.com (out-181.mta0.migadu.com [91.218.175.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F2C606A331
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 14:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7F2C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CWmInP/c
X-Envelope-To: linux-input@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cdH+Mwq2ndDfSbx5wu3LBFtfVyu2+kLFan9X7cnWNyw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797603173; v=1; x=1798207973;
 b=CWmInP/csA2i/LUN5pA1ZGkzYHZWe+VxJ30AxilNYh5v4j0ma8dcUyhpaD3TSkgEZrNLBblf
 oZGj4avh9432MWZkqxwk/qrj/Lgx4g3LYEaxsZIHsuqAkxqZ5AVuumJxNu/Ov0m4i1tE8GBNWh/
 S03OXCiEC+JwemgAZjGL2zQI=
X-Envelope-To: linux-input@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c517d95a9a0b2435;
	Fri, 18 Dec 2026 14:12:53 +0000
X-Mizu-Trace-ID: c517d95a9a0b2435
X-Migadu-Flow: FLOW_OUT
From: Denis Benato <denis.benato@linux.dev>
To: linux-kernel@vger.kernel.org
Cc: platform-driver-x86@vger.kernel.org,
	linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	"Benjamin Tissoires" <bentiss@kernel.org>,
	"Jiri Kosina" <jikos@kernel.org>,
	"Luke D . Jones" <luke@ljones.dev>,
	"Mateusz Schwartz" <matthew.schwartz@linux.dev>,
	"Denis Benato" <benato.denis96@gmail.com>,
	"Jonathan LoBue" <jlobue10@gmail.com>,
	"Khamunetri Clark" <khamunetriclark@gmail.com>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	"Joshua Leivenzon" <hacker1024@users.sourceforge.net>,
	"Nathan Chancellor" <nathan@kernel.org>,
	=?UTF-8?q?Rebecca=20Mara=20M=C3=BCller?= <rebecca.mara@posteo.de>,
	"Ivan Levchenko" <me@livan.pro>,
	"Corentin Chary" <corentin.chary@gmail.com>,
	"Hans de Goede" <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Denis Benato <denis.benato@linux.dev>
Subject: [PATCH v20 11/20] HID: asus: add support to force feedback
Date: Fri, 18 Dec 2026 14:11:50 +0000
Message-ID: <20261218141159.123734-12-denis.benato@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218141159.123734-1-denis.benato@linux.dev>
References: <20261218141159.123734-1-denis.benato@linux.dev>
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

Unlike ROG ally the X version and following ones uses DInput protocol
and the force feedback needs to be implemented as its protocol is
vendor-specific, therefore add support for FF_RUMBLE with magnitude
scaling on a work-queue based approach to avoid using possibly
sleeping calls in atomic context.

Signed-off-by: Denis Benato <denis.benato@linux.dev>
Signed-off-by: Khamunetri Clark <khamunetriclark@gmail.com>
Co-developed-by: Luke Jones <luke@ljones.dev>
Signed-off-by: Luke Jones <luke@ljones.dev>
---
 drivers/hid/Kconfig    |   1 +
 drivers/hid/hid-asus.c | 199 ++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 199 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
index 7c4c47afba92..f6aaebbba420 100644
--- a/drivers/hid/Kconfig
+++ b/drivers/hid/Kconfig
@@ -189,6 +189,7 @@ config HID_ASUS
 	depends on USB_HID
 	depends on LEDS_CLASS
 	depends on ASUS_WMI || ASUS_WMI=n
+	select INPUT_FF_MEMLESS
 	select POWER_SUPPLY
 	help
 	Support for Asus notebook built-in keyboard and touchpad via i2c, and
diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index f85badd0be53..7b2d239cf972 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -22,6 +22,7 @@
 
 #include <linux/acpi.h>
 #include <linux/cleanup.h>
+#include <linux/compiler.h>
 #include <linux/compiler_attributes.h>
 #include <linux/container_of.h>
 #include <linux/ctype.h>
@@ -30,6 +31,7 @@
 #include <linux/hid.h>
 #include <linux/jiffies.h>
 #include <linux/kstrtox.h>
+#include <linux/limits.h>
 #include <linux/list.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
@@ -224,6 +226,23 @@ struct asus_touchpad_info {
 	int report_size;
 };
 
+/* Output report 0x0D on the gamepad interface. */
+struct ally_ff_data {
+	u8 enable;
+	u8 magnitude_left;
+	u8 magnitude_right;
+	u8 magnitude_strong;
+	u8 magnitude_weak;
+	u8 pulse_sustain_10ms;
+	u8 pulse_release_10ms;
+	u8 loop_count;
+} __packed;
+
+struct ally_ff_report {
+	u8 report_id;
+	struct ally_ff_data ff;
+} __packed;
+
 struct ally_intf {
 	struct hid_device *hdev;
 	/* HID-core evdev of this interface. Reports for it land here. */
@@ -242,6 +261,14 @@ struct ally_intf {
 	 */
 	bool sysfs_live;
 	bool cal_sysfs_live;
+	struct {
+		/* Guards live, update, and packet. */
+		spinlock_t lock;
+		bool live;
+		bool update;
+		struct ally_ff_report packet;
+		struct work_struct work;
+	} ff;
 	/* Deferred free through ally_free(): keeps the memory valid for RCU
 	 * readers that loaded drvdata->ally before the teardown unpublished
 	 * it (see hid_asus_ally_terminate()).
@@ -527,10 +554,15 @@ enum ally_command_codes {
 	CMD_SET_ANTI_DEADZONE           = 0x18,
 };
 
+/* Rumble magnitudes use the hardware's 0..100 intensity range. */
+#define ALLY_FF_MAX_INTENSITY 100
+
 static const u8 ally_force_feedback_off[] = {
 	0x0D, 0x0F, 0x00, 0x00, 0x00, 0x00, 0xFF, 0x00, 0xEB
 };
 
+static_assert(sizeof(struct ally_ff_report) == sizeof(ally_force_feedback_off));
+
 /*
  * Each Ally interface owns its own ally_intf. A report is delivered on the
  * evdev of the interface that received it. Nothing here points at another
@@ -2363,6 +2395,96 @@ static struct input_dev *ally_x_alloc_input_dev(struct hid_device *hdev,
 	return input_dev;
 }
 
+static int ally_ff_output(struct hid_device *hdev, const void *buf, size_t len)
+{
+	u8 *dmabuf __free(kfree) = kmemdup(buf, len, GFP_KERNEL);
+
+	if (!dmabuf)
+		return -ENOMEM;
+
+	return hid_hw_output_report(hdev, dmabuf, len);
+}
+
+static int ally_ff_off(struct hid_device *hdev)
+{
+	return ally_ff_output(hdev, ally_force_feedback_off,
+			      sizeof(ally_force_feedback_off));
+}
+
+static void ally_ff_work_fn(struct work_struct *work)
+{
+	struct ally_intf *intf = container_of(work, struct ally_intf, ff.work);
+	struct ally_ff_report report;
+	bool update = false;
+	int ret;
+
+	/* Resume first: a reset-resume ff_off must not lose to a stale packet. */
+	ret = hid_hw_power(intf->hdev, PM_HINT_FULLON);
+	if (ret < 0) {
+		hid_err(intf->hdev, "Failed to send force-feedback: %d\n", ret);
+		return;
+	}
+
+	scoped_guard(spinlock_irqsave, &intf->ff.lock) {
+		if (intf->ff.update) {
+			report = intf->ff.packet;
+			intf->ff.update = false;
+			update = true;
+		}
+	}
+
+	if (update)
+		ret = ally_ff_output(intf->hdev, &report, sizeof(report));
+
+	hid_hw_power(intf->hdev, PM_HINT_NORMAL);
+
+	if (update && ret < 0)
+		hid_err(intf->hdev, "Failed to send force-feedback: %d\n", ret);
+}
+
+static int ally_ff_play(struct input_dev *idev, void *data, struct ff_effect *effect)
+{
+	struct ally_intf *intf = input_get_drvdata(idev);
+
+	if (effect->type != FF_RUMBLE)
+		return 0;
+
+	guard(spinlock_irqsave)(&intf->ff.lock);
+
+	if (!intf->ff.live)
+		return 0;
+
+	intf->ff.packet.ff.magnitude_strong =
+		effect->u.rumble.strong_magnitude * ALLY_FF_MAX_INTENSITY / U16_MAX;
+	intf->ff.packet.ff.magnitude_weak =
+		effect->u.rumble.weak_magnitude * ALLY_FF_MAX_INTENSITY / U16_MAX;
+	intf->ff.update = true;
+	schedule_work(&intf->ff.work);
+	return 0;
+}
+
+static void ally_ff_quiesce(struct ally_intf *intf)
+{
+	int ret;
+
+	if (!intf || !intf->gamepad)
+		return;
+
+	scoped_guard(spinlock_irqsave, &intf->ff.lock)
+		intf->ff.live = false;
+
+	cancel_work_sync(&intf->ff.work);
+
+	/*
+	 * No PM reference here: callers run while the device is still
+	 * powered, and in the suspend path a runtime PM get would fail
+	 * with -EACCES once runtime PM is disabled for the phase.
+	 */
+	ret = ally_ff_off(intf->hdev);
+	if (ret < 0)
+		hid_warn(intf->hdev, "Failed to stop force-feedback: %d\n", ret);
+}
+
 static int ally_x_setup_input(struct hid_device *hdev, struct ally_intf *intf)
 {
 	struct input_dev *input = ally_x_alloc_input_dev(hdev, intf);
@@ -2391,8 +2513,24 @@ static int ally_x_setup_input(struct hid_device *hdev, struct ally_intf *intf)
 	input_set_capability(input, EV_KEY, BTN_THUMBL);
 	input_set_capability(input, EV_KEY, BTN_THUMBR);
 
+	spin_lock_init(&intf->ff.lock);
+	INIT_WORK(&intf->ff.work, ally_ff_work_fn);
+	memcpy(&intf->ff.packet, ally_force_feedback_off, sizeof(intf->ff.packet));
+	intf->ff.update = false;
+	intf->ff.live = false;
+
+	input_set_capability(input, EV_FF, FF_RUMBLE);
+	ret = input_ff_create_memless(input, NULL, ally_ff_play);
+	if (ret) {
+		hid_err(hdev, "Failed to create force-feedback: %d\n", ret);
+		input_free_device(input);
+		return ret;
+	}
+
+	intf->ff.live = true;
 	ret = input_register_device(input);
 	if (ret) {
+		intf->ff.live = false;
 		hid_err(hdev, "Failed to register Ally X gamepad device: %d\n", ret);
 		input_free_device(input);
 		return ret;
@@ -2596,6 +2734,17 @@ static struct ally_intf *hid_asus_ally_probe(struct hid_device *hdev)
 			hid_warn(hdev, "Failed to apply stored Ally configuration: %d\n", ret);
 		break;
 	case HID_ALLY_X_INTF_IN:
+		/*
+		 * This is the interface that owns the rumble output report.
+		 * Silence it before the gamepad is registered: once the evdev
+		 * node is live an early userspace rumble request could race
+		 * with the initial silence report and be silently cancelled.
+		 * Failure to silence it is not fatal.
+		 */
+		ret = ally_ff_off(hdev);
+		if (ret < 0)
+			hid_warn(hdev, "Failed to disable force-feedback: %d\n", ret);
+
 		ret = ally_x_setup_input(hdev, intf);
 		if (ret) {
 			hid_err(hdev, "Failed to create Ally X gamepad device.\n");
@@ -2625,6 +2774,30 @@ static int hid_asus_ally_reset_resume(struct hid_device *hdev,
 		return 0;
 
 	ep = ally_get_endpoint_address(hdev);
+	if (ep == HID_ALLY_X_INTF_IN) {
+		/*
+		 * Drop a pending rumble update so the off report cannot race
+		 * with it and leave the motors on across resume. No PM
+		 * reference and no cancel_work_sync() here: reset-resume can
+		 * run inside ff.work's own runtime PM get, and cancelling the
+		 * work from there would deadlock. Re-read the interface under
+		 * the RCU read lock: the pointer passed in may be stale if a
+		 * concurrent unbind already ran.
+		 */
+		rcu_read_lock();
+		intf = rcu_dereference(drvdata->ally);
+		if (intf) {
+			scoped_guard(spinlock_irqsave, &intf->ff.lock)
+				intf->ff.update = false;
+		}
+		rcu_read_unlock();
+
+		ret = ally_ff_off(hdev);
+		if (ret < 0)
+			hid_warn(hdev, "Failed to disable force-feedback: %d\n", ret);
+		return 0;
+	}
+
 	if (ep != HID_ALLY_INTF_CFG_IN)
 		return 0;
 
@@ -2687,6 +2860,7 @@ static struct ally_intf *hid_asus_ally_terminate(struct asus_drvdata *drvdata)
 	rcu_assign_pointer(drvdata->ally, NULL);
 
 	ally_quiesce(ally);
+	ally_ff_quiesce(ally);
 	ally_unregister_gamepad(ally);
 	ally_sysfs_remove(drvdata->hdev, ally);
 
@@ -4077,13 +4251,35 @@ static int __maybe_unused asus_resume(struct hid_device *hdev)
 	 */
 	rcu_read_lock();
 	intf = rcu_dereference(drvdata->ally);
-	if (intf)
+	if (intf) {
 		schedule_delayed_work(&intf->resume_work, msecs_to_jiffies(500));
+		/* Suspend quiesced force feedback: accept rumble again. */
+		if (ally_get_endpoint_address(hdev) == HID_ALLY_X_INTF_IN) {
+			scoped_guard(spinlock_irqsave, &intf->ff.lock)
+				intf->ff.live = true;
+		}
+	}
 	rcu_read_unlock();
 
 	return 0;
 }
 
+static int __maybe_unused asus_suspend(struct hid_device *hdev, pm_message_t msg)
+{
+	struct asus_drvdata *drvdata = hid_get_drvdata(hdev);
+	struct ally_intf *intf;
+
+	if (drvdata->quirks & QUIRK_ROG_ALLY_XPAD) {
+		rcu_read_lock();
+		intf = rcu_dereference(drvdata->ally);
+		if (intf && ally_get_endpoint_address(hdev) == HID_ALLY_X_INTF_IN)
+			ally_ff_quiesce(intf);
+		rcu_read_unlock();
+	}
+
+	return 0;
+}
+
 static int __maybe_unused asus_reset_resume(struct hid_device *hdev)
 {
 	struct asus_drvdata *drvdata = hid_get_drvdata(hdev);
@@ -4575,6 +4771,7 @@ static struct hid_driver asus_driver = {
 	.remove			= asus_remove,
 	.input_mapping          = asus_input_mapping,
 	.input_configured       = asus_input_configured,
+	.suspend		= pm_ptr(asus_suspend),
 	.reset_resume           = pm_ptr(asus_reset_resume),
 	.resume			= pm_ptr(asus_resume),
 	.event			= asus_event,
-- 
2.47.3

