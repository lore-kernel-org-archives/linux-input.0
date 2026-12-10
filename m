Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933871;
	b=FDMJXorG52MC7aDwH2S0a3QWgy8gPd+Hq7AYlN6tIVDyrvfMxFu4pPZESexdYgY0ALLW
	 4y06OTBjh8FyCzub9/tMmZp/t2pIDq1jJmsk5oQdZ6HuPe5CvQ7L7alU4yaSZGElBlYqQ
	 hgNwzvq3DPWNZtTg62TK6wOMIdeb7OfcWkWRl8GytWD3qJYDJz9MJljtY3/Kn6M3sdpyA
	 7jKOkfq3TpEoIGp5jeaUZ1uV74gugW3dErEFSxeSs2WvKnvX5/jE89Xrg4LWTmgWSst2V
	 7fDFaFn6TfqEtzsO9LwieIjvieDq/lSw6mv6B6KjGSB/ELKkKHvbvA0vMvEoGRfWZPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933871;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pPetj5ZR3hswE1tJkMkdv2aU80/U7IgxVpMQiKqcmcQ=;
	b=Tvy3Q5eTcNDSmMC80eH9/6sw0Qb1SblVfeHm1G80LE1x73NqFbcmYL9Tk/Bo/Fk+W7qB
	 9kTP+atizfGMYA57CI7ufyXZfmQN4kIsSHxQx1nAVMlAS61Qzy0vE1xXRTa796l9xOjzD
	 ufIiLJq+cd4i5S++k0wlZCRC4nURy2ilyyP7BJ85YYa5LIfUOocVK3nkZWH7kJjsCPFOP
	 30c4Qg1tSBaMwbDpw9mKAm+fFguZHo3qdgUFFFVZw17FuvJDu7Lont5cjkZ5ddfUiAupy
	 j3VJCTOk/ndignSS+wh1urQ2iR1VmLXIzgdx1gRanC7J1EtyaAQtlLAVCh0P7AJ9wUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HL13Wbu9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB08A606A31A;
	Thu, 10 Dec 2026 20:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HL13Wbu9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A131D1F0092B;
	Thu, 10 Dec 2026 20:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933871;
	bh=pPetj5ZR3hswE1tJkMkdv2aU80/U7IgxVpMQiKqcmcQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HL13Wbu9oK2PLRNo2I0W7TGY0hlPwjyfmQlFK/90fa39QbvYVf+22sevf80NK+/8E
	 QFACgTwkrxWg9Ic1R/ypWV+mfoyuIh+9YsiAmVOofJF/oQVpOex+mneIJ7pPZ6OBDw
	 C+m2rUskD21eHGS4KvGY48fTS36ahSr1D7tYdyowrMdf0zFDfjyprEeuffbBR9euqc
	 Liu7Nw4LbnsvTEaEC68OsAiRK+l9CXhO/5aY4qpk41sSW49dSXCbDju8m/mZ9m89M8
	 pRzXHQmUAAmlXReY7WamzUzdL1H6G+ukFFaT5pdyTJ9kVVadIYA/qnhCIhDh0Y03hE
	 ul8t/Yebu8M2w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jiri Kosina <jikos@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Zhang Lixu <lixu.zhang@intel.com>,
	linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 04/10] HID: sensor-hub: Serialise synchronous read teardown under data->lock
Date: Thu, 10 Dec 2026 20:16:15 +0000
Message-ID: <20261210201714.3623433-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210201714.3623433-1-lee@kernel.org>
References: <20261210201714.3623433-1-lee@kernel.org>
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

