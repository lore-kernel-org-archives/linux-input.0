Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.32.119.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813177;
	b=MvOdKdD11EVRNSXwt8Td+57MUGoEtO9GO6J7tUEo68f1ovqzuafAh7zGJ8PPSVPAYsfu
	 wr+MKATvN0qFf8T9Tdn1k9x1BmWgTH1friCbX0WGNDS1tHPjoBCoeXPaoDxYAjud6558H
	 xh+YZROavCq76byTTM8ljKgbs3jn7qI7j9kuSvdO2Xpmc6g7MPqUi8r/udjBFnT+R19aD
	 CPrKwDv9eEfcMzcZOKs4JvfVJGF1l7Q3OAeEwkHNhANmDFdBF8AU6WIoJv1/3uZ/KdztB
	 Awsuerc3+BR7GpbQPOeEQNCZeH16jtmC+Xm4JTxMpER2vmyaHVXbP2smlaGXwK8kaFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813177;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=LvKz5oyYETp39FLeyfjuWcv34hw1va3JuEhwl++8nCo=;
	b=jWAH1Dm/E7mMNIO6L/f5DYUMWhS2+gGq0SJqcycBWfys6jWHCwQO+QkAyaYI1gBqj6xo
	 Oamp0HKVOlrMm+jWjek+JR+htwKgT2m5RrXEv9O06JF65zpKtOSb0CudkEUihVh26Btsj
	 EyPFZONpFxc9+4N0sOxGtXWnDKT7xfBIbsW8DrgCqMuizPsn6BX4M3O09kULzNaPA2ZUP
	 n5AhwNwhI2vkrBy4cfKvQY1XrA1HQhO1yca696ceZenz/f/u0AeQNoyK1+1GM0xkbvzmW
	 J5SeXdxYifoHN27uXZRzhyy9GLsm2k9MylNyrOVDa2UDf0id1m/0RqveBb7bBGZ/ojw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=178.32.119.138
Received: from 6.mo583.mail-out.ovh.net (6.mo583.mail-out.ovh.net [178.32.119.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78445606A691
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78445606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director4.ghost.mail-out.ovh.net (unknown [10.110.0.134])
	by mo583.mail-out.ovh.net (Postfix) with ESMTP id 4k15Xv6wzXz5vwP
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:19:27 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-94qxv (unknown [10.110.58.234])
	by director4.ghost.mail-out.ovh.net (Postfix) with ESMTPS id B376EC24E7;
	Fri,  1 Jan 2027 14:19:27 +0000 (UTC)
Received: from axos-project.com ([37.59.142.96])
	by ghost-submission-5ff4cb4fd7-94qxv with ESMTPSA
	id 05kaO+61N2uhWwYA2SdpGw:T2
	(envelope-from <ardox@axos-project.com>); Fri, 01 Jan 2027 14:19:27 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-96R001d9dc3037-164e-4511-86b9-9464e484bd56,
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
Subject: [PATCH v4 1/5] HID: hid-sensor-hub: Refactor sensor_hub_raw_event() for readability
Date: Fri,  1 Jan 2027 15:19:35 +0100
Message-ID: <20270101141939.61434-2-ardox@axos-project.com>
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
x-ovh-tracer-id: 13109697040320555754
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGlg5tQQtGrs/N5YVU0wAZoS7LybuhxEoNSTIBCgoBhGaLosiW8+Zrs1fJY7GMEnUlxM5H7QJ2ifx3Kkdtx8PI1m2qa+QNjTaZbLaQtif4PJwTcFnEyGj8hkPm6qR5J+ZkwqHCTEqcWjJEgrAeoVFZFdEXfjr+yV+f3DiwTo9co37pJwinbWw43D9tMpKpg5zQHU8rAyBJkvcgHWgjIVHGMU0prV7hk3aWuMFp0hfgwJ9yv4C4w0mo61aOHS0q6E340w/9SsPRs0UmyC3TFeh14y+RYvHR2uK+XrrPo65j7c6d3jGZrTLnETLGVQwiu4y91Bxo9u805QfZW8SH+5HEARk9WP3yO6mXTZpK40HaPWAg6kfYupHHMojZBk7+AtoN5x9/EAe1gpmhstQ3++7S7gmoFsuyXIleu8EX5iLWPwCOxZR19rP/gSfgQMRJdIyqB/A5gekZnLJETseEHW1ELwN33aWmEjO3sONZw/zS3I8S1ayCa2aQcjINddfvJqJ6Q4yWx+KHCDN1KyR5rBNXEy7oaTevFVQ67f6yOm5zkZms149KC+Yb2loV6aX9qP8GbEF21MF1kLb2w/CZG1qMwFcN0QKu8jEG7x90DdllQoAyh89QK6P8HwgKCrzeaEuzKuQZpxM/AZxE3Tmx0FEO6ooOCPNugmAPLj6hTZMkY+A
DKIM-Signature: a=rsa-sha256; bh=LvKz5oyYETp39FLeyfjuWcv34hw1va3JuEhwl++8nCo=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798813168; v=1;
 b=PuOCQ73SCHid4je3IlPzFd7ayvSS8/GlS2dyelpq7oeuHBZXxk8BxcIOfIrxDdYEh7+2nCdF
 OX63owEzNUMziy9xU3fenjolGFIfFMVjBxkk/qvTLrBSRYqiXshUIan4ADQjA6M8j7JIi425ljA
 pYHgwOb0cK866HiHU2sn3qt/CxQI68QIgDPD/Lryq0dMkoLE57Z3S8+ZT9rKdVeFs8ZQX+8j9AJ
 pZZDIO+uFVTsJM1IUm6IUmNxbAe6NzeEIqCNFwdep/ghBhCMcgpehewtJX5KLxNq1AZzWE5NKqz
 iYF3qUodIwqvkndmPQ8FWIZ6og5YC3YdNf46pzfmBbong==

Factor pending field handling out of sensor_hub_raw_event() into small
helpers, introduce a local field pointer, move the report buffer pointer
advance into the loop increment, and invert the capture_sample check to
reduce indentation.

No functional changes intended.

Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
---
 drivers/hid/hid-sensor-hub.c | 126 +++++++++++++++++++----------------
 1 file changed, 69 insertions(+), 57 deletions(-)

diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index 6470a290e..9ef69c7be 100644
--- a/drivers/hid/hid-sensor-hub.c
+++ b/drivers/hid/hid-sensor-hub.c
@@ -519,6 +519,54 @@ static int sensor_hub_reset_resume(struct hid_device *hdev)
 	return 0;
 }
 
+static void sensor_hub_append_pending_chunk(struct hid_sensor_hub_device *hsdev,
+					    const u8 *ptr, int sz)
+{
+	struct sensor_hub_pending *pending = &hsdev->pending;
+	u32 avail, copy_size;
+
+	if (pending->index >= pending->max_raw_size)
+		return;
+
+	avail = pending->max_raw_size - pending->index;
+	copy_size = clamp(sz, 0U, avail);
+
+	memcpy(pending->raw_data + pending->index, ptr, copy_size);
+	pending->index += copy_size;
+	if (pending->index >= pending->max_raw_size) {
+		pending->raw_size = pending->index;
+		complete(&pending->ready);
+	}
+}
+
+static void sensor_hub_store_pending_value(struct hid_sensor_hub_device *hsdev,
+					   const u8 *ptr, int sz)
+{
+	struct sensor_hub_pending *pending = &hsdev->pending;
+
+	pending->raw_data = kmemdup(ptr, sz, GFP_ATOMIC);
+	pending->raw_size = pending->raw_data ? sz : 0;
+	complete(&pending->ready);
+}
+
+static void sensor_hub_process_pending_field(struct hid_device *hdev,
+					     struct hid_sensor_hub_device *hsdev,
+					     const struct hid_field *field,
+					     const u8 *ptr, int sz)
+{
+	struct sensor_hub_pending *pending = &hsdev->pending;
+
+	if (pending->attr_usage_id != field->usage->hid &&
+	    pending->attr_usage_id != field->logical)
+		return;
+
+	hid_dbg(hdev, "data was pending ...\n");
+	if (pending->max_raw_size)
+		sensor_hub_append_pending_chunk(hsdev, ptr, sz);
+	else
+		sensor_hub_store_pending_value(hsdev, ptr, sz);
+}
+
 /*
  * Handle raw report as sent by device
  */
@@ -534,8 +582,6 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 	struct hid_collection *collection = NULL;
 	void *priv = NULL;
 	struct hid_sensor_hub_device *hsdev = NULL;
-	u32 copy_size;
-	u32 avail;
 
 	hid_dbg(hdev, "sensor_hub_raw_event report id:0x%x size:%d type:%d\n",
 			 report->id, size, report->type);
@@ -549,66 +595,32 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 
 	spin_lock_irqsave(&pdata->lock, flags);
 
-	for (i = 0; i < report->maxfield; ++i) {
+	for (i = 0; i < report->maxfield; ++i, ptr += sz) {
+		struct hid_field *field = report->field[i];
+		u32 sample_id;
+
+		sz = (field->report_size * field->report_count) / 8;
 		hid_dbg(hdev, "%d collection_index:%x hid:%x sz:%x\n",
-				i, report->field[i]->usage->collection_index,
-				report->field[i]->usage->hid,
-				(report->field[i]->report_size *
-					report->field[i]->report_count)/8);
-		sz = (report->field[i]->report_size *
-					report->field[i]->report_count)/8;
-		collection = &hdev->collection[
-				report->field[i]->usage->collection_index];
-		hid_dbg(hdev, "collection->usage %x\n",
-					collection->usage);
+			i, field->usage->collection_index,
+			field->usage->hid, sz);
+		collection = &hdev->collection[field->usage->collection_index];
+		hid_dbg(hdev, "collection->usage %x\n", collection->usage);
 
 		callback = sensor_hub_get_callback(hdev,
-				report->field[i]->physical ? report->field[i]->physical :
-							     report->field[i]->application,
-				report->field[i]->usage[0].collection_index,
+				field->physical ? field->physical : field->application,
+				field->usage[0].collection_index,
 				&hsdev, &priv);
-		if (!callback) {
-			ptr += sz;
+		if (!callback)
 			continue;
-		}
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
-			}
-		}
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
+
+		if (hsdev->pending.status)
+			sensor_hub_process_pending_field(hdev, hsdev, field, ptr, sz);
+
+		if (!callback->capture_sample)
+			continue;
+
+		sample_id = field->logical ? field->logical : field->usage->hid;
+		callback->capture_sample(hsdev, sample_id, sz, ptr, callback->pdev);
 	}
 	if (callback && collection && callback->send_event)
 		callback->send_event(hsdev, collection->usage,
-- 
2.56.1

