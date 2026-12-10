Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.33.45.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928579;
	b=NdbKEIv8c3W3kdhQmbRxaZSOqfJ2jBUs0KELHfriRZj76Hm0luxgHxOj6KuGennGABDb
	 0SEO5ScwEhotg8ypRmT4Sfvp5e6iWdpktKVMVD6jF56neE6HLFs1qnixOalPhT/9NaouA
	 qNDEAY7mryY5M3IkCsyhZ6g1OH2+9HyEty9TOjja25VktaW6cinIWDcJfC0MLkCFnLB06
	 yi3dlMq1zPV47BoPbPE7Uyl1M0NSbLxY5nrs5rZbCudcQ++OQP5mKqMV3jmpn6kUql9Qb
	 XUmHq/2MZ+VENuaRqQfREcQXx4nXGmjEw+MdR3plXqafj7ZkKMsNVRLkN3EPwsvVKIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928579;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=LfvyVPfop1P1T4N87DtZt8h/Q/QNjATByM3dNrxJvDE=;
	b=IzjymGgtf8yoFonS1rFxFvaKmQ4zlvU+BCDgM7gYeREE60Xkl1sVt2EFI3LhXmTbMvUP
	 syuaIHzHOj37xeQMI5d4AAf7P+KnJMYn7/WCx4T52sh4JDXkfWqkhg12gLnSSTofjsYLL
	 GQoomWJNURJKjAIk6Yv9XudN2i//7a/pLJTc6dRkET0MOOjhXxprIfOQgZkHodz7BQ9+U
	 D7NPMA6MknrwAvGiCcEKW34jQY3MrWl0aKf9CPNHdZ+oD0o0b2SjMAWQDVty9Ka0GL8Yw
	 /iTxfEKPjsXD73BYhNXTM22xfE/Uv3Jqk0Ml6KTEJ+ud6Hti4Lh7iKT3PHWKK9+UQtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=178.33.45.10
Received: from 18.mo583.mail-out.ovh.net (18.mo583.mail-out.ovh.net [178.33.45.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8575C606A6A0
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8575C606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director4.ghost.mail-out.ovh.net (unknown [10.110.54.35])
	by mo583.mail-out.ovh.net (Postfix) with ESMTP id 4jlhZg3tnjz69XH
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:49:31 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-6sgp6 (unknown [10.111.174.226])
	by director4.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 0614DC237A;
	Thu, 10 Dec 2026 18:49:30 +0000 (UTC)
Received: from axos-project.com ([37.59.142.110])
	by ghost-submission-7ccd8bbbb6-6sgp6 with ESMTPSA
	id jY4vFjj0Gmv4QS8A3IVX6Q:T4
	(envelope-from <ardox@axos-project.com>); Thu, 10 Dec 2026 18:49:30 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-110S004b34f2c1f-5d62-4de4-bf9b-a932f715f8a0,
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
Subject: [PATCH v2 3/4] iio: light: hid-sensor-prox: Validate logical bounds and handle signedness
Date: Thu, 10 Dec 2026 19:49:09 +0100
Message-ID: <20261210184910.14167-4-ardox@axos-project.com>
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
x-ovh-tracer-id: 17598659971672107754
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGSmClWVEqQOWO9iJYF5NT18K1ki9lzoCC/7dG6aPp+EdKvmFRCayRb/ypCqNmpM+VIuNXEJ/kZ23P5Odh0oe0+eo7VGfnpcyAFz4EydA+7lI5zUzws93aLzQg/NkS9EtOVAedvUyqA7oatp3CUWmO4YKwQ7g5SChel/TggJi+SyZBrx6+V8RbGyyO7NjnTsjKnAKvmDEvvyyQDC1mauQMrGNgM3E3eHJaRlODY1oTLH9H63pVMKDbE5LK+ECBm0OiJI/PkM0gmtu7RdqzP0Zvdj0PDoOuwR9vHk63OSIvq1V3HlB85XwHConLgBLeYjxovOQ55adTtsWkqZGn5RJdTewBS7yg0eIQrejjH/O1wvN+sL+mFD0Nkd9Rh3hchudOhuzj3Z9N6Hc5HlS7i28CoWTmIHH+VpeY9aU4DdmjL350Y0tXbV4oZDvMdoFByN2UKC93363Dm9xYWK0/kjejvTGTk1Nthe1kdFvgIJfmvR/aP/9GFmZV2VY7BA1aL7OvdvUWxRzecHVL8J33aX9jcAnMP/SqhX81p21OKi8Ft+qrb0SGQEFegp8t+VNeWIWOuJ0yROAqpdLx0jciLqm57BV/z5BP8M2wTa+qiqBu6iVf90TQLu/oY4mcd0bS6SGTskV5RkhMI/lkj6m1Q95ZYTd1YrFAtNmdyiJ7UXWScRA
DKIM-Signature: a=rsa-sha256; bh=LfvyVPfop1P1T4N87DtZt8h/Q/QNjATByM3dNrxJvDE=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1796928571; v=1;
 b=pANgXXij9/s/63NjkV/X074ddL3MV7uUcaK+M10HiFcHl87VCTkdiPHKSIAirJNliXxSmqEG
 3K8/hwsncZ5ppFH8i9H1zObCQOomo9oJTa57WIa1mQsxl1t1tQk85ALO+aoto+GNZ9aA3txkKtB
 FuuaRTLr+0n+39NLLWSiVmaYGHeaAtAbiWqtaFWyAeCzorUel0UNq5iSgykXMMlCZhzSjWEVxUu
 SxiKTBf2nNTbd6R7vspdIGSP5gZnzwZrAoAcn4b2OiE1FzmeMWHwvwg4LCIoXZ0jBUfATFBXbzK
 Bsyi4YnckcUIfcc4ONgiArtXsW9WcUVdUwXm9J2dkxueg==

Proximity and human presence sensors can report out-of-range NullState
sentinels (such as 0xFF/0xFFFF) when no target is detected or the sensor
is uninitialized, and may declare either signed or unsigned logical
ranges.

Validate raw readings against [logical_minimum..logical_maximum] in both
prox_read_raw() and prox_capture_sample(), reporting 0 to IIO read_raw
and buffered samples when an out-of-range NullState sentinel is
encountered. Respect attribute signedness and alignment using
get_unaligned_le*(), set the IIO scan_type format accordingly, and add
HID_USAGE_SENSOR_HUMAN_PROXIMITY to prox_sensitivity_addresses.

Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
---
 drivers/iio/light/hid-sensor-prox.c | 63 +++++++++++++++++++++--------
 1 file changed, 47 insertions(+), 16 deletions(-)

diff --git a/drivers/iio/light/hid-sensor-prox.c b/drivers/iio/light/hid-sensor-prox.c
index 63fd3eff1..5b7af46f5 100644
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
@@ -67,6 +69,17 @@ static const struct iio_chan_spec prox_channels[] = {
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
 /* Channel read_raw handler */
 static int prox_read_raw(struct iio_dev *indio_dev,
 			 struct iio_chan_spec const *chan,
@@ -77,6 +90,7 @@ static int prox_read_raw(struct iio_dev *indio_dev,
 	int report_id;
 	u32 address;
 	int ret_type;
+	s32 raw_val;
 	s32 min;
 
 	*val = 0;
@@ -91,14 +105,17 @@ static int prox_read_raw(struct iio_dev *indio_dev,
 		hsdev = prox_state->common_attributes.hsdev;
 		min = prox_state->prox_attr[chan->scan_index].logical_minimum;
 		hid_sensor_power_state(&prox_state->common_attributes, true);
-		*val = sensor_hub_input_attr_get_raw_value(hsdev,
-							   hsdev->usage,
-							   address,
-							   report_id,
-							   SENSOR_HUB_SYNC,
-							   min < 0);
-		if (prox_state->channel2usage[chan->scan_index] ==
-		    HID_USAGE_SENSOR_HUMAN_ATTENTION)
+		raw_val = sensor_hub_input_attr_get_raw_value(hsdev,
+							      hsdev->usage,
+							      address,
+							      report_id,
+							      SENSOR_HUB_SYNC,
+							      min < 0);
+		if (!prox_value_in_range(&prox_state->prox_attr[chan->scan_index],
+					 raw_val))
+			raw_val = 0;
+		*val = raw_val;
+		if (address == HID_USAGE_SENSOR_HUMAN_ATTENTION)
 			*val *= 100;
 		hid_sensor_power_state(&prox_state->common_attributes, false);
 		ret_type = IIO_VAL_INT;
@@ -184,7 +201,9 @@ static int prox_capture_sample(struct hid_sensor_hub_device *hsdev,
 {
 	struct iio_dev *indio_dev = platform_get_drvdata(priv);
 	struct prox_state *prox_state = iio_priv(indio_dev);
+	const struct hid_sensor_hub_attribute_info *attr;
 	int multiplier = 1;
+	s32 raw_val;
 	int chan;
 
 	for (chan = 0; chan < prox_state->num_channels; chan++)
@@ -196,19 +215,29 @@ static int prox_capture_sample(struct hid_sensor_hub_device *hsdev,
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
+	if (!prox_value_in_range(attr, raw_val))
+		raw_val = 0;
+
+	prox_state->human_presence[chan] = raw_val * multiplier;
+	return 0;
 }
 
 /* Parse report which is specific to an usage id*/
@@ -236,7 +265,9 @@ static int prox_parse_report(struct platform_device *pdev,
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
2.56.1

