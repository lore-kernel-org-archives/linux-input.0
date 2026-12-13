Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197387;
	b=Z8LORovNCjfGw/mpUiZfSne7thjtNMpj3m6QD62P14k6Am6KZhvIugbG+GV8hp25lg6j
	 xFUYr9Wmrx6CrqsouCt4ivd49bXUWJRl90PnNLE8v+5MnhbnIRXqp1B2r+0xypsm6r0W7
	 tUV62Pt7eHRu2XOe8CYx+EPt/xA7HeFO7EdtSqpT/iunrDNUQy3zvhpJe7wiYx3kRJfsC
	 C5fYSO+O7TyE3TmZxLDWZB8g7w3f9mv0H70Zj32OVVzENKK6dMJ/0GbAu7AyUgRBAAmZ9
	 idjY4QH79jQM3kloPurGfKZD1CvtArBCwN0eM/g6NtUOi02Y50z/OfR5Db42Xpeovzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197387;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w1u4zQKX31irhPFnR9kXM0fin6IZTNftvMk+zZaWdiA=;
	b=vQxSISowflMQR+6BN4rqnzqYg6EpcKmPzy/koGB1ezmwJ4SxLL1/kDIyQ+kokCzjEo1T
	 gdlDvEu8lBGX5oE9plfN9nNHN7EyROiIJ1TM3GUQB4GO1JHYyxORxgbPs/4K9VdFtpgjG
	 MXxqeG+3cfV0+ZSUjjPjnC8TqMCO1IYaq6fxpEmNzbOR97kK77dftK5Nsn0R80q7LgetF
	 puSMOgIoLCvldsALKUq6/hav5tRe5sUl+EHnyG7jB7XHahA6Jji8QC/EaI1ZBDvGNx1ag
	 y+SVk97ocwz+w6tAHhrjdoN3OnRHu/LI/CMOqNuXwqljAMyFzB6iwd8Mo7KrAk7JKWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kr9bujjP;
	arc=none smtp.remote-ip=95.215.58.23
Received: from mta1.migadu.com (out-23.mta1.migadu.com [95.215.58.23])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D459B606A33C
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 21:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D459B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kr9bujjP
X-Envelope-To: linux-input@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3G296T+E+MncBeFCXnMHuZEgCZuEqETNDy6cOQaczic=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797197384; v=1; x=1797802184;
 b=Kr9bujjPF4KVa5b1d0EYoxlNXBVwDTTB9K9JTi0aAXYt8PWuyezgFw98tl7as0F6/L+uVugs
 YydS2eVBA37pUkLqARFTGkDRVSvh0Fe2yjOAPTciGP8iCj/s7+atjeQrKZTrW7jylWvfdJxPuYm
 l7Qm8o31UeGVdSO2X9TThNys=
X-Envelope-To: linux-input@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7e6a67442f1389e6;
	Sun, 13 Dec 2026 21:29:44 +0000
X-Mizu-Trace-ID: 7e6a67442f1389e6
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
Subject: [PATCH v18 05/20] HID: asus: add gamepad configuration
Date: Sun, 13 Dec 2026 21:29:07 +0000
Message-ID: <20261213212922.68817-6-denis.benato@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213212922.68817-1-denis.benato@linux.dev>
References: <20261213212922.68817-1-denis.benato@linux.dev>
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

Add the base configuration structures for the gamepad configuration,
detect capabilities and initialize the device in a known state.

The configuration interface exposes xbox_controller. Reading it
reports whether the handheld is presenting an Xbox gamepad, and
writing it switches that mode.

hid_asus_ally_reset_resume() now waits for the gamepad MCU to report
ready and returns that error. A reset resume can fail with -ENODEV
where it previously always succeeded.

Signed-off-by: Denis Benato <denis.benato@linux.dev>
Co-developed-by: Luke Jones <luke@ljones.dev>
Signed-off-by: Luke Jones <luke@ljones.dev>
Signed-off-by: Jonathan LoBue <jlobue10@gmail.com>
---
 drivers/hid/hid-asus.c | 391 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 380 insertions(+), 11 deletions(-)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index 0625cc7bc898..06b660c38576 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -28,6 +28,7 @@
 #include <linux/err.h>
 #include <linux/hid.h>
 #include <linux/jiffies.h>
+#include <linux/kstrtox.h>
 #include <linux/list.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
@@ -38,6 +39,7 @@
 #include <linux/platform_profile.h>
 #include <linux/rcupdate.h>
 #include <linux/stddef.h>
+#include <linux/sysfs.h>
 #include <linux/leds.h>
 #include <linux/lockdep.h>
 #include <linux/types.h>
@@ -80,6 +82,11 @@ MODULE_DESCRIPTION("Asus HID Keyboard and TouchPad");
 
 #define HID_ALLY_READY_MAX_TRIES 6
 
+#define ASUS_ALLY_XBOX_CONTROLLER_ENABLE 0x01
+#define ASUS_ALLY_XBOX_CONTROLLER_DISABLE 0x00
+
+#define ASUS_ALLY_CAPABILITY_SUPPORTED 0x01
+
 #define HID_INPUT_KEY_DELETE 0x4c
 #define HID_INPUT_KEY_F20 0x6f
 #define HID_INPUT_LCTRL_MODIFIER 0x01
@@ -208,6 +215,13 @@ struct ally_intf {
 	u8 cad_state;
 	unsigned long cad_last_event_time;
 	struct delayed_work resume_work;
+	/*
+	 * Sysfs groups hang off this interface's hdev. Numbers live in
+	 * ally_prefs so a re-probe can restore them; ownership of the
+	 * attributes is per device.
+	 */
+	bool sysfs_live;
+	bool cal_sysfs_live;
 	/* Deferred free through ally_free(): keeps the memory valid for RCU
 	 * readers that loaded drvdata->ally before the teardown unpublished
 	 * it (see hid_asus_ally_terminate()).
@@ -232,7 +246,7 @@ struct asus_drvdata {
 	struct input_dev *tp_kbd_input;
 	struct asus_worker *worker;
 	unsigned int kbd_backlight_brightness;
-	struct ally_intf *ally;
+	struct ally_intf __rcu *ally;
 	const struct asus_touchpad_info *tp;
 	struct power_supply *battery;
 	struct power_supply_desc battery_desc;
@@ -876,6 +890,307 @@ static int ally_get_endpoint_address(struct hid_device *hdev)
 	return ep->desc.bEndpointAddress;
 }
 
+/*
+ * Settings that must survive the controller powering off and coming back.
+ * No device or input pointers live here: every transfer uses the interface
+ * that is bound right now.
+ *
+ * One set for the machine is by design. The Ally controller is
+ * part of the PC, so two ROG Ally HID devices are not bound at
+ * once. The only way to see a second one is to emulate it with
+ * uhid, but that would get rejected by the driver meaning that
+ * this struct can be used on a per-machine basis.
+ */
+static struct ally_prefs {
+	/*
+	 * Guards every field below, including across the feature report.
+	 * Lock order: take the hid_hw_power() PM reference before this lock,
+	 * never while holding it - hid_hw_power(FULLON) can synchronously
+	 * runtime-resume the interface and the resume path
+	 * (hid_asus_ally_reset_resume()) takes this lock, which would
+	 * self-deadlock. Inside this lock only cmd_lock may be taken.
+	 */
+	struct mutex lock;
+
+	bool initialized;
+
+	bool is_ally_x;
+	bool xbox_controller_support;
+	bool user_cal_support;
+	bool turbo_support;
+	bool resp_curve_support;
+	bool dir_to_btn_support;
+	bool gyro_support;
+	bool anti_deadzone_support;
+
+	bool xbox_controller_enabled;
+	u8 gamepad_mode;
+} ally_prefs = {
+	.lock = __MUTEX_INITIALIZER(ally_prefs.lock),
+};
+
+/**
+ * ally_check_capability() - Check if a specific capability is supported
+ * @hdev: HID device to query
+ * @check_cmd: capability command code
+ *
+ * Return: 1 if the capability is supported, 0 if not, negative on error.
+ */
+static int ally_check_capability(struct hid_device *hdev,
+				  enum ally_command_codes check_cmd)
+{
+	const u8 payload[] = {};
+	size_t buf_len;
+	int ret;
+
+	u8 *buf __free(kfree) = ally_alloc_cmd(hdev, check_cmd, payload,
+					       sizeof(payload), &buf_len);
+
+	if (!buf) {
+		hid_err(hdev, "Failed to allocate buffer for capability check.\n");
+		return -ENOMEM;
+	}
+
+	if (buf_len < 5) {
+		hid_err(hdev, "Capability check response too short.\n");
+		return -EINVAL;
+	}
+
+	ret = ally_gamepad_send_receive_packet(hdev, buf, buf_len);
+	if (ret < 0) {
+		hid_err(hdev, "Failed to check capability 0x%02x: %d\n", check_cmd, ret);
+		return ret;
+	}
+
+	return buf[1] == HID_ALLY_FEATURE_CODE_PAGE && buf[2] == check_cmd &&
+	       buf[4] == ASUS_ALLY_CAPABILITY_SUPPORTED;
+}
+
+static int ally_detect_capabilities(struct hid_device *hdev)
+{
+	int ret;
+
+	ret = hid_hw_power(hdev, PM_HINT_FULLON);
+	if (ret < 0)
+		return ret;
+
+	scoped_guard(mutex, &ally_prefs.lock) {
+		ally_prefs.is_ally_x = (hdev->product == USB_DEVICE_ID_ASUSTEK_ROG_NKEY_ALLY_X);
+
+		do {
+			ret = ally_check_capability(hdev, CMD_CHECK_XBOX_SUPPORT);
+			if (ret < 0)
+				break;
+			ally_prefs.xbox_controller_support = ret;
+
+			ret = ally_check_capability(hdev, CMD_CHECK_USER_CAL_SUPPORT);
+			if (ret < 0)
+				break;
+			ally_prefs.user_cal_support = ret;
+
+			ret = ally_check_capability(hdev, CMD_CHECK_TURBO_SUPPORT);
+			if (ret < 0)
+				break;
+			ally_prefs.turbo_support = ret;
+
+			ret = ally_check_capability(hdev, CMD_CHECK_RESP_CURVE_SUPPORT);
+			if (ret < 0)
+				break;
+			ally_prefs.resp_curve_support = ret;
+
+			ret = ally_check_capability(hdev, CMD_CHECK_DIR_TO_BTN_SUPPORT);
+			if (ret < 0)
+				break;
+			ally_prefs.dir_to_btn_support = ret;
+
+			ret = ally_check_capability(hdev, CMD_CHECK_GYRO_TO_JOYSTICK);
+			if (ret < 0)
+				break;
+			ally_prefs.gyro_support = ret;
+
+			ret = ally_check_capability(hdev, CMD_CHECK_ANTI_DEADZONE);
+			if (ret < 0)
+				break;
+			ally_prefs.anti_deadzone_support = ret;
+		} while (0);
+	}
+
+	hid_hw_power(hdev, PM_HINT_NORMAL);
+
+	/* The loop leaves the last capability answer (0/1) in ret: only a
+	 * negative value is an error.
+	 */
+	if (ret >= 0)
+		ret = 0;
+
+	return ret;
+}
+
+/**
+ * ally_set_xbox_controller() - Enable or disable Xbox controller mode
+ * @hdev: HID device on which the command packet is sent
+ * @enabled: true to enable Xbox controller mode, false to disable it
+ *
+ * Builds a %CMD_SET_XBOX_CONTROLLER packet and sends it to the device. On
+ * success, the new state is stored in ally_prefs.xbox_controller_enabled.
+ *
+ * Context: Caller must hold ally_prefs.lock.
+ *
+ * Return: 0 on success, -%EOPNOTSUPP if Xbox controller mode is not
+ * supported, -%ENOMEM if the command buffer allocation fails, or a negative
+ * errno from ally_gamepad_send_packet() if sending the packet fails.
+ */
+static int ally_set_xbox_controller(struct hid_device *hdev, bool enabled)
+{
+	const u8 payload[] = { enabled ?
+				ASUS_ALLY_XBOX_CONTROLLER_ENABLE :
+				ASUS_ALLY_XBOX_CONTROLLER_DISABLE };
+	size_t buf_len;
+	int ret;
+
+	if (!ally_prefs.xbox_controller_support)
+		return -EOPNOTSUPP;
+
+	u8 *buf __free(kfree) = ally_alloc_cmd(hdev, CMD_SET_XBOX_CONTROLLER,
+					       payload, sizeof(payload),
+					       &buf_len);
+
+	if (!buf)
+		return -ENOMEM;
+
+	ret = ally_gamepad_send_packet(hdev, buf, buf_len);
+	if (ret < 0) {
+		hid_err(hdev, "Failed to set Xbox controller mode: %d\n", ret);
+		return ret;
+	}
+
+	ally_prefs.xbox_controller_enabled = enabled;
+	return 0;
+}
+
+static ssize_t xbox_controller_show(struct device *dev,
+				    struct device_attribute *attr, char *buf)
+{
+	guard(mutex)(&ally_prefs.lock);
+
+	if (!ally_prefs.xbox_controller_support)
+		return -EOPNOTSUPP;
+
+	return sysfs_emit(buf, "%d\n", ally_prefs.xbox_controller_enabled ? 1 : 0);
+}
+
+static ssize_t xbox_controller_store(struct device *dev,
+				     struct device_attribute *attr,
+				     const char *buf, size_t count)
+{
+	struct hid_device *hdev = to_hid_device(dev);
+	bool enabled;
+	int ret;
+
+	ret = kstrtobool(buf, &enabled);
+	if (ret)
+		return ret;
+
+	ret = hid_hw_power(hdev, PM_HINT_FULLON);
+	if (ret < 0)
+		return ret;
+
+	scoped_guard(mutex, &ally_prefs.lock) {
+		if (!ally_prefs.xbox_controller_support)
+			ret = -EOPNOTSUPP;
+		else
+			ret = ally_set_xbox_controller(hdev, enabled);
+	}
+
+	hid_hw_power(hdev, PM_HINT_NORMAL);
+
+	if (ret < 0)
+		return ret;
+
+	sysfs_notify(&dev->kobj, NULL, "xbox_controller");
+
+	return count;
+}
+
+static DEVICE_ATTR_RW(xbox_controller);
+
+static struct attribute *ally_config_attrs[] = {
+	&dev_attr_xbox_controller.attr,
+	NULL
+};
+
+static const struct attribute_group ally_attr_groups[] = {
+	{
+		.attrs = ally_config_attrs,
+	},
+};
+
+static int ally_prefs_setup(struct hid_device *hdev, struct ally_intf *intf)
+{
+	int ret, i;
+
+	ret = ally_detect_capabilities(hdev);
+	if (ret) {
+		hid_err(hdev, "Failed to detect capabilities: %d\n", ret);
+		return ret;
+	}
+
+	scoped_guard(mutex, &ally_prefs.lock) {
+		if (!ally_prefs.initialized) {
+			ally_prefs.gamepad_mode = 0x01;
+			ally_prefs.xbox_controller_enabled = true;
+			ally_prefs.initialized = true;
+		}
+
+		if (intf->sysfs_live)
+			return 0;
+	}
+
+	/*
+	 * Create and remove sysfs groups without ally_prefs.lock. Attribute
+	 * methods take that lock while holding a kernfs active reference;
+	 * removing a group drains those references, so locking here would
+	 * invert the order and deadlock.
+	 */
+	for (i = 0; i < ARRAY_SIZE(ally_attr_groups); i++) {
+		ret = sysfs_create_group(&hdev->dev.kobj, &ally_attr_groups[i]);
+		if (ret) {
+			hid_err(hdev, "Failed to create Ally sysfs group '%s': %d\n",
+				ally_attr_groups[i].name ?: "", ret);
+			while (i--)
+				sysfs_remove_group(&hdev->dev.kobj, &ally_attr_groups[i]);
+			return ret;
+		}
+	}
+
+	scoped_guard(mutex, &ally_prefs.lock) {
+		intf->sysfs_live = true;
+	}
+
+	return 0;
+}
+
+static void ally_sysfs_remove(struct hid_device *hdev, struct ally_intf *intf)
+{
+	int i;
+
+	if (!intf)
+		return;
+
+	if (ally_get_endpoint_address(hdev) != HID_ALLY_INTF_CFG_IN)
+		return;
+
+	scoped_guard(mutex, &ally_prefs.lock) {
+		if (!intf->sysfs_live)
+			return;
+
+		intf->sysfs_live = false;
+	}
+
+	for (i = 0; i < ARRAY_SIZE(ally_attr_groups); i++)
+		sysfs_remove_group(&hdev->dev.kobj, &ally_attr_groups[i]);
+}
+
 struct ally_x_input_report {
 	__le16 x, y;
 	__le16 rx, ry;
@@ -1055,19 +1370,39 @@ static int hid_asus_ally_init(struct hid_device *hdev)
 {
 	int ret;
 
+	ret = hid_hw_power(hdev, PM_HINT_FULLON);
+	if (ret < 0)
+		return ret;
+
 	/*
-	 * Only the Ally X gets a gamepad node whose rumble is driven by this
-	 * driver; on the first-gen Ally xpad handles rumble, so there is no
-	 * force-feedback output report to silence. Failure at this point is
-	 * non-critical. The packet goes to this interface.
+	 * The sysfs attributes are already live when this runs: hold the
+	 * lock across both feature report transfers so they cannot
+	 * interleave with the set report of xbox_controller_store().
 	 */
-	if (hdev->product == USB_DEVICE_ID_ASUSTEK_ROG_NKEY_ALLY_X) {
-		ret = ally_gamepad_send_packet(hdev, ally_force_feedback_off,
-					       sizeof(ally_force_feedback_off));
-		if (ret < 0)
-			hid_err(hdev, "Ally failed to init force-feedback off: %d\n", ret);
+	scoped_guard(mutex, &ally_prefs.lock) {
+		/*
+		 * Only the Ally X gets a gamepad node whose rumble is driven by
+		 * this driver; on the first-gen Ally xpad handles rumble, so
+		 * there is no force-feedback output report to silence. Failure
+		 * at this point is non-critical. The packet goes to this
+		 * interface.
+		 */
+		if (hdev->product == USB_DEVICE_ID_ASUSTEK_ROG_NKEY_ALLY_X) {
+			ret = ally_gamepad_send_packet(hdev, ally_force_feedback_off,
+						       sizeof(ally_force_feedback_off));
+			if (ret < 0)
+				hid_err(hdev, "Ally failed to init force-feedback off: %d\n", ret);
+		}
+
+		if (ally_prefs.initialized && ally_prefs.xbox_controller_support) {
+			ret = ally_set_xbox_controller(hdev, ally_prefs.xbox_controller_enabled);
+			if (ret < 0)
+				hid_warn(hdev, "Failed to apply Xbox controller mode: %d\n", ret);
+		}
 	}
 
+	hid_hw_power(hdev, PM_HINT_NORMAL);
+
 	return 0;
 }
 
@@ -1155,6 +1490,9 @@ static struct ally_intf *hid_asus_ally_probe(struct hid_device *hdev)
 		/*
 		 * This function assumes the asus-specific initialization
 		 * to have been performed already at this point.
+		 *
+		 * The sysfs group does not exist yet, so this handshake
+		 * cannot race xbox_controller_store(): no lock needed.
 		 */
 		ret = ally_gamepad_check_ready(hdev);
 		if (ret < 0) {
@@ -1162,6 +1500,12 @@ static struct ally_intf *hid_asus_ally_probe(struct hid_device *hdev)
 			return ERR_PTR(ret);
 		}
 
+		ret = ally_prefs_setup(hdev, intf);
+		if (ret < 0) {
+			hid_err(hdev, "Failed to create Ally cfg: %d\n", ret);
+			return ERR_PTR(ret);
+		}
+
 		hid_asus_ally_init(hdev);
 		break;
 	case HID_ALLY_X_INTF_IN:
@@ -1182,7 +1526,7 @@ static struct ally_intf *hid_asus_ally_probe(struct hid_device *hdev)
 
 static int hid_asus_ally_reset_resume(struct hid_device *hdev, struct ally_intf *intf)
 {
-	int ep;
+	int ep, ret;
 
 	/*
 	 * The extensions failed to probe and the device is operating as a
@@ -1195,6 +1539,30 @@ static int hid_asus_ally_reset_resume(struct hid_device *hdev, struct ally_intf
 	if (ep != HID_ALLY_INTF_CFG_IN)
 		return 0;
 
+	ret = hid_hw_power(hdev, PM_HINT_FULLON);
+	if (ret < 0)
+		return ret;
+
+	/*
+	 * The sysfs attributes stay live across suspend: hold the lock while
+	 * running the ready handshake so xbox_controller_store() cannot
+	 * interleave its set report between the check-ready set and get
+	 * report, or send a command before the MCU is ready. Release before
+	 * hid_asus_ally_init(): it takes the lock itself and re-applies the
+	 * stored configuration, so a store landing in between is applied
+	 * against an MCU that already passed the ready check and is then
+	 * restored by the init itself.
+	 */
+	scoped_guard(mutex, &ally_prefs.lock)
+		ret = ally_gamepad_check_ready(hdev);
+
+	hid_hw_power(hdev, PM_HINT_NORMAL);
+
+	if (ret < 0) {
+		hid_err(hdev, "ROG Ally device is not ready: %d\n", ret);
+		return ret;
+	}
+
 	return hid_asus_ally_init(hdev);
 }
 
@@ -1224,6 +1592,7 @@ static struct ally_intf *hid_asus_ally_terminate(struct asus_drvdata *drvdata)
 
 	ally_quiesce(ally);
 	ally_unregister_gamepad(ally);
+	ally_sysfs_remove(drvdata->hdev, ally);
 
 	return ally;
 }
-- 
2.47.3

