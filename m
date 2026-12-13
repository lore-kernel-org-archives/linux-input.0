Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181793;
	b=umsBVML8DY7orQuq+qxWNbFlvWewUG71BJ8SNNPxMXCGGsyvaGp8VfocwgRLrisINDPd
	 V5gojgFC3yx3mLlJs8z08ATgGsA0CpEuWp1KOYN98Nf5ddA/MDAdlD4xvXAnBeLH1cOeU
	 i2XQMt2NOaoxw2L1UfxSpMqL8Vgx8eczW7a4830iBCNc7Innpd1G8KZlwzMJA8axr77fR
	 ioCWG65GjoJ4t39XwGOADbEb0VOR3V/84INFqVu2L6HX3nE+7iJQXkKq37gMzmRQSVydo
	 8bcfF/OhlXgNc8TZGzuKJjE4u+oOBC6zpYlfzL5bwyFXOWBdNTa+iqsKN/PAeKdjG2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181793;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5+/h9v+lpqa3nNtd5Ya6M2Fcz0zIByH2eZ7nxmucX40=;
	b=mkOcLb/01X3UvPFPQ80HNpH4XeMWyhSzTyloJvj1/6OZUwvfvd5MospHMvRnCMMqoMKZ
	 5e+ohxEaSQG8Dhh0RZepJdclSKRkBnDUMWb3fQyO50UogZn3m/nyYxzUv3uuddnhX0wpw
	 ALX8QFReZj33o0vypn0nKXYLqL67rhrfcGQoAkAWCBJlKr7GuWQagZ+B2rkl0PRHNbj6r
	 uoJHiFX62CyW6q8UWsWxCI2SnQYJ+LNor02RluCRkPpVvLrdZDXdoLztLyH/FkaRABidj
	 5nLOsYA5uf3vo0DUvenztACbc+7isPFV2wmjRrPUWNqLGBCR4/lt7fT0cSQjCR+6mkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVHAZEZl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3812A606A31D;
	Sun, 13 Dec 2026 17:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVHAZEZl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27F8A1F01563;
	Sun, 13 Dec 2026 17:09:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181793;
	bh=5+/h9v+lpqa3nNtd5Ya6M2Fcz0zIByH2eZ7nxmucX40=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IVHAZEZlzcngC54OI+DojxiWJsS2RoZ/43mOLVQPYclm0vicoyOlDYsNhf3Hlm9Lp
	 25ntH66kxzPpNldW0YyNtoQHpCFbfJrOkfZi9MPlK04hmvFIjGSuL4FIkv15JrMwQp
	 BEBCTOq/pPutE65pA0AhqktX8M21MEym9EhbDxHtwyw1ai1I3I+uWCLamrxTzWJmYe
	 aWWOYhYI3585IBcfpWTQqaDzwy1WJ+6YVfVEzf4pgiPXYS0dJ9ir/8WQwekRdg9yCv
	 OyKe28OtBkvF6zC8C5TH3ef8a7P2jcBMKL/DPMNO2l83+FyjTSTRSbKUSC90Rjbocr
	 m+50Bk+8LLa7Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jiri Kosina <jikos@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Zhang Lixu <lixu.zhang@intel.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 4/9] HID: sensor-hub: Serialise synchronous read teardown under data->lock
Date: Sun, 13 Dec 2026 17:08:12 +0000
Message-ID: <20261213170910.3500930-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213170910.3500930-1-lee@kernel.org>
References: <20261213170910.3500930-1-lee@kernel.org>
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

sensor_hub_input_attr_read_values() and
sensor_hub_input_attr_get_raw_value() set hsdev->pending.status under
data->lock, sleep in wait_for_completion_interruptible_timeout(), and
then clear hsdev->pending.status and consume or free
hsdev->pending.raw_data without acquiring data->lock.  When a wait is
interrupted by a signal or times out while sensor_hub_raw_event() holds
the same spinlock, sensor_hub_raw_event() can memcpy() into the
caller's popped stack buffer in sensor_hub_input_attr_read_values() or
race with kfree() and leak kmemdup() allocations in
sensor_hub_input_attr_get_raw_value().

Hold data->lock when clearing hsdev->pending.status and detaching
hsdev->pending.raw_data in both helpers, and clear
hsdev->pending.status in sensor_hub_raw_event() when completing the
request so only the first matching report is consumed.

Fixes: 401ca24fb34a ("HID: sensors: introduce sensor framework")
Fixes: f784fcea4506 ("HID: sensor-hub: Add sensor_hub_input_attr_read_values() for multi-byte reads")
Closes: https://sashiko.dev/#/bug/linux-5bd5ea7c-72f9-4f22-ae1d-00915390f085
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

 drivers/hid/hid-sensor-hub.c | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index 9b91b957d912..da89e7bc7b8b 100644
--- a/drivers/hid/hid-sensor-hub.c
+++ b/drivers/hid/hid-sensor-hub.c
@@ -345,6 +345,9 @@ int sensor_hub_input_attr_read_values(struct hid_sensor_hub_device *hsdev,
 	long cycles;
 	int ret;
 
+	if (flag == SENSOR_HUB_SYNC && (!buffer || !buffer_size))
+		return -EINVAL;
+
 	report = sensor_hub_report(report_id, hsdev->hdev, HID_INPUT_REPORT);
 	if (!report)
 		return -EINVAL;
@@ -374,7 +377,10 @@ int sensor_hub_input_attr_read_values(struct hid_sensor_hub_device *hsdev,
 		else if (cycles < 0)
 			ret = cycles;
 
+		spin_lock_irqsave(&data->lock, flags);
 		hsdev->pending.status = false;
+		hsdev->pending.raw_data = NULL;
+		spin_unlock_irqrestore(&data->lock, flags);
 	}
 	mutex_unlock(hsdev->mutex_ptr);
 
@@ -414,29 +420,36 @@ int sensor_hub_input_attr_get_raw_value(struct hid_sensor_hub_device *hsdev,
 	hid_hw_request(hsdev->hdev, report, HID_REQ_GET_REPORT);
 	mutex_unlock(&data->mutex);
 	if (flag == SENSOR_HUB_SYNC) {
+		u8 *raw_data;
+
 		wait_for_completion_interruptible_timeout(
 						&hsdev->pending.ready, HZ*5);
-		switch (hsdev->pending.raw_size) {
+		spin_lock_irqsave(&data->lock, flags);
+		raw_data = hsdev->pending.raw_data;
+		switch (raw_data ? hsdev->pending.raw_size : 0) {
 		case 1:
 			if (is_signed)
-				ret_val = *(s8 *)hsdev->pending.raw_data;
+				ret_val = *(s8 *)raw_data;
 			else
-				ret_val = *(u8 *)hsdev->pending.raw_data;
+				ret_val = *(u8 *)raw_data;
 			break;
 		case 2:
 			if (is_signed)
-				ret_val = *(s16 *)hsdev->pending.raw_data;
+				ret_val = *(s16 *)raw_data;
 			else
-				ret_val = *(u16 *)hsdev->pending.raw_data;
+				ret_val = *(u16 *)raw_data;
 			break;
 		case 4:
-			ret_val = *(u32 *)hsdev->pending.raw_data;
+			ret_val = *(u32 *)raw_data;
 			break;
 		default:
 			ret_val = 0;
 		}
-		kfree(hsdev->pending.raw_data);
+		hsdev->pending.raw_data = NULL;
+		hsdev->pending.raw_size = 0;
 		hsdev->pending.status = false;
+		spin_unlock_irqrestore(&data->lock, flags);
+		kfree(raw_data);
 	}
 	mutex_unlock(hsdev->mutex_ptr);
 
@@ -625,6 +638,7 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 					hsdev->pending.index += copy_size;
 					if (hsdev->pending.index >= hsdev->pending.max_raw_size) {
 						hsdev->pending.raw_size = hsdev->pending.index;
+						hsdev->pending.status = false;
 						complete(&hsdev->pending.ready);
 					}
 				}
@@ -634,6 +648,7 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 					hsdev->pending.raw_size = sz;
 				else
 					hsdev->pending.raw_size = 0;
+				hsdev->pending.status = false;
 				complete(&hsdev->pending.ready);
 			}
 		}
-- 
2.56.1.987.g2ec0ab4260-goog

