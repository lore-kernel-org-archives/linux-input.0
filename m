Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.165.51.82
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813177;
	b=a3ooeCB9M+IssdsYj66K9w8zLJeQeN6dxZx+SuAmboFIcna2eImQACp9g5/FzatJ71jk
	 W6YayHp9STptlJh9K4vcxTHo82s6pBY2sXmAXaSSjipyQIjqj+WgqzbxaVen9+sTknRMW
	 tvKDKJAv7/WR60Qs1hsiNU8EL2msHQ6FvN3BWeIkgjPOP8gR7TR3TgUKeWeXA1DrHxpfk
	 U3Ntn2gr0EwcYM7aASsECIty/tqsAbgqmMV2iW/STa25W5QdGVD6h1WtIEE4Bljex9hpv
	 l35/jiYzyqKUhCyG3ofOu6SJlXKZOPc/CoTQrMtgFnVT0+S9YzCcBzoPTDFetBOWe+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813177;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=lHWbpX+4tNqpM6/NyXUqRpdzUO21kIp1Iq6k4FgyO3Y=;
	b=ivw/JizP/FKxboKN9SXaCuRa4scCxUBOMhHu1BnH4G+RcURTQrdams1xMRlslOs7VfoG
	 0DRSDiZErRPGnq4EIdtfMZp3ndzN1l8BYpTnGinz2YfHt7xN/PW5N2ItY4XOfHPxvw8fa
	 dpCrEmYTphtI9oktCzOg0Zix+02MjTkEXlsLwVWq0LI1zbOkYAuwYNH6cLLTTrRH/F88r
	 nNwuACrHln+AP8xvNgq8vqZqqnhEf21It+1JYWdDb86XVaijz79BPTYmOwjygm9HuSERb
	 WiuGXyw5Bm4Qcmcp2PSk0LoTzBG31kVyoEJ0Fm8H2KKeSluu8CzkMmRkKHTY4wFb9jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=188.165.51.82
Received: from 14.mo583.mail-out.ovh.net (14.mo583.mail-out.ovh.net [188.165.51.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F3A0606A68D
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F3A0606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director4.ghost.mail-out.ovh.net (unknown [10.110.0.24])
	by mo583.mail-out.ovh.net (Postfix) with ESMTP id 4k15Xw5wp1z5wM7
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:19:28 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-94qxv (unknown [10.110.58.234])
	by director4.ghost.mail-out.ovh.net (Postfix) with ESMTPS id A6C03C22FB;
	Fri,  1 Jan 2027 14:19:28 +0000 (UTC)
Received: from axos-project.com ([37.59.142.96])
	by ghost-submission-5ff4cb4fd7-94qxv with ESMTPSA
	id 05kaO+61N2uhWwYA2SdpGw:T6
	(envelope-from <ardox@axos-project.com>); Fri, 01 Jan 2027 14:19:28 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-96R0018b557228-d50a-486e-94f9-2e4ef36202dd,
                    C0AE4B5A74269D7861B7958D6CE7F1C8C7669332) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:78.123.62.154
From: Adrian Arjoca <ardox@axos-project.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Adrian Arjoca <ardox@axos-project.com>
Subject: [PATCH v4 5/5] iio: light: hid-sensor-prox: Expose presence as IIO event with threshold controls
Date: Fri,  1 Jan 2027 15:19:39 +0100
Message-ID: <20270101141939.61434-6-ardox@axos-project.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101141939.61434-1-ardox@axos-project.com>
References: <20270101141939.61434-1-ardox@axos-project.com>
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
x-ovh-tracer-id: 13109978519540919018
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGlg5tQQtGrs/N5YVU0wAZoS7LybuhxEoNSTIBCgoBhGaLosiW8+Zrs1fJY7GMEnUlxM5H7QJ2ifx3Kkdtx8PI1m2qa+QNjTaZbLaQtif4PJwTcFnEyGj8hkPm6qR5J+ZkwqHCTEqcWjJEgrAeoVFZFdEXfjr+yV+f3DiwTo9co37pJwinbWw43D9tMpKpg5zQHU8rAyBJkvcgHWgjIVHGMU0prV7hk3aWuMFp0hfgwJ9yv4C4w0mo61aOHS0q6E340w/9SsPRs0UmyC3TFeh14y+RYvHR2uK+XrrPo65j7c6d3jGZrTLnETLGVQwiu4y91Bxo9u805QfZW8SH+5HEARk9WP3yO6mXTZpK40HaPWAg6kfYupHHMojZBk7+AtoN5x9/EAe1gpmhstQ3++7S7gmoFsuyXIleu8EX5iLWPwCOxZR19rP/gSfgQMRJdIyqB/A5gekZnLJETseEHW1ELwN33aWmEjO3sONZw/zS3I8S1ayCa2aQcjINddfvJqJ6Q4yWx+KHCDN1KyR5rBNXEy7oaTevFVQ67f6yOm5zkZms149KC+Yb2loV6aX9qP8GbEF21MF1kLb2w/CZG1qMwFcN0QKu8jEG7x90DdllQoAyh89QK6P8HwgKCrzeaEuzKuQZpxM/AZxE3Tmx0FEO6ooOCPNugmAPLj6hTZMkY+A
DKIM-Signature: a=rsa-sha256; bh=lHWbpX+4tNqpM6/NyXUqRpdzUO21kIp1Iq6k4FgyO3Y=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798813168; v=1;
 b=xMleUGigjdbj3UN9RDtFbnDD9hd/eJ7YmU25MPFANls7m95CzYyK1gDbYk/0DsIddkxdKBRQ
 8yFn/It3D9wZdfFuX+iSSroN7EaEmiwx4+Y9TuiVo38iAg/JziIvPlW9JkkT2FnuWGAN229yg6t
 wuruhnBBGZGiRiHQLeYwYtp3LvamR1xadcV7Osd48iN8MwbJLAXPmsLYGHGuiI2YG1hQtH9FSiZ
 vdzzcZEl0rD8szLAw70qE3nrp65TLlklvJthjkQh/AkHcm8qM71DRTcg/zvuNzj0TygytO3oTSy
 h7LQR+UdZQhikCkCnq4TLLlBuYPsCayhtIr5MemU08U9g==

On some HID Human Presence Detection (HPD) sensors (such as the
Shinetech ASUS HPD sensor), presence detection transitions depend on
configuring the HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW feature, which
firmware resets to 0 on cold boot and after system resume.

Rather than hardcoding a default threshold in the kernel, expose human
presence transitions as standard IIO threshold events
(IIO_EV_TYPE_THRESH / IIO_EV_DIR_EITHER) on the presence channel with
userspace enable and threshold value controls (read/write_event_config
and read/write_event_value), validated against the device's min/max and
logical bounds. Cache any userspace-configured threshold and restore it
across system and runtime PM resume cycles.

Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
---
 drivers/iio/light/hid-sensor-prox.c | 366 +++++++++++++++++++++++++++-
 1 file changed, 364 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/light/hid-sensor-prox.c b/drivers/iio/light/hid-sensor-prox.c
index 713045c06..7f8c1adf0 100644
--- a/drivers/iio/light/hid-sensor-prox.c
+++ b/drivers/iio/light/hid-sensor-prox.c
@@ -4,17 +4,27 @@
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
 #include <linux/hid-sensor-hub.h>
 #include <linux/sysfs.h>
 #include <linux/unaligned.h>
 #include <linux/iio/iio.h>
 #include <linux/iio/buffer.h>
+#include <linux/iio/events.h>
 #include "../common/hid-sensors/hid-sensor-trigger.h"
 
+#define HID_USAGE_SENSOR_DATA_MOD_MAXIMUM		0x2000
+#define HID_USAGE_SENSOR_DATA_MOD_MINIMUM		0x3000
+#define HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW		0x7000
+
 static const u32 prox_usage_ids[] = {
 	HID_USAGE_SENSOR_HUMAN_PRESENCE,
 	HID_USAGE_SENSOR_HUMAN_PROXIMITY,
@@ -41,6 +51,15 @@ struct prox_state {
 	int scale_precision[MAX_CHANNELS];
 	unsigned long scan_mask[2]; /* One entry plus one terminator. */
 	int num_channels;
+	struct mutex threshold_lock; /* Protects threshold and event state */
+	struct hid_sensor_hub_attribute_info threshold_low;
+	s32 threshold_val;
+	bool threshold_set;
+	bool threshold_needs_restore;
+	bool event_enabled;
+	int last_presence;
+	int presence_chan;
+	bool presence_valid;
 };
 
 static const u32 prox_sensitivity_addresses[] = {
@@ -139,6 +158,112 @@ static const struct iio_chan_spec_ext_info prox_ext_info[] = {
 	{ }
 };
 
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
+static bool prox_threshold_in_device_bounds(struct prox_state *st, s32 val)
+{
+	struct hid_sensor_hub_device *hsdev = st->common_attributes.hsdev;
+	struct hid_sensor_hub_attribute_info bound_info;
+	u32 min_attr = HID_USAGE_SENSOR_HUMAN_PRESENCE |
+		       HID_USAGE_SENSOR_DATA_MOD_MINIMUM;
+	u32 max_attr = HID_USAGE_SENSOR_HUMAN_PRESENCE |
+		       HID_USAGE_SENSOR_DATA_MOD_MAXIMUM;
+	s32 min_cap = 0, max_cap = 0;
+
+	if (!prox_value_in_range(&st->threshold_low, val))
+		return false;
+
+	if (sensor_hub_input_get_attribute_info(hsdev, HID_FEATURE_REPORT,
+						hsdev->usage, min_attr,
+						&bound_info) == 0 &&
+	    bound_info.units == st->threshold_low.units &&
+	    bound_info.unit_expo == st->threshold_low.unit_expo &&
+	    sensor_hub_get_feature(hsdev, bound_info.report_id,
+				   bound_info.index, sizeof(min_cap),
+				   &min_cap) >= 0 &&
+	    min_cap > 0 && prox_value_in_range(&bound_info, min_cap) &&
+	    val < min_cap)
+		return false;
+
+	if (sensor_hub_input_get_attribute_info(hsdev, HID_FEATURE_REPORT,
+						hsdev->usage, max_attr,
+						&bound_info) == 0 &&
+	    bound_info.units == st->threshold_low.units &&
+	    bound_info.unit_expo == st->threshold_low.unit_expo &&
+	    sensor_hub_get_feature(hsdev, bound_info.report_id,
+				   bound_info.index, sizeof(max_cap),
+				   &max_cap) >= 0 &&
+	    max_cap > 0 && prox_value_in_range(&bound_info, max_cap) &&
+	    val > max_cap)
+		return false;
+
+	return true;
+}
+
+static void prox_restore_presence_threshold_locked(struct prox_state *st,
+						   bool in_active_power)
+{
+	struct hid_sensor_hub_device *hsdev = st->common_attributes.hsdev;
+	s32 readback = 0;
+	int ret;
+
+	if (!prox_has_threshold_low(st) || !st->threshold_set ||
+	    !st->threshold_needs_restore)
+		return;
+
+	ret = sensor_hub_set_feature(hsdev, st->threshold_low.report_id,
+				     st->threshold_low.index,
+				     sizeof(st->threshold_val),
+				     &st->threshold_val);
+	if (ret < 0) {
+		if (in_active_power)
+			st->threshold_needs_restore = false;
+		return;
+	}
+
+	ret = sensor_hub_get_feature(hsdev, st->threshold_low.report_id,
+				     st->threshold_low.index,
+				     sizeof(readback), &readback);
+	if (ret >= 0 && readback == st->threshold_val) {
+		st->threshold_needs_restore = false;
+		dev_dbg(&st->common_attributes.pdev->dev,
+			"Restored HPD presence threshold low to %d\n",
+			readback);
+	} else if (in_active_power) {
+		st->threshold_needs_restore = false;
+	}
+}
+
+static void prox_restore_presence_threshold(struct prox_state *st,
+					    bool in_active_power)
+{
+	if (!prox_has_threshold_low(st))
+		return;
+
+	guard(mutex)(&st->threshold_lock);
+	prox_restore_presence_threshold_locked(st, in_active_power);
+}
+
 /* Channel read_raw handler */
 static int prox_read_raw(struct iio_dev *indio_dev,
 			 struct iio_chan_spec const *chan,
@@ -167,6 +292,8 @@ static int prox_read_raw(struct iio_dev *indio_dev,
 		attr = &prox_state->prox_attr[chan->scan_index];
 		min = attr->logical_minimum;
 		hid_sensor_power_state(&prox_state->common_attributes, true);
+		if (READ_ONCE(prox_state->threshold_needs_restore))
+			prox_restore_presence_threshold(prox_state, true);
 		raw_val = sensor_hub_input_attr_get_raw_value(hsdev,
 							      hsdev->usage,
 							      address,
@@ -236,9 +363,139 @@ static int prox_write_raw(struct iio_dev *indio_dev,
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
+	return READ_ONCE(prox_state->event_enabled);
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
+	guard(mutex)(&prox_state->threshold_lock);
+
+	if (state == prox_state->event_enabled)
+		return 0;
+
+	ret = hid_sensor_power_state(&prox_state->common_attributes, state);
+	if (ret < 0)
+		return ret;
+
+	if (state) {
+		prox_state->last_presence = -1;
+		prox_restore_presence_threshold_locked(prox_state, true);
+	}
+
+	WRITE_ONCE(prox_state->event_enabled, state);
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
+	ret = hid_sensor_power_state(&prox_state->common_attributes, true);
+	if (ret < 0)
+		return ret;
+
+	prox_restore_presence_threshold_locked(prox_state, true);
+	ret = sensor_hub_get_feature(hsdev, prox_state->threshold_low.report_id,
+				     prox_state->threshold_low.index,
+				     sizeof(cur_val), &cur_val);
+	hid_sensor_power_state(&prox_state->common_attributes, false);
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
+	struct hid_sensor_hub_device *hsdev = prox_state->common_attributes.hsdev;
+	s32 target_val = val;
+	int ret;
+
+	if (chan->type != IIO_PROXIMITY || chan->channel != HID_HUMAN_PRESENCE ||
+	    type != IIO_EV_TYPE_THRESH || dir != IIO_EV_DIR_EITHER ||
+	    info != IIO_EV_INFO_VALUE || val2 != 0 ||
+	    !prox_has_threshold_low(prox_state))
+		return -EINVAL;
+
+	guard(mutex)(&prox_state->threshold_lock);
+
+	ret = hid_sensor_power_state(&prox_state->common_attributes, true);
+	if (ret < 0)
+		return ret;
+
+	if (!prox_threshold_in_device_bounds(prox_state, target_val)) {
+		hid_sensor_power_state(&prox_state->common_attributes, false);
+		return -EINVAL;
+	}
+
+	ret = sensor_hub_set_feature(hsdev, prox_state->threshold_low.report_id,
+				     prox_state->threshold_low.index,
+				     sizeof(target_val), &target_val);
+	hid_sensor_power_state(&prox_state->common_attributes, false);
+	if (ret < 0)
+		return ret;
+
+	prox_state->threshold_val = target_val;
+	prox_state->threshold_set = true;
+	prox_state->threshold_needs_restore = false;
+
+	return 0;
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
@@ -249,6 +506,25 @@ static int prox_proc_event(struct hid_sensor_hub_device *hsdev,
 	struct prox_state *prox_state = iio_priv(indio_dev);
 
 	dev_dbg(&indio_dev->dev, "prox_proc_event\n");
+	if (READ_ONCE(prox_state->event_enabled) &&
+	    prox_state->presence_chan >= 0 && prox_state->presence_valid) {
+		int cur = !!prox_state->human_presence[prox_state->presence_chan];
+
+		if (cur != prox_state->last_presence) {
+			enum iio_event_direction dir =
+				cur ? IIO_EV_DIR_RISING : IIO_EV_DIR_FALLING;
+
+			prox_state->last_presence = cur;
+			iio_push_event(indio_dev,
+				       IIO_UNMOD_EVENT_CODE(IIO_PROXIMITY,
+							    HID_HUMAN_PRESENCE,
+							    IIO_EV_TYPE_THRESH,
+							    dir),
+				       iio_get_time_ns(indio_dev));
+		}
+	}
+	prox_state->presence_valid = false;
+
 	if (atomic_read(&prox_state->common_attributes.data_ready)) {
 		dev_dbg(&indio_dev->dev, "hid_sensor_push_data\n");
 		iio_push_to_buffers(indio_dev, &prox_state->human_presence);
@@ -300,10 +576,15 @@ static int prox_capture_sample(struct hid_sensor_hub_device *hsdev,
 
 	if (!prox_value_in_range(attr, raw_val) &&
 	    prox_nodataval(attr, &nodata)) {
+		if (usage_id == HID_USAGE_SENSOR_HUMAN_PRESENCE)
+			prox_state->presence_valid = false;
 		prox_state->human_presence[chan] = nodata;
 		return 0;
 	}
 
+	if (usage_id == HID_USAGE_SENSOR_HUMAN_PRESENCE)
+		prox_state->presence_valid = true;
+
 	prox_state->human_presence[chan] = raw_val * multiplier;
 	return 0;
 }
@@ -318,6 +599,9 @@ static int prox_parse_report(struct platform_device *pdev,
 	int ret;
 	int i;
 
+	st->presence_chan = -1;
+	st->last_presence = -1;
+
 	for (i = 0; i < MAX_CHANNELS; i++) {
 		u32 usage_id = prox_usage_ids[i];
 
@@ -332,6 +616,20 @@ static int prox_parse_report(struct platform_device *pdev,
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
 
@@ -377,6 +675,10 @@ static int hid_prox_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, indio_dev);
 
 	prox_state = iio_priv(indio_dev);
+	ret = devm_mutex_init(&pdev->dev, &prox_state->threshold_lock);
+	if (ret)
+		return ret;
+
 	prox_state->common_attributes.hsdev = hsdev;
 	prox_state->common_attributes.pdev = pdev;
 
@@ -389,6 +691,12 @@ static int hid_prox_probe(struct platform_device *pdev)
 		return ret;
 	}
 
+	sensor_hub_input_get_attribute_info(hsdev, HID_FEATURE_REPORT,
+					    hsdev->usage,
+					    HID_USAGE_SENSOR_HUMAN_PRESENCE |
+						HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW,
+					    &prox_state->threshold_low);
+
 	ret = prox_parse_report(pdev, hsdev, prox_state);
 	if (ret) {
 		dev_err(&pdev->dev, "failed to setup attributes\n");
@@ -445,9 +753,63 @@ static void hid_prox_remove(struct platform_device *pdev)
 
 	iio_device_unregister(indio_dev);
 	sensor_hub_remove_callback(hsdev, hsdev->usage);
+	if (prox_state->event_enabled)
+		hid_sensor_power_state(&prox_state->common_attributes, false);
 	hid_sensor_remove_trigger(indio_dev, &prox_state->common_attributes);
 }
 
+static int __maybe_unused hid_prox_resume(struct device *dev)
+{
+	struct iio_dev *indio_dev = dev_get_drvdata(dev);
+	struct prox_state *prox_state = iio_priv(indio_dev);
+	int ret;
+
+	scoped_guard(mutex, &prox_state->threshold_lock) {
+		if (prox_state->threshold_set)
+			prox_state->threshold_needs_restore = true;
+	}
+
+	ret = pm_runtime_force_resume(dev);
+	if (ret)
+		return ret;
+
+	prox_restore_presence_threshold(prox_state, false);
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
+	prox_restore_presence_threshold(prox_state, true);
+
+	return 0;
+}
+
+static const struct dev_pm_ops hid_prox_pm_ops = {
+	SET_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, hid_prox_resume)
+	SET_RUNTIME_PM_OPS(hid_prox_runtime_suspend,
+			   hid_prox_runtime_resume, NULL)
+};
+
 static const struct platform_device_id hid_prox_ids[] = {
 	{
 		/* Format: HID-SENSOR-usage_id_in_hex_lowercase */
@@ -465,7 +827,7 @@ static struct platform_driver hid_prox_platform_driver = {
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

