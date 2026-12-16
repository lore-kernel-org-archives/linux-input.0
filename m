Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440782;
	b=xUxgiIP/fN5tiDkMhE5cpWCfFISoLFYpER+vKfX7kRCDG7LYiDtkdelDw+4uwXlCCQq1
	 m7MTPyrgy3u3RR2zjAqKYlSTErHo5OQV21EMMCa6qntXvIQYPFrkXslANSydHs86Z4+cs
	 MNUAlat3khsemkcIFJr/blkIKYyMaykaFcxkM3BP76/l9qw7lzsjaDcBRi14f6vKoagWj
	 kRNk/UunLhAlmma1o1hBhh9m03cgG8bvygeRKPmZRN4Sc/cy7fO04tquklN4cJ2Qg9CvQ
	 Xq+5OhQvFp5Jaat45QlJFbWchnMZTTdLUNXfq1ShyCiv96dOZRAqPlOtRlD8N1XyS7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440782;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=61UJep7N6GwUFmSy4LWTcnlzHUGgujj+zASSEQQkoX0=;
	b=31UIUAxGCYflQj07CDIVvt2iII+bq4kp6UaegCIsgx1UH/x+d8Mc2OQaMZffCNmHzRc+
	 YVWaL3bLpWeBXzaH5C8hWhp0qPky6rC2wGuFjwuKJiFKXnf3ZqyFn0BnUNpr6VH4pIkMo
	 bDr5oqLsIirRaBO+H50oCDZt0vep5mlybxmW9Q4x8njQh8E3es0fuoIyZN7yLo02ZiN7G
	 6zk8uNITzN9soDkq+9h3zAVEkDdMYFzfqkdi/AOQvnTpdqR72NndnR+jfUbZ3HftL73DA
	 sQMDxgjwnJXkHLLvIRk5GItQtKGBKHA+HltNwLFs2tXTVXH+1AjfYyhaFuG7xEEoUvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVxEWYjm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D67C4606A31D;
	Wed, 16 Dec 2026 17:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVxEWYjm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EEB31F00936;
	Wed, 16 Dec 2026 17:06:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440782;
	bh=61UJep7N6GwUFmSy4LWTcnlzHUGgujj+zASSEQQkoX0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JVxEWYjmWgxQvdULsHvHpV/svj5YN7Hhnm/zWFVJ1SGNxh59IeRqPcqL4nzh1Sx+v
	 tpU03nqebPa+lFpAjMepkJSOoAOyHW1+kUgzTBSKpGGUZ1JgvhfTzmVFXQcwbuk+5a
	 P5zo2QNhSIb5Ekqu18HIOoO90igi1sBqUfOLEmx5Hbnc+TLLtYx+bMWvIzzmwOnkC8
	 ywNXXSPlaz94Ot1OFUIB4N6P6mCDtfs1G7SBfI7eUwRtm1913uveJjhiUT5gQevsG2
	 RxYASb/e/zvm+ynvnFx7VchX+DVpgkyMl+wi+dx1FqkpOUnFwL2rOyLv4DWi9Colrx
	 aRarv5emn0sLQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jiri Kosina <jikos@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Sanjay Chitroda <sanjayembeddedse@gmail.com>,
	Ye Xiang <xiang.ye@intel.com>,
	linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/3] iio: gyro: hid-sensor-gyro-3d: Validate raw_len before reading samples
Date: Wed, 16 Dec 2026 17:05:35 +0000
Message-ID: <20261216170556.2647145-3-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216170556.2647145-1-lee@kernel.org>
References: <20261216170556.2647145-1-lee@kernel.org>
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

gyro_3d_capture_sample() unconditionally dereferences raw_data as u32
or s64 without checking raw_len, causing out-of-bounds reads on short
HID reports.

Handle 1-, 2-, and 4-byte angular velocity fields explicitly (returning
-EINVAL on unsupported lengths), and require raw_len == sizeof(s64) for
timestamps.

Fixes: c5bdbef704ba ("iio: hid-sensors: Added Gyroscope 3D")
Fixes: 4648cbd8fb92 ("iio: hid-sensor-gyro-3d: Add timestamp channel")
Closes: https://sashiko.dev/#/bug/linux-ef1197d9-893b-4f37-b000-9abb089ea4fd
Cc: stable@vger.kernel.org
Acked-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Fold Acked-by from Srinivas Pandruvada
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Use an explicit case 4: with default: return -EINVAL and require
   raw_len == sizeof(s64) for timestamps, per Jonathan Cameron
 - Add Fixes tag for the timestamp channel commit

 drivers/iio/gyro/hid-sensor-gyro-3d.c | 29 ++++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/gyro/hid-sensor-gyro-3d.c b/drivers/iio/gyro/hid-sensor-gyro-3d.c
index 6c1437578221..eb2963a826b4 100644
--- a/drivers/iio/gyro/hid-sensor-gyro-3d.c
+++ b/drivers/iio/gyro/hid-sensor-gyro-3d.c
@@ -8,6 +8,7 @@
 #include <linux/platform_device.h>
 #include <linux/module.h>
 #include <linux/slab.h>
+#include <linux/unaligned.h>
 #include <linux/hid-sensor-hub.h>
 #include <linux/iio/iio.h>
 #include <linux/iio/buffer.h>
@@ -206,18 +207,36 @@ static int gyro_3d_capture_sample(struct hid_sensor_hub_device *hsdev,
 	switch (usage_id) {
 	case HID_USAGE_SENSOR_ANGL_VELOCITY_X_AXIS:
 	case HID_USAGE_SENSOR_ANGL_VELOCITY_Y_AXIS:
-	case HID_USAGE_SENSOR_ANGL_VELOCITY_Z_AXIS:
+	case HID_USAGE_SENSOR_ANGL_VELOCITY_Z_AXIS: {
+		u32 sample_data;
+
+		switch (raw_len) {
+		case 1:
+			sample_data = *(u8 *)raw_data;
+			break;
+		case 2:
+			sample_data = get_unaligned_le16(raw_data);
+			break;
+		case 4:
+			sample_data = get_unaligned_le32(raw_data);
+			break;
+		default:
+			return -EINVAL;
+		}
 		offset = usage_id - HID_USAGE_SENSOR_ANGL_VELOCITY_X_AXIS;
 		gyro_state->scan.gyro_val[CHANNEL_SCAN_INDEX_X + offset] =
-				*(u32 *)raw_data;
+			sample_data;
 		ret = 0;
-	break;
+		break;
+	}
 	case HID_USAGE_SENSOR_TIME_TIMESTAMP:
+		if (raw_len != sizeof(s64))
+			return -EINVAL;
 		gyro_state->timestamp =
 			hid_sensor_convert_timestamp(&gyro_state->common_attributes,
-						     *(s64 *)raw_data);
+						     get_unaligned_le64(raw_data));
 		ret = 0;
-	break;
+		break;
 	default:
 		break;
 	}
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

