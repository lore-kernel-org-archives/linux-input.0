Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603150;
	b=nc4rEHK21FydgYTK7wXcWj4GinTKwPaUm4PVVn56dch3psZqIOBOx5hlW2X7NZBAtKUD
	 0zUuYRe/rmRTTdn+Tz87EqHKm5VyAuYFqA9KZpAv8IEo55+m2N7bxC4zqyC9CplgNz1pC
	 v/o5Wdgsv6JiEATvSaaODLomf9bN6ex2BvaeY5IB6q69PD5WioYuXz4kkUGoaFUm6BEVK
	 7lm9bCICB4YKB7VBl4LTeDPjEm6Nb/Pp3BhJohit0j4PxYSZJ2mEYz0c3yiQObw3zK4/y
	 dtwYajNzfCw9qMdeu3bU810/8/ly6HKg+6jXQroLF58NEavrNKnxGOsU1WTDdpII9aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603150;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dKn9wImmj0cUgUdi9wYJobTQPAzaT64m0XHi/p5dEe4=;
	b=oKGmxO3qeJF8viKoU8v9+sqRHDVsFYuYIUqP28iEfkB/OYXkgmYisC+H3IYol8Y5y2ee
	 3UglMUEzvrDjZenSX3ytfiLP7evp086lrXbDpJWkEf/1/NUIM2BizIYHZERLRAuJhTkWW
	 WHb1k2MFDo1BRJ7jV7N+UfhK42SCzhx/vjK/Gir4Y9+49mkMPZ548jNin5H0RPrZyDf9Q
	 p6lpQ1ZSSPGXNu4roC6SzuTPbUApVSbjLASDOADKgTrxkNxLT8h0877ZlijnpqsmatWLn
	 zzsioZTpPvhQjGuGRqeAgnVvfH/5CGrhl5N1Eq4ZxIRdeP1yWqqV8xkPIM6YfrEOzmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Yv6gb/fz";
	arc=none smtp.remote-ip=91.218.175.134
Received: from mta0.migadu.com (out-134.mta0.migadu.com [91.218.175.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD500606A336
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 14:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD500606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Yv6gb/fz
X-Envelope-To: linux-input@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=G8WX32F5FVILWUf8z/i3pyBsfDn1D4hHlkOrw3qkgg8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797603148; v=1; x=1798207948;
 b=Yv6gb/fzfldp4lrvbRN2wxoCFRQ3Jekk3XvXdNuSHyr20tiyIJz1nRJN/EUFBsSn08jVgJ+V
 ZZINtQbk3AdXYQBxY+XOdnDXdGWsAUDxYk34C4Xvkqd0BzUWZGuJRW00SnJqsjszxdLKP67eK7L
 vb8Rj5j/tLg/38w4IAkRbM2Q=
X-Envelope-To: linux-input@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a4b51ca346e01817;
	Fri, 18 Dec 2026 14:12:27 +0000
X-Mizu-Trace-ID: a4b51ca346e01817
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
Subject: [PATCH v20 05/20] HID: asus: add gamepad configuration
Date: Fri, 18 Dec 2026 14:11:44 +0000
Message-ID: <20261218141159.123734-6-denis.benato@linux.dev>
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
 drivers/hid/hid-asus.c | 512 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 487 insertions(+), 25 deletions(-)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index 0bafb9e6151d..01d15dccbb13 100644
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
@@ -208,6 +215,15 @@ struct ally_intf {
 	u8 cad_state;
 	unsigned long cad_last_event_time;
 	struct delayed_work resume_work;
+	/* Set by reset-resume: the resume work must re-apply the config. */
+	bool resume_init;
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
@@ -232,7 +248,7 @@ struct asus_drvdata {
 	struct input_dev *tp_kbd_input;
 	struct asus_worker *worker;
 	unsigned int kbd_backlight_brightness;
-	struct ally_intf *ally;
+	struct ally_intf __rcu *ally;
 	const struct asus_touchpad_info *tp;
 	struct power_supply *battery;
 	struct power_supply_desc battery_desc;
@@ -514,11 +530,30 @@ static void ally_release_vendor_keys(struct input_dev *input)
 	input_sync(input);
 }
 
+static int ally_get_endpoint_address(struct hid_device *hdev);
+static int hid_asus_ally_init(struct hid_device *hdev);
+
 static void ally_resume_work_fn(struct work_struct *work)
 {
 	struct ally_intf *intf = container_of(work, struct ally_intf,
 					      resume_work.work);
 
+	/*
+	 * On a reset-resume of the configuration interface, re-apply the
+	 * stored configuration. hid_asus_ally_reset_resume() only ran the
+	 * ready handshake: it cannot send the commands itself because
+	 * reset-resume runs while the parent USB device is still
+	 * RPM_RESUMING, where taking a runtime PM reference would deadlock.
+	 * This work runs in process context, where PM is safe. Normal resumes
+	 * leave resume_init clear, so they only release stuck keys and never
+	 * wake the device just to re-send the configuration.
+	 */
+	if (ally_get_endpoint_address(intf->hdev) == HID_ALLY_INTF_CFG_IN &&
+	    intf->resume_init) {
+		intf->resume_init = false;
+		hid_asus_ally_init(intf->hdev);
+	}
+
 	/*
 	 * Force release vendor buttons to prevent stuck keys on resume
 	 * (workaround for Ally X USB re-probing during suspend/resume).
@@ -730,23 +765,42 @@ static int ally_dev_get_report_locked(struct hid_device *hdev, u8 *out, size_t l
 				  HID_FEATURE_REPORT, HID_REQ_GET_REPORT);
 }
 
+static int ally_dev_set_report(struct hid_device *hdev, const u8 *buf, size_t len)
+{
+	return asus_kbd_set_report(hdev, buf, len);
+}
+
 /**
- * ally_gamepad_send_receive_packet() - Send a packet and receive the response
+ * ally_gamepad_send_packet() - Send a raw packet to the gamepad device
+ * @hdev: HID device
+ * @buf: buffer containing the packet data
+ * @len: length of data to send
+ *
+ * Return: count of data transferred, negative if error.
+ */
+static int ally_gamepad_send_packet(struct hid_device *hdev, const u8 *buf, size_t len)
+{
+	return ally_dev_set_report(hdev, buf, len);
+}
+
+/**
+ * ally_gamepad_send_receive_packet_locked() - Send a packet and receive the
+ * response without runtime PM handling
  * @hdev: HID device
  * @buf: buffer containing the packet data to send and receive response in
  * @len: length of buffer
  *
+ * Locked variant for callers that must not take a runtime PM reference,
+ * e.g. hid_asus_ally_reset_resume(): during reset-resume the parent USB
+ * device is still RPM_RESUMING, so hid_hw_power() would deadlock.
+ *
  * Return: positive count of data transferred on success, negative errno on failure.
  */
-static int ally_gamepad_send_receive_packet(struct hid_device *hdev,
-					    u8 *buf, size_t len)
+static int ally_gamepad_send_receive_packet_locked(struct hid_device *hdev,
+						   u8 *buf, size_t len)
 {
 	int ret;
 
-	ret = hid_hw_power(hdev, PM_HINT_FULLON);
-	if (ret < 0)
-		return ret;
-
 	/*
 	 * Hold cmd_lock across the whole SET+GET pair: a concurrent feature
 	 * report write (e.g. a deferred backlight update) between the two
@@ -760,8 +814,6 @@ static int ally_gamepad_send_receive_packet(struct hid_device *hdev,
 		}
 	}
 
-	hid_hw_power(hdev, PM_HINT_NORMAL);
-
 	return ret;
 }
 
@@ -811,16 +863,18 @@ static u8 *ally_alloc_cmd(struct hid_device *hdev, u8 cmd, const u8 *payload,
 }
 
 /**
- * ally_gamepad_check_ready() - Wait for the gamepad MCU to report ready
+ * ally_gamepad_check_ready_locked() - Wait for the gamepad MCU to report
+ * ready without runtime PM handling
  * @hdev: HID device
  *
  * This should be called before any remapping attempts, and on driver
  * init/resume, after the asus handshake has been performed on the
- * configuration endpoint.
+ * configuration endpoint. Locked variant for callers that must not take
+ * a runtime PM reference, e.g. hid_asus_ally_reset_resume().
  *
  * Return: 0 on success, negative errno on failure.
  */
-static int ally_gamepad_check_ready(struct hid_device *hdev)
+static int ally_gamepad_check_ready_locked(struct hid_device *hdev)
 {
 	const u8 payload[] = { 0x00 };
 	size_t buf_len;
@@ -833,7 +887,7 @@ static int ally_gamepad_check_ready(struct hid_device *hdev)
 		if (!buf)
 			return -ENOMEM;
 
-		ret = ally_gamepad_send_receive_packet(hdev, buf, buf_len);
+		ret = ally_gamepad_send_receive_packet_locked(hdev, buf, buf_len);
 		if (ret < 0)
 			hid_dbg(hdev, "ROG Ally check %d/%d failed: %d\n", i,
 				HID_ALLY_READY_MAX_TRIES, ret);
@@ -848,6 +902,27 @@ static int ally_gamepad_check_ready(struct hid_device *hdev)
 	return -ENODEV;
 }
 
+/**
+ * ally_gamepad_check_ready() - Wait for the gamepad MCU to report ready
+ * @hdev: HID device
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+static int ally_gamepad_check_ready(struct hid_device *hdev)
+{
+	int ret;
+
+	ret = hid_hw_power(hdev, PM_HINT_FULLON);
+	if (ret < 0)
+		return ret;
+
+	ret = ally_gamepad_check_ready_locked(hdev);
+
+	hid_hw_power(hdev, PM_HINT_NORMAL);
+
+	return ret;
+}
+
 static int ally_get_endpoint_address(struct hid_device *hdev)
 {
 	struct usb_host_endpoint *ep;
@@ -870,6 +945,314 @@ static int ally_get_endpoint_address(struct hid_device *hdev)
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
+				 enum ally_command_codes check_cmd)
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
+	/* The caller holds a runtime PM reference: use the no-PM variant. */
+	ret = ally_gamepad_send_receive_packet_locked(hdev, buf, buf_len);
+	if (ret < 0) {
+		hid_err(hdev, "Failed to check capability 0x%02x: %d\n", check_cmd, ret);
+		return ret;
+	}
+
+	/* ret is the received byte count: do not read past it. */
+	if (ret < 5) {
+		hid_err(hdev, "Capability check response too short: %d\n", ret);
+		return -EINVAL;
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
@@ -1048,6 +1431,27 @@ static int ally_x_setup_input(struct hid_device *hdev, struct ally_intf *intf)
 
 static int hid_asus_ally_init(struct hid_device *hdev)
 {
+	int ret;
+
+	ret = hid_hw_power(hdev, PM_HINT_FULLON);
+	if (ret < 0)
+		return ret;
+
+	/*
+	 * The sysfs attributes are already live when this runs: hold the
+	 * lock across both feature report transfers so they cannot
+	 * interleave with the set report of xbox_controller_store().
+	 */
+	scoped_guard(mutex, &ally_prefs.lock) {
+		if (ally_prefs.initialized && ally_prefs.xbox_controller_support) {
+			ret = ally_set_xbox_controller(hdev, ally_prefs.xbox_controller_enabled);
+			if (ret < 0)
+				hid_warn(hdev, "Failed to apply Xbox controller mode: %d\n", ret);
+		}
+	}
+
+	hid_hw_power(hdev, PM_HINT_NORMAL);
+
 	return 0;
 }
 
@@ -1135,6 +1539,9 @@ static struct ally_intf *hid_asus_ally_probe(struct hid_device *hdev)
 		/*
 		 * This function assumes the asus-specific initialization
 		 * to have been performed already at this point.
+		 *
+		 * The sysfs group does not exist yet, so this handshake
+		 * cannot race xbox_controller_store(): no lock needed.
 		 */
 		ret = ally_gamepad_check_ready(hdev);
 		if (ret < 0) {
@@ -1142,7 +1549,20 @@ static struct ally_intf *hid_asus_ally_probe(struct hid_device *hdev)
 			return ERR_PTR(ret);
 		}
 
-		hid_asus_ally_init(hdev);
+		ret = ally_prefs_setup(hdev, intf);
+		if (ret < 0) {
+			hid_err(hdev, "Failed to create Ally cfg: %d\n", ret);
+			return ERR_PTR(ret);
+		}
+
+		/*
+		 * Not fatal: the device works as a plain gamepad, but the sysfs
+		 * attributes are already live and would report defaults that
+		 * were never applied to the hardware, so say so.
+		 */
+		ret = hid_asus_ally_init(hdev);
+		if (ret < 0)
+			hid_warn(hdev, "Failed to apply stored Ally configuration: %d\n", ret);
 		break;
 	case HID_ALLY_X_INTF_IN:
 		ret = ally_x_setup_input(hdev, intf);
@@ -1160,9 +1580,11 @@ static struct ally_intf *hid_asus_ally_probe(struct hid_device *hdev)
 	return no_free_ptr(intf);
 }
 
-static int hid_asus_ally_reset_resume(struct hid_device *hdev, struct ally_intf *intf)
+static int hid_asus_ally_reset_resume(struct hid_device *hdev,
+				      struct asus_drvdata *drvdata)
 {
-	int ep;
+	struct ally_intf *intf = rcu_access_pointer(drvdata->ally);
+	int ep, ret;
 
 	/*
 	 * The extensions failed to probe and the device is operating as a
@@ -1175,7 +1597,38 @@ static int hid_asus_ally_reset_resume(struct hid_device *hdev, struct ally_intf
 	if (ep != HID_ALLY_INTF_CFG_IN)
 		return 0;
 
-	return hid_asus_ally_init(hdev);
+	/*
+	 * The sysfs attributes stay live across suspend: hold the lock while
+	 * running the ready handshake so xbox_controller_store() cannot
+	 * interleave its set report between the check-ready set and get
+	 * report, or send a command before the MCU is ready.
+	 *
+	 * Use the no-PM locked handshake: reset-resume runs while the parent
+	 * USB device is still RPM_RESUMING, so taking a runtime PM reference
+	 * here with hid_hw_power() would deadlock the resume thread.
+	 */
+	scoped_guard(mutex, &ally_prefs.lock)
+		ret = ally_gamepad_check_ready_locked(hdev);
+
+	if (ret < 0) {
+		hid_err(hdev, "ROG Ally device is not ready: %d\n", ret);
+		return ret;
+	}
+
+	/*
+	 * Re-applying the stored configuration needs runtime PM, which cannot
+	 * be taken here: mark it for the resume work, which asus_reset_resume()
+	 * arms and which runs in process context where PM is safe. Re-read the
+	 * interface under the RCU read lock: the handshake above slept, so the
+	 * pointer loaded with rcu_access_pointer() may be stale by now.
+	 */
+	rcu_read_lock();
+	intf = rcu_dereference(drvdata->ally);
+	if (intf)
+		intf->resume_init = true;
+	rcu_read_unlock();
+
+	return 0;
 }
 
 static struct ally_intf *hid_asus_ally_terminate(struct asus_drvdata *drvdata)
@@ -1204,6 +1657,7 @@ static struct ally_intf *hid_asus_ally_terminate(struct asus_drvdata *drvdata)
 
 	ally_quiesce(ally);
 	ally_unregister_gamepad(ally);
+	ally_sysfs_remove(drvdata->hdev, ally);
 
 	return ally;
 }
@@ -2602,6 +3056,7 @@ static int __maybe_unused asus_resume(struct hid_device *hdev)
 static int __maybe_unused asus_reset_resume(struct hid_device *hdev)
 {
 	struct asus_drvdata *drvdata = hid_get_drvdata(hdev);
+	struct ally_intf *intf;
 	int ret;
 
 	if (!drvdata->tp)
@@ -2612,18 +3067,25 @@ static int __maybe_unused asus_reset_resume(struct hid_device *hdev)
 
 	if (drvdata->quirks & QUIRK_ROG_ALLY_XPAD) {
 		/*
-		 * hid_asus_ally_reset_resume() only NULL-tests the interface,
-		 * it never dereferences it: rcu_access_pointer() suffices and
-		 * does not need an RCU read-side section, which would be
-		 * illegal here anyway as the reset resume sleeps in the raw
-		 * request it sends to the device.
+		 * The reset resume sleeps in the raw request it sends to the
+		 * device, so an RCU read-side section cannot span the call; the
+		 * callee re-reads drvdata->ally under the read lock wherever it
+		 * must dereference the interface. The resume work is armed here
+		 * under the read lock, which keeps the interface alive for the
+		 * dereference; a work quiesced in the meantime is disabled and
+		 * the schedule just drops it.
 		 */
-		ret = hid_asus_ally_reset_resume(hdev,
-						 rcu_access_pointer(drvdata->ally));
+		ret = hid_asus_ally_reset_resume(hdev, drvdata);
 		if (ret) {
 			hid_err(hdev, "Failed to resume ROG Ally HID extensions: %d\n", ret);
 			return ret;
 		}
+
+		rcu_read_lock();
+		intf = rcu_dereference(drvdata->ally);
+		if (intf)
+			schedule_delayed_work(&intf->resume_work, 0);
+		rcu_read_unlock();
 	}
 
 	return 0;
-- 
2.47.3

