Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.33.42.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798922135;
	b=T83Ws0fo4UL+S5pgqpXiDUvlFKkMPeCin7JsxBRYNtWtmRQH9C1CU36flPysP2iC/e8T
	 ny+ARe4X32KAiNwdGRlBo5NAQk7P1WnHl6l5kqAJSJt/BBchD5b+8VRKoMu7EF+8N1pHb
	 zEVgiLlwfBVjm9TI9P6Hnc1B6hBXY4dgfHdWhpmmhbp+aueCntchvoR4DoUpaT7WypXIs
	 E8sT3Y5pwYsjX8hLPZQF/l5MzWoxa+kL4rtDGcOJ7XfkN8v2VRP2l+vWZQz4Ms1NKbRrK
	 GH/+6XL+M4Pwd4qQzupBK7EOqCcSEMOqAQ6O159t3b+vhrTjOYOh0SD8cs2KmezaqPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798922135;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=Idj0+mSkNIYMf/q5L8zajrkyN7ZTCjHMBifJx4CX+/A=;
	b=h2q3IO/JdzJswRwjon9vHYvDyswFzzsse3RXLM6WxdCFrI1I6EeVrq65qVimKpoa8P26
	 o+S8UupO4G71tLlAdMmROUbx64fvoIDuRb5QatVlP4Y4Blqf7q5tdFbTq/Ces6C57eeGY
	 YilM5Ho65lJrvdkYqBBvN+g2tC94ACiK03Q7np0vygI1G3QkH3YqUt9MZSDlmbEW3MgOD
	 8XTWE3X8xCqdsqkTpoOVDCzmOcPtZRMIx6c+ct59liIWVHv6yMZNVfbZzWO0aJScmniMG
	 1l0auzigR3cf4O6pgBgDYYnQCdj5KrJe5LQReJs0SPmHtDLZRJCR5ZV/MpdLLjk466A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=178.33.42.204
Received: from 8.mo582.mail-out.ovh.net (8.mo582.mail-out.ovh.net [178.33.42.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEABF606A695
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 20:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEABF606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director7.ghost.mail-out.ovh.net (unknown [10.109.231.66])
	by mo582.mail-out.ovh.net (Postfix) with ESMTP id 4k1srH3xYWz5vQj
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 20:35:27 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-6qr2b (unknown [10.109.254.51])
	by director7.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 58E4AC00DF;
	Sat,  2 Jan 2027 20:35:27 +0000 (UTC)
Received: from axos-project.com ([37.59.142.103])
	by ghost-submission-5ff4cb4fd7-6qr2b with ESMTPSA
	id k/erIY5fOWsgIwgAMpkrLg:T2
	(envelope-from <ardox@axos-project.com>); Sat, 02 Jan 2027 20:35:27 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-103G00551727ac4-f4f0-4bcc-9c29-f9eb802d4f56,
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
Subject: [PATCH v5 1/8] HID: hid-sensor-hub: Refactor sensor_hub_raw_event() for readability
Date: Sat,  2 Jan 2027 21:35:37 +0100
Message-ID: <20270102203544.8354-2-ardox@axos-project.com>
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
x-ovh-tracer-id: 6885722357670275818
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTE+h53HAFchd2jz1R6PHUHHWTYkSIBirp6jITZ1RkcS7kuAGA9swryOiZ3OGd7zLlLpIrIK5Sdk9sqzdawlBflKalxP7eaANXsv7vPra6mX83lbP1l1AmuoH3QI38kW4pvboV0Rk4nJ/wXCn4oEYCegnMJxa6M8DgUYMpwrHL6nZuigk+oP5gb09OPQGAU+b6M3m0IrI28GkZuaTf6K62KgDgJ+Oa/CQVROru0D7E4X0DY+tinUwl3r1I8fCF1PM16Kydq2rDLYVIijHnABhylprgvN4bErtkkl/zKxCyBzBFexjiBFuZxpkod+XeWrzreW9C6YdzUx61qsmvLN8U2dr++WOX1Qf/atS3zDRIlyWJC1zMQBO8FLN8aikI30Aq+IEcGu8t4wUzuf5kOtua/LOjKMhp9H/OoABXoNyWjvhIa+yJaiXr4r1KtYbnVCOJ0F0P9dihveHEFRnMHjccbs+JYUxp7HgxBxlb2vGX3jmiw57Ysbe++rr7Kp4Oaus2Py8dbeaHU12IH7DDn4tyDZEf7gS8uD+tNjRP/Yw4QjAsAr6MWPm9bNfTzUTmAC45mVoBnP5k39V73GjOuXaNvS5+A1FFJnuUUgnHGXI+S3dp5zOeRU0tFmOPn3vJ75M7gaZRZqL7URv4aD5cfJKO4C2Owid7hM/dQ/DOE01RAVNg
DKIM-Signature: a=rsa-sha256; bh=Idj0+mSkNIYMf/q5L8zajrkyN7ZTCjHMBifJx4CX+/A=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798922127; v=1;
 b=2Okun7npr87r0V8aWHtIPQG/rm11wnyY8axh5+I+k3evMh/Y5Y9chXOaNNzauqUAgskEz7yr
 vbIRbQouduKhZwNCI8hMfmwlQTdLaOHQludk6Ab6HuVcSIXW/ZoQbcGQVbqhX7OsyU8b8b432i/
 PdY3GRi3q2zQMOcKdLbyPqO4gEnXjJNBHET+HuHZXdVsf9ok1xxzsZ9EH5fOVtWpMVDiKR5DXy2
 s/vL0iTUKw6Eu/qKnP/r3rHoqPO10Q8Vw1KvzcAiUK+/NnR9/S6fUlerZoh9WzerS4jJumpPlF/
 uxWmR6SvKV9Xpq7cAj2QDg+Db1uxUhG01IB4blnuMqoEA==

Factor pending field handling out of sensor_hub_raw_event() into small
helpers, introduce a local field pointer, move the report buffer pointer
advance into the loop increment, and invert the capture_sample check to
reduce indentation. Use an unsigned field size with min() so the pending
chunk helper compiles cleanly across compilers.

No functional changes intended.

Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
---
 drivers/hid/hid-sensor-hub.c | 128 +++++++++++++++++++----------------
 1 file changed, 69 insertions(+), 59 deletions(-)

diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index 6470a290e..fde1ac7fc 100644
--- a/drivers/hid/hid-sensor-hub.c
+++ b/drivers/hid/hid-sensor-hub.c
@@ -519,6 +519,54 @@ static int sensor_hub_reset_resume(struct hid_device *hdev)
 	return 0;
 }
 
+static void sensor_hub_append_pending_chunk(struct hid_sensor_hub_device *hsdev,
+					    const u8 *ptr, unsigned int sz)
+{
+	struct sensor_hub_pending *pending = &hsdev->pending;
+	u32 avail, copy_size;
+
+	if (pending->index == pending->max_raw_size)
+		return;
+
+	avail = pending->max_raw_size - pending->index;
+	copy_size = min(sz, avail);
+
+	memcpy(pending->raw_data + pending->index, ptr, copy_size);
+	pending->index += copy_size;
+	if (pending->index == pending->max_raw_size) {
+		pending->raw_size = pending->index;
+		complete(&pending->ready);
+	}
+}
+
+static void sensor_hub_store_pending_value(struct hid_sensor_hub_device *hsdev,
+					   const u8 *ptr, unsigned int sz)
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
+					     const u8 *ptr, unsigned int sz)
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
@@ -527,15 +575,13 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 {
 	int i;
 	u8 *ptr;
-	int sz;
+	unsigned int sz;
 	struct sensor_hub_data *pdata = hid_get_drvdata(hdev);
 	unsigned long flags;
 	struct hid_sensor_hub_callbacks *callback = NULL;
 	struct hid_collection *collection = NULL;
 	void *priv = NULL;
 	struct hid_sensor_hub_device *hsdev = NULL;
-	u32 copy_size;
-	u32 avail;
 
 	hid_dbg(hdev, "sensor_hub_raw_event report id:0x%x size:%d type:%d\n",
 			 report->id, size, report->type);
@@ -549,66 +595,30 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 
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
+			i, field->usage->collection_index, field->usage->hid, sz);
+		collection = &hdev->collection[field->usage->collection_index];
+		hid_dbg(hdev, "collection->usage %x\n", collection->usage);
 
 		callback = sensor_hub_get_callback(hdev,
-				report->field[i]->physical ? report->field[i]->physical :
-							     report->field[i]->application,
-				report->field[i]->usage[0].collection_index,
-				&hsdev, &priv);
-		if (!callback) {
-			ptr += sz;
+				field->physical ?: field->application,
+				field->usage[0].collection_index, &hsdev, &priv);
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
+		sample_id = field->logical ?: field->usage->hid;
+		callback->capture_sample(hsdev, sample_id, sz, ptr, callback->pdev);
 	}
 	if (callback && collection && callback->send_event)
 		callback->send_event(hsdev, collection->usage,
-- 
2.98.0

