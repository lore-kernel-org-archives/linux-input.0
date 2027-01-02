Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.34.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798922137;
	b=xAFoXTGtlBhIB6yGgeG7BzutecaFtrKUJbmFMM0rn25hqvZgfqBaYkmm6rv9WJrJRBOL
	 79mooIiFYAJcggjneDdpY24FpBz3hKAG2i4wKklP9pm80c8HCPPNNxUGK/rYHMYImd7GN
	 683vv6+r8AGlpD0SOhZjYAP0Xp+tl7DTaPOZMPaThpYJdf3WqC4OlaZ9OpnNe3ZacyxAg
	 pLbK318vPQk4hC0Y+K3Xbgnu/SwdhV59106F67da3LoqPdZCocd3dYeII66de+H5mgyxS
	 5rpucvsNlKqxg4bKwLydFGTJumSCiYxvdtyWg+D4TWNlIsSeNq82GFoRGLn3HcdQR+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798922137;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=q2wpu3UWxW9ghue44AyCXghvExKCorPLpQBpuzibFsM=;
	b=Xh8j+2TAljtHP5RJHLJ4Z3BolW+juJenEmyZ4bsxaZ3uyA6QYivw7PA+BWN09Godc3kk
	 O+x6HZHGEMzDu3R0U3Rx6ThM3PVmbz5UWb8VFXE2Z3Xb81TZNCXmDn3020o3+oyzV7RxV
	 QxGQU+WsbPWmepewLtWdaB/ODPn5kIfAE4rpt8rEJgk5lyRzW87QElRQa0LjGKkne9H4K
	 UHtVnAOzFX0ppwQB4ZyWXvLXUJ+/POezxuqH+iv71RX+2p08tFQK8GibgftrckTqFTj2m
	 QxGBpRinmfqBUvT70ssvef85NOU8yOrx43wy8EzdhaIhgh6xAnOMF7m+Y5BBG4LKkRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=46.105.34.195
Received: from 11.mo584.mail-out.ovh.net (11.mo584.mail-out.ovh.net [46.105.34.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81185606A69D
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 20:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81185606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director7.ghost.mail-out.ovh.net (unknown [10.110.54.112])
	by mo584.mail-out.ovh.net (Postfix) with ESMTP id 4k1srJ37xmz88rQ
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 20:35:28 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-6qr2b (unknown [10.109.254.51])
	by director7.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 42F42C00FA;
	Sat,  2 Jan 2027 20:35:28 +0000 (UTC)
Received: from axos-project.com ([37.59.142.103])
	by ghost-submission-5ff4cb4fd7-6qr2b with ESMTPSA
	id k/erIY5fOWsgIwgAMpkrLg:T5
	(envelope-from <ardox@axos-project.com>); Sat, 02 Jan 2027 20:35:28 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-103G005e02b2cd4-d6ef-4911-92d6-0f731b1d0ec5,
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
Subject: [PATCH v5 4/8] iio: light: hid-sensor-prox: Fix sample signedness, alignment, and sensitivity usage
Date: Sat,  2 Jan 2027 21:35:40 +0100
Message-ID: <20270102203544.8354-5-ardox@axos-project.com>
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
x-ovh-tracer-id: 6886003830889507562
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTE+h53HAFchd2jz1R6PHUHHWTYkSIBirp6jITZ1RkcS7kuAGA9swryOiZ3OGd7zLlLpIrIK5Sdk9sqzdawlBflKalxP7eaANXsv7vPra6mX83lbP1l1AmuoH3QI38kW4pvboV0Rk4nJ/wXCn4oEYCegnMJxa6M8DgUYMpwrHL6nZuigk+oP5gb09OPQGAU+b6M3m0IrI28GkZuaTf6K62KgDgJ+Oa/CQVROru0D7E4X0DY+tinUwl3r1I8fCF1PM16Kydq2rDLYVIijHnABhylprgvN4bErtkkl/zKxCyBzBFexjiBFuZxpkod+XeWrzreW9C6YdzUx61qsmvLN8U2dPHhCflP00yhx+mJVhZhugEEaykI0uCkiO4pIHuqTIIX/8Z9AQExxWtZ/0jUgzqnTTVg9lazHm5F+xKz87UAyN1sB8fULAwhZD0ydHghy6lyUBnw7jbJciQni8IusY9zGzbKVDJzALOvh6wwS06K+jZFEHI73ebLCavBpIYWNzQhGanjHgtLJdhg4ssfNoO3Y+pHKyhvxlg2RsmElbvHy5bCvsx+DoQa32K+94sA4MMn1BOw/8ziBmolxE5AeB7AWk33ZYJeO64jy3jncqIPOMmmh1SFdmKVMdU0daG3gMJGD7V8Y8kJiqpQNpdN7Wdg8sIyGwNyE9YoPwVkP7h/iEQ
DKIM-Signature: a=rsa-sha256; bh=q2wpu3UWxW9ghue44AyCXghvExKCorPLpQBpuzibFsM=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798922128; v=1;
 b=pxkU82KMK5PZZ0GyIzg7j/outPL8+2sP/DVmXOT22Wsu49l1ei1ZE7KJ0dlGGGEhQ1CWh4LQ
 JaqZw8Prd30TftIoFRW3Y8qUR7Gp+VNCHZQxI3pV0JhP8nmLk80Y/H+Ra/MVQCNu8GgpaLvHH4u
 LHP7iNTAEDGvbRiVBD5M6hQMRUW6UbyiTG7TaiOXVkUJ/JN5RaOrafsJFKIAoHCMijCfCgu1F9Q
 AC5Mi5arRSaGV2jy4UKQ/ctnudBFNMI8lea7tQhoZEKcmi+zghLV+PTQPVwDe6heQtHAptNpDnW
 OKkwFBIRZtrASZLPqOlHFvDgOphdm8CJXCVzzHjFm5QrA==

HID proximity and attention attributes may declare either signed or
unsigned logical ranges and are delivered at arbitrary byte offsets in
raw HID input reports. Currently, hid-sensor-prox dereferences raw_data
directly as unsigned u16/u32, hardcodes scan_type.format to signed 's',
risks signed overflow when scaling 4-byte attention readings by 100, and
formats 4-byte unsigned proximity values as signed 32-bit integers.

Decode 1-, 2-, and 4-byte samples using get_unaligned_le*() and the
attribute's signedness, set scan_type.format to SIGNED_INT or
UNSIGNED_INT accordingly, use unsigned multiplication for attention
scaling, return IIO_VAL_INT_64 for 4-byte unsigned proximity reads, and
include HID_USAGE_SENSOR_HUMAN_PROXIMITY in prox_sensitivity_addresses.

Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
---
 drivers/iio/light/hid-sensor-prox.c | 63 +++++++++++++++++++----------
 1 file changed, 42 insertions(+), 21 deletions(-)

diff --git a/drivers/iio/light/hid-sensor-prox.c b/drivers/iio/light/hid-sensor-prox.c
index 63fd3eff1..8fbf5564b 100644
--- a/drivers/iio/light/hid-sensor-prox.c
+++ b/drivers/iio/light/hid-sensor-prox.c
@@ -9,6 +9,7 @@
 #include <linux/module.h>
 #include <linux/slab.h>
 #include <linux/hid-sensor-hub.h>
+#include <linux/unaligned.h>
 #include <linux/iio/iio.h>
 #include <linux/iio/buffer.h>
 #include "../common/hid-sensors/hid-sensor-trigger.h"
@@ -44,6 +45,7 @@ struct prox_state {
 static const u32 prox_sensitivity_addresses[] = {
 	HID_USAGE_SENSOR_HUMAN_PRESENCE,
 	HID_USAGE_SENSOR_DATA_PRESENCE,
+	HID_USAGE_SENSOR_HUMAN_PROXIMITY,
 };
 
 #define PROX_CHANNEL(_is_proximity, _channel) \
@@ -74,9 +76,11 @@ static int prox_read_raw(struct iio_dev *indio_dev,
 {
 	struct prox_state *prox_state = iio_priv(indio_dev);
 	struct hid_sensor_hub_device *hsdev;
+	const struct hid_sensor_hub_attribute_info *attr;
 	int report_id;
 	u32 address;
 	int ret_type;
+	s32 raw_val;
 	s32 min;
 
 	*val = 0;
@@ -87,21 +91,27 @@ static int prox_read_raw(struct iio_dev *indio_dev,
 		if (chan->scan_index >= prox_state->num_channels)
 			return -EINVAL;
 		address = prox_state->channel2usage[chan->scan_index];
-		report_id = prox_state->prox_attr[chan->scan_index].report_id;
+		attr = &prox_state->prox_attr[chan->scan_index];
+		report_id = attr->report_id;
 		hsdev = prox_state->common_attributes.hsdev;
-		min = prox_state->prox_attr[chan->scan_index].logical_minimum;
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
+		if (address == HID_USAGE_SENSOR_HUMAN_ATTENTION)
+			raw_val = (s32)((u32)raw_val * 100U);
 		hid_sensor_power_state(&prox_state->common_attributes, false);
-		ret_type = IIO_VAL_INT;
+		*val = raw_val;
+		if (attr->size == 4 && min >= 0 && chan->type == IIO_PROXIMITY) {
+			*val2 = 0;
+			ret_type = IIO_VAL_INT_64;
+		} else {
+			ret_type = IIO_VAL_INT;
+		}
 		break;
 	case IIO_CHAN_INFO_SCALE:
 		if (chan->scan_index >= prox_state->num_channels)
@@ -184,7 +194,9 @@ static int prox_capture_sample(struct hid_sensor_hub_device *hsdev,
 {
 	struct iio_dev *indio_dev = platform_get_drvdata(priv);
 	struct prox_state *prox_state = iio_priv(indio_dev);
-	int multiplier = 1;
+	const struct hid_sensor_hub_attribute_info *attr;
+	u32 multiplier = 1;
+	s32 raw_val;
 	int chan;
 
 	for (chan = 0; chan < prox_state->num_channels; chan++)
@@ -196,19 +208,26 @@ static int prox_capture_sample(struct hid_sensor_hub_device *hsdev,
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
-		return 0;
+		raw_val = (s32)get_unaligned_le32(raw_data);
+		break;
+	default:
+		return -EINVAL;
 	}
 
-	return -EINVAL;
+	prox_state->human_presence[chan] = (u32)raw_val * multiplier;
+	return 0;
 }
 
 /* Parse report which is specific to an usage id*/
@@ -236,7 +255,9 @@ static int prox_parse_report(struct platform_device *pdev,
 		channels[index] = prox_channels[i];
 		channels[index].scan_index = index;
 		channels[index].scan_type = (struct iio_scan_type) {
-			.format = 's',
+			.format = st->prox_attr[index].logical_minimum < 0 ?
+				  IIO_SCAN_FORMAT_SIGNED_INT :
+				  IIO_SCAN_FORMAT_UNSIGNED_INT,
 			.realbits = BYTES_TO_BITS(st->prox_attr[index].size),
 			.storagebits = BITS_PER_TYPE(u32),
 		};
-- 
2.98.0

