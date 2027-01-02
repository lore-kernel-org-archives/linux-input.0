Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.59.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798922137;
	b=vFLjnVu+Aawz4oQmz/WR2fwOA/VeClNdKCHEQGUT0kfzD9fMqj7CUAWOQmqPmcsxuc/i
	 p209gQ3QX7vM0QIuAxnuKWimSxwG5YkL224JUAeQjmYVR8Hnhnuh0Ge6/SiV8CbYuyVXD
	 kdqQBNMD8ovnuIvmoBtv6AlzlmPoF71wmBqIVivxcHTJag7sqCnPWF5n3TA3NqW6HwClJ
	 JT/P5XJNfNl54DMx962DHXuTsaeFqNLGr7h3vpQUkhKZker0roxOBROoVEHkS49soFrl/
	 kKP9/zb3kRruEtT/G5785U9a613SuYAxam/QT36hxxgo8o3/o+SWcPdBLhPP6GwIUEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798922137;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=F18FuRx6jeNHhWb+R30tIsJu9P++WdMuoUlU/Nc14ek=;
	b=3L/7ifxELl5p5BKZjP6ms7YJe5IJXmGagkSzXT0S5NtD92n0/tmbs+iFIKdFmfo03lqa
	 6Xa9zfyAlWYYmbKvGioMY+K8cCqS2s7Brje/9/ghvSW0WIdq9DXb4sojNThhqOTC+PLu8
	 7D9KJ/FuhepN0LO7HimP6N/9gHbwNlPR8TedkO90GL4xPUMHXf0V3VOtk1IJZVMgBpgap
	 QZX+6NZBNb6Y4n/VPV6m6kwF+v1E6vDZl6zx0u/ggoBRi6T1hBaUFapm9qRzporRNXCKS
	 vWvf9rGyyU7OYraDhyD7oppX9x4jVa1r3nuDISGDYTD3MlTxigx94mTeu/NAhczdHhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=46.105.59.63
Received: from 4.mo575.mail-out.ovh.net (4.mo575.mail-out.ovh.net [46.105.59.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F827606A6B0
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 20:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F827606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director7.ghost.mail-out.ovh.net (unknown [10.110.54.112])
	by mo575.mail-out.ovh.net (Postfix) with ESMTP id 4k1srK3tYfz5wjd
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 20:35:29 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-6qr2b (unknown [10.109.254.51])
	by director7.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 51C3EC00DF;
	Sat,  2 Jan 2027 20:35:29 +0000 (UTC)
Received: from axos-project.com ([37.59.142.103])
	by ghost-submission-5ff4cb4fd7-6qr2b with ESMTPSA
	id k/erIY5fOWsgIwgAMpkrLg:T8
	(envelope-from <ardox@axos-project.com>); Sat, 02 Jan 2027 20:35:29 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-103G005e81559b6-e6e7-49f3-917e-058f70f895c8,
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
Subject: [PATCH v5 7/8] iio: light: hid-sensor-prox: Expose NullState sentinels via IIO_CHAN_INFO_NODATAVAL
Date: Sat,  2 Jan 2027 21:35:43 +0100
Message-ID: <20270102203544.8354-8-ardox@axos-project.com>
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
x-ovh-tracer-id: 6886285309085346538
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTE+h53HAFchd2jz1R6PHUHHWTYkSIBirp6jITZ1RkcS7kuAGA9swryOiZ3OGd7zLlLpIrIK5Sdk9sqzdawlBflKalxP7eaANXsv7vPra6mX83lbP1l1AmuoH3QI38kW4pvboV0Rk4nJ/wXCn4oEYCegnMJxa6M8DgUYMpwrHL6nZuigk+oP5gb09OPQGAU+b6M3m0IrI28GkZuaTf6K62KgDgJ+Oa/CQVROru0D7E4X0DY+tinUwl3r1I8fCF1PM16Kydq2rDLYVIijHnABhylprgvN4bErtkkl/zKxCyBzBFexjiBFuZxpkod+XeWrzreW9C6YdzUx61qsmvLN8U2dCDCbsMSgGEZQnSmTzW5cYJXhKpOOOeJAVcY5WI5mSAebopk1pANVwT5649jOUcSNFVnZyIb/TuNMwYvVRVRRJz383Gku+49pH1cJCh0SgUWXDLYFAJKG4JYEBWRJcvbp+Dp5yETA99EVayIBv+rSv8BZt37U7dtdsz77WRX3wZl6mTukhrbSslLJ5CqGhRs8/jMS3YINMF2+NcwAKGb1mqxus7MvvyVynqFGCMJME9ZwlgdJQFXOKophBW+iUo+HZ0TmL4BdRlEwl4jacIPT807zqt/AgC5ifTxRq3hB2gFEp5/1IJzNZ6H7x7MnyEFYiEGnxotzGh+c8wB6WTYcCQ
DKIM-Signature: a=rsa-sha256; bh=F18FuRx6jeNHhWb+R30tIsJu9P++WdMuoUlU/Nc14ek=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798922129; v=1;
 b=H4M+B+WjMqaVHdQX7WHuaCaDeWATBHw/sFXy4VuCcGDnAHGZhNi37tO5LkL64SmXgkYfft0r
 ZCmfyqW2u4ptFjwV+s8Mw92AjDWR0Cg0GcVmZCNyFc8ZZy1VN5tx4MmhaIE4Y9MX2Cj5Bi82ACl
 RZKOR1SFyn1qipp/QGslUQ6f6AOKQjNzjWGSnYwf6YWjDqG0o7YHUBjjjVjvOAA1WY48OMOH0SE
 TTW3H5z0pt9ZkujCEZTyPYIfOI6hNLfZ4SlaNSw7JGrdA9NHgYjyhlTaoudQCBXhC6nqicw/fuJ
 QnIdlNrIfD6sDZoy6Q2gvhc3Lp0SYzY9orS494Gqd69qQ==

Proximity and human presence HID sensors can report out-of-range
NullState sentinels (such as 0xFF or 0xFFFF) when no target is detected
or the sensor is uninitialized.

Normalize out-of-range readings on proximity channels to a deterministic
per-channel sentinel outside the declared logical range in both
prox_read_raw() and prox_capture_sample(), and advertise that sentinel
via IIO_CHAN_INFO_NODATAVAL whenever the channel's logical range is
narrower than the underlying sensor field width.

Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
---
 drivers/iio/light/hid-sensor-prox.c | 97 ++++++++++++++++++++++++++++-
 1 file changed, 96 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/light/hid-sensor-prox.c b/drivers/iio/light/hid-sensor-prox.c
index 8fbf5564b..74d179d22 100644
--- a/drivers/iio/light/hid-sensor-prox.c
+++ b/drivers/iio/light/hid-sensor-prox.c
@@ -69,6 +69,66 @@ static const struct iio_chan_spec prox_channels[] = {
 	PROX_CHANNEL(false, 0),
 };
 
+static bool prox_has_logical_range(const struct hid_sensor_hub_attribute_info *attr)
+{
+	if (attr->logical_minimum < 0)
+		return attr->logical_minimum < attr->logical_maximum;
+
+	return (u32)attr->logical_minimum < (u32)attr->logical_maximum;
+}
+
+static bool prox_value_in_range(const struct hid_sensor_hub_attribute_info *attr,
+				s32 raw_val)
+{
+	if (!prox_has_logical_range(attr))
+		return true;
+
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
+	s64 max_signed;
+
+	if ((attr->size != 1 && attr->size != 2 && attr->size != 4) ||
+	    !prox_has_logical_range(attr))
+		return false;
+
+	if (attr->logical_minimum < 0) {
+		min_signed = -(1LL << (BYTES_TO_BITS(attr->size) - 1));
+		max_signed = (1LL << (BYTES_TO_BITS(attr->size) - 1)) - 1;
+		if (attr->logical_minimum > min_signed) {
+			*nodata = (s32)min_signed;
+			return true;
+		}
+		if (attr->logical_maximum < max_signed) {
+			*nodata = (s32)max_signed;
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
+	if ((u32)attr->logical_minimum > 0) {
+		*nodata = 0;
+		return true;
+	}
+
+	return false;
+}
+
 /* Channel read_raw handler */
 static int prox_read_raw(struct iio_dev *indio_dev,
 			 struct iio_chan_spec const *chan,
@@ -81,6 +141,7 @@ static int prox_read_raw(struct iio_dev *indio_dev,
 	u32 address;
 	int ret_type;
 	s32 raw_val;
+	s32 nodata;
 	s32 min;
 
 	*val = 0;
@@ -102,8 +163,13 @@ static int prox_read_raw(struct iio_dev *indio_dev,
 							      report_id,
 							      SENSOR_HUB_SYNC,
 							      min < 0);
-		if (address == HID_USAGE_SENSOR_HUMAN_ATTENTION)
+		if (chan->type == IIO_PROXIMITY &&
+		    !prox_value_in_range(attr, raw_val) &&
+		    prox_nodataval(attr, &nodata)) {
+			raw_val = nodata;
+		} else if (address == HID_USAGE_SENSOR_HUMAN_ATTENTION) {
 			raw_val = (s32)((u32)raw_val * 100U);
+		}
 		hid_sensor_power_state(&prox_state->common_attributes, false);
 		*val = raw_val;
 		if (attr->size == 4 && min >= 0 && chan->type == IIO_PROXIMITY) {
@@ -113,6 +179,20 @@ static int prox_read_raw(struct iio_dev *indio_dev,
 			ret_type = IIO_VAL_INT;
 		}
 		break;
+	case IIO_CHAN_INFO_NODATAVAL:
+		if (chan->scan_index >= prox_state->num_channels)
+			return -EINVAL;
+		attr = &prox_state->prox_attr[chan->scan_index];
+		if (!prox_nodataval(attr, &nodata))
+			return -EINVAL;
+		*val = nodata;
+		if (attr->size == 4 && attr->logical_minimum >= 0) {
+			*val2 = 0;
+			ret_type = IIO_VAL_INT_64;
+		} else {
+			ret_type = IIO_VAL_INT;
+		}
+		break;
 	case IIO_CHAN_INFO_SCALE:
 		if (chan->scan_index >= prox_state->num_channels)
 			return -EINVAL;
@@ -197,6 +277,7 @@ static int prox_capture_sample(struct hid_sensor_hub_device *hsdev,
 	const struct hid_sensor_hub_attribute_info *attr;
 	u32 multiplier = 1;
 	s32 raw_val;
+	s32 nodata;
 	int chan;
 
 	for (chan = 0; chan < prox_state->num_channels; chan++)
@@ -226,6 +307,13 @@ static int prox_capture_sample(struct hid_sensor_hub_device *hsdev,
 		return -EINVAL;
 	}
 
+	if (usage_id != HID_USAGE_SENSOR_HUMAN_ATTENTION &&
+	    !prox_value_in_range(attr, raw_val) &&
+	    prox_nodataval(attr, &nodata)) {
+		prox_state->human_presence[chan] = nodata;
+		return 0;
+	}
+
 	prox_state->human_presence[chan] = (u32)raw_val * multiplier;
 	return 0;
 }
@@ -254,6 +342,13 @@ static int prox_parse_report(struct platform_device *pdev,
 		st->scan_mask[0] |= BIT(index);
 		channels[index] = prox_channels[i];
 		channels[index].scan_index = index;
+		if (channels[index].type == IIO_PROXIMITY) {
+			s32 nodata;
+
+			if (prox_nodataval(&st->prox_attr[index], &nodata))
+				channels[index].info_mask_separate |=
+					BIT_ULL(IIO_CHAN_INFO_NODATAVAL);
+		}
 		channels[index].scan_type = (struct iio_scan_type) {
 			.format = st->prox_attr[index].logical_minimum < 0 ?
 				  IIO_SCAN_FORMAT_SIGNED_INT :
-- 
2.98.0

