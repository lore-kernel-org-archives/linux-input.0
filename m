Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.33.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842595;
	b=wEDNyAela3Nc16JRVeDk/mtPQWSoDzm5AZBi0J9NVVizkQsoQaLk9h7NHK+nhpcXrIu9
	 MbFI2odATzel8LCw/kyyOT6wnpg7cdRMoFuOzbz4ZH0dxqhAjLRowzKdCSZFhB2IkcEzR
	 88bf4rHBWp+Lbch8YdlO556JQY7ePcupD18SWYJY4jT+q8MEh06EA16ug9aGCt7FZYFR7
	 AjhfYuUnkyO3KExa0tQ35YvbOPpCGWq1k8JjFkP14K+TBJWSoN6K0tH6R8fhB2E7gIu6t
	 kefcp4CLOxpvNotEtWmd/ThANWO7olAD30N68QBeSRhoO0si50A34yjJmfOKyOw87FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842595;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=3Z8tnwEV4CN3bmIAgZt6YUh7sbGGMZuN3SIx5/896x4=;
	b=yqUPfq3zVSK10bKSHRReGgSBrlTMJ74I7SDeXo2ia0N18ljfojitskl2AWMiciRh0i6S
	 fQfHKXiZGVrzvN3en/qunc0cOjaFCtzHrYZ92U1JtpdkPJymoHCE5cNZjWIE3HS96TdTh
	 kG9d/1RLu51+2lbrPzh8r14sheOiN9j/2kkSiFv5a4KCgxDTod/RET1eu9TQelYrnVCwi
	 FN1J1BSrATyptqeM+5V7AYzJxNN1hQ5sYlV/ul/vSPU10tundtljp/p+xFECa9dOhKXQP
	 uUCUV72VFOqUtwTKK9xf7/4P8RUP6LsG8khxFI+LenfLGdk3IVk5jwvelBmMNgaOKQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=46.105.33.73
Received: from 20.mo584.mail-out.ovh.net (20.mo584.mail-out.ovh.net [46.105.33.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B661606A32E
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 18:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B661606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director1.ghost.mail-out.ovh.net (unknown [10.110.58.120])
	by mo584.mail-out.ovh.net (Postfix) with ESMTP id 4jl4n71dpGz86XG
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 18:56:27 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-gnqgp (unknown [10.109.231.55])
	by director1.ghost.mail-out.ovh.net (Postfix) with ESMTPS id D45E7C12B2;
	Wed,  9 Dec 2026 18:56:26 +0000 (UTC)
Received: from axos-project.com ([37.59.142.114])
	by ghost-submission-7ccd8bbbb6-gnqgp with ESMTPSA
	id S6ofG1mkGWurRi0A/cY0UA:T3
	(envelope-from <ardox@axos-project.com>); Wed, 09 Dec 2026 18:56:26 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-114S00818dfd062-9f52-45ef-9e08-70dab9b49c0d,
                    6BD4AAD100884CACF8FCF518D06D915DCB440ED9) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:88.188.1.141
From: LeVraiArdox <ardox@axos-project.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	LeVraiArdox <ardox@axos-project.com>
Subject: [PATCH 2/5] HID: hid-sensor-hub: Support Ordinal 1 fallback and filter NullState values
Date: Wed,  9 Dec 2026 19:56:31 +0100
Message-ID: <20261209185634.144123-3-ardox@axos-project.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209185634.144123-1-ardox@axos-project.com>
References: <20261209185634.144123-1-ardox@axos-project.com>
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
x-ovh-tracer-id: 11843059645636602602
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEpj/BQ+xfVL2pyYF/JAd+FSaV8CnlXmIZ4Udr6iz2M6kDgrN45Ods4tfzccdIvaWtdFbO+Rzt9KVTjr+5bdiUFBSzU9yH1i6JBZSRQaZpQ9xeXD7EiSsR+fn6Pldz4LPnq/K7CvBhLo7cES1Db0u8L7otFEY7RidSRo24ixxa7FyO0lVaLRJ0ZXOLrxURVoKLmdNFN2/2QbxfzK0OF895HzPpYKy/3M88xHvKE+hLw84Fnvn8S1kX/POKS2UW0t8vfbFWCc3v7HFgucVDHaKj9njdvDTA1soLJImztLxVJA9aq99Z1ZnfAV29/e8hASNObUbIZRtIzLyZoEVLkgFQLDu5rgXebtV48ozaFOCpSj850tVPW40HpRKMvds0hOzpOJaHl7bZmf/5XMP1rC+sR0uUGs73VJYs1FaJcKIG8sG2aCWDjdQxD5g4Mlzf/8cjyt3F9z1/eoH2tvA515g2BT3KgmApYu7RuRkny+RjE9IVkra5DbiEh9Q96IMOUw8RsRcrbB6l4itUFFLFKWtlTRxMqvy2kKbV7drQyHoOym0YjF2OiMBYUNThdfBshTNVpC2ImphXQaKSaifpZY50S2ix+SY+Or05iCOpOnbzhDjGzwYhXnGkthfC6ubIuqpoemdjDcbmVPUGbTtef0GOP+gXXUFJ7+o9DSL1+65BDuA
DKIM-Signature: a=rsa-sha256; bh=3Z8tnwEV4CN3bmIAgZt6YUh7sbGGMZuN3SIx5/896x4=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1796842587; v=1;
 b=NXJuCXPqZrTs/22Gp0fhaoXow5Xxa2iUqdaZv/JkuuDYr8dwKGPhWRk/oQebY+J3OsTAi6Iz
 VqJuNXr8A/wZDIa+afGASRKumWtYscs87dBZ7haenYYzx/+xoPsECfumJXBiTFGIv3SlPybXkB+
 +LV18dL3yFdq4rC4vV7CgTloiGStssrUO3sp3H8l/08ghBBx11XyNdmi9RMeC5y3t0lEhtIYAYr
 YJ0LIC+dZ6GoK6xI/R4d6LPhVK2e4A5eW6xNY4yONQZkZkwrWQ93R0Icvi+WBKFNLBmxqpYe0ix
 hn7yZzWwAbuQBAIUBgv7K+4Y3ZBiHjgn3Ny14HbYk4cow==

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

Signed-off-by: LeVraiArdox <ardox@axos-project.com>
---
 drivers/hid/hid-sensor-hub.c | 338 +++++++++++++++++++++++++++++------
 1 file changed, 286 insertions(+), 52 deletions(-)

diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index 1905c1dda..3945f2331 100644
--- a/drivers/hid/hid-sensor-hub.c
+++ b/drivers/hid/hid-sensor-hub.c
@@ -468,6 +468,11 @@ int sensor_hub_input_get_attribute_info(struct hid_sensor_hub_device *hsdev,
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
@@ -534,6 +539,226 @@ static int sensor_hub_reset_resume(struct hid_device *hdev)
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
@@ -549,8 +774,7 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 	struct hid_collection *collection = NULL;
 	void *priv = NULL;
 	struct hid_sensor_hub_device *hsdev = NULL;
-	u32 copy_size;
-	u32 avail;
+	bool any_deferred = false;
 
 	hid_dbg(hdev, "sensor_hub_raw_event report id:0x%x size:%d type:%d\n",
 			 report->id, size, report->type);
@@ -564,67 +788,77 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 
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

