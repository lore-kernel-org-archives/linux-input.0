Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797102845;
	b=3njqgt9Mdd1xYYtKhKu81Lr8LVvuCxR3PQTjvlzlVgGbqK5rpRKom35nAOuG473vL5pT
	 yzwkV9si13JOFiRgzXJ3zWwHqpuVWyMIUnBYxTSyEOa2aFSfyQG6uvk04f0D92urVQ7FO
	 XsvU7AVRsko/SfPbXfh0syqBEoGhnfheIH2ECPOD/68g5rPs4/bTHKU55nU1OHUDRHUwa
	 xx/9UdU24nVGmIGrhER3BIEJPzr4ayimlHI0oP9jxqmHt1JyDQM3BFUR3jALxg07aRFFC
	 z/nNoB0ZRQetb7o+yejHuYYn9iTR9pRUmnw9mRhzNeI/Uw2c67j2RQ7y6DfYqNDdHAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DynP0Mvo0z69cmde3MiP9ueqsX53FiFbwlobSFnrJL8=;
	b=hlQsCUugcmYaLER8A/Sn71FZXSIZ4o6ZNDKiZSXQABbMg94uAU3nxIiVJxwRrY1PS5/7
	 NtEtcjCdv21GQiWZ8DTNQcxqqphGddvrMtTTr8F6prl/wI11p0+F3WfwvmdrEHKAz28WG
	 kU5C8m/39LqyFK5VCgKAQcXCcaRMEyGNCGMEeknoI92dZnV2/LYKLAtTs6+1+YOvJsVrk
	 WofFisP3+pB9We/D9ZLbsQPA2r7wuAN0pSFP4eqHdzaFcOuoThVTpzjI2Tg4p/vvl/v3q
	 dbdqjYfyvjBHgtGV01ZU5DOaImt0eiqs0+Xgi8vSnJYV8q/1m4Mn17mYrSkZGRNtM3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uD1kYgTZ;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E32B5606A325
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 19:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E32B5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uD1kYgTZ
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso3743347eec.0
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 11:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102844; x=1797707644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DynP0Mvo0z69cmde3MiP9ueqsX53FiFbwlobSFnrJL8=;
        b=uD1kYgTZJhZCdsQxBfvGJGf5sk4idfyoMAGu7Te3IWdr098aM8OZI5TtakIshfLvkn
         /jE/l4qwIeXNThe1vAmpCGriwG2zJh5cq2wpAeQwJiuuJY3cwQpq27miOTE7rRGTCbzo
         c21aEoaY+hBflztitG1n51ZWxh4r0dT77OMrIkNGROxvG7YCVHJW5JkBd/9D6gbkr8uB
         Lb1MCFQTpt3FSwhm3H8T43gJIq2ON0IuikhTWS2lQxxTjZjSghWYztJKO4sL7d+1dLcC
         VZWqWxD0Xj5j4uP29VaEI7ezXb4WR9F0VODeQf9Nwg73Q72497e1GkvJ2exu/fEdK/lA
         qZXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102844; x=1797707644;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DynP0Mvo0z69cmde3MiP9ueqsX53FiFbwlobSFnrJL8=;
        b=k5hMXOLY7p7QkJ86Kfr8zSv5yM65LTnZsukIulhNr1YESOO5WltnKmMyJYzZPonV+z
         Hk+FccFDypahMX9uXGUY7WmNkxnRyf6DuGZhBfme57gitFbta7hWr8C756AFUInO7Kvt
         ZcNdEoPvrMZhWPHDDElyDVqLWUD09XA2EA+sbZNSEpcIvU1ggbD159Om2tg1eCq+WYZW
         86B1GHuuDs5hze3QVTJsRUvlwSEVxn8LCrT/3RqVQPojNP0cTQMuunLOH/UKMMkbFASW
         XbtHntl+HfhhHy6PkB9+5dOV3EqmuS9kknql+8iBujnEQkhRADZ+fOhF07QISR7xssaE
         66cQ==
X-Forwarded-Encrypted: i=1; AL+hErGbYx6hH9TVUAPkhUBkmPnR3GeG5VNEfjVhyuUwduDgL96Iy69yBycEeQeQwOmLHnLaRWntt+LsTmIOVg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGg3pPI+6D6emzTvahpXcCbOlYYgdVLbUcXP8WXbMYt4pzPNE0I
	x2tf9jpyx0mtlyOMR4FUt1SI6frzHXC1uJ1SJFlQyZMpdYdmdklY0KRC
X-Gm-Gg: AZFdTZfCgeWyfH1vI02dXQZYMLemwjHhuRM7aU7tPCfuJhf64wx+wTyFffzOESvJEmU
	QR4wY3VBszpNC2czzZH6sbd1eU8otVNb22HBe2Kmz5mJ9SdLYX8gmyap4tWwG62TqcmXkU+PE75
	CQDTyIMcclpY0pfvtlHBYef4Ih6az0GO6bFG31obmgL79m8toM3/lSYPJWR6xiVcSSl5b+GnPNP
	LTqI04kziccY3nwj8zzbZDWsmliI7HA9vyMz5vocdt5Lt+LfRP3Mthz43EUJa8M7efNBaw7D588
	OoA9t/gf57KG3s6Is2L4bOTTvGQmNgQ8c03EezFuh1dW5xkIkNMW1DdxJdd7g/bL7O9NowOpoZy
	ETgQHfDHQtBgPf/AKbqBMiVq/FL1vmZh4XBLoKgjW09h1EbqCqWFyMg9Q5NavntHuG84AK5QOqh
	E8JGCKoH/LGcLq5ssem51ouQ4seGz+oE8pbGU6jTd8CupyaYhBte4BFEGdj5t8BBBkAnALNuwpv
	TirngXAshEmlfrPzhdbbjWIgacvJlt9DeTWw4O/jofazANHPGM6HwLTWpMYnxqA7gU+F/OLYsf5
	+Dvc3zQ23zswWnxy5nRdvsAQShNkZvHzifx6nAGx1qOTKGhrNVR7v/+fw6ccHtJoof0/B0Y2dIi
	Q4H0o9I9bfays4G1Vb+H8IT1zPX1ZfoM2mDNRrsOTR2plQjXDDvz6VcvGrgjXMJR9a3iUbVjWxg
	WV7pF/bBh7+8tK577u3Ijq9LjbTP/uIMC/p0ZukGsz0h9jqF1DumJ7U5mtkAeti6O6R6hpVg7Ua
	qy/efhiYTh86Pc=
X-Received: by 2002:a05:7301:2c84:b0:387:47d9:aa0e with SMTP id 5a478bee46e88-389f6457741mr2673310eec.31.1797102843735;
        Sat, 12 Dec 2026 11:14:03 -0800 (PST)
Received: from seppy (wsip-184-191-139-12.ph.ph.cox.net. [184.191.139.12])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm11047542eec.26.2026.12.12.11.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 11:14:03 -0800 (PST)
From: Ethan Jimmy <duhxu0@gmail.com>
To: linux-hwmon@vger.kernel.org
Cc: linux@roeck-us.net,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ethan Jimmy <duhxu0@gmail.com>
Subject: [PATCH v2] hwmon: (acer-aspire14-ec) Add platform profile support
Date: Sat, 12 Dec 2026 12:14:00 -0700
Message-ID: <20261212191400.6926-1-duhxu0@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The embedded controller has a performance profile setting that selects
the firmware fan curves. The EC reports one of three modes: silent,
normal or performance.

Register a platform profile handler with quiet, balanced and
performance profiles, mapped to those modes. Reading the profile sends
a GET command for the performance mode; writing it sends a SET command
with the mode as argument.

Fan and profile access both talk to the EC with a SET_REPORT followed
by a GET_REPORT, and their callbacks can run concurrently. Move the
exchange into a shared helper and serialize it with the hwmon lock.

The new code depends on ACPI, so add that dependency and select
ACPI_PLATFORM_PROFILE.

Runtime tested on an Acer Aspire A14-52MT.

Signed-off-by: Ethan Jimmy <duhxu0@gmail.com>

---
Changes in v2:
- Use the hwmon lock instead of a private mutex.
- Unregister the platform profile handler before stopping the HID device.
---
 Documentation/hwmon/acer-aspire14-ec.rst |  30 ++++-
 drivers/hwmon/Kconfig                    |   8 +-
 drivers/hwmon/acer-aspire14-ec.c         | 143 ++++++++++++++++++++---
 3 files changed, 161 insertions(+), 20 deletions(-)

diff --git a/Documentation/hwmon/acer-aspire14-ec.rst b/Documentation/hwmon/acer-aspire14-ec.rst
index 73acfb181c39..fd81b441cba6 100644
--- a/Documentation/hwmon/acer-aspire14-ec.rst
+++ b/Documentation/hwmon/acer-aspire14-ec.rst
@@ -28,7 +28,35 @@ Aspire A14-52M and A14-52MT this driver provides both the keyboard and
 the fan sensor.
 
 Fan speed is reported in RPM through the standard hwmon attribute
-``fan1_input``. The driver does not change fan speed.
+``fan1_input``. The driver does not set fan speed directly.
+
+The driver also exposes the performance profile of the embedded
+controller as a platform profile handler. The available profiles are
+``quiet``, ``balanced`` and ``performance``, mapped to the EC's
+``silent``, ``normal`` and ``performance`` modes. The mode selects the
+firmware fan curves used by the EC.
+
+Platform profile
+----------------
+
+The handler is registered as a platform profile class device named
+``acer-aspire14-ec``. Its ``choices`` attribute lists the supported
+profiles and its ``profile`` attribute reads or changes the active
+one::
+
+  /sys/class/platform-profile/platform-profile-X/choices
+  /sys/class/platform-profile/platform-profile-X/profile
+
+The platform profile core also exposes the registered handlers
+through the ACPI interface::
+
+  /sys/firmware/acpi/platform_profile_choices
+  /sys/firmware/acpi/platform_profile
+
+When more than one handler is registered, the ACPI interface only
+lists the profiles common to all of them, and shows ``custom`` while
+they are set to different profiles. See
+Documentation/userspace-api/sysfs-platform_profile.rst for details.
 
 Sysfs entries
 -------------
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index cd1478ada259..287f8dcb2465 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -68,11 +68,13 @@ config SENSORS_ABITUGURU3
 	  will be called abituguru3.
 
 config SENSORS_ACER_ASPIRE14_EC
-	tristate "Acer Aspire 14 AI EC fan sensor"
+	tristate "Acer Aspire 14 AI EC fan sensor and performance profile"
 	depends on HID
 	depends on X86 || COMPILE_TEST
 	depends on DMI || COMPILE_TEST
 	depends on I2C_HID_ACPI || I2C_HID_OF || COMPILE_TEST
+	depends on ACPI
+	select ACPI_PLATFORM_PROFILE
 	help
 	  If you say yes here you get support for reading the fan
 	  speed from the embedded controller on the Acer Aspire 14 AI
@@ -80,6 +82,10 @@ config SENSORS_ACER_ASPIRE14_EC
 	  device (vendor 0x1025, product 0x174b) that also provides the
 	  keyboard. Fan speed is read-only.
 
+	  The embedded controller also provides the performance profile
+	  (quiet, balanced or performance), which selects the firmware
+	  fan curves.
+
 	  The same product id is used by other Acer keyboards. This driver
 	  registers only on the Aspire A14-52M and A14-52MT, where it also
 	  provides the keyboard. Other machines stay with hid-generic.
diff --git a/drivers/hwmon/acer-aspire14-ec.c b/drivers/hwmon/acer-aspire14-ec.c
index 58a60f1c6d4d..1fe2bb870330 100644
--- a/drivers/hwmon/acer-aspire14-ec.c
+++ b/drivers/hwmon/acer-aspire14-ec.c
@@ -13,10 +13,12 @@
  * reply carries a little-endian status word, command id, and RPM.
  */
 
+#include <linux/bitops.h>
 #include <linux/dmi.h>
 #include <linux/hid.h>
 #include <linux/hwmon.h>
 #include <linux/module.h>
+#include <linux/platform_profile.h>
 #include <linux/string.h>
 #include <linux/unaligned.h>
 
@@ -24,30 +26,39 @@
 #define ACER_ASPIRE14_PID 0x174b
 #define ACER_ASPIRE14_REPORT_ID 0xa0
 #define ACER_ASPIRE14_PREFIX 0xa0
-#define ACER_ASPIRE14_CMD_MARK 0x02
 #define ACER_ASPIRE14_RPM_OFFSET 8
 #define ACER_ASPIRE14_MIN_REPLY (ACER_ASPIRE14_RPM_OFFSET + sizeof(u16))
 #define ACER_ASPIRE14_STATUS_OK 0xe000
+#define ACER_ASPIRE14_CMD_PERF_MODE 0x0001
 #define ACER_ASPIRE14_CMD_FAN_RPM 0x0008
 
+#define ACER_ASPIRE14_OP_SET 0x01
+#define ACER_ASPIRE14_OP_GET 0x02
+#define ACER_ASPIRE14_FAN_TACH 0x02
+
+#define ACER_ASPIRE14_MODE_PERFORMANCE 0x00
+#define ACER_ASPIRE14_MODE_NORMAL 0x01
+#define ACER_ASPIRE14_MODE_SILENT 0x02
+
 struct acer_aspire14_data {
 	struct hid_device *hdev;
 	struct device *hwmon_dev;
+	struct device *ppdev;
 	u8 *buf;
 	u32 report_len;
 };
 
-static int acer_aspire14_fan_rpm(struct acer_aspire14_data *data, long *val)
+static int acer_aspire14_exchange(struct acer_aspire14_data *data, u16 command,
+				  u8 op, u8 arg)
 {
-	u16 status, command_id;
 	int ret;
 
 	memset(data->buf, 0, data->report_len);
 	data->buf[0] = ACER_ASPIRE14_REPORT_ID;
 	data->buf[2] = ACER_ASPIRE14_PREFIX;
-	put_unaligned_le16(ACER_ASPIRE14_CMD_FAN_RPM, &data->buf[3]);
-	data->buf[5] = ACER_ASPIRE14_CMD_MARK;
-	data->buf[6] = ACER_ASPIRE14_CMD_MARK;
+	put_unaligned_le16(command, &data->buf[3]);
+	data->buf[5] = op;
+	data->buf[6] = arg;
 
 	ret = hid_hw_raw_request(data->hdev, ACER_ASPIRE14_REPORT_ID, data->buf,
 				 data->report_len, HID_FEATURE_REPORT,
@@ -67,12 +78,23 @@ static int acer_aspire14_fan_rpm(struct acer_aspire14_data *data, long *val)
 	if (ret < ACER_ASPIRE14_MIN_REPLY)
 		return -EIO;
 
-	status = get_unaligned_le16(&data->buf[1]);
-	command_id = get_unaligned_le16(&data->buf[3]);
-	if (status != ACER_ASPIRE14_STATUS_OK ||
-	    command_id != ACER_ASPIRE14_CMD_FAN_RPM)
+	if (get_unaligned_le16(&data->buf[1]) != ACER_ASPIRE14_STATUS_OK ||
+	    get_unaligned_le16(&data->buf[3]) != command)
 		return -EIO;
 
+	return 0;
+}
+
+static int acer_aspire14_fan_rpm(struct acer_aspire14_data *data, long *val)
+{
+	int ret;
+
+	ret = acer_aspire14_exchange(data, ACER_ASPIRE14_CMD_FAN_RPM,
+				     ACER_ASPIRE14_OP_GET,
+				     ACER_ASPIRE14_FAN_TACH);
+	if (ret)
+		return ret;
+
 	*val = get_unaligned_le16(&data->buf[ACER_ASPIRE14_RPM_OFFSET]);
 	return 0;
 }
@@ -106,6 +128,80 @@ static const struct hwmon_chip_info acer_aspire14_chip_info = {
 	.info = acer_aspire14_info,
 };
 
+static int acer_aspire14_profile_probe(void *drvdata, unsigned long *choices)
+{
+	set_bit(PLATFORM_PROFILE_QUIET, choices);
+	set_bit(PLATFORM_PROFILE_BALANCED, choices);
+	set_bit(PLATFORM_PROFILE_PERFORMANCE, choices);
+
+	return 0;
+}
+
+static int acer_aspire14_profile_get(struct device *dev,
+				     enum platform_profile_option *profile)
+{
+	struct acer_aspire14_data *data = dev_get_drvdata(dev);
+	u8 mode;
+	int ret;
+
+	guard(hwmon_lock)(data->hwmon_dev);
+
+	ret = acer_aspire14_exchange(data, ACER_ASPIRE14_CMD_PERF_MODE,
+				     ACER_ASPIRE14_OP_GET, 0);
+	if (ret)
+		return ret;
+
+	mode = data->buf[5];
+
+	switch (mode) {
+	case ACER_ASPIRE14_MODE_SILENT:
+		*profile = PLATFORM_PROFILE_QUIET;
+		break;
+	case ACER_ASPIRE14_MODE_NORMAL:
+		*profile = PLATFORM_PROFILE_BALANCED;
+		break;
+	case ACER_ASPIRE14_MODE_PERFORMANCE:
+		*profile = PLATFORM_PROFILE_PERFORMANCE;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int acer_aspire14_profile_set(struct device *dev,
+				     enum platform_profile_option profile)
+{
+	struct acer_aspire14_data *data = dev_get_drvdata(dev);
+	u8 mode;
+
+	switch (profile) {
+	case PLATFORM_PROFILE_QUIET:
+		mode = ACER_ASPIRE14_MODE_SILENT;
+		break;
+	case PLATFORM_PROFILE_BALANCED:
+		mode = ACER_ASPIRE14_MODE_NORMAL;
+		break;
+	case PLATFORM_PROFILE_PERFORMANCE:
+		mode = ACER_ASPIRE14_MODE_PERFORMANCE;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	guard(hwmon_lock)(data->hwmon_dev);
+
+	return acer_aspire14_exchange(data, ACER_ASPIRE14_CMD_PERF_MODE,
+				      ACER_ASPIRE14_OP_SET, mode);
+}
+
+static const struct platform_profile_ops acer_aspire14_profile_ops = {
+	.probe = acer_aspire14_profile_probe,
+	.profile_get = acer_aspire14_profile_get,
+	.profile_set = acer_aspire14_profile_set,
+};
+
 static const struct dmi_system_id acer_aspire14_dmi_table[] = {
 	{
 		.matches = {
@@ -144,7 +240,6 @@ static int acer_aspire14_probe(struct hid_device *hdev,
 			       const struct hid_device_id *id)
 {
 	struct acer_aspire14_data *data;
-	struct device *hwmon_dev;
 	long rpm;
 	u32 report_len;
 	int ret;
@@ -187,18 +282,30 @@ static int acer_aspire14_probe(struct hid_device *hdev,
 	else
 		hid_dbg(hdev, "initial fan speed %ld RPM\n", rpm);
 
-	hwmon_dev =
+	data->hwmon_dev =
 		hwmon_device_register_with_info(&hdev->dev, "aspire14_ec", data,
 						&acer_aspire14_chip_info, NULL);
-	if (IS_ERR(hwmon_dev)) {
-		ret = PTR_ERR(hwmon_dev);
-		hid_warn(hdev, "failed to register hwmon: %pe\n", hwmon_dev);
+	if (IS_ERR(data->hwmon_dev)) {
+		ret = PTR_ERR(data->hwmon_dev);
+		hid_warn(hdev, "failed to register hwmon: %pe\n",
+			 data->hwmon_dev);
 		goto stop;
 	}
-	data->hwmon_dev = hwmon_dev;
+
+	data->ppdev = platform_profile_register(&hdev->dev, "acer-aspire14-ec",
+						data,
+						&acer_aspire14_profile_ops);
+	if (IS_ERR(data->ppdev)) {
+		ret = PTR_ERR(data->ppdev);
+		hid_warn(hdev, "failed to register platform profile: %pe\n",
+			 data->ppdev);
+		goto unregister_hwmon;
+	}
 
 	return 0;
 
+unregister_hwmon:
+	hwmon_device_unregister(data->hwmon_dev);
 stop:
 	hid_hw_stop(hdev);
 	return ret;
@@ -208,8 +315,8 @@ static void acer_aspire14_remove(struct hid_device *hdev)
 {
 	struct acer_aspire14_data *data = hid_get_drvdata(hdev);
 
-	if (data && data->hwmon_dev)
-		hwmon_device_unregister(data->hwmon_dev);
+	platform_profile_remove(data->ppdev);
+	hwmon_device_unregister(data->hwmon_dev);
 	hid_hw_stop(hdev);
 }
 

base-commit: a0206908803175ddfeed4aff7aba930418c7a438
-- 
2.56.1

