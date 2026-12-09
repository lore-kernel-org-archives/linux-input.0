Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.165.48.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842597;
	b=yDelwTvJOVyMr1VNHOHSc02otKXMAQdyasKiSLXaGVTC+SPk5d0DI51ukR6qN1TZtBrS
	 TA29C8pAxXNR7Gomp1FpiFYniA48ZuQUPRTWGLOEPodMbIumLsNB9QPictl+8/VRjM/gB
	 S4hOzmWGs3cxsu1HtEkaVNKKnPSIbUWttC/eWq3oGSFvM1WbUr+UEjcwlX07mIV4M3zVZ
	 ORG8uO6dT0SmC+LJsUS8UV9Zdopy0cOZryZXwafQAZRuuXgYydlZqORsx2mGyqqnkgT2B
	 Enjzv271urIKOcIF17Ykqv4Amj1RpqvWQawVXsFQVI9vUtg41u7+ywv7c3Vo33y5ZBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842597;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=tLB9P6ngMq2krmhV+p7DcXJRnenw+669se6vs9rGK9M=;
	b=QlP88+rU798h2/8IUSoVzPWZ5/dKaky5P4Sipt6E1RUOjB5RcEH46Wvxk6kcN1omftod
	 3c7+oS/TA0OO2uVYSaoFuQLKiVw/tWxm4tJL4sZqtdy0a5jrHviSUZ9wFta3dyrYvV9Wt
	 6uCf/GsCmdt+IVMO4KhivGaD6ZWZAZTeEcw9ubyZ33uQc+w5vYmWuTapFsm2SiG9A4+cT
	 nEoj7GviEtndgf1RZm3dGYmF9eB0dSft1Q4iEGENpLcOzUMk3HibU7yeCgduSA0Dpguuo
	 GhvdTwt5iFiIPBmFUEM7YDYUY/F+93mT4kBf8p7YHwem8sgglYBsNFPTIoRGfSkPsEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=188.165.48.29
Received: from 11.mo550.mail-out.ovh.net (11.mo550.mail-out.ovh.net [188.165.48.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 758AE606A6AF
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 18:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 758AE606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director1.ghost.mail-out.ovh.net (unknown [10.110.43.65])
	by mo550.mail-out.ovh.net (Postfix) with ESMTP id 4jl4n857vCz5ySF
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 18:56:28 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-gnqgp (unknown [10.109.231.55])
	by director1.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 51B9FC13C8;
	Wed,  9 Dec 2026 18:56:28 +0000 (UTC)
Received: from axos-project.com ([37.59.142.114])
	by ghost-submission-7ccd8bbbb6-gnqgp with ESMTPSA
	id S6ofG1mkGWurRi0A/cY0UA:T6
	(envelope-from <ardox@axos-project.com>); Wed, 09 Dec 2026 18:56:28 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-114S008ef79c48d-131d-444e-a18a-044bb21145f3,
                    6BD4AAD100884CACF8FCF518D06D915DCB440ED9) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:88.188.1.141
From: LeVraiArdox <ardox@axos-project.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	LeVraiArdox <ardox@axos-project.com>
Subject: [PATCH 5/5] iio: light: hid-sensor-prox: Initialize default low presence threshold
Date: Wed,  9 Dec 2026 19:56:34 +0100
Message-ID: <20261209185634.144123-6-ardox@axos-project.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209185634.144123-1-ardox@axos-project.com>
References: <20261209185634.144123-1-ardox@axos-project.com>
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
x-ovh-tracer-id: 11843341123587336938
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEpj/BQ+xfVL2pyYF/JAd+FSaV8CnlXmIZ4Udr6iz2M6kDgrN45Ods4tfzccdIvaWtdFbO+Rzt9KVTjr+5bdiUFBSzU9yH1i6JBZSRQaZpQ9xeXD7EiSsR+fn6Pldz4LPnq/K7CvBhLo7cES1Db0u8L7otFEY7RidSRo24ixxa7FyO0lVaLRJ0ZXOLrxURVoKLmdNFN2/2QbxfzK0OF895HzPpYKy/3M88xHvKE+hLw84Fnvn8S1kX/POKS2UW0t8vfbFWCc3v7HFgucVDHaKj9njdvDTA1soLJImztLxVJA9aq99Z1ZnfAV29/e8hASNObUbIZRtIzLyZoEVLkgFQLe4G6/mnne3YZk41ENO7JM0HZGsC3WeZgdPGcA3dJSoLOan42Rrf+bCbmfze+Kjs711hj+zstiZ5MFsuXePvQoEyel4BL99a3TOiI3MxCYmSIfUyOCW4C4KIQ/gU9DhPK7FxYqbzru57GsqI2nJ+uqTKnMoXhRNu06D1hRAEuZFc8Tp5TUW+lfI1SnaFKf30VJ0JP4EySWOUOPCpwKr0ct0L1udGyKl0zjrNCYr4HNPG+vR0g0jZkFIA+rrO1DkRLb1fanJ9rDDrIqG14MgIwoL/9FtcvD0QwaANN7O4xkyTnqJCx+lLaADlr5Sk/3HgSAxuQgXHWA9blmCBlC2v5jQ
DKIM-Signature: a=rsa-sha256; bh=tLB9P6ngMq2krmhV+p7DcXJRnenw+669se6vs9rGK9M=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1796842588; v=1;
 b=cnjOWH+79QswloyaCq61R1JnsXQqlUe47n/8JxRy4X0zzzwnzFo+drIwn6hAhXVcjdWacnkS
 /SjoS9YDCRORRfC5fQ/GR99b41oDRpzHMGMW/JFaWupc14pZfnqwJHXaeucf+cx6kpd7oSAHUB+
 AJzyVIk9JFj5A8bXqm/MdG69trB9jm0nGyUkQJOEHbt7puk+kz+uwdp5tvD3V9nVuPXmrJnxymb
 poeRIL7i0d3Z77NPKQjh6zpjovmAEUk7dulQIXvF9c0fYLmIBEwkBRpg/CCF/pTfgNa+2uB26I/
 GtkRGxsV2MSqZ1ZCPJBN0lyiz+lxJy5uSCDt11nizZIog==

On some HID Human Presence Detection (HPD) sensors (such as the
Shinetech ASUS HPD sensor), the low presence distance threshold
feature defaults to 0 on cold boot and after system resume, preventing
presence state transitions from firing.

Query HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW during probe and on
resume; if unset or out of range, initialize it to a sensible default
(1200 mm, clamped to the device's reported min/max feature bounds and
converted to the attribute's HID linear unit exponent).

Signed-off-by: LeVraiArdox <ardox@axos-project.com>
---
 drivers/iio/light/hid-sensor-prox.c | 209 +++++++++++++++++++++++++++-
 1 file changed, 207 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/light/hid-sensor-prox.c b/drivers/iio/light/hid-sensor-prox.c
index 5b7af46f5..67a5cf8e4 100644
--- a/drivers/iio/light/hid-sensor-prox.c
+++ b/drivers/iio/light/hid-sensor-prox.c
@@ -5,8 +5,12 @@
  */
 #include <linux/bitops.h>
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
@@ -14,6 +18,14 @@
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
@@ -40,6 +52,9 @@ struct prox_state {
 	int scale_precision[MAX_CHANNELS];
 	unsigned long scan_mask[2]; /* One entry plus one terminator. */
 	int num_channels;
+	struct mutex threshold_lock; /* Protects threshold_configured */
+	struct hid_sensor_hub_attribute_info threshold_low;
+	bool threshold_configured;
 };
 
 static const u32 prox_sensitivity_addresses[] = {
@@ -80,6 +95,137 @@ static bool prox_value_in_range(const struct hid_sensor_hub_attribute_info *attr
 	       (u32)raw_val <= (u32)attr->logical_maximum;
 }
 
+/*
+ * Convert a distance in millimeters to the raw unit of a HID threshold
+ * attribute. Per HID Sensor Usages (and hid-sensor-attributes.c), when
+ * Unit is unspecified (0) the base unit for proximity distance is meters;
+ * if an explicit HID SI Linear length unit is given (0x11), the base unit
+ * is centimeters (10^-2 m). Fall back to raw millimeters if the resulting
+ * exponent is outside standard sub-meter resolutions (10^-4 m .. 10^-1 m).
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
+	case -2: /* 1 cm */
+		return max(1, DIV_ROUND_CLOSEST(mm, 10));
+	case -1: /* 1 dm */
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
+	mutex_lock(&st->threshold_lock);
+	if (st->threshold_configured)
+		goto out_unlock;
+
+	ret = sensor_hub_get_feature(hsdev, st->threshold_low.report_id,
+				     st->threshold_low.index,
+				     sizeof(cur_val), &cur_val);
+	if (ret < 0)
+		goto out_unlock;
+
+	if (cur_val > 0 && prox_value_in_range(&st->threshold_low, cur_val)) {
+		st->threshold_configured = true;
+		goto out_unlock;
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
+	if (low_bound > high_bound)
+		low_bound = high_bound;
+
+	target_val = clamp(default_val, low_bound, high_bound);
+
+	ret = sensor_hub_set_feature(hsdev, st->threshold_low.report_id,
+				     st->threshold_low.index,
+				     sizeof(target_val), &target_val);
+	if (ret < 0) {
+		if (in_active_power)
+			st->threshold_configured = true;
+		goto out_unlock;
+	}
+
+	ret = sensor_hub_get_feature(hsdev, st->threshold_low.report_id,
+				     st->threshold_low.index,
+				     sizeof(readback), &readback);
+	if (ret >= 0 && readback > 0 &&
+	    prox_value_in_range(&st->threshold_low, readback)) {
+		st->threshold_configured = true;
+		dev_info(&st->common_attributes.pdev->dev,
+			 "Initialized HPD presence threshold low to %d\n",
+			 readback);
+	} else if (in_active_power) {
+		st->threshold_configured = true;
+	}
+
+out_unlock:
+	mutex_unlock(&st->threshold_lock);
+}
+
 /* Channel read_raw handler */
 static int prox_read_raw(struct iio_dev *indio_dev,
 			 struct iio_chan_spec const *chan,
@@ -105,6 +251,8 @@ static int prox_read_raw(struct iio_dev *indio_dev,
 		hsdev = prox_state->common_attributes.hsdev;
 		min = prox_state->prox_attr[chan->scan_index].logical_minimum;
 		hid_sensor_power_state(&prox_state->common_attributes, true);
+		if (!prox_state->threshold_configured)
+			prox_ensure_presence_threshold(prox_state, true);
 		raw_val = sensor_hub_input_attr_get_raw_value(hsdev,
 							      hsdev->usage,
 							      address,
@@ -303,6 +451,7 @@ static int hid_prox_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, indio_dev);
 
 	prox_state = iio_priv(indio_dev);
+	mutex_init(&prox_state->threshold_lock);
 	prox_state->common_attributes.hsdev = hsdev;
 	prox_state->common_attributes.pdev = pdev;
 
@@ -321,6 +470,13 @@ static int hid_prox_probe(struct platform_device *pdev)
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
@@ -374,6 +530,55 @@ static void hid_prox_remove(struct platform_device *pdev)
 	hid_sensor_remove_trigger(indio_dev, &prox_state->common_attributes);
 }
 
+static int __maybe_unused hid_prox_suspend(struct device *dev)
+{
+	return hid_sensor_pm_ops.suspend ? hid_sensor_pm_ops.suspend(dev) : 0;
+}
+
+static int __maybe_unused hid_prox_resume(struct device *dev)
+{
+	struct iio_dev *indio_dev = dev_get_drvdata(dev);
+	struct prox_state *prox_state = iio_priv(indio_dev);
+	int ret = 0;
+
+	mutex_lock(&prox_state->threshold_lock);
+	prox_state->threshold_configured = false;
+	mutex_unlock(&prox_state->threshold_lock);
+
+	if (hid_sensor_pm_ops.resume)
+		ret = hid_sensor_pm_ops.resume(dev);
+	if (!ret)
+		prox_ensure_presence_threshold(prox_state, false);
+
+	return ret;
+}
+
+static int __maybe_unused hid_prox_runtime_suspend(struct device *dev)
+{
+	return hid_sensor_pm_ops.runtime_suspend ?
+	       hid_sensor_pm_ops.runtime_suspend(dev) : 0;
+}
+
+static int __maybe_unused hid_prox_runtime_resume(struct device *dev)
+{
+	struct iio_dev *indio_dev = dev_get_drvdata(dev);
+	struct prox_state *prox_state = iio_priv(indio_dev);
+	int ret = 0;
+
+	if (hid_sensor_pm_ops.runtime_resume)
+		ret = hid_sensor_pm_ops.runtime_resume(dev);
+	if (!ret)
+		prox_ensure_presence_threshold(prox_state, true);
+
+	return ret;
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
@@ -391,7 +596,7 @@ static struct platform_driver hid_prox_platform_driver = {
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

