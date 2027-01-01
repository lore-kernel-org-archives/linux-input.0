Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.50.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813177;
	b=FZdrwNC5UJs2yP8lMbSe1tKZj8JXQlGedYtQc8KMlUXy4gJunkNSI+DWCI3HEqS5wU1P
	 pBnAtX/jeN0Bg0ewo03gxkvDItmBnmceTxXhgehG9MPig43txb/kWCHzNPQFkHOmOX20z
	 jPVP3ar/eLUIqmvILAIzyqe/1XfTYzSuE1S2nWagoPWl4Q1LqsJRQoPEb9D0+ctO6Uaw3
	 qjt8QYny4oANQM4/yBcVgAstjJ8mxEe/rvzKuqWGtY4HwrwkhdQcrPfxU2gOdxXYMfil3
	 EKpGU15+JRTXoR4/joawT+6SYKJJVmYTW+H6gc9S7eYaqV15tAHbHzJE4JxrYqsYrdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813177;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=YPEpQsZ51ZshXZirvt65/lDuafivAvL/ecvgai+kkqo=;
	b=yBpo+1/1cmuPoGkT7IfcClcKXe2BTvIjGKbYoUNH+8TV1a9IzKTpGNlb4lB9QhSuJFgG
	 RXX77ybnPHDnOSlVWw0iGArPVe4SWwRxVDP9g3/dLyIKSy57ePBhaljNdQMfRi2Iflb4o
	 uSeP4lgVhqJEXWKli+R72nY4k2IHL45KgbD0Z2nrBk3xNDjaen2qD2dOCCPRs9ZwZzBRT
	 MX4n1rLJSY/jzC5dHpt6aW6QCLLd+U5gZKWiDP5izUnViEYIIWkRqv/72Q05nhi8gAyCj
	 kdoDSZh6SsDIIxCqQ1XyGiiZqYC6lTplhOBs3tyH++i64VDYvMuBo7UjIW+FPXEQuaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=46.105.50.32
Received: from 7.mo576.mail-out.ovh.net (7.mo576.mail-out.ovh.net [46.105.50.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC3B606A692
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC3B606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director4.ghost.mail-out.ovh.net (unknown [10.110.37.40])
	by mo576.mail-out.ovh.net (Postfix) with ESMTP id 4k15Xw1Qwfz5y7R
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:19:28 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-94qxv (unknown [10.110.58.234])
	by director4.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 0B809C2680;
	Fri,  1 Jan 2027 14:19:27 +0000 (UTC)
Received: from axos-project.com ([37.59.142.96])
	by ghost-submission-5ff4cb4fd7-94qxv with ESMTPSA
	id 05kaO+61N2uhWwYA2SdpGw:T3
	(envelope-from <ardox@axos-project.com>); Fri, 01 Jan 2027 14:19:27 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-96R001dd27ba48-ea41-41c3-8438-4b06b0df7660,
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
Subject: [PATCH v4 2/5] HID: hid-sensor-hub: Support Ordinal 1 fallback and filter NullState values
Date: Fri,  1 Jan 2027 15:19:36 +0100
Message-ID: <20270101141939.61434-3-ardox@axos-project.com>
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
x-ovh-tracer-id: 13109978519043631850
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGlg5tQQtGrs/N5YVU0wAZoS7LybuhxEoNSTIBCgoBhGaLosiW8+Zrs1fJY7GMEnUlxM5H7QJ2ifx3Kkdtx8PI1m2qa+QNjTaZbLaQtif4PJwTcFnEyGj8hkPm6qR5J+ZkwqHCTEqcWjJEgrAeoVFZFdEXfjr+yV+f3DiwTo9co37pJwinbWw43D9tMpKpg5zQHU8rAyBJkvcgHWgjIVHGMU0prV7hk3aWuMFp0hfgwJ9yv4C4w0mo61aOHS0q6E340w/9SsPRs0UmyC3TFeh14y+RYvHR2uK+XrrPo65j7c6d3jGZrTLnETLGVQwiu4y91Bxo9u805QfZW8SH+5HEAcL/DWKWyKSOtWnFW/w0CAAsXjKwqL2dnoDT2W/cwuu/CKyUGRx/MIrpsF962jjzi+Yag8mhsw5TksneOs4Gk4XyT/H4awLsYUGrWtKzN39o6UjOIG4ZygLCZwlOvr270ouD1Qt+W2kuaMEB2tZu7jlXC9BRkU1T2GtivQdImcMsyNIjY1kAw6vmzF088T4wIJMYW9+jt17HxjSbqL9WNq741xFtddE9/ObsDpwkprke8QtqtdEi11zQ88eeWi1xcTQRasr347QaBUZe3lb2HAVHf+JCLCKf2IRU83wnCBxsXKDZxve23iSOTLm1CtQq9hoDyr5E+MOk524a2TMNnxg
DKIM-Signature: a=rsa-sha256; bh=YPEpQsZ51ZshXZirvt65/lDuafivAvL/ecvgai+kkqo=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798813168; v=1;
 b=SJZAFOgPv7xMReeg6YXNGRG32rIQOp7No/55IP9JcH2U7D0h02R0ZA/ga9ll++pxbmzoy6T3
 3U9jjKWJASB46FKX1tb9smUzmF2o3oPMfdgfXAjqkrgKZsY7xlIe6TmbLPJ0+hnIRoHk76jLgvo
 LMe6B2O/KU/325rYvLEwKA+Wvuh/no5FGnOqRKHkz06M7V/eSMzjOuy0Fa7ZEfh+JkLOSPnKgau
 fYkbI4LmG6Iu0NbD/+cuVObGIFir9UY6sbCg//BSZitGkQtr3sDjhWE4D9mD9JuognOHJ78hg9v
 erDORdcpAFrMvuryQyBry1he2LaO11+ahGOxsIw9M66DQ==

Some HID sensor hubs expose primary measurements under an Ordinal 1
logical collection (HID_UP_ORDINAL | 1) alongside top-level fields that
emit zero or out-of-range NullState sentinels (e.g., 0xFF or 0xFFFF).
Currently, sensor_hub_input_get_attribute_info() can match Ordinal
fields unintentionally, and sensor_hub_raw_event() completes synchronous
reads prematurely on empty top-level fields or forwards NullState
values.

Ignore HID_UP_ORDINAL fields unless explicitly requested, validate
scalar field values against [logical_minimum..logical_maximum], and
defer completion to the Ordinal 1 field when a top-level field carries
no valid non-zero measurement.

Fixes: 401ca24fb34a ("HID: sensors: introduce sensor framework")
Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
---
 drivers/hid/hid-sensor-hub.c | 237 ++++++++++++++++++++++++++++++++---
 1 file changed, 217 insertions(+), 20 deletions(-)

diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index 9ef69c7be..4b440fdac 100644
--- a/drivers/hid/hid-sensor-hub.c
+++ b/drivers/hid/hid-sensor-hub.c
@@ -12,6 +12,7 @@
 #include <linux/list.h>
 #include <linux/hid-sensor-ids.h>
 #include <linux/hid-sensor-hub.h>
+#include <linux/unaligned.h>
 #include "hid-ids.h"
 
 #define HID_SENSOR_HUB_ENUM_QUIRK	0x01
@@ -453,6 +454,11 @@ int sensor_hub_input_get_attribute_info(struct hid_sensor_hub_device *hsdev,
 		for (i = 0; i < report->maxfield; ++i) {
 			field = report->field[i];
 			if (field->maxusage) {
+				if ((field->logical & HID_USAGE_PAGE) == HID_UP_ORDINAL &&
+				    (usage_id & HID_USAGE_PAGE) != HID_UP_ORDINAL &&
+				    (attr_usage_id & HID_USAGE_PAGE) != HID_UP_ORDINAL)
+					continue;
+
 				if ((field->physical == usage_id ||
 				     field->application == usage_id) &&
 					(field->logical == attr_usage_id ||
@@ -519,52 +525,204 @@ static int sensor_hub_reset_resume(struct hid_device *hdev)
 	return 0;
 }
 
+/*
+ * Check whether a scalar raw report field value lies within its HID
+ * [logical_minimum..logical_maximum] bounds (rejecting NullState sentinels
+ * such as 0xFF for 0..1 or 0xFFFF for 0..65534).
+ */
+static bool sensor_hub_raw_value_in_range(const struct hid_field *field,
+					  const u8 *ptr, int sz, s64 *out_val)
+{
+	s64 val;
+
+	if (field->report_count != 1)
+		return false;
+
+	switch (sz) {
+	case 1:
+		val = field->logical_minimum < 0 ? *(const s8 *)ptr : *(const u8 *)ptr;
+		break;
+	case 2:
+		val = field->logical_minimum < 0 ?
+		      (s16)get_unaligned_le16(ptr) : (u16)get_unaligned_le16(ptr);
+		break;
+	case 4:
+		val = field->logical_minimum < 0 ?
+		      (s32)get_unaligned_le32(ptr) : (u32)get_unaligned_le32(ptr);
+		break;
+	default:
+		return false;
+	}
+
+	if (out_val)
+		*out_val = val;
+
+	if (field->logical_minimum < 0)
+		return val >= field->logical_minimum && val <= field->logical_maximum;
+
+	return (u64)val >= (u32)field->logical_minimum &&
+	       (u64)val <= (u32)field->logical_maximum;
+}
+
+/*
+ * Return true if an earlier top-level (non-logical/non-ordinal) field for the
+ * same sensor collection in this INPUT report already carries an in-range
+ * non-zero measurement for usage_hid.
+ */
+static bool sensor_hub_global_field_has_value(struct hid_report *report,
+					      const struct hid_sensor_hub_device *hsdev,
+					      const u8 *raw_data, int size,
+					      int max_idx, u32 usage_hid)
+{
+	int off = report->id ? 1 : 0;
+
+	for (int j = 0; j < max_idx; j++) {
+		struct hid_field *gfield = report->field[j];
+		int gsz = (gfield->report_size * gfield->report_count) / 8;
+		s64 gval = 0;
+
+		if (off + gsz > size)
+			break;
+
+		if (gfield->logical == 0 && gfield->maxusage &&
+		    gfield->usage[0].collection_index >= hsdev->start_collection_index &&
+		    gfield->usage[0].collection_index < hsdev->end_collection_index &&
+		    gfield->usage[0].hid == usage_hid) {
+			if (sensor_hub_raw_value_in_range(gfield, raw_data + off, gsz, &gval) &&
+			    gval != 0)
+				return true;
+		}
+		off += gsz;
+	}
+
+	return false;
+}
+
+/*
+ * Return true if the received INPUT packet contains a subsequent Ordinal 1
+ * field belonging to hsdev with the requested usage_hid.
+ */
+static bool sensor_hub_has_ordinal1_fallback(struct hid_report *report,
+					     const struct hid_sensor_hub_device *hsdev,
+					     int start_idx, int start_off,
+					     int size, u32 usage_hid)
+{
+	int off = start_off;
+
+	for (int j = start_idx; j < report->maxfield; j++) {
+		struct hid_field *ofield = report->field[j];
+		int osz = (ofield->report_size * ofield->report_count) / 8;
+
+		if (off + osz > size)
+			break;
+
+		if (ofield->logical == (HID_UP_ORDINAL | 1) && ofield->maxusage &&
+		    ofield->usage[0].collection_index >= hsdev->start_collection_index &&
+		    ofield->usage[0].collection_index < hsdev->end_collection_index &&
+		    ofield->usage[0].hid == usage_hid)
+			return true;
+
+		off += osz;
+	}
+
+	return false;
+}
+
 static void sensor_hub_append_pending_chunk(struct hid_sensor_hub_device *hsdev,
 					    const u8 *ptr, int sz)
 {
 	struct sensor_hub_pending *pending = &hsdev->pending;
 	u32 avail, copy_size;
 
-	if (pending->index >= pending->max_raw_size)
+	if (sz <= 0 || pending->index >= pending->max_raw_size)
 		return;
 
 	avail = pending->max_raw_size - pending->index;
-	copy_size = clamp(sz, 0U, avail);
-
+	copy_size = min_t(u32, (u32)sz, avail);
 	memcpy(pending->raw_data + pending->index, ptr, copy_size);
 	pending->index += copy_size;
 	if (pending->index >= pending->max_raw_size) {
 		pending->raw_size = pending->index;
+		pending->status = false;
 		complete(&pending->ready);
 	}
 }
 
 static void sensor_hub_store_pending_value(struct hid_sensor_hub_device *hsdev,
-					   const u8 *ptr, int sz)
+					   const u8 *ptr, int sz,
+					   bool complete_now)
 {
 	struct sensor_hub_pending *pending = &hsdev->pending;
 
+	kfree(pending->raw_data);
 	pending->raw_data = kmemdup(ptr, sz, GFP_ATOMIC);
 	pending->raw_size = pending->raw_data ? sz : 0;
-	complete(&pending->ready);
+	if (complete_now || !pending->raw_data) {
+		pending->status = false;
+		complete(&pending->ready);
+	}
 }
 
-static void sensor_hub_process_pending_field(struct hid_device *hdev,
+static bool sensor_hub_process_pending_field(struct hid_device *hdev,
+					     struct hid_report *report,
 					     struct hid_sensor_hub_device *hsdev,
 					     const struct hid_field *field,
-					     const u8 *ptr, int sz)
+					     const u8 *raw_data, int size,
+					     int field_idx, const u8 *ptr,
+					     int sz)
 {
 	struct sensor_hub_pending *pending = &hsdev->pending;
+	u32 attr_id = pending->attr_usage_id;
+	bool want_ordinal = (attr_id & HID_USAGE_PAGE) == HID_UP_ORDINAL;
+	bool is_ordinal = (field->logical & HID_USAGE_PAGE) == HID_UP_ORDINAL;
+	bool is_ordinal1 = field->logical == (HID_UP_ORDINAL | 1);
+	bool has_fallback;
+	bool valid_nonzero;
+	int next_off;
+	s64 val = 0;
+
+	if (want_ordinal) {
+		if (attr_id != field->logical)
+			return false;
+		if (pending->max_raw_size)
+			sensor_hub_append_pending_chunk(hsdev, ptr, sz);
+		else
+			sensor_hub_store_pending_value(hsdev, ptr, sz, true);
+		return false;
+	}
 
-	if (pending->attr_usage_id != field->usage->hid &&
-	    pending->attr_usage_id != field->logical)
-		return;
+	if (!is_ordinal) {
+		if (attr_id != field->usage->hid && attr_id != field->logical)
+			return false;
 
-	hid_dbg(hdev, "data was pending ...\n");
-	if (pending->max_raw_size)
-		sensor_hub_append_pending_chunk(hsdev, ptr, sz);
-	else
-		sensor_hub_store_pending_value(hsdev, ptr, sz);
+		hid_dbg(hdev, "data was pending ...\n");
+		if (pending->max_raw_size) {
+			sensor_hub_append_pending_chunk(hsdev, ptr, sz);
+			return false;
+		}
+
+		valid_nonzero = sensor_hub_raw_value_in_range(field, ptr, sz, &val) && val != 0;
+		next_off = (ptr - raw_data) + sz;
+		has_fallback = !valid_nonzero &&
+			       sensor_hub_has_ordinal1_fallback(report, hsdev, field_idx + 1,
+								next_off, size, attr_id);
+		sensor_hub_store_pending_value(hsdev, ptr, sz, !has_fallback);
+		return has_fallback && pending->status;
+	}
+
+	if (!is_ordinal1 || pending->max_raw_size || attr_id != field->usage->hid)
+		return false;
+
+	if (!sensor_hub_global_field_has_value(report, hsdev, raw_data, size,
+					       field_idx, field->usage->hid) &&
+	    sensor_hub_raw_value_in_range(field, ptr, sz, NULL)) {
+		sensor_hub_store_pending_value(hsdev, ptr, sz, true);
+	} else if (pending->raw_data) {
+		pending->status = false;
+		complete(&pending->ready);
+	}
+
+	return false;
 }
 
 /*
@@ -582,6 +740,7 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 	struct hid_collection *collection = NULL;
 	void *priv = NULL;
 	struct hid_sensor_hub_device *hsdev = NULL;
+	bool any_deferred = false;
 
 	hid_dbg(hdev, "sensor_hub_raw_event report id:0x%x size:%d type:%d\n",
 			 report->id, size, report->type);
@@ -597,9 +756,15 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 
 	for (i = 0; i < report->maxfield; ++i, ptr += sz) {
 		struct hid_field *field = report->field[i];
-		u32 sample_id;
+		bool is_ordinal;
+		bool is_ordinal1;
 
 		sz = (field->report_size * field->report_count) / 8;
+		if ((ptr - raw_data) + sz > size)
+			break;
+		if (!field->maxusage)
+			continue;
+
 		hid_dbg(hdev, "%d collection_index:%x hid:%x sz:%x\n",
 			i, field->usage->collection_index,
 			field->usage->hid, sz);
@@ -613,15 +778,47 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 		if (!callback)
 			continue;
 
-		if (hsdev->pending.status)
-			sensor_hub_process_pending_field(hdev, hsdev, field, ptr, sz);
+		is_ordinal = (field->logical & HID_USAGE_PAGE) == HID_UP_ORDINAL;
+		is_ordinal1 = field->logical == (HID_UP_ORDINAL | 1);
+
+		if (hsdev->pending.status &&
+		    sensor_hub_process_pending_field(hdev, report, hsdev, field,
+						     raw_data, size, i, ptr, sz))
+			any_deferred = true;
 
 		if (!callback->capture_sample)
 			continue;
 
-		sample_id = field->logical ? field->logical : field->usage->hid;
-		callback->capture_sample(hsdev, sample_id, sz, ptr, callback->pdev);
+		if (!is_ordinal) {
+			u32 sample_id = field->logical ? field->logical : field->usage->hid;
+
+			callback->capture_sample(hsdev, sample_id, sz, ptr, callback->pdev);
+		} else if (is_ordinal1 &&
+			   !sensor_hub_global_field_has_value(report, hsdev, raw_data, size, i,
+							      field->usage->hid) &&
+			   sensor_hub_raw_value_in_range(field, ptr, sz, NULL)) {
+			callback->capture_sample(hsdev, field->usage->hid, sz, ptr,
+						 callback->pdev);
+		}
 	}
+
+	if (any_deferred) {
+		struct hid_sensor_hub_callbacks_list *cb_entry;
+		unsigned long cb_flags;
+
+		spin_lock_irqsave(&pdata->dyn_callback_lock, cb_flags);
+		list_for_each_entry(cb_entry, &pdata->dyn_callback_list, list) {
+			struct hid_sensor_hub_device *c_hsdev = cb_entry->hsdev;
+
+			if (c_hsdev->pending.status && !c_hsdev->pending.max_raw_size &&
+			    c_hsdev->pending.raw_data) {
+				c_hsdev->pending.status = false;
+				complete(&c_hsdev->pending.ready);
+			}
+		}
+		spin_unlock_irqrestore(&pdata->dyn_callback_lock, cb_flags);
+	}
+
 	if (callback && collection && callback->send_event)
 		callback->send_event(hsdev, collection->usage,
 				callback->pdev);
-- 
2.56.1

