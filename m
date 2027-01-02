Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.33.46.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798922138;
	b=4/EtqCr0eH89hPy/AzO6Rvq4QmYLxjo984RNBdyZQuSC88zANUqyN9MdlmteIBeSJwMo
	 QBgIxuxNAY+wveDI7f8+ouRP1zeQYKUM6F/8NCo8Dw2+7Oem210R9MWGweS85xm3/iJvc
	 dZriNNq27aL51tRuYOQK2Ug6/kdVlNVapXS+/hvg3cM1UBaAaiTCXHk0UdszPUpGQxoWX
	 w8ON4bPjxFdWGPhuxvpwpxdPDUrYBhjb3dMVh4ta34pjXxQhIEo8MyZEvLukC3ZEOLjE7
	 kiLUJZHWgItrQKQTrNQEp0XmBAa/DWZta64Jhe1IvFvWIl5aVhSg5fW25jBtWgUK6lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798922138;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=nP8pDH8Ma47xuBDcXIZ5sG2dPgSfelIDm0GpoNXmwAQ=;
	b=jojH9L5oP/hJheHbGQfwYPmFWTZUHHCtvhPgKHzF2wCAr4uN3axBwnJw0flK76n8t9d5
	 RxH+0DdMxIqEcUeztPZ4vu+i2aBpMkdDheFo32ZZn7dAGboQX56FyCTK8MPLMisiW/1+F
	 LA3w0hca0nscP8PPEe1mUpN+9hiK8fAz9QNRVEgSYJ0yWSlBb06/XsoflTFsPZCD4qEzE
	 nfutNyaj1bZw1axnVg/fTRJL9TIXYLCjOKBKOq+ACRAdQXxrCURSBhHgJocp16Q/x/Mz5
	 a3K+99EytlFjOVLOHV0KbwqYzS+dWGPCEEWMYN9f25i2XdHdYESYGgw5zvcaaPSZtGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=178.33.46.10
Received: from 4.mo561.mail-out.ovh.net (4.mo561.mail-out.ovh.net [178.33.46.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B22606A6B6
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 20:35:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43B22606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director7.ghost.mail-out.ovh.net (unknown [10.110.37.17])
	by mo561.mail-out.ovh.net (Postfix) with ESMTP id 4k1srK6x44z5wYW
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 20:35:29 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-6qr2b (unknown [10.109.254.51])
	by director7.ghost.mail-out.ovh.net (Postfix) with ESMTPS id C6B7FC00FA;
	Sat,  2 Jan 2027 20:35:29 +0000 (UTC)
Received: from axos-project.com ([37.59.142.103])
	by ghost-submission-5ff4cb4fd7-6qr2b with ESMTPSA
	id k/erIY5fOWsgIwgAMpkrLg:T9
	(envelope-from <ardox@axos-project.com>); Sat, 02 Jan 2027 20:35:29 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-103G0055968b2d6-8787-422d-b059-d5c41ec9b9aa,
                    522AEA16A9A85BEF1BECC592E57EFC721AC52E62) smtp.auth=ardox@axos-project.com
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
Subject: [PATCH v5 8/8] iio: light: hid-sensor-prox: Expose presence as IIO event with threshold controls
Date: Sat,  2 Jan 2027 21:35:44 +0100
Message-ID: <20270102203544.8354-9-ardox@axos-project.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102203544.8354-1-ardox@axos-project.com>
References: <20270102203544.8354-1-ardox@axos-project.com>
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
x-ovh-tracer-id: 6886285307190176490
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTE+h53HAFchd2jz1R6PHUHHWTYkSIBirp6jITZ1RkcS7kuAGA9swryOiZ3OGd7zLlLpIrIK5Sdk9sqzdawlBflKalxP7eaANXsv7vPra6mX83lbP1l1AmuoH3QI38kW4pvboV0Rk4nJ/wXCn4oEYCegnMJxa6M8DgUYMpwrHL6nZuigk+oP5gb09OPQGAU+b6M3m0IrI28GkZuaTf6K62KgDgJ+Oa/CQVROru0D7E4X0DY+tinUwl3r1I8fCF1PM16Kydq2rDLYVIijHnABhylprgvN4bErtkkl/zKxCyBzBFexjiBFuZxpkod+XeWrzreW9C6YdzUx61qsmvLN8U2duGqQcryb61Mm0oBj91Nab2lNtphmaVdQDhWgFeynu8WmmXswORRLyL+mxgtBgdYd5+6Ia/zjkZv3DcpzTYP+Uf4swyeszm9MOzbEKRmjTGZMsJCUx8uXW8cUE2hSHQ4uclYIWwj5jmKglxw/ojLUrS866FNkKX5vI7+/1oSFisiXBn3DSpHqrxRgDlgtRJguYm2oKDhyh4OWcy5VAwIX8DuWNX2Fg+qPG69JU7ikHJJ/rSN7vvi42cHiwsJnVbozr9xrH+lw3IrBNnJjeIyrVS0/6Jj9WEYFcX0EniuYdsu0Zr/w8fyMxIzH8As2fuuWXyaVB0ARJQy29855hcLWpA
DKIM-Signature: a=rsa-sha256; bh=nP8pDH8Ma47xuBDcXIZ5sG2dPgSfelIDm0GpoNXmwAQ=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798922130; v=1;
 b=JVQiuHvjTYwGIYQBSgZoPGjnMTEhHMI9h7NuVHzOUIZ2tc0RcRlbO47iwujm3aYwHivtsPI/
 dk097Gw3gDW/Mt54MolhZTTh11l4P0mWtEca+1IKcuNyZdGu51gOmpzXDl47Lfosx7RZF6xnxP9
 MEhIgR4k0D916lRdhf5CiUzjTQLQqNmb1LOUYS58ZcTNVHehaCXrgZWXTEGMCfU2EZpweK2nx8M
 gLUyl9xYTc/Qt23/98jmgSn5N+putDlV7Yi0Mm6BCsb9ED7mkyyqbyoNsXzVwocaByTSjvq/2KE
 Hy/yyRnPUvdMecmxmVmx9PS9XYghx1Qmvvu9TSW+dy7jQ==

On some HID Human Presence Detection (HPD) sensors (such as the
Shinetech ASUS HPD sensor), presence detection transitions depend on
configuring the HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW feature, which
firmware resets to 0 on cold boot and across power-down cycles.

Expose human presence transitions as standard IIO threshold events
(IIO_EV_TYPE_THRESH / IIO_EV_DIR_EITHER) on the presence channel with
userspace enable and threshold value controls (read/write_event_config
and read/write_event_value), validated against the device's min/max and
logical bounds. Cache any userspace-configured threshold without
power-cycling the sensor on sysfs threshold access, stage and sync it on
D0 transitions and across system/runtime PM resume, and mark runtime PM
activity so the 3-second autosuspend window operates as intended.

Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
---
 drivers/iio/light/hid-sensor-prox.c | 553 +++++++++++++++++++++++++++-
 include/linux/hid-sensor-ids.h      |   3 +
 2 files changed, 552 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/light/hid-sensor-prox.c b/drivers/iio/light/hid-sensor-prox.c
index 74d179d22..ca466c189 100644
--- a/drivers/iio/light/hid-sensor-prox.c
+++ b/drivers/iio/light/hid-sensor-prox.c
@@ -4,14 +4,22 @@
  * Copyright (c) 2014, Intel Corporation.
  */
 #include <linux/bitops.h>
+#include <linux/cleanup.h>
 #include <linux/device.h>
-#include <linux/platform_device.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/platform_device.h>
+#include <linux/pm.h>
+#include <linux/pm_runtime.h>
 #include <linux/slab.h>
+#include <linux/spinlock.h>
 #include <linux/hid-sensor-hub.h>
 #include <linux/unaligned.h>
+#include <linux/workqueue.h>
 #include <linux/iio/iio.h>
 #include <linux/iio/buffer.h>
+#include <linux/iio/events.h>
 #include "../common/hid-sensors/hid-sensor-trigger.h"
 
 static const u32 prox_usage_ids[] = {
@@ -40,6 +48,22 @@ struct prox_state {
 	int scale_precision[MAX_CHANNELS];
 	unsigned long scan_mask[2]; /* One entry plus one terminator. */
 	int num_channels;
+	struct mutex event_config_lock; /* Serializes event enable/disable */
+	struct mutex threshold_lock; /* Protects threshold cache and feature I/O */
+	spinlock_t event_lock; /* Protects event_enabled and presence state */
+	struct hid_sensor_hub_attribute_info threshold_low;
+	struct work_struct restore_work;
+	s32 threshold_min;
+	s32 threshold_max;
+	s32 threshold_val;
+	bool has_threshold_min;
+	bool has_threshold_max;
+	bool threshold_set;
+	bool threshold_needs_restore;
+	bool event_enabled;
+	int last_presence;
+	int presence_chan;
+	bool presence_valid;
 };
 
 static const u32 prox_sensitivity_addresses[] = {
@@ -129,6 +153,225 @@ static bool prox_nodataval(const struct hid_sensor_hub_attribute_info *attr,
 	return false;
 }
 
+static const struct iio_event_spec prox_presence_events[] = {
+	{
+		.type = IIO_EV_TYPE_THRESH,
+		.dir = IIO_EV_DIR_EITHER,
+		.mask_separate = BIT(IIO_EV_INFO_ENABLE),
+	},
+};
+
+static const struct iio_event_spec prox_presence_events_with_thresh[] = {
+	{
+		.type = IIO_EV_TYPE_THRESH,
+		.dir = IIO_EV_DIR_EITHER,
+		.mask_separate = BIT(IIO_EV_INFO_ENABLE) |
+				 BIT(IIO_EV_INFO_VALUE),
+	},
+};
+
+static bool prox_has_threshold_low(const struct prox_state *st)
+{
+	return st->threshold_low.report_id >= 0 && st->threshold_low.index >= 0;
+}
+
+static bool prox_event_is_enabled(struct prox_state *st)
+{
+	guard(spinlock_irqsave)(&st->event_lock);
+
+	return st->event_enabled;
+}
+
+static int prox_get_feature_s32(struct hid_sensor_hub_device *hsdev,
+				const struct hid_sensor_hub_attribute_info *attr,
+				s32 *val)
+{
+	s32 raw = 0;
+	int ret;
+
+	ret = sensor_hub_get_feature(hsdev, attr->report_id, attr->index,
+				     sizeof(raw), &raw);
+	if (ret < 0)
+		return ret;
+
+	if (attr->logical_minimum < 0) {
+		if (attr->size == 1)
+			raw = sign_extend32(raw, 7);
+		else if (attr->size == 2)
+			raw = sign_extend32(raw, 15);
+	}
+
+	*val = raw;
+	return 0;
+}
+
+static bool prox_val_less(const struct hid_sensor_hub_attribute_info *attr,
+			  s32 a, s32 b)
+{
+	if (attr->logical_minimum < 0)
+		return a < b;
+
+	return (u32)a < (u32)b;
+}
+
+static bool prox_read_threshold_bound(struct prox_state *st, u32 attr_id,
+				      s32 *out_bound)
+{
+	struct hid_sensor_hub_device *hsdev = st->common_attributes.hsdev;
+	struct hid_sensor_hub_attribute_info info;
+	bool is_signed = st->threshold_low.logical_minimum < 0;
+	bool bound_signed;
+	s32 bound = 0;
+
+	if (sensor_hub_input_get_attribute_info(hsdev, HID_FEATURE_REPORT,
+						hsdev->usage, attr_id,
+						&info) != 0)
+		return false;
+
+	bound_signed = info.logical_minimum < 0;
+	if (info.units != st->threshold_low.units ||
+	    info.unit_expo != st->threshold_low.unit_expo ||
+	    bound_signed != is_signed)
+		return false;
+
+	if (prox_get_feature_s32(hsdev, &info, &bound) != 0 ||
+	    !prox_value_in_range(&info, bound))
+		return false;
+
+	*out_bound = bound;
+	return true;
+}
+
+static void prox_init_threshold_bounds(struct prox_state *st)
+{
+	struct hid_sensor_hub_device *hsdev = st->common_attributes.hsdev;
+	u32 min_attr = HID_USAGE_SENSOR_HUMAN_PRESENCE |
+		       HID_USAGE_SENSOR_DATA_MOD_MINIMUM;
+	u32 max_attr = HID_USAGE_SENSOR_HUMAN_PRESENCE |
+		       HID_USAGE_SENSOR_DATA_MOD_MAXIMUM;
+	s32 bound = 0;
+
+	sensor_hub_input_get_attribute_info(hsdev, HID_FEATURE_REPORT,
+					    hsdev->usage,
+					    HID_USAGE_SENSOR_HUMAN_PRESENCE |
+						HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW,
+					    &st->threshold_low);
+	if (!prox_has_threshold_low(st))
+		return;
+
+	if (prox_read_threshold_bound(st, min_attr, &bound)) {
+		st->threshold_min = bound;
+		st->has_threshold_min = true;
+	}
+
+	if (prox_read_threshold_bound(st, max_attr, &bound)) {
+		bool valid_max = st->threshold_low.logical_minimum < 0 ?
+				 bound != 0 : (u32)bound > 0;
+
+		if (valid_max &&
+		    (!st->has_threshold_min ||
+		     !prox_val_less(&st->threshold_low, bound, st->threshold_min))) {
+			st->threshold_max = bound;
+			st->has_threshold_max = true;
+		}
+	}
+}
+
+static bool prox_threshold_in_device_bounds(const struct prox_state *st,
+					    int user_val)
+{
+	s32 val = user_val;
+
+	if (st->threshold_low.logical_minimum >= 0 && user_val < 0)
+		return false;
+
+	if (!prox_value_in_range(&st->threshold_low, val))
+		return false;
+
+	if (st->has_threshold_min &&
+	    prox_val_less(&st->threshold_low, val, st->threshold_min))
+		return false;
+
+	if (st->has_threshold_max &&
+	    prox_val_less(&st->threshold_low, st->threshold_max, val))
+		return false;
+
+	return true;
+}
+
+static int prox_write_threshold_hw_locked(struct prox_state *st, s32 val)
+{
+	struct hid_sensor_hub_device *hsdev = st->common_attributes.hsdev;
+	s32 readback = 0;
+	int ret;
+
+	ret = sensor_hub_set_feature(hsdev, st->threshold_low.report_id,
+				     st->threshold_low.index,
+				     sizeof(val), &val);
+	if (ret < 0) {
+		WRITE_ONCE(st->threshold_needs_restore, true);
+		return ret;
+	}
+
+	ret = prox_get_feature_s32(hsdev, &st->threshold_low, &readback);
+	WRITE_ONCE(st->threshold_needs_restore, ret < 0 || readback != val);
+
+	return 0;
+}
+
+/*
+ * Stage THRESHOLD_LOW in the shared HID feature report prior to D0_FULL_POWER
+ * so firmware latches the configured threshold during the power transition.
+ */
+static void prox_prepare_presence_threshold(struct prox_state *st)
+{
+	struct hid_sensor_hub_device *hsdev = st->common_attributes.hsdev;
+
+	if (!prox_has_threshold_low(st))
+		return;
+
+	guard(mutex)(&st->threshold_lock);
+	if (!st->threshold_set)
+		return;
+
+	sensor_hub_set_feature(hsdev, st->threshold_low.report_id,
+			       st->threshold_low.index,
+			       sizeof(st->threshold_val), &st->threshold_val);
+}
+
+static void prox_sync_presence_threshold(struct prox_state *st)
+{
+	struct hid_sensor_hub_device *hsdev = st->common_attributes.hsdev;
+	s32 cur_val = 0;
+
+	if (!prox_has_threshold_low(st))
+		return;
+
+	guard(mutex)(&st->threshold_lock);
+	if (!st->threshold_set)
+		return;
+
+	if (!READ_ONCE(st->threshold_needs_restore) &&
+	    prox_get_feature_s32(hsdev, &st->threshold_low, &cur_val) == 0 &&
+	    cur_val == st->threshold_val)
+		return;
+
+	if (prox_write_threshold_hw_locked(st, st->threshold_val) == 0 &&
+	    !READ_ONCE(st->threshold_needs_restore))
+		dev_dbg(&st->common_attributes.pdev->dev,
+			"Applied HPD presence threshold low %d\n",
+			st->threshold_val);
+}
+
+static void prox_restore_threshold_work(struct work_struct *work)
+{
+	struct prox_state *st = container_of(work, struct prox_state,
+					     restore_work);
+
+	flush_work(&st->common_attributes.work);
+	prox_sync_presence_threshold(st);
+}
+
 /* Channel read_raw handler */
 static int prox_read_raw(struct iio_dev *indio_dev,
 			 struct iio_chan_spec const *chan,
@@ -143,6 +386,7 @@ static int prox_read_raw(struct iio_dev *indio_dev,
 	s32 raw_val;
 	s32 nodata;
 	s32 min;
+	int ret;
 
 	*val = 0;
 	*val2 = 0;
@@ -156,7 +400,12 @@ static int prox_read_raw(struct iio_dev *indio_dev,
 		report_id = attr->report_id;
 		hsdev = prox_state->common_attributes.hsdev;
 		min = attr->logical_minimum;
-		hid_sensor_power_state(&prox_state->common_attributes, true);
+		ret = hid_sensor_power_state(&prox_state->common_attributes,
+					     true);
+		if (ret < 0)
+			return ret;
+		if (READ_ONCE(prox_state->threshold_needs_restore))
+			prox_sync_presence_threshold(prox_state);
 		raw_val = sensor_hub_input_attr_get_raw_value(hsdev,
 							      hsdev->usage,
 							      address,
@@ -170,7 +419,10 @@ static int prox_read_raw(struct iio_dev *indio_dev,
 		} else if (address == HID_USAGE_SENSOR_HUMAN_ATTENTION) {
 			raw_val = (s32)((u32)raw_val * 100U);
 		}
-		hid_sensor_power_state(&prox_state->common_attributes, false);
+		pm_runtime_mark_last_busy(&prox_state->common_attributes.pdev->dev);
+		if (IS_ENABLED(CONFIG_PM) || !prox_event_is_enabled(prox_state))
+			hid_sensor_power_state(&prox_state->common_attributes,
+					       false);
 		*val = raw_val;
 		if (attr->size == 4 && min >= 0 && chan->type == IIO_PROXIMITY) {
 			*val2 = 0;
@@ -245,9 +497,137 @@ static int prox_write_raw(struct iio_dev *indio_dev,
 	return ret;
 }
 
+static int prox_read_event_config(struct iio_dev *indio_dev,
+				  const struct iio_chan_spec *chan,
+				  enum iio_event_type type,
+				  enum iio_event_direction dir)
+{
+	struct prox_state *prox_state = iio_priv(indio_dev);
+
+	if (chan->type != IIO_PROXIMITY || chan->channel != HID_HUMAN_PRESENCE ||
+	    type != IIO_EV_TYPE_THRESH || dir != IIO_EV_DIR_EITHER)
+		return -EINVAL;
+
+	return prox_event_is_enabled(prox_state);
+}
+
+static int prox_write_event_config(struct iio_dev *indio_dev,
+				   const struct iio_chan_spec *chan,
+				   enum iio_event_type type,
+				   enum iio_event_direction dir,
+				   bool state)
+{
+	struct prox_state *prox_state = iio_priv(indio_dev);
+	int ret;
+
+	if (chan->type != IIO_PROXIMITY || chan->channel != HID_HUMAN_PRESENCE ||
+	    type != IIO_EV_TYPE_THRESH || dir != IIO_EV_DIR_EITHER)
+		return -EINVAL;
+
+	guard(mutex)(&prox_state->event_config_lock);
+
+	if (state == prox_event_is_enabled(prox_state))
+		return 0;
+
+	if (state) {
+		ret = hid_sensor_power_state(&prox_state->common_attributes,
+					     true);
+		if (ret < 0)
+			return ret;
+
+		prox_sync_presence_threshold(prox_state);
+
+		scoped_guard(spinlock_irqsave, &prox_state->event_lock) {
+			prox_state->last_presence = -1;
+			prox_state->event_enabled = true;
+		}
+	} else {
+		scoped_guard(spinlock_irqsave, &prox_state->event_lock)
+			prox_state->event_enabled = false;
+
+		pm_runtime_mark_last_busy(&prox_state->common_attributes.pdev->dev);
+		if (IS_ENABLED(CONFIG_PM) || !iio_buffer_enabled(indio_dev))
+			hid_sensor_power_state(&prox_state->common_attributes,
+					       false);
+	}
+
+	return 0;
+}
+
+static int prox_read_event_value(struct iio_dev *indio_dev,
+				 const struct iio_chan_spec *chan,
+				 enum iio_event_type type,
+				 enum iio_event_direction dir,
+				 enum iio_event_info info,
+				 int *val, int *val2)
+{
+	struct prox_state *prox_state = iio_priv(indio_dev);
+	struct hid_sensor_hub_device *hsdev = prox_state->common_attributes.hsdev;
+	s32 cur_val = 0;
+	int ret;
+
+	if (chan->type != IIO_PROXIMITY || chan->channel != HID_HUMAN_PRESENCE ||
+	    type != IIO_EV_TYPE_THRESH || dir != IIO_EV_DIR_EITHER ||
+	    info != IIO_EV_INFO_VALUE || !prox_has_threshold_low(prox_state))
+		return -EINVAL;
+
+	guard(mutex)(&prox_state->threshold_lock);
+
+	if (prox_state->threshold_set &&
+	    (READ_ONCE(prox_state->threshold_needs_restore) ||
+	     !atomic_read(&prox_state->common_attributes.data_ready))) {
+		*val = prox_state->threshold_val;
+		*val2 = 0;
+		return IIO_VAL_INT;
+	}
+
+	ret = prox_get_feature_s32(hsdev, &prox_state->threshold_low, &cur_val);
+	if (ret < 0)
+		return ret;
+
+	*val = cur_val;
+	*val2 = 0;
+
+	return IIO_VAL_INT;
+}
+
+static int prox_write_event_value(struct iio_dev *indio_dev,
+				  const struct iio_chan_spec *chan,
+				  enum iio_event_type type,
+				  enum iio_event_direction dir,
+				  enum iio_event_info info,
+				  int val, int val2)
+{
+	struct prox_state *prox_state = iio_priv(indio_dev);
+	s32 target_val = val;
+
+	if (chan->type != IIO_PROXIMITY || chan->channel != HID_HUMAN_PRESENCE ||
+	    type != IIO_EV_TYPE_THRESH || dir != IIO_EV_DIR_EITHER ||
+	    info != IIO_EV_INFO_VALUE || val2 != 0 ||
+	    !prox_has_threshold_low(prox_state) ||
+	    !prox_threshold_in_device_bounds(prox_state, val))
+		return -EINVAL;
+
+	guard(mutex)(&prox_state->threshold_lock);
+
+	prox_state->threshold_val = target_val;
+	prox_state->threshold_set = true;
+
+	if (!atomic_read(&prox_state->common_attributes.data_ready)) {
+		WRITE_ONCE(prox_state->threshold_needs_restore, true);
+		return 0;
+	}
+
+	return prox_write_threshold_hw_locked(prox_state, target_val);
+}
+
 static const struct iio_info prox_info = {
 	.read_raw = &prox_read_raw,
 	.write_raw = &prox_write_raw,
+	.read_event_config = &prox_read_event_config,
+	.write_event_config = &prox_write_event_config,
+	.read_event_value = &prox_read_event_value,
+	.write_event_value = &prox_write_event_value,
 };
 
 /* Callback handler to send event after all samples are received and captured */
@@ -256,8 +636,33 @@ static int prox_proc_event(struct hid_sensor_hub_device *hsdev,
 {
 	struct iio_dev *indio_dev = platform_get_drvdata(priv);
 	struct prox_state *prox_state = iio_priv(indio_dev);
+	enum iio_event_direction dir = IIO_EV_DIR_FALLING;
+	bool push_ev = false;
 
 	dev_dbg(&indio_dev->dev, "prox_proc_event\n");
+	scoped_guard(spinlock_irqsave, &prox_state->event_lock) {
+		if (prox_state->event_enabled &&
+		    prox_state->presence_chan >= 0 &&
+		    prox_state->presence_valid) {
+			int cur = !!prox_state->human_presence[prox_state->presence_chan];
+
+			if (cur != prox_state->last_presence) {
+				prox_state->last_presence = cur;
+				dir = cur ? IIO_EV_DIR_RISING : IIO_EV_DIR_FALLING;
+				push_ev = true;
+			}
+		}
+		prox_state->presence_valid = false;
+	}
+
+	if (push_ev)
+		iio_push_event(indio_dev,
+			       IIO_UNMOD_EVENT_CODE(IIO_PROXIMITY,
+						    HID_HUMAN_PRESENCE,
+						    IIO_EV_TYPE_THRESH,
+						    dir),
+			       iio_get_time_ns(indio_dev));
+
 	if (atomic_read(&prox_state->common_attributes.data_ready)) {
 		dev_dbg(&indio_dev->dev, "hid_sensor_push_data\n");
 		iio_push_to_buffers(indio_dev, &prox_state->human_presence);
@@ -310,10 +715,19 @@ static int prox_capture_sample(struct hid_sensor_hub_device *hsdev,
 	if (usage_id != HID_USAGE_SENSOR_HUMAN_ATTENTION &&
 	    !prox_value_in_range(attr, raw_val) &&
 	    prox_nodataval(attr, &nodata)) {
+		if (usage_id == HID_USAGE_SENSOR_HUMAN_PRESENCE) {
+			scoped_guard(spinlock_irqsave, &prox_state->event_lock)
+				prox_state->presence_valid = false;
+		}
 		prox_state->human_presence[chan] = nodata;
 		return 0;
 	}
 
+	if (usage_id == HID_USAGE_SENSOR_HUMAN_PRESENCE) {
+		scoped_guard(spinlock_irqsave, &prox_state->event_lock)
+			prox_state->presence_valid = true;
+	}
+
 	prox_state->human_presence[chan] = (u32)raw_val * multiplier;
 	return 0;
 }
@@ -328,6 +742,9 @@ static int prox_parse_report(struct platform_device *pdev,
 	int ret;
 	int i;
 
+	st->presence_chan = -1;
+	st->last_presence = -1;
+
 	for (i = 0; i < MAX_CHANNELS; i++) {
 		u32 usage_id = prox_usage_ids[i];
 
@@ -342,6 +759,20 @@ static int prox_parse_report(struct platform_device *pdev,
 		st->scan_mask[0] |= BIT(index);
 		channels[index] = prox_channels[i];
 		channels[index].scan_index = index;
+		if (usage_id == HID_USAGE_SENSOR_HUMAN_PRESENCE) {
+			st->presence_chan = index;
+			if (prox_has_threshold_low(st)) {
+				channels[index].event_spec =
+					prox_presence_events_with_thresh;
+				channels[index].num_event_specs =
+					ARRAY_SIZE(prox_presence_events_with_thresh);
+			} else {
+				channels[index].event_spec =
+					prox_presence_events;
+				channels[index].num_event_specs =
+					ARRAY_SIZE(prox_presence_events);
+			}
+		}
 		if (channels[index].type == IIO_PROXIMITY) {
 			s32 nodata;
 
@@ -388,6 +819,15 @@ static int hid_prox_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, indio_dev);
 
 	prox_state = iio_priv(indio_dev);
+	ret = devm_mutex_init(&pdev->dev, &prox_state->event_config_lock);
+	if (ret)
+		return ret;
+	ret = devm_mutex_init(&pdev->dev, &prox_state->threshold_lock);
+	if (ret)
+		return ret;
+	spin_lock_init(&prox_state->event_lock);
+	INIT_WORK(&prox_state->restore_work, prox_restore_threshold_work);
+
 	prox_state->common_attributes.hsdev = hsdev;
 	prox_state->common_attributes.pdev = pdev;
 
@@ -400,6 +840,8 @@ static int hid_prox_probe(struct platform_device *pdev)
 		return ret;
 	}
 
+	prox_init_threshold_bounds(prox_state);
+
 	ret = prox_parse_report(pdev, hsdev, prox_state);
 	if (ret) {
 		dev_err(&pdev->dev, "failed to setup attributes\n");
@@ -455,10 +897,113 @@ static void hid_prox_remove(struct platform_device *pdev)
 	struct prox_state *prox_state = iio_priv(indio_dev);
 
 	iio_device_unregister(indio_dev);
+	cancel_work_sync(&prox_state->restore_work);
 	sensor_hub_remove_callback(hsdev, hsdev->usage);
+	if (prox_event_is_enabled(prox_state))
+		hid_sensor_power_state(&prox_state->common_attributes, false);
+	if (atomic_read(&prox_state->common_attributes.runtime_pm_enable)) {
+		pm_runtime_dont_use_autosuspend(&pdev->dev);
+		pm_runtime_suspend(&pdev->dev);
+	}
 	hid_sensor_remove_trigger(indio_dev, &prox_state->common_attributes);
 }
 
+static int hid_prox_suspend(struct device *dev)
+{
+	struct iio_dev *indio_dev = dev_get_drvdata(dev);
+	struct prox_state *prox_state = iio_priv(indio_dev);
+
+	cancel_work_sync(&prox_state->restore_work);
+
+	scoped_guard(mutex, &prox_state->threshold_lock) {
+		if (prox_state->threshold_set)
+			WRITE_ONCE(prox_state->threshold_needs_restore, true);
+	}
+
+	if (pm_runtime_status_suspended(dev) || !hid_sensor_pm_ops.suspend)
+		return 0;
+
+	return hid_sensor_pm_ops.suspend(dev);
+}
+
+static int hid_prox_resume(struct device *dev)
+{
+	struct iio_dev *indio_dev = dev_get_drvdata(dev);
+	struct prox_state *prox_state = iio_priv(indio_dev);
+	struct hid_sensor_common *attrb = &prox_state->common_attributes;
+	bool schedule_restore = false;
+	int ret = 0;
+
+	scoped_guard(mutex, &prox_state->threshold_lock) {
+		if (prox_state->threshold_set) {
+			WRITE_ONCE(prox_state->threshold_needs_restore, true);
+			schedule_restore = true;
+		}
+	}
+
+	if (!atomic_read(&attrb->user_requested_state)) {
+		if (atomic_read(&attrb->runtime_pm_enable) &&
+		    !pm_runtime_status_suspended(dev)) {
+			pm_runtime_disable(dev);
+			pm_runtime_set_suspended(dev);
+			pm_runtime_enable(dev);
+		}
+		if (attrb->poll_interval < 0 && attrb->raw_hystersis < 0 &&
+		    attrb->latency_ms <= 0)
+			return 0;
+	}
+
+	if (hid_sensor_pm_ops.resume)
+		ret = hid_sensor_pm_ops.resume(dev);
+	if (ret)
+		return ret;
+
+	if (schedule_restore && atomic_read(&attrb->user_requested_state) > 0)
+		queue_work(system_dfl_wq, &prox_state->restore_work);
+
+	return 0;
+}
+
+static int hid_prox_runtime_suspend(struct device *dev)
+{
+	struct iio_dev *indio_dev = dev_get_drvdata(dev);
+	struct prox_state *prox_state = iio_priv(indio_dev);
+
+	scoped_guard(mutex, &prox_state->threshold_lock) {
+		if (prox_state->threshold_set)
+			WRITE_ONCE(prox_state->threshold_needs_restore, true);
+	}
+
+	if (!hid_sensor_pm_ops.runtime_suspend)
+		return 0;
+
+	return hid_sensor_pm_ops.runtime_suspend(dev);
+}
+
+static int hid_prox_runtime_resume(struct device *dev)
+{
+	struct iio_dev *indio_dev = dev_get_drvdata(dev);
+	struct prox_state *prox_state = iio_priv(indio_dev);
+	int ret;
+
+	prox_prepare_presence_threshold(prox_state);
+
+	if (hid_sensor_pm_ops.runtime_resume) {
+		ret = hid_sensor_pm_ops.runtime_resume(dev);
+		if (ret)
+			return ret;
+	}
+
+	prox_sync_presence_threshold(prox_state);
+
+	return 0;
+}
+
+static const struct dev_pm_ops hid_prox_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(hid_prox_suspend, hid_prox_resume)
+	RUNTIME_PM_OPS(hid_prox_runtime_suspend, hid_prox_runtime_resume, NULL)
+};
+
 static const struct platform_device_id hid_prox_ids[] = {
 	{
 		/* Format: HID-SENSOR-usage_id_in_hex_lowercase */
@@ -476,7 +1021,7 @@ static struct platform_driver hid_prox_platform_driver = {
 	.id_table = hid_prox_ids,
 	.driver = {
 		.name	= KBUILD_MODNAME,
-		.pm	= &hid_sensor_pm_ops,
+		.pm	= pm_ptr(&hid_prox_pm_ops),
 	},
 	.probe		= hid_prox_probe,
 	.remove		= hid_prox_remove,
diff --git a/include/linux/hid-sensor-ids.h b/include/linux/hid-sensor-ids.h
index 8a03d9696..e9e48cd06 100644
--- a/include/linux/hid-sensor-ids.h
+++ b/include/linux/hid-sensor-ids.h
@@ -156,6 +156,9 @@
 /* Per data field properties */
 #define HID_USAGE_SENSOR_DATA_MOD_NONE					0x00
 #define HID_USAGE_SENSOR_DATA_MOD_CHANGE_SENSITIVITY_ABS		0x1000
+#define HID_USAGE_SENSOR_DATA_MOD_MAXIMUM				0x2000
+#define HID_USAGE_SENSOR_DATA_MOD_MINIMUM				0x3000
+#define HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW				0x7000
 #define HID_USAGE_SENSOR_DATA_MOD_CHANGE_SENSITIVITY_REL_PCT            0xE000
 
 /* Power state enumerations */
-- 
2.98.0

