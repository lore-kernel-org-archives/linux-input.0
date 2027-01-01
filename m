Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.165.48.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813177;
	b=T4+gViEn5eU1Hc4hgmwNEM6aq2pCcHh4eXs3J1tfJSZyXbxGb252U0z4QzlF0Qk/xqYq
	 SqY2dqNcT5dOqUC5VI1gvn0HlwRuRTBCb9+YnzpI6tsAuxOAttKcvP0/2F4zJgad0T90W
	 KoFwBeIRKtvhu2Qgl4JkQd3ubM6s6lW/w9KDpZ5u5b/Lxt0urMxLs3zNZ6egl1TFrd/j0
	 7zuscHqDJMh3uk52eahSEAuDyctLSR1TCveQEckFeA25ZPt61W2xoyuF/Q6anfgH3z+dS
	 2o/sSiZLOi6NO/rEw6zeLNkZrUFAMmDIdCwliDieI0ILOEdHfq1R105oIUfZulIlj+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813177;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=ISdPvx9246bVe0DqBgId6UuuK+x5Wrq6S0XuPuXF2t8=;
	b=FqoamLIpcKg9HlD8g/NNXxC7LmavdwCjvjhnyHkjG2EUtv21t4W5qi7kI9BAUYFyXkPN
	 vWxLsC3sIF2omM7PgxwXvlaqrg5gk/Y+AWyn8B0GKxWmyzL3zIJCk9Erbwdj2qq39L1WS
	 pYsS137KagIM6zwgmzvaIE0v6SIiPLsuOu9W5+Hd/1jYfNKAFeJkutRjGFE1gtwPsIIzc
	 6RciRlMfVxhyxsEgxDedB4/DNv6xep2DwaqTgid4noTv3NNT3HuSNH3AdHo5h4NP58eV8
	 +08G5aZdijlG9x2MjcyP+hrp99zOYHQ3qNuHDNUY9sUdZy2RHOuFZvfx17NXUmmL1nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=188.165.48.182
Received: from 7.mo560.mail-out.ovh.net (7.mo560.mail-out.ovh.net [188.165.48.182])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70446606A68E
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70446606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director4.ghost.mail-out.ovh.net (unknown [10.109.231.97])
	by mo560.mail-out.ovh.net (Postfix) with ESMTP id 4k15Xw4ndnz9xjW
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:19:28 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-94qxv (unknown [10.110.58.234])
	by director4.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 684BEC24E7;
	Fri,  1 Jan 2027 14:19:28 +0000 (UTC)
Received: from axos-project.com ([37.59.142.96])
	by ghost-submission-5ff4cb4fd7-94qxv with ESMTPSA
	id 05kaO+61N2uhWwYA2SdpGw:T5
	(envelope-from <ardox@axos-project.com>); Fri, 01 Jan 2027 14:19:28 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-96R0015290b5a0-9264-4ec0-b94e-37e153472fc4,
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
Subject: [PATCH v4 4/5] iio: light: hid-sensor-prox: Handle signedness, alignment, and expose NullState nodataval
Date: Fri,  1 Jan 2027 15:19:38 +0100
Message-ID: <20270101141939.61434-5-ardox@axos-project.com>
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
x-ovh-tracer-id: 13109978517000415978
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGlg5tQQtGrs/N5YVU0wAZoS7LybuhxEoNSTIBCgoBhGaLosiW8+Zrs1fJY7GMEnUlxM5H7QJ2ifx3Kkdtx8PI1m2qa+QNjTaZbLaQtif4PJwTcFnEyGj8hkPm6qR5J+ZkwqHCTEqcWjJEgrAeoVFZFdEXfjr+yV+f3DiwTo9co37pJwinbWw43D9tMpKpg5zQHU8rAyBJkvcgHWgjIVHGMU0prV7hk3aWuMFp0hfgwJ9yv4C4w0mo61aOHS0q6E340w/9SsPRs0UmyC3TFeh14y+RYvHR2uK+XrrPo65j7c6d3jGZrTLnETLGVQwiu4y91Bxo9u805QfZW8SH+5HEAcsUi0WUvIlQQdAn9T/Pu0cGuY64+TgJ9o8FmynGJK9bKcyskfDWJfuyMXQA+Me4cP//CAmm5Jrk+QyxezlrMHnGYG0Uh2sKD2G7vsUbv64eICP+bbiV1mAvbn0n+m6yCXu0a1uPF3fO8zOJ9dUJUKnDJwjtfyOJJXNysX8I3b4OeeMwnd7J2r46Yjh87Aeva1Q6+rwnFOrn1BkNZ+j8/0RdiDRkbTQMjtUoIBkJaefMoDHJXCiLNqRTUr5DnpPhjaFPv4S6qGDUXgUcvoNzAZQNibtQAjiLZwdKGC5hasV4v2gaKMHU0Lm/KFF9Y7TKkmYlVz4YHfys+XnZzR8HwuA
DKIM-Signature: a=rsa-sha256; bh=ISdPvx9246bVe0DqBgId6UuuK+x5Wrq6S0XuPuXF2t8=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798813168; v=1;
 b=ivMs/Vz84LVsWqWXAv2s/sFMDIetGX9BbtRsL48MUwllFpi9RRdbS+kZWzI30SIAGdYUoX9i
 nlFoNk503dCTSLvuKfGJ2DV1VEUlGOGCSlkXKgjWI4haZ2ssjF6SGvKxbykU2nT20XdoZYjaneU
 QX2ZpUUiS92e4bcN/etBh1v0+P7TOnbq/MAgpN3FrXvbVEz3K3adkhaUc/jdtb9zRx51JgYzW77
 9/s1+sCtIWXGGhZQTwCROoNXTRyhyOhPyzbtqb14Dor+BFyLJAATukRaYqdTTccaqGdlLEl6wnq
 JlcIAvRBoZGe8OPwb3OTjBT9RM7XguE5LhiNjzWfg2fNA==

Proximity and human presence sensors can report out-of-range NullState
sentinels (such as 0xFF/0xFFFF) when no target is detected or the sensor
is uninitialized, and may declare either signed or unsigned logical
ranges.

Instead of clamping out-of-range NullState readings to 0 or
logical_maximum, normalize them to a deterministic per-channel sentinel
value (all-ones for unsigned fields, minimum representable value for
signed fields) and expose that sentinel to userspace via a new
in_proximity*_nodataval sysfs attribute whenever the declared logical
range is narrower than the sample storage width.

Also respect attribute signedness and alignment using
get_unaligned_le*(), set the IIO scan_type format accordingly, add
HID_USAGE_SENSOR_HUMAN_PROXIMITY to prox_sensitivity_addresses, and
document the nodataval ABI.

Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
---
 Documentation/ABI/testing/sysfs-bus-iio |  13 +++
 drivers/iio/light/hid-sensor-prox.c     | 139 +++++++++++++++++++++---
 2 files changed, 135 insertions(+), 17 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-iio b/Documentation/ABI/testing/sysfs-bus-iio
index a4f559572..5d4732aa2 100644
--- a/Documentation/ABI/testing/sysfs-bus-iio
+++ b/Documentation/ABI/testing/sysfs-bus-iio
@@ -1655,6 +1655,19 @@ Description:
 		indicate closer objects, and vice versa. Units after
 		application of scale and offset are meters.
 
+What:		/sys/bus/iio/devices/iio:deviceX/in_proximity_nodataval
+What:		/sys/bus/iio/devices/iio:deviceX/in_proximityY_nodataval
+What:		/sys/bus/iio/devices/iio:deviceX/in_distance_nodataval
+What:		/sys/bus/iio/devices/iio:deviceX/in_distanceY_nodataval
+KernelVersion:	7.6
+Contact:	linux-iio@vger.kernel.org
+Description:
+		Sentinel raw value reported by the channel (via read_raw or
+		buffered samples) when no valid measurement is available, such
+		as HID NullState out-of-range sentinels when no target is
+		detected. Only present on channels whose valid logical range is
+		narrower than the sample storage width.
+
 What:		/sys/.../iio:deviceX/in_illuminance_input
 What:		/sys/.../iio:deviceX/in_illuminance_raw
 What:		/sys/.../iio:deviceX/in_illuminanceY_input
diff --git a/drivers/iio/light/hid-sensor-prox.c b/drivers/iio/light/hid-sensor-prox.c
index 63fd3eff1..713045c06 100644
--- a/drivers/iio/light/hid-sensor-prox.c
+++ b/drivers/iio/light/hid-sensor-prox.c
@@ -9,6 +9,8 @@
 #include <linux/module.h>
 #include <linux/slab.h>
 #include <linux/hid-sensor-hub.h>
+#include <linux/sysfs.h>
+#include <linux/unaligned.h>
 #include <linux/iio/iio.h>
 #include <linux/iio/buffer.h>
 #include "../common/hid-sensors/hid-sensor-trigger.h"
@@ -44,6 +46,7 @@ struct prox_state {
 static const u32 prox_sensitivity_addresses[] = {
 	HID_USAGE_SENSOR_HUMAN_PRESENCE,
 	HID_USAGE_SENSOR_DATA_PRESENCE,
+	HID_USAGE_SENSOR_HUMAN_PROXIMITY,
 };
 
 #define PROX_CHANNEL(_is_proximity, _channel) \
@@ -67,6 +70,75 @@ static const struct iio_chan_spec prox_channels[] = {
 	PROX_CHANNEL(false, 0),
 };
 
+static bool prox_value_in_range(const struct hid_sensor_hub_attribute_info *attr,
+				s32 raw_val)
+{
+	if (attr->logical_minimum < 0)
+		return raw_val >= attr->logical_minimum &&
+		       raw_val <= attr->logical_maximum;
+
+	return (u32)raw_val >= (u32)attr->logical_minimum &&
+	       (u32)raw_val <= (u32)attr->logical_maximum;
+}
+
+static bool prox_nodataval(const struct hid_sensor_hub_attribute_info *attr,
+			   s32 *nodata)
+{
+	u64 max_unsigned;
+	s64 min_signed;
+
+	if (attr->size <= 0 || attr->size > 4)
+		return false;
+
+	if (attr->logical_minimum < 0) {
+		min_signed = -(1LL << (BYTES_TO_BITS(attr->size) - 1));
+		if (attr->logical_minimum > min_signed) {
+			*nodata = (s32)min_signed;
+			return true;
+		}
+		return false;
+	}
+
+	max_unsigned = GENMASK_ULL(BYTES_TO_BITS(attr->size) - 1, 0);
+	if ((u32)attr->logical_maximum < max_unsigned) {
+		*nodata = (s32)(u32)max_unsigned;
+		return true;
+	}
+
+	return false;
+}
+
+static ssize_t prox_read_nodataval(struct iio_dev *indio_dev,
+				   uintptr_t private,
+				   const struct iio_chan_spec *chan,
+				   char *buf)
+{
+	struct prox_state *prox_state = iio_priv(indio_dev);
+	const struct hid_sensor_hub_attribute_info *attr;
+	s32 nodata;
+
+	if (chan->scan_index >= prox_state->num_channels)
+		return -EINVAL;
+
+	attr = &prox_state->prox_attr[chan->scan_index];
+	if (!prox_nodataval(attr, &nodata))
+		return -ENODATA;
+
+	if (attr->logical_minimum < 0)
+		return sysfs_emit(buf, "%d\n", nodata);
+
+	return sysfs_emit(buf, "%u\n", (u32)nodata);
+}
+
+static const struct iio_chan_spec_ext_info prox_ext_info[] = {
+	{
+		.name = "nodataval",
+		.shared = IIO_SEPARATE,
+		.read = prox_read_nodataval,
+	},
+	{ }
+};
+
 /* Channel read_raw handler */
 static int prox_read_raw(struct iio_dev *indio_dev,
 			 struct iio_chan_spec const *chan,
@@ -74,9 +146,12 @@ static int prox_read_raw(struct iio_dev *indio_dev,
 {
 	struct prox_state *prox_state = iio_priv(indio_dev);
 	struct hid_sensor_hub_device *hsdev;
+	const struct hid_sensor_hub_attribute_info *attr;
 	int report_id;
 	u32 address;
 	int ret_type;
+	s32 raw_val;
+	s32 nodata;
 	s32 min;
 
 	*val = 0;
@@ -89,17 +164,23 @@ static int prox_read_raw(struct iio_dev *indio_dev,
 		address = prox_state->channel2usage[chan->scan_index];
 		report_id = prox_state->prox_attr[chan->scan_index].report_id;
 		hsdev = prox_state->common_attributes.hsdev;
-		min = prox_state->prox_attr[chan->scan_index].logical_minimum;
+		attr = &prox_state->prox_attr[chan->scan_index];
+		min = attr->logical_minimum;
 		hid_sensor_power_state(&prox_state->common_attributes, true);
-		*val = sensor_hub_input_attr_get_raw_value(hsdev,
-							   hsdev->usage,
-							   address,
-							   report_id,
-							   SENSOR_HUB_SYNC,
-							   min < 0);
-		if (prox_state->channel2usage[chan->scan_index] ==
-		    HID_USAGE_SENSOR_HUMAN_ATTENTION)
-			*val *= 100;
+		raw_val = sensor_hub_input_attr_get_raw_value(hsdev,
+							      hsdev->usage,
+							      address,
+							      report_id,
+							      SENSOR_HUB_SYNC,
+							      min < 0);
+		if (!prox_value_in_range(attr, raw_val) &&
+		    prox_nodataval(attr, &nodata)) {
+			*val = nodata;
+		} else {
+			*val = raw_val;
+			if (address == HID_USAGE_SENSOR_HUMAN_ATTENTION)
+				*val *= 100;
+		}
 		hid_sensor_power_state(&prox_state->common_attributes, false);
 		ret_type = IIO_VAL_INT;
 		break;
@@ -184,7 +265,10 @@ static int prox_capture_sample(struct hid_sensor_hub_device *hsdev,
 {
 	struct iio_dev *indio_dev = platform_get_drvdata(priv);
 	struct prox_state *prox_state = iio_priv(indio_dev);
+	const struct hid_sensor_hub_attribute_info *attr;
 	int multiplier = 1;
+	s32 raw_val;
+	s32 nodata;
 	int chan;
 
 	for (chan = 0; chan < prox_state->num_channels; chan++)
@@ -196,19 +280,32 @@ static int prox_capture_sample(struct hid_sensor_hub_device *hsdev,
 	if (usage_id == HID_USAGE_SENSOR_HUMAN_ATTENTION)
 		multiplier = 100;
 
+	attr = &prox_state->prox_attr[chan];
 	switch (raw_len) {
 	case 1:
-		prox_state->human_presence[chan] = *(u8 *)raw_data * multiplier;
-		return 0;
+		raw_val = attr->logical_minimum < 0 ?
+			  *(s8 *)raw_data : *(u8 *)raw_data;
+		break;
 	case 2:
-		prox_state->human_presence[chan] = *(u16 *)raw_data * multiplier;
-		return 0;
+		raw_val = attr->logical_minimum < 0 ?
+			  (s16)get_unaligned_le16(raw_data) :
+			  (u16)get_unaligned_le16(raw_data);
+		break;
 	case 4:
-		prox_state->human_presence[chan] = *(u32 *)raw_data * multiplier;
+		raw_val = (s32)get_unaligned_le32(raw_data);
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	if (!prox_value_in_range(attr, raw_val) &&
+	    prox_nodataval(attr, &nodata)) {
+		prox_state->human_presence[chan] = nodata;
 		return 0;
 	}
 
-	return -EINVAL;
+	prox_state->human_presence[chan] = raw_val * multiplier;
+	return 0;
 }
 
 /* Parse report which is specific to an usage id*/
@@ -235,8 +332,16 @@ static int prox_parse_report(struct platform_device *pdev,
 		st->scan_mask[0] |= BIT(index);
 		channels[index] = prox_channels[i];
 		channels[index].scan_index = index;
+		if (channels[index].type == IIO_PROXIMITY) {
+			s32 nodata;
+
+			if (prox_nodataval(&st->prox_attr[index], &nodata))
+				channels[index].ext_info = prox_ext_info;
+		}
 		channels[index].scan_type = (struct iio_scan_type) {
-			.format = 's',
+			.format = st->prox_attr[index].logical_minimum < 0 ?
+				  IIO_SCAN_FORMAT_SIGNED_INT :
+				  IIO_SCAN_FORMAT_UNSIGNED_INT,
 			.realbits = BYTES_TO_BITS(st->prox_attr[index].size),
 			.storagebits = BITS_PER_TYPE(u32),
 		};
-- 
2.56.1

