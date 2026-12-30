Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.32.97.215
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637919;
	b=HGwIwJAoy/6VBrRzGoPTCraSt6t9yyfiLu5H7HFbv70lgO4JPj6bjE/0D3u5yt4Vbxof
	 PxJSMnX9k6+2tIAXLxxhlY1TWdqpy0p/MWZnl09WVz574sFM5+0X7z/Yd9O9XPdCLC1+6
	 YZ1XovmxPq8/Mdc97GvRbNDMKDAqNL/mUBQF1pGgUuNghSyeBQD2d6XO7jnJemLgPnDkB
	 Ct+zO352tDtYZlwdjKtZMo0uu7+PyQRKFMp6KuLAKlYzpjKDjKG75z6215smYp9vzH70y
	 QXcEXfdIHd0B+A+96H2VqtYmn3Ly1ZsZr5sVYMKr8NdU52Oldqa0UWr6R3Lj22SVgNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637919;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=O5CC6M5vlkb2cpG01iCsnNIRW7yyd8MX2cJTPQg2lvw=;
	b=0EmRC/87AkicUqNTMOo1qHqKGfHQt14fs1Kq3TKCOmkPvHkwXV5u4bx0k9L46XAgLCVJ
	 qAZm9BWv90Mnm3Oo2i/qVicE7g4nqMMrxtVxwefiz+nii7ZUDLmEzJg9stlruYaJB0s3M
	 bsjzSk1fQjXtPCOfFB4d8F1ALpv+57T9a04Dzq0PxmCnMEAWGIJehdYAiY7N9SoqeT1aP
	 Re/T9j24ZtDHzTJj+gfn2UOKuN97rXNmhUb+a4baBxpjTgsDyG9u8FZHq0TSFSsKEwvgn
	 V9OlfZYD98QIo/pXGP+bUO2Xpo1Ahun+CjSXrE4SEzpufJIVkdPqPFge5iU0ta6dWvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=178.32.97.215
Received: from 14.mo550.mail-out.ovh.net (14.mo550.mail-out.ovh.net [178.32.97.215])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A090606A335
	for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 13:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A090606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director11.ghost.mail-out.ovh.net (unknown [10.110.43.155])
	by mo550.mail-out.ovh.net (Postfix) with ESMTP id 4jzrkb1z8qz5xH0
	for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 13:38:31 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-c7prl (unknown [10.110.168.82])
	by director11.ghost.mail-out.ovh.net (Postfix) with ESMTPS id E34BEC2A02;
	Wed, 30 Dec 2026 13:38:30 +0000 (UTC)
Received: from axos-project.com ([37.59.142.109])
	by ghost-submission-5ff4cb4fd7-c7prl with ESMTPSA
	id rOGrCFYJNWswEgMAryvmLw:T2
	(envelope-from <ardox@axos-project.com>); Wed, 30 Dec 2026 13:38:30 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-109S003503cce76-25ba-4a32-9f45-bd21cc76e9e2,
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
Subject: [PATCH v3 1/4] HID: hid-sensor-hub: Support Ordinal 1 fallback and filter NullState values
Date: Wed, 30 Dec 2026 14:38:37 +0100
Message-ID: <20261230133840.35156-2-ardox@axos-project.com>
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
x-ovh-tracer-id: 673006672148949738
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGswId2RauQOdqz9HNgpTmqTLRVtUaRzxCehlBhxX65VITMcA0f97l8tXCqZ4KAph4ymY8/ZPV6Te1V3qLiemNfKYV9XFOnKDsIDj13Sy/KweLycFSDtBePljET8k8zi4w4KFEHg+0CNJHaRRt9yi8UZbIchtl8BcV1JjzHNhAqyVJhUrDwjIBzdILfL5lDqhFdN5GTd8OseA92o23cgPprV4NDe0rSCNoR4aW+VLPsUpZ6pIqgpvjKucy9piLqu6Usjn4CDFrYA/mX6GCIihwmKlwy3zuaFmgM+X32V3BWuMd7pO7z8+puxrLfcEBixDWpWgcP4CNSEyJ4WxKgTiufUWu8o3TI+n/tusl4wyFE5vwNKdB3nXisWYPv7ZUG6loTWOZcigV0rP8uU9y3KuUWVY17SUJYYShv0ka13GQLbfg5joVVmA7cr5xHYv+W5IHzwfhtKSZRaiL2PVuLl3eT+UbJ/cks8Fzm/f/sBxJUWiC4c53zOp5/ZPlFm2e008fewdAUlOfRQcfVLCVUQ18TH6ORWHV++sgzQHlWviBOV3mJ1ADDVqtvhMrYORVjSMkA7kYrp2YhQ5YSxOwXPta3Eym6c5O4LadxQ5ARasjJVcFIY2THRx1dGiWvU6KuBULeApkXd/ja6v89raGf8kFbJC2yvm9rT2JqFo80JeUlDQ
DKIM-Signature: a=rsa-sha256; bh=O5CC6M5vlkb2cpG01iCsnNIRW7yyd8MX2cJTPQg2lvw=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798637911; v=1;
 b=nXZW86OI0A+tfdFG0czpTfjT2KuZppdx/lQmQdicPopQSCIAaGFWlMEvpFR8VrhC2eFuyCMQ
 XGItXj1jhomlKi4Xa71m0syT4I5H8cCAScejL4NJmh6Wgo74T1+qzl6z49v+LrA6d0zBlAeWZXg
 VBdb4s5oNzE+VgXEK/hEU++UOLqR4dPGoQy/qPZE7U9mI+juNyUJw9gESSELzSoV0uM77D0q0vX
 Usfh/s2RicIrEAzeMM5qjNK41zpuqd8w+6aP1bhaoxZc2aaKv++GPte1iyv7jzFdEe0AcRSZoyB
 psHLQOzZtA9rkgXk7GR/h0h8WXTB4pMzV8FwAFsrIQ8fA==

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

