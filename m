Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=87.98.162.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637920;
	b=cxo1TIyx9vzsuqTCnKYAGGo+MiI3rSTDOyit7oa0th5d16J5gb+smYWk2wLhJhNuDCCa
	 dJkjIcsaMxYVvICzOxhDkW5dx8mg9+n1DU4AdQw1SwX3xbyBK0M6VKSfvbSP8McXnRG0e
	 43n/20nsEyaULcSv5MChPNeHARgYfythLXKAzxzPNP5IS94fo39tb49nQn1pmGB+8b9mP
	 Nxb8Ze0eX4rnKzAtSnOgZgHcqpBqXRFG/uh7CEOu4ZgwqddazFknwc3vn2RDj4Wy+Pe13
	 JHji2r8ta/YQCqJp50q5WCGiHf+HVzvcjz+Mzgdq4eZOnv1Hzr8zrZX3VhpFwAvK/Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637920;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=naQd9wIGcVE//iJ+XQRjFyBy+sYgUFNIfMAhxFlVmN0=;
	b=zXJLAfjW31UrKEA/Ag9aS9vJc8QrClP/1SvuVkB7Bl+FKqFPGqmsp1d9DePKwwMGvyfF
	 QS8Zg68JE+gzlPY6L+OxGard6qcrxY4xXFaNEzJW2sNmgyZomwvyeIKxugWYflKqyrBqh
	 RgPBaUvAV7bD1gL6oJ3nUIajaCeuEo3HKnwCjTcXpA1e9oeoHYQFxDHS/BjhSdcVJwKwv
	 /7Pb4x6C/8GqEaTurVUBL8nuarxMpj/OkD9XCgzJ7iQZkJytSmoq0SJruuwXj9Tw79c0W
	 X8I1OXM/cICsklACJhd5QaQnk34u72iEuvKLHDfea9SMaR50vUGpeHexAROvrZAvT3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=87.98.162.229
Received: from 12.mo550.mail-out.ovh.net (12.mo550.mail-out.ovh.net [87.98.162.229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3859A606A686
	for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 13:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3859A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director11.ghost.mail-out.ovh.net (unknown [10.110.43.142])
	by mo550.mail-out.ovh.net (Postfix) with ESMTP id 4jzrkc1LZ0z5xJ3
	for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 13:38:32 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-c7prl (unknown [10.110.168.82])
	by director11.ghost.mail-out.ovh.net (Postfix) with ESMTPS id CFAE0C2A01;
	Wed, 30 Dec 2026 13:38:31 +0000 (UTC)
Received: from axos-project.com ([37.59.142.109])
	by ghost-submission-5ff4cb4fd7-c7prl with ESMTPSA
	id rOGrCFYJNWswEgMAryvmLw:T4
	(envelope-from <ardox@axos-project.com>); Wed, 30 Dec 2026 13:38:31 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-109S003db78c9d2-ff2c-46cc-a7e3-8a775b41a551,
                    E03DE417A2298C30D69F14E6336AC09E6FAAE612) smtp.auth=ardox@axos-project.com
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
Subject: [PATCH v3 3/4] iio: light: hid-sensor-prox: Validate logical bounds and handle signedness
Date: Wed, 30 Dec 2026 14:38:39 +0100
Message-ID: <20261230133840.35156-4-ardox@axos-project.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230133840.35156-1-ardox@axos-project.com>
References: <20261230133840.35156-1-ardox@axos-project.com>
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
x-ovh-tracer-id: 673288148100508394
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGswId2RauQOdqz9HNgpTmqTLRVtUaRzxCehlBhxX65VITMcA0f97l8tXCqZ4KAph4ymY8/ZPV6Te1V3qLiemNfKYV9XFOnKDsIDj13Sy/KweLycFSDtBePljET8k8zi4w4KFEHg+0CNJHaRRt9yi8UZbIchtl8BcV1JjzHNhAqyVJhUrDwjIBzdILfL5lDqhFdN5GTd8OseA92o23cgPprV4NDe0rSCNoR4aW+VLPsUpZ6pIqgpvjKucy9piLqu6Usjn4CDFrYA/mX6GCIihwmKlwy3zuaFmgM+X32V3BWuMd7pO7z8+puxrLfcEBixDWpWgcP4CNSEyJ4WxKgTiufXsGjtET/mzCmyMoLjbAQiwf30c+VTU+OmSvDD1FAiMORn3/bsJz8W3RC9GQj1hSc22uFdkmLWqXGn+yuGBfuUjmbOStO3A5TfOEk58JZVgpz8rJyyrv3opHXdadzugotwR9RKvCUs/SYzEGv39dADsP5QUCI2YGkdz+fPllYN0kXyFJ8Xhgw1sDt3LdSpB6s8DXfq7oQjzbeX6ZTBXAuBaDP9VqyhCcW+E2jiWxR5YG3go/f9OnPYuBCWAatDSurL6kCCR1YLHhfj66/3uTkERQ7bvko0ztEciPVSJixUpRJTQTl4UaBergmA7abirJgCvw3X9xRCfMOEAch/YqnEA
DKIM-Signature: a=rsa-sha256; bh=naQd9wIGcVE//iJ+XQRjFyBy+sYgUFNIfMAhxFlVmN0=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798637912; v=1;
 b=KxzFcj2eeX5i0omtO4q+4ZRa2baYMCJ0xYSQ1+TqmRLINo/iuqFAKBO1hmsWGp/TBeVJFgJF
 /+W4nz5o4YJw6tYToXG3Qvgt6Jfc171nKd6tibLWWwyQRddxxRj2sFk0hSk9tjKrlZbmSuzlb12
 0cchF+c46AyDOjgIK3FvW/Rf/ee3azMGbQyj/qh0PjYiqYP5DQdgyZ3chpmJbwQZ4pRfY8hi4xI
 nG2DAtJeAiqIbsaICE15iZH5SmR+hEzLB8pMBHYGpBPZwuYaX3IW5HwPKGFa94XugrhIQpqfW6c
 kCJRDUnFGgX0BCzDh1tSmbs7Vr7D8zPxEzlhpp5b6rQ6w==

Proximity and human presence sensors can report out-of-range NullState
sentinels (such as 0xFF/0xFFFF) when no target is detected or the sensor
is uninitialized, and may declare either signed or unsigned logical
ranges.

Validate raw readings against [logical_minimum..logical_maximum] in both
prox_read_raw() and prox_capture_sample(), clamping NullState sentinels
to logical_maximum for HID_USAGE_SENSOR_HUMAN_PROXIMITY and 0 for
HID_USAGE_SENSOR_HUMAN_PRESENCE and HID_USAGE_SENSOR_HUMAN_ATTENTION in
IIO read_raw and buffered samples. Respect attribute signedness and
alignment using get_unaligned_le*(), set the IIO scan_type format
accordingly, and add HID_USAGE_SENSOR_HUMAN_PROXIMITY to
prox_sensitivity_addresses.

Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
---
 drivers/iio/light/hid-sensor-prox.c | 75 ++++++++++++++++++++++-------
 1 file changed, 58 insertions(+), 17 deletions(-)

diff --git a/drivers/iio/light/hid-sensor-prox.c b/drivers/iio/light/hid-sensor-prox.c
index 63fd3eff1..2a756cff4 100644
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
@@ -67,6 +69,26 @@ static const struct iio_chan_spec prox_channels[] = {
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
+static s32 prox_null_value(const struct hid_sensor_hub_attribute_info *attr,
+			   u32 usage_id)
+{
+	if (usage_id == HID_USAGE_SENSOR_HUMAN_PROXIMITY)
+		return attr->logical_maximum;
+
+	return 0;
+}
+
 /* Channel read_raw handler */
 static int prox_read_raw(struct iio_dev *indio_dev,
 			 struct iio_chan_spec const *chan,
@@ -74,9 +96,11 @@ static int prox_read_raw(struct iio_dev *indio_dev,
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
@@ -89,16 +113,19 @@ static int prox_read_raw(struct iio_dev *indio_dev,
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
+		raw_val = sensor_hub_input_attr_get_raw_value(hsdev,
+							      hsdev->usage,
+							      address,
+							      report_id,
+							      SENSOR_HUB_SYNC,
+							      min < 0);
+		if (!prox_value_in_range(attr, raw_val))
+			raw_val = prox_null_value(attr, address);
+		*val = raw_val;
+		if (address == HID_USAGE_SENSOR_HUMAN_ATTENTION)
 			*val *= 100;
 		hid_sensor_power_state(&prox_state->common_attributes, false);
 		ret_type = IIO_VAL_INT;
@@ -184,7 +211,9 @@ static int prox_capture_sample(struct hid_sensor_hub_device *hsdev,
 {
 	struct iio_dev *indio_dev = platform_get_drvdata(priv);
 	struct prox_state *prox_state = iio_priv(indio_dev);
+	const struct hid_sensor_hub_attribute_info *attr;
 	int multiplier = 1;
+	s32 raw_val;
 	int chan;
 
 	for (chan = 0; chan < prox_state->num_channels; chan++)
@@ -196,19 +225,29 @@ static int prox_capture_sample(struct hid_sensor_hub_device *hsdev,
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
+		raw_val = prox_null_value(attr, usage_id);
+
+	prox_state->human_presence[chan] = raw_val * multiplier;
+	return 0;
 }
 
 /* Parse report which is specific to an usage id*/
@@ -236,7 +275,9 @@ static int prox_parse_report(struct platform_device *pdev,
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

