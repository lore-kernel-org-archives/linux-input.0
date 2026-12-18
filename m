Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603160;
	b=Tkd/3NM7Rahadwi+312Tbu5eC3QFHC99gAQJbLXo6kDOb5sr9CWzNz7i7AvhO5VJEZoX
	 rMP3ZeCPWOuTsSmk8kgnuguJXB/5mOFIYZFEcU4UJDtr4sOxCO88lI4jxtTLBkKvd2Gl/
	 wsrts0LDNXy6BdrZTwPJTqihhY7n+1ldJDAYk7A0RA479u438pooDyix04lFgiuNP2vHE
	 uJTzG9ssw3C5UKZYzBiD3dy40tL+3S7oTk7KXBImkfQXY0ikOhlhOK8jwOyNIRdWOn7H/
	 /3qnxWAR2ne4BBEIdDmV+cpKgj+3Z6sW8GZuwAQ4G8e2KscZh/Qz118/o0BRYTGD8Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603160;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a2zZh7Z3UqN1SkyMnzTebQ3MQkNl1YYFo3Yfo131xCo=;
	b=ak6pytvLPloKXtfVlFcNkZX5gV7DU5xdA78GregcyMXWt+k2+M7xDUbDxAPGhVBq2XDU
	 OIXy3ehCjw9/7X/qw9zpFYjTdGIDvGifkY/27ou5b2TnPz6nDnajZS7GrSiu4tH2344UO
	 0gpIQSgtZCSia+AaCPH4T7iwrLhA7+mdSJgage653ID250nCy1+yrtZMapvREOi5gMuqi
	 ztPvyf/EVZGns8YelIFCGV+q4LZJFteXb29wTucBRYGP1tXwLo/Aa5+3a3Iqlh+DOVQuc
	 8A0USsKJtArMcUYXTHnozmXhXpsVzwHqR3llH28b2u8S72XMAuqDKJ1c2L60WhtT1wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TLAt18zD;
	arc=none smtp.remote-ip=91.218.175.151
Received: from mta0.migadu.com (out-151.mta0.migadu.com [91.218.175.151])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E06606A33B
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 14:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E06606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TLAt18zD
X-Envelope-To: linux-input@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kxPSAt9mr3Z+KLbDOLSgODaHJ+iekUZGEqerTXopv/M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797603158; v=1; x=1798207958;
 b=TLAt18zDpLqlNM8KKJ4SWkE4g8Mz3hkRpxLMLCqdpW8yvflcQIZqNGA7pA4qs3dA0axpyWEi
 TiUZSFDdjMgyzO5FT0wtY/Ft47bh6IutWgteA1oXAzsFqjMPTcPYGcneOpLp4aasShlzmPyReEv
 xuimyMhCn8X8zKaFhSzkUG1w=
X-Envelope-To: linux-input@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3a4a4fb9837927e5;
	Fri, 18 Dec 2026 14:12:38 +0000
X-Mizu-Trace-ID: 3a4a4fb9837927e5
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
Subject: [PATCH v20 07/20] HID: asus: add joysticks inner and outer range configuration
Date: Fri, 18 Dec 2026 14:11:46 +0000
Message-ID: <20261218141159.123734-8-denis.benato@linux.dev>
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

ROG Ally devices supports configuring joysticks inner and outer range:
add sysfs attributes to allow userspace modifying the sensitivity
of those controllers.

Signed-off-by: Denis Benato <denis.benato@linux.dev>
Co-developed-by: Luke Jones <luke@ljones.dev>
Signed-off-by: Luke Jones <luke@ljones.dev>
---
 drivers/hid/hid-asus.c | 285 ++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 284 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index 89de210481c2..c4f197e61017 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -103,6 +103,12 @@ MODULE_DESCRIPTION("Asus HID Keyboard and TouchPad");
 #define ASUS_ALLY_VIBRATION_INTENSITY_MIN 0
 #define ASUS_ALLY_VIBRATION_INTENSITY_MAX 100
 
+#define ASUS_ALLY_OUTER_THRESHOLD_MIN 70
+#define ASUS_ALLY_OUTER_THRESHOLD_MAX 100
+
+#define ASUS_ALLY_INNER_THRESHOLD_MIN 0
+#define ASUS_ALLY_INNER_THRESHOLD_MAX 50
+
 /* Spurious HID codes sent by QUIRK_ROG_NKEY_KEYBOARD devices */
 #define ASUS_SPURIOUS_CODE_0XEA 0xea
 #define ASUS_SPURIOUS_CODE_0XEC 0xec
@@ -986,6 +992,11 @@ static struct ally_prefs {
 
 	u8 vibration_intensity_left;
 	u8 vibration_intensity_right;
+
+	u8 left_deadzone;
+	u8 left_outer_threshold;
+	u8 right_deadzone;
+	u8 right_outer_threshold;
 } ally_prefs = {
 	.lock = __MUTEX_INITIALIZER(ally_prefs.lock),
 };
@@ -1332,6 +1343,232 @@ static struct attribute *ally_right_vibration_attrs[] = {
 	NULL
 };
 
+/**
+ * ally_send_calibration() - Send a four-value calibration command
+ * @hdev: HID device the command packet is sent on
+ * @cmd: MCU command code, e.g. CMD_SET_JOYSTICK_DEADZONE or CMD_SET_TRIGGER_RANGE
+ * @v0: first payload value, in packet order
+ * @v1: second payload value
+ * @v2: third payload value
+ * @v3: fourth payload value
+ * @what: what the command sets, used in the error message
+ *
+ * The calibration commands (joystick thresholds, trigger ranges) all carry
+ * the same four values in the same left/right order, so they share this
+ * sender.
+ *
+ * Context: Caller holds ally_prefs.lock.
+ * Return: 0 on success, -ENOMEM if the command buffer cannot be allocated,
+ * or a negative errno if sending the packet fails.
+ */
+static int ally_send_calibration(struct hid_device *hdev, u8 cmd,
+				 u8 v0, u8 v1, u8 v2, u8 v3, const char *what)
+{
+	const u8 payload[] = { v0, v1, v2, v3 };
+	size_t buf_len;
+	int ret;
+
+	u8 *buf __free(kfree) = ally_alloc_cmd(hdev, cmd, payload, sizeof(payload),
+						       &buf_len);
+
+	if (!buf)
+		return -ENOMEM;
+
+	ret = ally_gamepad_send_packet(hdev, buf, buf_len);
+	if (ret < 0) {
+		hid_err(hdev, "Failed to set %s: %d\n", what, ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static void ally_joystick_defaults(void)
+{
+	guard(mutex)(&ally_prefs.lock);
+
+	if (ally_prefs.initialized)
+		return;
+
+	ally_prefs.left_deadzone = 10;
+	ally_prefs.left_outer_threshold = 90;
+	ally_prefs.right_deadzone = 10;
+	ally_prefs.right_outer_threshold = 90;
+}
+
+/* Indices into ally_thresholds[], in the order the MCU packet takes them. */
+enum ally_threshold {
+	ALLY_LEFT_INNER,
+	ALLY_LEFT_OUTER,
+	ALLY_RIGHT_INNER,
+	ALLY_RIGHT_OUTER,
+};
+
+static u8 *const ally_thresholds[] = {
+	[ALLY_LEFT_INNER]  = &ally_prefs.left_deadzone,
+	[ALLY_LEFT_OUTER]  = &ally_prefs.left_outer_threshold,
+	[ALLY_RIGHT_INNER] = &ally_prefs.right_deadzone,
+	[ALLY_RIGHT_OUTER] = &ally_prefs.right_outer_threshold,
+};
+
+static ssize_t ally_cal_show(char *buf, u8 *const *values, unsigned int which)
+{
+	guard(mutex)(&ally_prefs.lock);
+
+	if (!ally_prefs.user_cal_support)
+		return -EOPNOTSUPP;
+
+	return sysfs_emit(buf, "%u\n", *values[which]);
+}
+
+static ssize_t ally_cal_store(struct device *dev, const char *buf, size_t count,
+			      u8 *const *values, unsigned int which, u8 cmd,
+			      const char *what, int lo, int hi,
+			      const char *group, const char *name)
+{
+	u8 value, v[4];	/* every calibration table has four entries */
+	struct hid_device *hdev = to_hid_device(dev);
+	size_t i;
+	int ret;
+
+	ret = kstrtou8(buf, 10, &value);
+	if (ret || value < lo || value > hi)
+		return -EINVAL;
+
+	ret = hid_hw_power(hdev, PM_HINT_FULLON);
+	if (ret < 0)
+		return ret;
+
+	scoped_guard(mutex, &ally_prefs.lock) {
+		if (!ally_prefs.user_cal_support) {
+			ret = -EOPNOTSUPP;
+		} else {
+			for (i = 0; i < ARRAY_SIZE(v); i++)
+				v[i] = *values[i];
+			v[which] = value;
+
+			ret = ally_send_calibration(hdev, cmd,
+						    v[0], v[1], v[2], v[3], what);
+			if (ret >= 0)
+				*values[which] = value;
+		}
+	}
+
+	hid_hw_power(hdev, PM_HINT_NORMAL);
+
+	if (ret < 0)
+		return ret;
+
+	sysfs_notify(&dev->kobj, group, name);
+
+	return count;
+}
+
+/*
+ * Generates <fn>_show, <fn>_store and <fn>_range_show for one calibration
+ * attribute backed by @values and MCU command @cmd.
+ */
+#define ALLY_CAL_FUNCS(fn, values, cmd, what, which, lo, hi, group, name)       \
+static ssize_t fn##_show(struct device *dev,				    \
+			 struct device_attribute *attr, char *buf)	      \
+{									       \
+	return ally_cal_show(buf, values, which);			       \
+}									       \
+\
+static ssize_t fn##_store(struct device *dev,				   \
+			  struct device_attribute *attr, const char *buf,       \
+			  size_t count)					 \
+{									       \
+	return ally_cal_store(dev, buf, count, values, which, cmd,	      \
+				      what, lo, hi, group, name);	       \
+}									       \
+\
+static ssize_t fn##_range_show(struct device *dev,			      \
+			       struct device_attribute *attr, char *buf)	\
+{									       \
+	return sysfs_emit(buf, "%u %u\n", lo, hi);			      \
+}									       \
+
+ALLY_CAL_FUNCS(left_joystick_inner_threshold, ally_thresholds,
+	       CMD_SET_JOYSTICK_DEADZONE, "joystick ranges", ALLY_LEFT_INNER,
+	       ASUS_ALLY_INNER_THRESHOLD_MIN, ASUS_ALLY_INNER_THRESHOLD_MAX,
+	       "left_joystick_axis", "inner_threshold")
+ALLY_CAL_FUNCS(left_joystick_outer_threshold, ally_thresholds,
+	       CMD_SET_JOYSTICK_DEADZONE, "joystick ranges", ALLY_LEFT_OUTER,
+	       ASUS_ALLY_OUTER_THRESHOLD_MIN, ASUS_ALLY_OUTER_THRESHOLD_MAX,
+	       "left_joystick_axis", "outer_threshold")
+ALLY_CAL_FUNCS(right_joystick_inner_threshold, ally_thresholds,
+	       CMD_SET_JOYSTICK_DEADZONE, "joystick ranges", ALLY_RIGHT_INNER,
+	       ASUS_ALLY_INNER_THRESHOLD_MIN, ASUS_ALLY_INNER_THRESHOLD_MAX,
+	       "right_joystick_axis", "inner_threshold")
+ALLY_CAL_FUNCS(right_joystick_outer_threshold, ally_thresholds,
+	       CMD_SET_JOYSTICK_DEADZONE, "joystick ranges", ALLY_RIGHT_OUTER,
+	       ASUS_ALLY_OUTER_THRESHOLD_MIN, ASUS_ALLY_OUTER_THRESHOLD_MAX,
+	       "right_joystick_axis", "outer_threshold")
+
+static struct device_attribute dev_attr_left_joystick_inner_threshold =
+	__ATTR(inner_threshold, 0644, left_joystick_inner_threshold_show,
+	       left_joystick_inner_threshold_store);
+
+static struct device_attribute dev_attr_left_joystick_inner_threshold_range =
+	__ATTR(inner_threshold_range, 0444, left_joystick_inner_threshold_range_show, NULL);
+
+static struct device_attribute dev_attr_left_joystick_outer_threshold =
+	__ATTR(outer_threshold, 0644, left_joystick_outer_threshold_show,
+	       left_joystick_outer_threshold_store);
+
+static struct device_attribute dev_attr_left_joystick_outer_threshold_range =
+	__ATTR(outer_threshold_range, 0444, left_joystick_outer_threshold_range_show, NULL);
+
+static struct device_attribute dev_attr_right_joystick_inner_threshold =
+	__ATTR(inner_threshold, 0644, right_joystick_inner_threshold_show,
+	       right_joystick_inner_threshold_store);
+
+static struct device_attribute dev_attr_right_joystick_inner_threshold_range =
+	__ATTR(inner_threshold_range, 0444, right_joystick_inner_threshold_range_show, NULL);
+
+static struct device_attribute dev_attr_right_joystick_outer_threshold =
+	__ATTR(outer_threshold, 0644, right_joystick_outer_threshold_show,
+	       right_joystick_outer_threshold_store);
+
+static struct device_attribute dev_attr_right_joystick_outer_threshold_range =
+	__ATTR(outer_threshold_range, 0444, right_joystick_outer_threshold_range_show, NULL);
+
+static struct attribute *left_joystick_axis_attrs[] = {
+	&dev_attr_left_joystick_inner_threshold.attr,
+	&dev_attr_left_joystick_outer_threshold.attr,
+	&dev_attr_left_joystick_inner_threshold_range.attr,
+	&dev_attr_left_joystick_outer_threshold_range.attr,
+	NULL
+};
+
+static struct attribute *right_joystick_axis_attrs[] = {
+	&dev_attr_right_joystick_inner_threshold.attr,
+	&dev_attr_right_joystick_outer_threshold.attr,
+	&dev_attr_right_joystick_inner_threshold_range.attr,
+	&dev_attr_right_joystick_outer_threshold_range.attr,
+	NULL
+};
+
+/*
+ * Registered only when the device can configure these parameters. The
+ * callbacks still reject a missing capability.
+ */
+static const struct attribute_group ally_left_joystick_axis_group = {
+	.name = "left_joystick_axis",
+	.attrs = left_joystick_axis_attrs,
+};
+
+static const struct attribute_group ally_right_joystick_axis_group = {
+	.name = "right_joystick_axis",
+	.attrs = right_joystick_axis_attrs,
+};
+
+static const struct attribute_group *const ally_cal_attr_groups[] = {
+	&ally_left_joystick_axis_group,
+	&ally_right_joystick_axis_group,
+};
+
 static struct attribute *ally_config_attrs[] = {
 	&dev_attr_xbox_controller.attr,
 	NULL
@@ -1353,7 +1590,8 @@ static const struct attribute_group ally_attr_groups[] = {
 
 static int ally_prefs_setup(struct hid_device *hdev, struct ally_intf *intf)
 {
-	int ret, i;
+	bool cal_live = false;
+	int ret, i, cal_n = 0;
 
 	ret = ally_detect_capabilities(hdev);
 	if (ret) {
@@ -1362,6 +1600,7 @@ static int ally_prefs_setup(struct hid_device *hdev, struct ally_intf *intf)
 	}
 
 	ally_vibration_defaults();
+	ally_joystick_defaults();
 
 	scoped_guard(mutex, &ally_prefs.lock) {
 		if (!ally_prefs.initialized) {
@@ -1391,7 +1630,32 @@ static int ally_prefs_setup(struct hid_device *hdev, struct ally_intf *intf)
 		}
 	}
 
+	scoped_guard(mutex, &ally_prefs.lock)
+		cal_live = ally_prefs.user_cal_support ||
+			ally_prefs.anti_deadzone_support ||
+			ally_prefs.resp_curve_support;
+
+	/* Skip the calibration groups when the capability is missing. */
+	if (cal_live) {
+		for (; cal_n < ARRAY_SIZE(ally_cal_attr_groups); cal_n++) {
+			ret = sysfs_create_group(&hdev->dev.kobj,
+						 ally_cal_attr_groups[cal_n]);
+			if (ret) {
+				hid_err(hdev, "Failed to create Ally sysfs group '%s': %d\n",
+					ally_cal_attr_groups[cal_n]->name, ret);
+				while (cal_n--)
+					sysfs_remove_group(&hdev->dev.kobj,
+							   ally_cal_attr_groups[cal_n]);
+				for (i = 0; i < ARRAY_SIZE(ally_attr_groups); i++)
+					sysfs_remove_group(&hdev->dev.kobj,
+							   &ally_attr_groups[i]);
+				return ret;
+			}
+		}
+	}
+
 	scoped_guard(mutex, &ally_prefs.lock) {
+		intf->cal_sysfs_live = cal_live;
 		intf->sysfs_live = true;
 	}
 
@@ -1400,6 +1664,7 @@ static int ally_prefs_setup(struct hid_device *hdev, struct ally_intf *intf)
 
 static void ally_sysfs_remove(struct hid_device *hdev, struct ally_intf *intf)
 {
+	bool cal_live;
 	int i;
 
 	if (!intf)
@@ -1413,10 +1678,17 @@ static void ally_sysfs_remove(struct hid_device *hdev, struct ally_intf *intf)
 			return;
 
 		intf->sysfs_live = false;
+		cal_live = intf->cal_sysfs_live;
+		intf->cal_sysfs_live = false;
 	}
 
 	for (i = 0; i < ARRAY_SIZE(ally_attr_groups); i++)
 		sysfs_remove_group(&hdev->dev.kobj, &ally_attr_groups[i]);
+
+	if (cal_live) {
+		for (i = 0; i < ARRAY_SIZE(ally_cal_attr_groups); i++)
+			sysfs_remove_group(&hdev->dev.kobj, ally_cal_attr_groups[i]);
+	}
 }
 
 struct ally_x_input_report {
@@ -1626,6 +1898,17 @@ static int hid_asus_ally_init(struct hid_device *hdev)
 			if (ret < 0)
 				hid_warn(hdev, "Failed to restore vibration intensity: %d\n", ret);
 		}
+
+		if (ally_prefs.initialized && ally_prefs.user_cal_support) {
+			ret = ally_send_calibration(hdev, CMD_SET_JOYSTICK_DEADZONE,
+						    ally_prefs.left_deadzone,
+						    ally_prefs.left_outer_threshold,
+						    ally_prefs.right_deadzone,
+						    ally_prefs.right_outer_threshold,
+						    "joystick ranges");
+			if (ret < 0)
+				hid_warn(hdev, "Failed to restore joystick thresholds: %d\n", ret);
+		}
 	}
 
 	hid_hw_power(hdev, PM_HINT_NORMAL);
-- 
2.47.3

