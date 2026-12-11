Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003128;
	b=3ui6jVjYeNJalh/eeTVojRSSMEkMVSxShoJ6ifhE8tItj2nX7puJRUNrowY3ijiAmJoP
	 ZitXaAlXWO/2JXF9aEfIJVubIzx7HgDtcbqeUx/jyvdvm92q+0FbHX+urT7Z6KkTyDYeu
	 1vAw04npto8N5ZS/j96yF/If6Bsn8Du1/TNQgu0MMkLvt0OHNwWmtZu+kSUSTCLb2doPb
	 fYAMEwmdpLMYSAC+nPq2xsXycnGOt746WPbU4tqNQYfqtZj4e59i9N71p8c244/eOTFo+
	 xhn2LICMlJ3MyuLwtnGOZeyYsKtsSqHb4U15acMGS5vkydHySbyq5ocxZ2BSWNPr5aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003128;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IPcdVBrh0zbwVFFHzsCh+0hor7NMc/FMwNKa0eK8A6w=;
	b=F2tJcpGAsebMaWv5/3mqbJdH40FVe2G/rXcEsl6aI4o9KtONFWIsOuJ0AVJvbWGhhNs5
	 1lsK95/nyB2TtSDVN+MQEi7Xkg3v3x7ueCx3VSxn4yguqyZsXtX8Q5t96Ud4f+WFcZy42
	 NkwrxXnh7t+JgRXLdcZCmrzfPIKwOnfWjY8f/0kuh6KqiWhviPqXqdgdLsoF2m3zRNGga
	 sZhgBe4k7AhEvVm531e3gVRC4sKhpumBaMIYmZNLPlSexg0TEW4xZYsDsYZ2u6rvbAcgC
	 lwQL495xJalpZq6zXm2AX8pM1LReJVLlEZuKsyShRyBzvyq3XkRiyY2teYDgfQotkUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NheJp6en;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2CB606A32D;
	Fri, 11 Dec 2026 15:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NheJp6en
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A950E1F01566;
	Fri, 11 Dec 2026 15:32:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003127;
	bh=IPcdVBrh0zbwVFFHzsCh+0hor7NMc/FMwNKa0eK8A6w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NheJp6enzDU11XLSwCqHltUtAjVfYsd5hM8kciTAP94XX1Wuj21d0FRzAzc1ernb6
	 GhkTefYfSCHP0zXoq1r3XkpmD50UXMjqGm22jxMejiFFwqzNttT09v5QeZMHsIfqQV
	 j/Yg5PrxFOM2xtPZjsjTW9rHZ41m7ps6IxJx2rsm4kw/kGY8HY0cId0pyKhYv0QmkG
	 kwfNIVstMAXmgC5aUEo+PPf7Op6o0MXrun/dBMPRtQmikfn0C194cTWdI1wQ5gTW2d
	 Fm56TSs9PjZm285EOvVwwbvSusYcAC/+SwKxVCqB9T9ufwmhJkqtENll4rNBFLqLNu
	 Zo0J1iaZhrrJw==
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
Subject: [PATCH 11/12] iio: gyro: hid-sensor-gyro-3d: Validate raw_len before reading samples
Date: Fri, 11 Dec 2026 15:29:25 +0000
Message-ID: <20261211153035.4095032-12-lee@kernel.org>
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

gyro_3d_capture_sample() unconditionally dereferences raw_data as u32
or s64 without checking raw_len, causing out-of-bounds reads on short
HID reports.

Handle 1-, 2-, and >= 4-byte angular velocity fields (returning -EINVAL
on unsupported lengths), and require raw_len >= sizeof(s64) for timestamps.

Fixes: c5bdbef704ba ("iio: hid-sensors: Added Gyroscope 3D")
Closes: https://sashiko.dev/#/bug/linux-ef1197d9-893b-4f37-b000-9abb089ea4fd
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/iio/gyro/hid-sensor-gyro-3d.c | 29 ++++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/gyro/hid-sensor-gyro-3d.c b/drivers/iio/gyro/hid-sensor-gyro-3d.c
index 6c1437578221..b6a77150a020 100644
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
+		default:
+			if (raw_len < sizeof(u32))
+				return -EINVAL;
+			sample_data = get_unaligned_le32(raw_data);
+			break;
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
+		if (raw_len < sizeof(s64))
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
2.56.1.987.g2ec0ab4260-goog

