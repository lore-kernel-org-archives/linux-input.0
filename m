Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.165.51.82
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928578;
	b=5oBLfs8uf9MzHYO6Ty0DdCBukXvvJXRYIXZHnpkNmsDcDuHPezZg4hDhi9Ujc6NKusTV
	 2wxHzs1mMA5Z9/lD9bxJ7DlZ6m6ap1FUe7eEASEyplCMOyVxa8g+TjwC6D1PcR+WTHJtc
	 9OK+K3gKpRukH3ntyQwP0fZDtHqU4BTtBQNrxV0eM+mIXQ92sLGjaLtK52FYKtoZ3aePx
	 Dxor8IRVgL/Xi2vtXqlbtjLcgCNbZ5b+x6OVQouLgczjStmBxKWJxlEhbM/d0s+T2DfuF
	 ycM/TupS/cU1TOx2ewhBmC8fC3KvzbqdL8EUp//7CYOexEUOO7BOfzLwyQJA/3JxHTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928578;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=O5CC6M5vlkb2cpG01iCsnNIRW7yyd8MX2cJTPQg2lvw=;
	b=nY+KFtk7Exmj0D+9g+MjqGfo/ujyFXDCCxg6zx9GRvH/Ou/7fbobwjLHooxigzhlb34B
	 wVCtTTGRCn6FLilL46l2NUvhChbdIeQhk6HvyYNBnVpPQdPjkov3Bi6hfmNUm/D1uOv/6
	 MQa7bDtwtJaie8WSUOyFLhxDwR/eAKqMXZkqm4uUukg+Fr/sLbA0wSWE56Fd1RiXsK4yk
	 kjBmoA1B1TZUWjDxDvTpmckFBEJzRodKzK831szsHqBICAG1gSfs7mBvmZo7DvQ76HjzF
	 xsHRiQ1Byz8EOQp/GKWlhjeZZbRryAgKt9SVCTS6Xelz3R8nJ0aM3Tgr+AG5hLevStw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=188.165.51.82
Received: from 14.mo583.mail-out.ovh.net (14.mo583.mail-out.ovh.net [188.165.51.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9618F606A691
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9618F606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director4.ghost.mail-out.ovh.net (unknown [10.110.0.129])
	by mo583.mail-out.ovh.net (Postfix) with ESMTP id 4jlhZf19cHz69WR
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:49:30 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-6sgp6 (unknown [10.111.174.226])
	by director4.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 90748C237A;
	Thu, 10 Dec 2026 18:49:29 +0000 (UTC)
Received: from axos-project.com ([37.59.142.110])
	by ghost-submission-7ccd8bbbb6-6sgp6 with ESMTPSA
	id jY4vFjj0Gmv4QS8A3IVX6Q:T2
	(envelope-from <ardox@axos-project.com>); Thu, 10 Dec 2026 18:49:29 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-110S004df14d7ed-a322-442b-9c79-edf260baf446,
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
Subject: [PATCH v2 1/4] HID: hid-sensor-hub: Support Ordinal 1 fallback and filter NullState values
Date: Thu, 10 Dec 2026 19:49:07 +0100
Message-ID: <20261210184910.14167-2-ardox@axos-project.com>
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
x-ovh-tracer-id: 17598378494214138602
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGSmClWVEqQOWO9iJYF5NT18K1ki9lzoCC/7dG6aPp+EdKvmFRCayRb/ypCqNmpM+VIuNXEJ/kZ23P5Odh0oe0+eo7VGfnpcyAFz4EydA+7lI5zUzws93aLzQg/NkS9EtOVAedvUyqA7oatp3CUWmO4YKwQ7g5SChel/TggJi+SyZBrx6+V8RbGyyO7NjnTsjKnAKvmDEvvyyQDC1mauQMrGNgM3E3eHJaRlODY1oTLH9H63pVMKDbE5LK+ECBm0OiJI/PkM0gmtu7RdqzP0Zvdj0PDoOuwR9vHk63OSIvq1V3HlB85XwHConLgBLeYjxovOQ55adTtsWkqZGn5RJdTBBacojEh3hC+1A0AlzLPebWhemdJAb0xB69HiAIIpgSF5SKDajWNxyvrUOhsoyHDuqAbD/Y/fFKQgkNo5s0l/NbEdy9LP3dvfzaFGt52jW2/MLbTTmiS3juXgBCd/OeuwtLsbTkxOPepXcqy2zYD/9vPcC0+6mQUlH1m5Ugnr7pUu5QDoKTlMSIJk0WZMpTStdbrOJ/1GNzbaQugLEnAxIRiIgZobuWJb89pLUzDvV0dmW6XQZ8z3gXCPqr6Eq7LR2RYTdDJJJ/7AL5lVVFsk95I4j8jF7LVehaUinAhrc1fk0kR2nBmxaOtICQT0+i7pUQTIzYNKAXIWtI2pBuG0g
DKIM-Signature: a=rsa-sha256; bh=O5CC6M5vlkb2cpG01iCsnNIRW7yyd8MX2cJTPQg2lvw=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1796928570; v=1;
 b=lRP4/8J1oK6FhUdNr0jrJEUFEDx0Sq2ecCHbF7B4KAcr+lAs2BCh0uRaQh0GuF2ertZWIh/X
 ifBct5+tl9SQ1NbgpQvjldn8POFTt10HCJzJAbXjOD/3jV/TuRsNCkEntVO+l1LbS6YknGRK56y
 RYCbyt/5Mh7CHJsTfXPB2sQgDikTPBNcvg6Yodwz2yaUTsGEHBNAnBFE04gwgIs2JEB9N9HmETm
 lQHojNa0hCJ2mX8LZjWW8+rlHD0cQ/LqrR07JjT4dnTgfm5yPk9WaT+GzvQLzNdgwac9H4p2+vs
 qxWuhOBz1qg/dqKXKUyND9ywVN6F+WBcD/SfN+PqdQrjw==

Some HID sensor hubs expose primary measurements under an Ordinal 1
logical collection (HID_UP_ORDINAL | 1) alongside top-level fields that
emit zero or out-of-range NullState sentinels (e.g., 0xFF or 0xFFFF).
Currently, sensor_hub_input_get_attribute_info() can match Ordinal fields
unintentionally, and sensor_hub_raw_event() completes synchronous reads
prematurely on empty top-level fields or forwards NullState values.

Ignore HID_UP_ORDINAL fields unless explicitly requested, validate
scalar field values against [logical_minimum..logical_maximum], and
defer completion to the Ordinal 1 field when a top-level field carries
no valid non-zero measurement.

Fixes: 401ca24fb34a ("HID: sensors: introduce sensor framework")
Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
---
 drivers/hid/hid-sensor-hub.c | 339 +++++++++++++++++++++++++++++------
 1 file changed, 287 insertions(+), 52 deletions(-)

diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index 6470a290e..28d5faa3e 100644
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
@@ -519,6 +525,226 @@ static int sensor_hub_reset_resume(struct hid_device *hdev)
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
+		if (field->logical_minimum < 0)
+			val = *(const s8 *)ptr;
+		else
+			val = *(const u8 *)ptr;
+		break;
+	case 2:
+		if (field->logical_minimum < 0)
+			val = (s16)get_unaligned_le16(ptr);
+		else
+			val = (u16)get_unaligned_le16(ptr);
+		break;
+	case 4:
+		if (field->logical_minimum < 0)
+			val = (s32)get_unaligned_le32(ptr);
+		else
+			val = (u32)get_unaligned_le32(ptr);
+		break;
+	default:
+		return false;
+	}
+
+	if (out_val)
+		*out_val = val;
+
+	if (field->logical_minimum < 0)
+		return val >= field->logical_minimum &&
+		       val <= field->logical_maximum;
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
+	int j;
+
+	for (j = 0; j < max_idx; j++) {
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
+			if (sensor_hub_raw_value_in_range(gfield, raw_data + off,
+							  gsz, &gval) &&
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
+	int j;
+
+	for (j = start_idx; j < report->maxfield; j++) {
+		struct hid_field *ofield = report->field[j];
+		int osz = (ofield->report_size * ofield->report_count) / 8;
+
+		if (off + osz > size)
+			break;
+
+		if (ofield->logical == (HID_UP_ORDINAL | 1) &&
+		    ofield->maxusage &&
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
+static void sensor_hub_append_pending_chunk(struct hid_sensor_hub_device *hsdev,
+					    const u8 *ptr, int sz)
+{
+	struct sensor_hub_pending *pending = &hsdev->pending;
+	u32 avail, copy_size;
+
+	if (sz <= 0 || pending->index >= pending->max_raw_size)
+		return;
+
+	avail = pending->max_raw_size - pending->index;
+	copy_size = min_t(u32, (u32)sz, avail);
+	memcpy(pending->raw_data + pending->index, ptr, copy_size);
+	pending->index += copy_size;
+	if (pending->index >= pending->max_raw_size) {
+		pending->raw_size = pending->index;
+		pending->status = false;
+		complete(&pending->ready);
+	}
+}
+
+static void sensor_hub_store_pending_value(struct hid_sensor_hub_device *hsdev,
+					   const u8 *ptr, int sz,
+					   bool complete_now)
+{
+	struct sensor_hub_pending *pending = &hsdev->pending;
+
+	kfree(pending->raw_data);
+	pending->raw_data = kmemdup(ptr, sz, GFP_ATOMIC);
+	pending->raw_size = pending->raw_data ? sz : 0;
+	if (complete_now || !pending->raw_data) {
+		pending->status = false;
+		complete(&pending->ready);
+	}
+}
+
+static bool sensor_hub_process_pending_field(struct hid_device *hdev,
+					     struct hid_report *report,
+					     struct hid_sensor_hub_device *hsdev,
+					     const struct hid_field *field,
+					     const u8 *raw_data, int size,
+					     int field_idx, const u8 *ptr,
+					     int sz)
+{
+	struct sensor_hub_pending *pending = &hsdev->pending;
+	u32 attr_id = pending->attr_usage_id;
+	bool want_ordinal = (attr_id & HID_USAGE_PAGE) == HID_UP_ORDINAL;
+	bool is_ordinal = (field->logical & HID_USAGE_PAGE) == HID_UP_ORDINAL;
+	bool is_ordinal1 = field->logical == (HID_UP_ORDINAL | 1);
+	bool has_fallback;
+	bool valid_nonzero;
+	int next_off;
+	s64 val = 0;
+
+	if (!pending->status)
+		return false;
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
+
+	if (!is_ordinal) {
+		if (attr_id != field->usage->hid && attr_id != field->logical)
+			return false;
+
+		hid_dbg(hdev, "data was pending ...\n");
+		if (pending->max_raw_size) {
+			sensor_hub_append_pending_chunk(hsdev, ptr, sz);
+			return false;
+		}
+
+		valid_nonzero = sensor_hub_raw_value_in_range(field, ptr, sz,
+							      &val) &&
+				val != 0;
+		next_off = (ptr - raw_data) + sz;
+		has_fallback = !valid_nonzero &&
+			       sensor_hub_has_ordinal1_fallback(report, hsdev,
+								field_idx + 1,
+								next_off, size,
+								attr_id);
+		sensor_hub_store_pending_value(hsdev, ptr, sz, !has_fallback);
+		return has_fallback && pending->status;
+	}
+
+	if (!is_ordinal1 || pending->max_raw_size ||
+	    attr_id != field->usage->hid)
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
+}
+
 /*
  * Handle raw report as sent by device
  */
@@ -534,8 +760,7 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 	struct hid_collection *collection = NULL;
 	void *priv = NULL;
 	struct hid_sensor_hub_device *hsdev = NULL;
-	u32 copy_size;
-	u32 avail;
+	bool any_deferred = false;
 
 	hid_dbg(hdev, "sensor_hub_raw_event report id:0x%x size:%d type:%d\n",
 			 report->id, size, report->type);
@@ -549,67 +774,77 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 
 	spin_lock_irqsave(&pdata->lock, flags);
 
-	for (i = 0; i < report->maxfield; ++i) {
+	for (i = 0; i < report->maxfield; ++i, ptr += sz) {
+		struct hid_field *field = report->field[i];
+		bool is_ordinal;
+		bool is_ordinal1;
+
+		sz = (field->report_size * field->report_count) / 8;
+		if ((ptr - raw_data) + sz > size)
+			break;
+		if (!field->maxusage)
+			continue;
+
 		hid_dbg(hdev, "%d collection_index:%x hid:%x sz:%x\n",
-				i, report->field[i]->usage->collection_index,
-				report->field[i]->usage->hid,
-				(report->field[i]->report_size *
-					report->field[i]->report_count)/8);
-		sz = (report->field[i]->report_size *
-					report->field[i]->report_count)/8;
-		collection = &hdev->collection[
-				report->field[i]->usage->collection_index];
+				i, field->usage->collection_index,
+				field->usage->hid, sz);
+		collection = &hdev->collection[field->usage->collection_index];
 		hid_dbg(hdev, "collection->usage %x\n",
 					collection->usage);
 
 		callback = sensor_hub_get_callback(hdev,
-				report->field[i]->physical ? report->field[i]->physical :
-							     report->field[i]->application,
-				report->field[i]->usage[0].collection_index,
+				field->physical ? field->physical :
+						  field->application,
+				field->usage[0].collection_index,
 				&hsdev, &priv);
-		if (!callback) {
-			ptr += sz;
+		if (!callback)
 			continue;
+
+		is_ordinal = (field->logical & HID_USAGE_PAGE) == HID_UP_ORDINAL;
+		is_ordinal1 = field->logical == (HID_UP_ORDINAL | 1);
+
+		if (hsdev->pending.status &&
+		    sensor_hub_process_pending_field(hdev, report, hsdev, field,
+						     raw_data, size, i, ptr, sz))
+			any_deferred = true;
+
+		if (!callback->capture_sample)
+			continue;
+
+		if (!is_ordinal) {
+			u32 sample_id = field->logical ? field->logical :
+							 field->usage->hid;
+
+			callback->capture_sample(hsdev, sample_id, sz, ptr,
+						 callback->pdev);
+		} else if (is_ordinal1 &&
+			   !sensor_hub_global_field_has_value(report, hsdev,
+							      raw_data, size, i,
+							      field->usage->hid) &&
+			   sensor_hub_raw_value_in_range(field, ptr, sz, NULL)) {
+			callback->capture_sample(hsdev, field->usage->hid, sz,
+						 ptr, callback->pdev);
 		}
-		if (hsdev->pending.status && (hsdev->pending.attr_usage_id ==
-					      report->field[i]->usage->hid ||
-					      hsdev->pending.attr_usage_id ==
-					      report->field[i]->logical)) {
-			hid_dbg(hdev, "data was pending ...\n");
-			if (hsdev->pending.max_raw_size) {
-				if (hsdev->pending.index < hsdev->pending.max_raw_size) {
-					avail = hsdev->pending.max_raw_size - hsdev->pending.index;
-					copy_size = clamp(sz, 0U, avail);
-
-					memcpy(hsdev->pending.raw_data + hsdev->pending.index,
-					       ptr, copy_size);
-					hsdev->pending.index += copy_size;
-					if (hsdev->pending.index >= hsdev->pending.max_raw_size) {
-						hsdev->pending.raw_size = hsdev->pending.index;
-						complete(&hsdev->pending.ready);
-					}
-				}
-			} else {
-				hsdev->pending.raw_data = kmemdup(ptr, sz, GFP_ATOMIC);
-				if (hsdev->pending.raw_data)
-					hsdev->pending.raw_size = sz;
-				else
-					hsdev->pending.raw_size = 0;
-				complete(&hsdev->pending.ready);
+	}
+
+	if (any_deferred) {
+		struct hid_sensor_hub_callbacks_list *cb_entry;
+		unsigned long cb_flags;
+
+		spin_lock_irqsave(&pdata->dyn_callback_lock, cb_flags);
+		list_for_each_entry(cb_entry, &pdata->dyn_callback_list, list) {
+			struct hid_sensor_hub_device *c_hsdev = cb_entry->hsdev;
+
+			if (c_hsdev->pending.status &&
+			    !c_hsdev->pending.max_raw_size &&
+			    c_hsdev->pending.raw_data) {
+				c_hsdev->pending.status = false;
+				complete(&c_hsdev->pending.ready);
 			}
 		}
-		if (callback->capture_sample) {
-			if (report->field[i]->logical)
-				callback->capture_sample(hsdev,
-					report->field[i]->logical, sz, ptr,
-					callback->pdev);
-			else
-				callback->capture_sample(hsdev,
-					report->field[i]->usage->hid, sz, ptr,
-					callback->pdev);
-		}
-		ptr += sz;
+		spin_unlock_irqrestore(&pdata->dyn_callback_lock, cb_flags);
 	}
+
 	if (callback && collection && callback->send_event)
 		callback->send_event(hsdev, collection->usage,
 				callback->pdev);
-- 
2.56.1

