Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.32.119.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798922135;
	b=Tq2kkufEpyV52CE8ekItIhodE9wMQsH64jRceA6a/cHn6CbFr6p9pAejWPlab+wED0jn
	 NmXB6B+prHpbrDEm4apX8ibUlAYpHhYOf9bacW13jz7UpJWwoK5VfOcoV4gWRj4tLlMrJ
	 yeCh2+A9xDkbZ7yD2oi+33LXQGiBLJc57NrF2ieIQ1pwIH3aPgeDNM4O9LrAWZfN+G54l
	 RvuTWRq39GtNrVTyMRbuB0n3WXBqBH4tV3rcVqZU2gYK34DixV1GbONPZ5h+O2SM2diZO
	 FIVJE+XSrd5X4VvT0PGR7OCU6tJYtQqQGLUkYoIp9BBHCPyVl3iFpxDsXgPo/tLA8Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798922135;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=kvlJzfZED99a/LS2jgS+yzCqrzD3cnLR5oHTH8yX8ZY=;
	b=f3odKGsHepvXvCWauCXI+Tl9XrjsHR5TpYwcJ7fGYVzAdc4n5opD7vtxhqDPCrIsq8E/
	 kpFs5TUEtGb30YLNfz0fcWGiRRmV2rAqh2LYyWiynkVWweChw+FIrkbznZ2mW5na0vAfT
	 7VqeweIrU70k6gHa7vBaUvg0rArAvbhlv9Si/ozJIvlde0ic0xVeJPNkuRjR4zK32Hs9B
	 6acl2CgXnpBMUr3zt9TgvZiMaZyYkxTFTTe1LMI9dns7cwSeZhMYA/QLf8fEl9XEkqhr+
	 LrwB68y7itG76pAZxgkEQG3IJo92CxIfEY7E1LzFc0QwbNJXORjSlsMvX2Rk42FDW+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=178.32.119.138
Received: from 6.mo583.mail-out.ovh.net (6.mo583.mail-out.ovh.net [178.32.119.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F19B3606A689
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 20:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F19B3606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director7.ghost.mail-out.ovh.net (unknown [10.110.54.112])
	by mo583.mail-out.ovh.net (Postfix) with ESMTP id 4k1srH6P6Hz5vtw
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 20:35:27 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-6qr2b (unknown [10.109.254.51])
	by director7.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 8FC37C00FB;
	Sat,  2 Jan 2027 20:35:27 +0000 (UTC)
Received: from axos-project.com ([37.59.142.103])
	by ghost-submission-5ff4cb4fd7-6qr2b with ESMTPSA
	id k/erIY5fOWsgIwgAMpkrLg:T3
	(envelope-from <ardox@axos-project.com>); Sat, 02 Jan 2027 20:35:27 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-103G0055463b406-636d-47b3-b5cf-a882049f2b35,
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
Subject: [PATCH v5 2/8] HID: hid-sensor-hub: Support Ordinal 1 fallback and filter NullState values
Date: Sat,  2 Jan 2027 21:35:38 +0100
Message-ID: <20270102203544.8354-3-ardox@axos-project.com>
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
x-ovh-tracer-id: 6885722356193159914
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGtgZ2g/oNpUoq124OYP/89Gjc6UNI4xhzWK1NdbIersfxRyvO27gKQArsT+gmfjYt38A/F3RqIA3AuMxqGqdcRzxn17sRHXHFUZ+HO7KWviPuZDkC0PT3rDt8HxgCz2T6i+a3M8MfKZjI64nPPXEbTMUe2SuWJQU5IG5tEnfiEotqguQ6alT1mf8T8n8jgHpfTD4D1Lw4kM97qQpRTqKkWAkcd1Zf8EjrYQ3CTrHqyW1K+zBxQtnL77Q0FG9x2WDEIrwtYZ2rlsHQeTFaXRQuXdXYZG7BhcbeEBicag1UPc5esdktkHzNc0dqZJ0C0SJLHHRR15qp6VqwjsFI4+tyGUeQZP/XOSmFaZLsqTfFPjvWsI4egLk1Pp7M8pX9WTLck4wRMiHH/XkUV3MWuSpGAQUKqMTFraU6wGv7ZXySM79Z+bm64gRp7jKmGKoe31P8RPqNLG8zEgpVBr7HekSnAq8M4vYaEhevnQUvATPOoxf5qvzmIGu/KzaP14tV/j26kFPVX6mj7jT2bt0mzFJ4tq32K6JvXwMmUqB12ghbBU62hix70t3UlwGT2l/FDxCBTTUkcZskOcAreMKclToMagGP/R2Qeg/H3NAjwcgQIkS5b2kL8Xv73bmPxTsAaKCqVsYf6mA0SWoFToIFJQcOzuaVoSR3viVcHGRHaYpGpng
DKIM-Signature: a=rsa-sha256; bh=kvlJzfZED99a/LS2jgS+yzCqrzD3cnLR5oHTH8yX8ZY=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798922127; v=1;
 b=fjgpSvzIYNfYKmcHa86TNqUyoAyTn+h8Ocgv1HcB5UalrxIA+Qr3aIB0dYt8jCP0QOYcYpnb
 6B57lpja8QhWFj08oxIqAHLwjRZqF51HH68AOUr9edCfzIjhC0Bit51rF1oopatCNtaPaOCzpdc
 mWKzjz5wR8ZWIAI9u8wzwiYqPASUJzq888yyiygWGSn3Me3bzaCgnVDC/ItQ4qU4lcDOpJnIT6a
 NMH6PpZrohJGe+h7SUW0zy2rpdIQsB3JikyAUzRnE7EIEZjipQ6VvF2BGy6q1hspqfxO/0HZVIj
 x07p9mRWlgpIvseJYF1HQXu3vo2STujCZzUaQ2kAIzgBQ==

Some HID sensor hubs expose primary measurements under an Ordinal 1
logical collection (HID_UP_ORDINAL | 1) alongside top-level fields that
remain at zero or emit out-of-range NullState sentinels (e.g., 0xFF or
0xFFFF). Currently, sensor_hub_input_get_attribute_info() can match
higher Ordinal fields unintentionally, and sensor_hub_raw_event()
completes synchronous reads prematurely on empty top-level fields or
overwrites valid top-level boolean zeros with Ordinal NullState values.

Prefer non-ordinal fields during attribute lookup (falling back to
Ordinal 1 only when no top-level match exists), validate scalar field
values against [logical_minimum..logical_maximum], and substitute the
matching Ordinal 1 field when a top-level field carries no valid
non-zero measurement (including forwarding Ordinal 1 NullState sentinels
when a non-boolean top-level field is zero). Keep capture_sample() calls
intact for non-substituting Ordinal fields so hid-sensor-custom FIFO
framing stays aligned.

Fixes: 401ca24fb34a ("HID: sensors: introduce sensor framework")
Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
---
 drivers/hid/hid-sensor-hub.c | 332 ++++++++++++++++++++++++++++++++---
 1 file changed, 306 insertions(+), 26 deletions(-)

diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index fde1ac7fc..84aaed925 100644
--- a/drivers/hid/hid-sensor-hub.c
+++ b/drivers/hid/hid-sensor-hub.c
@@ -12,6 +12,7 @@
 #include <linux/list.h>
 #include <linux/hid-sensor-ids.h>
 #include <linux/hid-sensor-hub.h>
+#include <linux/unaligned.h>
 #include "hid-ids.h"
 
 #define HID_SENSOR_HUB_ENUM_QUIRK	0x01
@@ -437,8 +438,13 @@ int sensor_hub_input_get_attribute_info(struct hid_sensor_hub_device *hsdev,
 	int i;
 	struct hid_report *report;
 	struct hid_field *field;
+	struct hid_field *ordinal1_field = NULL;
 	struct hid_report_enum *report_enum;
 	struct hid_device *hdev = hsdev->hdev;
+	int ordinal1_idx = -1;
+	int ordinal1_report_id = -1;
+	bool want_ordinal = (usage_id & HID_USAGE_PAGE) == HID_UP_ORDINAL ||
+			    (attr_usage_id & HID_USAGE_PAGE) == HID_UP_ORDINAL;
 
 	/* Initialize with defaults */
 	info->usage_id = usage_id;
@@ -451,27 +457,41 @@ int sensor_hub_input_get_attribute_info(struct hid_sensor_hub_device *hsdev,
 	report_enum = &hdev->report_enum[type];
 	list_for_each_entry(report, &report_enum->report_list, list) {
 		for (i = 0; i < report->maxfield; ++i) {
+			bool is_ordinal;
+
 			field = report->field[i];
-			if (field->maxusage) {
-				if ((field->physical == usage_id ||
-				     field->application == usage_id) &&
-					(field->logical == attr_usage_id ||
-					field->usage[0].hid ==
-							attr_usage_id) &&
-					(field->usage[0].collection_index >=
-					hsdev->start_collection_index) &&
-					(field->usage[0].collection_index <
-					hsdev->end_collection_index)) {
-
-					sensor_hub_fill_attr_info(info, i,
-								report->id,
-								field);
-					ret = 0;
-					break;
+			if (!field->maxusage)
+				continue;
+
+			is_ordinal = (field->logical & HID_USAGE_PAGE) == HID_UP_ORDINAL;
+			if ((field->physical == usage_id ||
+			     field->application == usage_id) &&
+			    (field->logical == attr_usage_id ||
+			     field->usage[0].hid == attr_usage_id) &&
+			    field->usage[0].collection_index >=
+			    hsdev->start_collection_index &&
+			    field->usage[0].collection_index <
+			    hsdev->end_collection_index) {
+				if (!want_ordinal && is_ordinal) {
+					if (field->logical == (HID_UP_ORDINAL | 1) &&
+					    !ordinal1_field) {
+						ordinal1_field = field;
+						ordinal1_idx = i;
+						ordinal1_report_id = report->id;
+					}
+					continue;
 				}
+
+				sensor_hub_fill_attr_info(info, i, report->id, field);
+				return 0;
 			}
 		}
+	}
 
+	if (ordinal1_field) {
+		sensor_hub_fill_attr_info(info, ordinal1_idx,
+					  ordinal1_report_id, ordinal1_field);
+		ret = 0;
 	}
 
 	return ret;
@@ -519,13 +539,180 @@ static int sensor_hub_reset_resume(struct hid_device *hdev)
 	return 0;
 }
 
+static bool sensor_hub_has_logical_range(const struct hid_field *field)
+{
+	if (field->logical_minimum < 0)
+		return field->logical_minimum < field->logical_maximum;
+
+	return (u32)field->logical_minimum < (u32)field->logical_maximum;
+}
+
+/*
+ * Check whether a 1-, 2-, or 4-byte scalar field value lies within its HID
+ * [logical_minimum..logical_maximum] bounds (rejecting out-of-range NullState
+ * sentinels such as 0xFF for 0..1 or 0xFFFF for 0..65534).
+ */
+static bool sensor_hub_raw_value_in_range(const struct hid_field *field,
+					  const u8 *ptr, unsigned int sz,
+					  s64 *out_val)
+{
+	s64 val;
+
+	if (field->report_count != 1 || field->report_size != sz * 8)
+		return false;
+
+	switch (sz) {
+	case 1:
+		val = field->logical_minimum < 0 ?
+		      (s64)*(const s8 *)ptr : (s64)*(const u8 *)ptr;
+		break;
+	case 2:
+		val = field->logical_minimum < 0 ?
+		      (s64)(s16)get_unaligned_le16(ptr) :
+		      (s64)get_unaligned_le16(ptr);
+		break;
+	case 4:
+		val = field->logical_minimum < 0 ?
+		      (s64)(s32)get_unaligned_le32(ptr) :
+		      (s64)get_unaligned_le32(ptr);
+		break;
+	default:
+		return false;
+	}
+
+	if (out_val)
+		*out_val = val;
+
+	if (!sensor_hub_has_logical_range(field))
+		return true;
+
+	if (field->logical_minimum < 0)
+		return val >= field->logical_minimum && val <= field->logical_maximum;
+
+	return (u64)val >= (u32)field->logical_minimum &&
+	       (u64)val <= (u32)field->logical_maximum;
+}
+
+static bool sensor_hub_field_bounds(const struct hid_report *report,
+				    const struct hid_field *field,
+				    int report_bytes,
+				    unsigned int *out_off,
+				    unsigned int *out_sz)
+{
+	unsigned int base = report->id ? 1 : 0;
+	unsigned int off, sz;
+
+	if (report_bytes <= 0 || field->report_offset % 8)
+		return false;
+
+	off = base + field->report_offset / 8;
+	sz = (field->report_size * field->report_count) / 8;
+	if (!sz || off + sz > (unsigned int)report_bytes)
+		return false;
+
+	*out_off = off;
+	*out_sz = sz;
+	return true;
+}
+
+/*
+ * Return true if the received INPUT packet contains a subsequent Ordinal 1
+ * scalar field of matching width belonging to hsdev with usage_hid.
+ */
+static bool sensor_hub_has_ordinal1_fallback(struct hid_report *report,
+					     const struct hid_sensor_hub_device *hsdev,
+					     int start_idx, int size,
+					     unsigned int expected_sz,
+					     u32 usage_hid)
+{
+	for (int j = start_idx; j < report->maxfield; j++) {
+		struct hid_field *ofield = report->field[j];
+		unsigned int off, osz;
+
+		if (!sensor_hub_field_bounds(report, ofield, size, &off, &osz))
+			continue;
+
+		if (ofield->logical == (HID_UP_ORDINAL | 1) && ofield->maxusage &&
+		    osz == expected_sz && ofield->report_count == 1 &&
+		    ofield->report_size == osz * 8 &&
+		    ofield->usage[0].collection_index >= hsdev->start_collection_index &&
+		    ofield->usage[0].collection_index < hsdev->end_collection_index &&
+		    ofield->usage[0].hid == usage_hid)
+			return true;
+	}
+
+	return false;
+}
+
+/*
+ * Decide whether an Ordinal 1 field should substitute for its top-level usage
+ * when delivering samples or completing synchronous reads.
+ */
+static bool sensor_hub_ordinal1_substitutes(struct hid_report *report,
+					    const struct hid_sensor_hub_device *hsdev,
+					    const struct hid_field *ofield,
+					    const u8 *raw_data, int size,
+					    int ord_idx, const u8 *ord_ptr,
+					    unsigned int ord_sz)
+{
+	const struct hid_field *gfield = NULL;
+	unsigned int goff = 0, gsz = 0;
+	bool ord_in_range;
+	bool g_in_range;
+	s64 gval = 0;
+
+	if (ofield->report_count != 1 || ofield->report_size != ord_sz * 8 ||
+	    (ord_sz != 1 && ord_sz != 2 && ord_sz != 4))
+		return false;
+
+	for (int j = 0; j < ord_idx; j++) {
+		struct hid_field *cand = report->field[j];
+
+		if (cand->logical == 0 && cand->maxusage &&
+		    cand->usage[0].collection_index >= hsdev->start_collection_index &&
+		    cand->usage[0].collection_index < hsdev->end_collection_index &&
+		    cand->usage[0].hid == ofield->usage[0].hid) {
+			if (!sensor_hub_field_bounds(report, cand, size, &goff, &gsz))
+				return false;
+			gfield = cand;
+			break;
+		}
+	}
+
+	ord_in_range = sensor_hub_raw_value_in_range(ofield, ord_ptr, ord_sz, NULL);
+	if (!gfield)
+		return ord_in_range || (ofield->flags & HID_MAIN_ITEM_NULL_STATE);
+
+	if (gsz != ord_sz)
+		return false;
+
+	g_in_range = sensor_hub_raw_value_in_range(gfield, raw_data + goff, gsz, &gval);
+	if (g_in_range && gval != 0)
+		return false;
+
+	if (ord_in_range)
+		return true;
+
+	/*
+	 * When a non-boolean top-level field sits at 0 (unpopulated) while
+	 * Ordinal 1 reports a NullState sentinel (e.g. 0xFFFF distance when no
+	 * target is detected), forward Ordinal 1 so IIO drivers can report
+	 * nodataval instead of 0. Keep 0 on boolean 0..1 fields.
+	 */
+	if (g_in_range && (ofield->flags & HID_MAIN_ITEM_NULL_STATE) &&
+	    !(gfield->logical_minimum == 0 && gfield->logical_maximum == 1))
+		return true;
+
+	return false;
+}
+
 static void sensor_hub_append_pending_chunk(struct hid_sensor_hub_device *hsdev,
 					    const u8 *ptr, unsigned int sz)
 {
 	struct sensor_hub_pending *pending = &hsdev->pending;
 	u32 avail, copy_size;
 
-	if (pending->index == pending->max_raw_size)
+	if (!sz || pending->index == pending->max_raw_size)
 		return;
 
 	avail = pending->max_raw_size - pending->index;
@@ -535,6 +722,7 @@ static void sensor_hub_append_pending_chunk(struct hid_sensor_hub_device *hsdev,
 	pending->index += copy_size;
 	if (pending->index == pending->max_raw_size) {
 		pending->raw_size = pending->index;
+		pending->status = false;
 		complete(&pending->ready);
 	}
 }
@@ -546,25 +734,98 @@ static void sensor_hub_store_pending_value(struct hid_sensor_hub_device *hsdev,
 
 	pending->raw_data = kmemdup(ptr, sz, GFP_ATOMIC);
 	pending->raw_size = pending->raw_data ? sz : 0;
+	pending->status = false;
 	complete(&pending->ready);
 }
 
+struct sensor_hub_deferred_pending {
+	struct hid_sensor_hub_device *hsdev;
+	const u8 *ptr;
+	unsigned int sz;
+};
+
+static void sensor_hub_flush_deferred(struct sensor_hub_deferred_pending *deferred)
+{
+	if (!deferred->hsdev)
+		return;
+
+	if (deferred->hsdev->pending.status)
+		sensor_hub_store_pending_value(deferred->hsdev, deferred->ptr, deferred->sz);
+
+	deferred->hsdev = NULL;
+	deferred->ptr = NULL;
+	deferred->sz = 0;
+}
+
 static void sensor_hub_process_pending_field(struct hid_device *hdev,
+					     struct hid_report *report,
 					     struct hid_sensor_hub_device *hsdev,
 					     const struct hid_field *field,
-					     const u8 *ptr, unsigned int sz)
+					     const u8 *raw_data, int size,
+					     int field_idx, const u8 *ptr,
+					     unsigned int sz,
+					     struct sensor_hub_deferred_pending *deferred)
 {
 	struct sensor_hub_pending *pending = &hsdev->pending;
+	u32 attr_id = pending->attr_usage_id;
+	bool want_ordinal = (attr_id & HID_USAGE_PAGE) == HID_UP_ORDINAL;
+	bool is_ordinal = (field->logical & HID_USAGE_PAGE) == HID_UP_ORDINAL;
+	bool is_ordinal1 = field->logical == (HID_UP_ORDINAL | 1);
+	bool valid_nonzero;
+	bool has_fallback;
+	s64 val = 0;
+
+	if (want_ordinal) {
+		if (attr_id != field->logical)
+			return;
+		if (pending->max_raw_size)
+			sensor_hub_append_pending_chunk(hsdev, ptr, sz);
+		else
+			sensor_hub_store_pending_value(hsdev, ptr, sz);
+		return;
+	}
+
+	if (!is_ordinal) {
+		if (attr_id != field->usage->hid && attr_id != field->logical)
+			return;
+
+		hid_dbg(hdev, "data was pending ...\n");
+		if (pending->max_raw_size) {
+			sensor_hub_append_pending_chunk(hsdev, ptr, sz);
+			return;
+		}
 
-	if (pending->attr_usage_id != field->usage->hid &&
-	    pending->attr_usage_id != field->logical)
+		valid_nonzero = sensor_hub_raw_value_in_range(field, ptr, sz, &val) && val != 0;
+		has_fallback = !valid_nonzero &&
+			       (sz == 1 || sz == 2 || sz == 4) &&
+			       field->report_count == 1 &&
+			       field->report_size == sz * 8 &&
+			       sensor_hub_has_ordinal1_fallback(report, hsdev, field_idx + 1,
+								size, sz, attr_id);
+		if (has_fallback) {
+			if (deferred->hsdev && deferred->hsdev != hsdev)
+				sensor_hub_flush_deferred(deferred);
+			deferred->hsdev = hsdev;
+			deferred->ptr = ptr;
+			deferred->sz = sz;
+			return;
+		}
+
+		sensor_hub_store_pending_value(hsdev, ptr, sz);
 		return;
+	}
 
-	hid_dbg(hdev, "data was pending ...\n");
-	if (pending->max_raw_size)
-		sensor_hub_append_pending_chunk(hsdev, ptr, sz);
-	else
+	if (!is_ordinal1 || pending->max_raw_size || attr_id != field->usage->hid)
+		return;
+
+	if (sensor_hub_ordinal1_substitutes(report, hsdev, field, raw_data,
+					    size, field_idx, ptr, sz)) {
+		if (deferred->hsdev == hsdev)
+			deferred->hsdev = NULL;
 		sensor_hub_store_pending_value(hsdev, ptr, sz);
+	} else if (deferred->hsdev == hsdev) {
+		sensor_hub_flush_deferred(deferred);
+	}
 }
 
 /*
@@ -582,6 +843,7 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 	struct hid_collection *collection = NULL;
 	void *priv = NULL;
 	struct hid_sensor_hub_device *hsdev = NULL;
+	struct sensor_hub_deferred_pending deferred = { };
 
 	hid_dbg(hdev, "sensor_hub_raw_event report id:0x%x size:%d type:%d\n",
 			 report->id, size, report->type);
@@ -597,9 +859,15 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 
 	for (i = 0; i < report->maxfield; ++i, ptr += sz) {
 		struct hid_field *field = report->field[i];
+		bool is_ordinal1;
 		u32 sample_id;
 
 		sz = (field->report_size * field->report_count) / 8;
+		if ((ptr - raw_data) + (int)sz > size)
+			break;
+		if (!field->maxusage)
+			continue;
+
 		hid_dbg(hdev, "%d collection_index:%x hid:%x sz:%x\n",
 			i, field->usage->collection_index, field->usage->hid, sz);
 		collection = &hdev->collection[field->usage->collection_index];
@@ -612,14 +880,26 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 			continue;
 
 		if (hsdev->pending.status)
-			sensor_hub_process_pending_field(hdev, hsdev, field, ptr, sz);
+			sensor_hub_process_pending_field(hdev, report, hsdev, field,
+							 raw_data, size, i, ptr, sz,
+							 &deferred);
 
 		if (!callback->capture_sample)
 			continue;
 
-		sample_id = field->logical ?: field->usage->hid;
+		is_ordinal1 = field->logical == (HID_UP_ORDINAL | 1);
+		if (is_ordinal1 &&
+		    sensor_hub_ordinal1_substitutes(report, hsdev, field, raw_data,
+						    size, i, ptr, sz))
+			sample_id = field->usage->hid;
+		else
+			sample_id = field->logical ?: field->usage->hid;
+
 		callback->capture_sample(hsdev, sample_id, sz, ptr, callback->pdev);
 	}
+
+	sensor_hub_flush_deferred(&deferred);
+
 	if (callback && collection && callback->send_event)
 		callback->send_event(hsdev, collection->usage,
 				callback->pdev);
-- 
2.98.0

