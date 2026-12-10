Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.50.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928575;
	b=x+Dd62Z2R05HsILyKJ37cRLBFA5WPIj5e+joqNL6vRezFw+09G+xfTtR3oAWqdQ+kIIr
	 6r5SGlUhaZBC/pHT99VKWeIeQ6tcwnf+PvGLo65nBtxugyu1R3DqN0m2NSiRVOQjrPAGw
	 oOTSeFNgdFppj/65kZ0Rqcn9HBHtartbArB7eHF7FiJkHBXEWU8ju1I77LbAUUPKsjSps
	 vCkEc17Hy2uhSH/mtZZHLhyEWRWeJPhxaGFIf4ov+yMVXtvXiSUJrANnVlUWdlF0lj3Mt
	 OL+au6jJdlxVCn12nn9CuBkXvzBTPuKZIgdTBxbNNlgB7noPDoWP3b0tMHmhwLMUioA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928575;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=gpmua39UAl4kHYZrRtKFFjK4wYMEE5M6hBGxe9/Dd8E=;
	b=Acbm792cI1QJ8J0wEZnDJqLJwjMjpygHUds9TDUzWfWJdo5Up/FwGj4F9KjnYyNbf23c
	 Ws7xMT2+atIN5kdv/UJu9Z86qnlbBU0904E8eRNpDV29h4MHhgUn6/m2HmIVZ5hfnD3pT
	 eRRGzF0WrbAn5aIz0ga4Vbql66q64uPjtQZojWXxr3nLJWB9f+XVw7rZnBPHbA7tYU+JC
	 KjU4dkhnYXrTKDYPIXc/iX3zVQyy2L7d9cKPDnUDIFPTZEwA7ERukaHB/o35pKwYoYYQu
	 Fyy1kh68UamA1zcKdrkpSTdpsVQ/ClpRU064kUWpfvoxG9WPxAXKkL+li8YzJ4RJ2FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=46.105.50.32
Received: from 7.mo576.mail-out.ovh.net (7.mo576.mail-out.ovh.net [46.105.50.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 400CD606A339
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:49:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 400CD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director4.ghost.mail-out.ovh.net (unknown [10.110.58.15])
	by mo576.mail-out.ovh.net (Postfix) with ESMTP id 4jlhZh1Y5Yz5vtJ
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:49:32 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-6sgp6 (unknown [10.111.174.226])
	by director4.ghost.mail-out.ovh.net (Postfix) with ESMTPS id A87A2C24E2;
	Thu, 10 Dec 2026 18:49:31 +0000 (UTC)
Received: from axos-project.com ([37.59.142.110])
	by ghost-submission-7ccd8bbbb6-6sgp6 with ESMTPSA
	id jY4vFjj0Gmv4QS8A3IVX6Q:T5
	(envelope-from <ardox@axos-project.com>); Thu, 10 Dec 2026 18:49:31 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-110S004a225b350-ce7a-421f-b19e-68de6b60fd75,
                    6D0831E5C9A758DA2E89FBCDFB80E6B5C633EC0C) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:88.188.1.141
From: Adrian Arjoca <ardox@axos-project.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Adrian Arjoca <ardox@axos-project.com>
Subject: [PATCH v2 4/4] iio: light: hid-sensor-prox: Initialize default low presence threshold
Date: Thu, 10 Dec 2026 19:49:10 +0100
Message-ID: <20261210184910.14167-5-ardox@axos-project.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210184910.14167-1-ardox@axos-project.com>
References: <20261210184910.14167-1-ardox@axos-project.com>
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
x-ovh-tracer-id: 17598941444425050858
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEA43nfNda4u0SmnQNA/1Fmv4G6/3bRwBWbN2nUTvRT+wLcT2O273zp9E9Ug+1RWaHL/24tC4criSB08dZYUQbHkv4n62Vl4azsgJ6kthj5QXbk6r0PebfPnpe6ee/+/TrSF0y6UK33Qd3a9g7UBULLrrSwo1SQh57aDQQ/c9mpCmcbVhUyh+mFzPMXtPk5pwFCxsI4IfpNgbVVjDTEqP+IZ3PJx3oL5Gm8EAEEJg+XBzckvQ5/7aFL6DdaAeYhFf+5r4KKx6jZkmrX/O36nJXifhj4xoH3v6cS1lsCNQ36E9aaQGk9iRW7l/8a3yNe2SGqzm6/H3BHjuOEMdl0cN6Zn6lWKotQwezd+Xdu4UI6xnPv0QYBTfzZFzU4GEBNjwW+rEZVxPxlRoRHZIZTseUZIYP0GOZt2k+NiL1f/5o+xTf7PboZaG2sVdIG0ylGAqVCOg2oTpbsek7PHdQz7A7Bfxa0DqBAutH3JLCIcYClrwgI5d8pLA761CvdBkUUZRglRyaRRXjywC5Wmvqe5TYeI9KTR2TOk49lbbHHFJih/4AECWI0MyJL31PSL9SxOv/Z5gwt8YcBxpPbo7IiYhPXvpdvMVl91XFxX3ZRU14oznj7XsSe39cnYe8Xqj72O/MPrXk6ttd5/BsXZECjYcORPLLHwmtpCw7p5yTQJFEI1Q
DKIM-Signature: a=rsa-sha256; bh=gpmua39UAl4kHYZrRtKFFjK4wYMEE5M6hBGxe9/Dd8E=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1796928572; v=1;
 b=LeZlNeNeTWcxFBIOIgj+IDo8NbsSwJID0YZ1LSIMiX1oC9dNNQ32cJ4ZRmKgRxN9BwxQrSJF
 oMyWmVIet8BrHeJrCfEKqLwPis3qC7bhQvnHJ4Am4eZe6nUpB8+rq1ND7wV4lPxau5pKub+7gXC
 7sLVQJaK6G6BLPkKcpYyjPyWNUYdIeh6rSD0fdYlZ59dKG/im5rifnXiuy4G7SJG/DAWUmWB6Ao
 zOB7IH1lANvJKJinuzkMTOa53Q6SBUx2qPdOM0xV9HiKQWrdQ4Mnjz5GUba+LMROZCPO0p6TII9
 p+E5Af3W1XI7J1HcJoeaX67reMrEkeTg7ZnXAc+yFMSCg==

On some HID Human Presence Detection (HPD) sensors (such as the
Shinetech ASUS HPD sensor), the low presence distance threshold
feature defaults to 0 on cold boot and after system resume, preventing
presence state transitions from firing.

Query HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW during probe and on
resume; if unset or out of range, initialize it to a sensible default
(1200 mm, clamped to the device's reported min/max feature bounds and
converted to the attribute's HID linear unit exponent).

Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
---
 drivers/iio/light/hid-sensor-prox.c | 224 +++++++++++++++++++++++++++-
 1 file changed, 222 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/light/hid-sensor-prox.c b/drivers/iio/light/hid-sensor-prox.c
index 5b7af46f5..6f237784b 100644
--- a/drivers/iio/light/hid-sensor-prox.c
+++ b/drivers/iio/light/hid-sensor-prox.c
@@ -4,9 +4,14 @@
  * Copyright (c) 2014, Intel Corporation.
  */
 #include <linux/bitops.h>
+#include <linux/cleanup.h>
 #include <linux/device.h>
-#include <linux/platform_device.h>
+#include <linux/math.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/platform_device.h>
+#include <linux/pm.h>
 #include <linux/slab.h>
 #include <linux/hid-sensor-hub.h>
 #include <linux/unaligned.h>
@@ -14,6 +19,14 @@
 #include <linux/iio/buffer.h>
 #include "../common/hid-sensors/hid-sensor-trigger.h"
 
+#define HID_USAGE_SENSOR_DATA_MOD_MAXIMUM		0x2000
+#define HID_USAGE_SENSOR_DATA_MOD_MINIMUM		0x3000
+#define HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW		0x7000
+
+#define PROX_DEFAULT_PRESENCE_THRESHOLD_MM		1200
+#define PROX_MIN_PRESENCE_THRESHOLD_MM			50
+#define PROX_MAX_PRESENCE_THRESHOLD_MM			6000
+
 static const u32 prox_usage_ids[] = {
 	HID_USAGE_SENSOR_HUMAN_PRESENCE,
 	HID_USAGE_SENSOR_HUMAN_PROXIMITY,
@@ -40,6 +53,9 @@ struct prox_state {
 	int scale_precision[MAX_CHANNELS];
 	unsigned long scan_mask[2]; /* One entry plus one terminator. */
 	int num_channels;
+	struct mutex threshold_lock; /* Protects threshold_configured */
+	struct hid_sensor_hub_attribute_info threshold_low;
+	bool threshold_configured;
 };
 
 static const u32 prox_sensitivity_addresses[] = {
@@ -80,6 +96,134 @@ static bool prox_value_in_range(const struct hid_sensor_hub_attribute_info *attr
 	       (u32)raw_val <= (u32)attr->logical_maximum;
 }
 
+/*
+ * Convert a distance in millimeters to the raw unit of a HID threshold
+ * attribute. Per HID Sensor Usages (and hid-sensor-attributes.c), when
+ * Unit is unspecified (0) the base unit for proximity distance is meters;
+ * if an explicit HID SI Linear length unit is given (0x11), the base unit
+ * is centimeters (10^-2 m). Fall back to raw millimeters if the resulting
+ * exponent is outside standard sub-meter resolutions (0.1 mm .. 100 mm).
+ */
+static s32 prox_mm_to_threshold_raw(const struct hid_sensor_hub_attribute_info *attr,
+				    s32 mm)
+{
+	int meter_exp;
+
+	if (attr->units == HID_USAGE_SENSOR_UNITS_NOT_SPECIFIED)
+		meter_exp = hid_sensor_convert_exponent(attr->unit_expo);
+	else if (attr->units == HID_USAGE_SENSOR_UNITS_CENTIMETER)
+		meter_exp = hid_sensor_convert_exponent(attr->unit_expo) - 2;
+	else
+		return mm;
+
+	switch (meter_exp) {
+	case -4: /* 0.1 mm */
+		return mm * 10;
+	case -3: /* 1 mm */
+		return mm;
+	case -2: /* 10 mm */
+		return max(1, DIV_ROUND_CLOSEST(mm, 10));
+	case -1: /* 100 mm */
+		return max(1, DIV_ROUND_CLOSEST(mm, 100));
+	default:
+		return mm;
+	}
+}
+
+static void prox_ensure_presence_threshold(struct prox_state *st,
+					   bool in_active_power)
+{
+	struct hid_sensor_hub_device *hsdev = st->common_attributes.hsdev;
+	struct hid_sensor_hub_attribute_info min_info, max_info;
+	u32 min_attr = HID_USAGE_SENSOR_HUMAN_PRESENCE |
+		       HID_USAGE_SENSOR_DATA_MOD_MINIMUM;
+	u32 max_attr = HID_USAGE_SENSOR_HUMAN_PRESENCE |
+		       HID_USAGE_SENSOR_DATA_MOD_MAXIMUM;
+	s32 low_bound, high_bound, default_val;
+	s32 cur_val = 0, target_val, readback = 0;
+	s32 min_cap = 0, max_cap = 0;
+	int ret;
+
+	if (st->threshold_low.report_id < 0 || st->threshold_low.index < 0)
+		return;
+
+	guard(mutex)(&st->threshold_lock);
+
+	if (st->threshold_configured)
+		return;
+
+	ret = sensor_hub_get_feature(hsdev, st->threshold_low.report_id,
+				     st->threshold_low.index,
+				     sizeof(cur_val), &cur_val);
+	if (ret < 0)
+		return;
+
+	if (cur_val > 0 && prox_value_in_range(&st->threshold_low, cur_val)) {
+		st->threshold_configured = true;
+		return;
+	}
+
+	low_bound = prox_mm_to_threshold_raw(&st->threshold_low,
+					     PROX_MIN_PRESENCE_THRESHOLD_MM);
+	high_bound = prox_mm_to_threshold_raw(&st->threshold_low,
+					      PROX_MAX_PRESENCE_THRESHOLD_MM);
+	default_val = prox_mm_to_threshold_raw(&st->threshold_low,
+					       PROX_DEFAULT_PRESENCE_THRESHOLD_MM);
+
+	if (sensor_hub_input_get_attribute_info(hsdev, HID_FEATURE_REPORT,
+						hsdev->usage, min_attr,
+						&min_info) == 0 &&
+	    min_info.units == st->threshold_low.units &&
+	    min_info.unit_expo == st->threshold_low.unit_expo &&
+	    sensor_hub_get_feature(hsdev, min_info.report_id, min_info.index,
+				   sizeof(min_cap), &min_cap) >= 0 &&
+	    min_cap > 0 && prox_value_in_range(&min_info, min_cap))
+		low_bound = max(low_bound, min_cap);
+
+	if (sensor_hub_input_get_attribute_info(hsdev, HID_FEATURE_REPORT,
+						hsdev->usage, max_attr,
+						&max_info) == 0 &&
+	    max_info.units == st->threshold_low.units &&
+	    max_info.unit_expo == st->threshold_low.unit_expo &&
+	    sensor_hub_get_feature(hsdev, max_info.report_id, max_info.index,
+				   sizeof(max_cap), &max_cap) >= 0 &&
+	    max_cap > 0 && prox_value_in_range(&max_info, max_cap))
+		high_bound = min(high_bound, max_cap);
+
+	if (st->threshold_low.logical_minimum >= 0 &&
+	    (u32)st->threshold_low.logical_maximum > 0)
+		high_bound = (s32)min_t(u32, (u32)high_bound,
+					(u32)st->threshold_low.logical_maximum);
+	else if (st->threshold_low.logical_maximum > 0)
+		high_bound = min(high_bound, st->threshold_low.logical_maximum);
+
+	low_bound = min(low_bound, high_bound);
+
+	target_val = clamp(default_val, low_bound, high_bound);
+
+	ret = sensor_hub_set_feature(hsdev, st->threshold_low.report_id,
+				     st->threshold_low.index,
+				     sizeof(target_val), &target_val);
+	if (ret < 0) {
+		if (in_active_power)
+			st->threshold_configured = true;
+		return;
+	}
+
+	ret = sensor_hub_get_feature(hsdev, st->threshold_low.report_id,
+				     st->threshold_low.index,
+				     sizeof(readback), &readback);
+	if (ret >= 0 && readback > 0 &&
+	    prox_value_in_range(&st->threshold_low, readback)) {
+		st->threshold_configured = true;
+		dev_dbg(&st->common_attributes.pdev->dev,
+			"Initialized HPD presence threshold low to %d\n",
+			 readback);
+	} else if (in_active_power) {
+		st->threshold_configured = true;
+	}
+}
+
 /* Channel read_raw handler */
 static int prox_read_raw(struct iio_dev *indio_dev,
 			 struct iio_chan_spec const *chan,
@@ -105,6 +249,8 @@ static int prox_read_raw(struct iio_dev *indio_dev,
 		hsdev = prox_state->common_attributes.hsdev;
 		min = prox_state->prox_attr[chan->scan_index].logical_minimum;
 		hid_sensor_power_state(&prox_state->common_attributes, true);
+		if (!prox_state->threshold_configured)
+			prox_ensure_presence_threshold(prox_state, true);
 		raw_val = sensor_hub_input_attr_get_raw_value(hsdev,
 							      hsdev->usage,
 							      address,
@@ -303,6 +449,10 @@ static int hid_prox_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, indio_dev);
 
 	prox_state = iio_priv(indio_dev);
+	ret = devm_mutex_init(&pdev->dev, &prox_state->threshold_lock);
+	if (ret)
+		return ret;
+
 	prox_state->common_attributes.hsdev = hsdev;
 	prox_state->common_attributes.pdev = pdev;
 
@@ -321,6 +471,13 @@ static int hid_prox_probe(struct platform_device *pdev)
 		return ret;
 	}
 
+	sensor_hub_input_get_attribute_info(hsdev, HID_FEATURE_REPORT,
+					    hsdev->usage,
+					    HID_USAGE_SENSOR_HUMAN_PRESENCE |
+						HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW,
+					    &prox_state->threshold_low);
+	prox_ensure_presence_threshold(prox_state, false);
+
 	indio_dev->num_channels = prox_state->num_channels;
 	indio_dev->channels = prox_state->channels;
 	indio_dev->available_scan_masks = prox_state->scan_mask;
@@ -374,6 +531,69 @@ static void hid_prox_remove(struct platform_device *pdev)
 	hid_sensor_remove_trigger(indio_dev, &prox_state->common_attributes);
 }
 
+static int __maybe_unused hid_prox_suspend(struct device *dev)
+{
+	if (!hid_sensor_pm_ops.suspend)
+		return 0;
+
+	return hid_sensor_pm_ops.suspend(dev);
+}
+
+static int __maybe_unused hid_prox_resume(struct device *dev)
+{
+	struct iio_dev *indio_dev = dev_get_drvdata(dev);
+	struct prox_state *prox_state = iio_priv(indio_dev);
+	int ret;
+
+	scoped_guard(mutex, &prox_state->threshold_lock)
+		prox_state->threshold_configured = false;
+
+	if (!hid_sensor_pm_ops.resume) {
+		prox_ensure_presence_threshold(prox_state, false);
+		return 0;
+	}
+
+	ret = hid_sensor_pm_ops.resume(dev);
+	if (ret)
+		return ret;
+
+	prox_ensure_presence_threshold(prox_state, false);
+
+	return 0;
+}
+
+static int __maybe_unused hid_prox_runtime_suspend(struct device *dev)
+{
+	if (!hid_sensor_pm_ops.runtime_suspend)
+		return 0;
+
+	return hid_sensor_pm_ops.runtime_suspend(dev);
+}
+
+static int __maybe_unused hid_prox_runtime_resume(struct device *dev)
+{
+	struct iio_dev *indio_dev = dev_get_drvdata(dev);
+	struct prox_state *prox_state = iio_priv(indio_dev);
+	int ret;
+
+	if (!hid_sensor_pm_ops.runtime_resume)
+		return 0;
+
+	ret = hid_sensor_pm_ops.runtime_resume(dev);
+	if (ret)
+		return ret;
+
+	prox_ensure_presence_threshold(prox_state, true);
+
+	return 0;
+}
+
+static const struct dev_pm_ops hid_prox_pm_ops = {
+	SET_SYSTEM_SLEEP_PM_OPS(hid_prox_suspend, hid_prox_resume)
+	SET_RUNTIME_PM_OPS(hid_prox_runtime_suspend,
+			   hid_prox_runtime_resume, NULL)
+};
+
 static const struct platform_device_id hid_prox_ids[] = {
 	{
 		/* Format: HID-SENSOR-usage_id_in_hex_lowercase */
@@ -391,7 +611,7 @@ static struct platform_driver hid_prox_platform_driver = {
 	.id_table = hid_prox_ids,
 	.driver = {
 		.name	= KBUILD_MODNAME,
-		.pm	= &hid_sensor_pm_ops,
+		.pm	= &hid_prox_pm_ops,
 	},
 	.probe		= hid_prox_probe,
 	.remove		= hid_prox_remove,
-- 
2.56.1

