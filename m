Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177449;
	b=Yct9IZ6KByFzXVs5G/ecE/PNp36CjSIpj1Ts47/Xr5ZGyI/F/lOhfG2TZKeOqf/7iHkm
	 1ezTbUCIETImnDAKznbGee3DvgjLcaEEqS6ClGE4eUX5j25DiXa9FXjEQLdea42+EpV8p
	 OSi9rZrSyCInRFsdfJZ9Sb+VWmJVM0rwCaUQ6iJV0p49se+pRX5DYFkRLKV6o1GX24cY9
	 RcT2C1WWL97ie5aeJW9qQPTHjhE2XISQNtX8aj8+VfVPGvGFeWJsEfuyBdOeRlhVimVq9
	 Q+LlowLvY2KfTW7Vue2Cb0IvTa0zxdMDMXIqnJGzJtEy9TZ87TcwHiTjemmk0b8cCcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177449;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EhTWcLCC5gNs1mIx50Ujkqs6LtP9+KoDquu/LvZUx6E=;
	b=VYu1JhZIhsfRNbxAfIuLxdMlZI1EFO+i/fvKB+aM/8VvuLR73gA06TZLTVvmeKxyXplr
	 MeQhXPzMkHSUMnEQC9jCmw6MPEBxb7ai1tHluYMA3iWlx8a5AmqYHqfpzO4PojWj8wBjz
	 9vuYRnOt2ykKQB0F21YhibZ3M3pS29J1XLkxhU/qJ5qgX0S+d+eHxDWgPBUVrpV+7rn8g
	 dwDV6WNF2wU9X5R0DMA3OLTjtAvRIh92yB1hPdbd1wPqg/XvaZU3H0Z9i96kWW5UX9G5z
	 ftoMo6wo43gdYpEt+XBd0q78I1lFnHFM9nP5rlfMjiM2Lj1ifzEYkFDcR2YxH2EOANA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtAt9UHE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6EAB606A327;
	Sun, 13 Dec 2026 15:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtAt9UHE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0338C1F01562;
	Sun, 13 Dec 2026 15:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177448;
	bh=EhTWcLCC5gNs1mIx50Ujkqs6LtP9+KoDquu/LvZUx6E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mtAt9UHEQmgrxZOxd8vJ2gf0JNmOipedJJdF7YicmuuNxIhdFb8TYS2rdQajp+b8X
	 uTO0iKPRQucPjKqpiLdxuCK5BI6PhN1IJi2mlx42LscUAChDHJLtRKbxxWZSdwiVl0
	 aGh5IVDNUSJex3xKesRNa9DDzn9v5Au02uYA+DrDJOLWe2bNzQP5vjj73LSjCSI0i4
	 YbAr8zMG+1pstssNbFTRqVqfRsVa5WzhSi8+CWBJYIc5jkCvRzmU3emHO+zBkYdxS0
	 7lOELgOk353FzCwTgsrEeIsRHZw+Q5AjUiHnWRvxiOJgT9rtObBMQ4ExgoeFlG2x3M
	 rkFvAi32g3AUw==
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
Subject: [PATCH v2 2/3] iio: gyro: hid-sensor-gyro-3d: Validate raw_len before reading samples
Date: Sun, 13 Dec 2026 15:56:34 +0000
Message-ID: <20261213155700.3055130-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213155700.3055130-1-lee@kernel.org>
References: <20261213155700.3055130-1-lee@kernel.org>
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
Signed-off-by: Lee Jones <lee@kernel.org>
---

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
2.56.1.987.g2ec0ab4260-goog

