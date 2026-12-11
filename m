Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003120;
	b=CEKTNpNvGg3c9JlWXWEibVXzwMDOivfrDmlj7gzNEg9Qss6hgxnI1MP4xKXh5VDqiIxi
	 w6so85WpJ15ho+xb7jEz83iHgZ3Bw2s4kL5Iv1g9yTMrCyGWkrC91ZvfFkOKSQIT1tKdu
	 TQzOfSJfU0zeA+WHi5hSS4/iMENCr4rN4VGwSZNXjor6I75CxZUHfCxzZ16vb8/kaXdqk
	 596sDNN5sW1+rned14FSMsYENDexLL52NQ8n0QaBb1zcEnJWV9f9bdw2wxoi/ZCPhU9jg
	 IRkz4nLniEQoHnPBF7jLuwWv415eDd7EImkYgXeOnMOTAP6KKYLA1QK+WEFo40c8LXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003120;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=H5dAOIr/NM7lL1IPlTRFou53VD4ax4nB4zdgYUrsWkY=;
	b=qHmrzOxIxkD08D5GxspAOh/4bleoo+4Q/nLc1mPQLbZiRAUaQS6PvdrCGx5R6+3oL/3V
	 bmZU4JUWGzf4alN8HY00ZkOKf1ydMcqnpcHZqx85BwjEqwVd66EBsbDQPUucWFDa7HT+f
	 lENMKz0hDsuh9+BvkxEGLO978+EFNUBEu6v0OMDT7+0hCkbMUdDkYwuGvGeBNTk369t+8
	 bluZy+yvLNbj9X98+HYNc2Sec/44QX3WAEuXg9WkWL6+1kkVaKSzTKur5ymT04mIDG1lP
	 ZzUGgc1iv2lb6XVmO0QOmZTHKDkJnI6Zuy5fSzEUYZFTYHL44tJ2R/XAkC09GLtF0CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgfn6dXs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C37B606A68A;
	Fri, 11 Dec 2026 15:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgfn6dXs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BEA01F01562;
	Fri, 11 Dec 2026 15:31:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003120;
	bh=H5dAOIr/NM7lL1IPlTRFou53VD4ax4nB4zdgYUrsWkY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fgfn6dXswjBVmWgfv3pnTvTw6EOMPrwoUiUg0HH5mqM+53SDDiP7S8rWclpvFJP9E
	 KWjzXe28aMoIB0Y8XTJQuXgjIsiYhZNoSPP/cN0ZY2VeLO/lwcdphQlWSRopikAjV+
	 S22CHPzZ7sl6sols+5z/2VrrCOE6JSTMAgMQIXmu3G9egKP7sq70/3rCGKSkMVlJLh
	 sK5wwVA659Twq7cjLe2b4v9RXxJsk6cK16/d8/BP0Lq7cVq6wLbaa218h+uGV2Osey
	 PJvRtyWnLXxeuLRzhCBFW50LN4FoWWjwHZC/CCcY1B4v5n+1jlymVoH8d2ka+B+ByI
	 S6Tke3Cv9ARbw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jiri Kosina <jikos@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Sanjay Chitroda <sanjayembeddedse@gmail.com>,
	linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 10/12] iio: accel: hid-sensor-accel-3d: Validate raw_len before reading samples
Date: Fri, 11 Dec 2026 15:29:24 +0000
Message-ID: <20261211153035.4095032-11-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211153035.4095032-1-lee@kernel.org>
References: <20261211153035.4095032-1-lee@kernel.org>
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

accel_3d_capture_sample() unconditionally dereferences raw_data as u32
or int64_t without checking raw_len, causing out-of-bounds reads on
short HID reports.

Handle 1-, 2-, and >= 4-byte axis fields (returning -EINVAL on shorter
lengths), and require raw_len >= sizeof(int64_t) for timestamps.

Fixes: 45fe6f7d002c ("iio: hid-sensors: Added accelerometer 3D")
Closes: https://sashiko.dev/#/bug/linux-f15bac68-8eeb-4cc6-829f-e63822708ceb
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/iio/accel/hid-sensor-accel-3d.c | 29 ++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/accel/hid-sensor-accel-3d.c b/drivers/iio/accel/hid-sensor-accel-3d.c
index 386dbbda57d4..1a88e5998c5e 100644
--- a/drivers/iio/accel/hid-sensor-accel-3d.c
+++ b/drivers/iio/accel/hid-sensor-accel-3d.c
@@ -8,6 +8,7 @@
 #include <linux/platform_device.h>
 #include <linux/module.h>
 #include <linux/slab.h>
+#include <linux/unaligned.h>
 #include <linux/hid-sensor-hub.h>
 #include <linux/iio/iio.h>
 #include <linux/iio/buffer.h>
@@ -254,19 +255,37 @@ static int accel_3d_capture_sample(struct hid_sensor_hub_device *hsdev,
 	switch (usage_id) {
 	case HID_USAGE_SENSOR_ACCEL_X_AXIS:
 	case HID_USAGE_SENSOR_ACCEL_Y_AXIS:
-	case HID_USAGE_SENSOR_ACCEL_Z_AXIS:
+	case HID_USAGE_SENSOR_ACCEL_Z_AXIS: {
+		u32 sample_data;
+
+		switch (raw_len) {
+		case 1:
+			sample_data = *(u8 *)raw_data;
+			break;
+		case 2:
+			sample_data = get_unaligned_le16(raw_data);
+			break;
+		default:
+			if (raw_len < sizeof(u32))
+				return -EINVAL;
+			sample_data = get_unaligned_le32(raw_data);
+			break;
+		}
 		offset = usage_id - HID_USAGE_SENSOR_ACCEL_X_AXIS;
 		accel_state->scan.accel_val[CHANNEL_SCAN_INDEX_X + offset] =
-						*(u32 *)raw_data;
+			sample_data;
 		ret = 0;
-	break;
+		break;
+	}
 	case HID_USAGE_SENSOR_TIME_TIMESTAMP:
+		if (raw_len < sizeof(int64_t))
+			return -EINVAL;
 		accel_state->timestamp =
 			hid_sensor_convert_timestamp(
 					&accel_state->common_attributes,
-					*(int64_t *)raw_data);
+					get_unaligned_le64(raw_data));
 		ret = 0;
-	break;
+		break;
 	default:
 		break;
 	}
-- 
2.56.1.987.g2ec0ab4260-goog

