Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440790;
	b=xlEMMhkv/PXI+LIrwBEeT1hRQKRsc/vTb5jX6+tT+s4TIha2JvCqgOQuq0OwKxwkf0+C
	 pGd1vGxAvll279qTw9xhTRxV5ohG1v013Xwe6KOidrO1NeGYWStOogunneLAzJWLH/Ffh
	 H+kMRt9kSKDr+mYqS+8RWX/evzudC3HXJmFtEcAPQAT50zLLtcjVKXwaRi6ZbJXHBOfsx
	 Q7pjxxiEtRSZDhXAGWxBZcIRXrGIz7aNdGVH7F8vOo1PqQ5DCjHBcS3gR7zfvUkSIs9hl
	 7Gw6L1/RNE6C3CX160g7cVFf6W3gvFwBjg46TkPWiDAoIL0zsVU5vY/Ju3TC0QOddBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440790;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3X/3n9B1mJHMyw9lKtDetyJzbpKB+8PcKo+j3sByErU=;
	b=nmiwqxHayF8jq10ijBnM+/2SwumvE0Seh/WP9gwoE/fow0pJanpIGGCulGePnHjOibu/
	 EgtEcfk2WTOC5Wf1TNIVF8E49f2usMblDaZXXVH7jPWQ909/Y8v5yBswmzyPFg02MaJvh
	 XtH07NZKbaSFiBnwvYDgff62IMYeCY7AHf1LndD0WtIioyePl7T6wik2RTlQpLDuYm48g
	 MvkMM6k0PhzjAfWZHXrqiXYMK227ABuaRFpgmHiLrizbqlxzR9N6zKyFSy+N4/Ui5sgXP
	 RDLRvnZQRiXvUL9cTYYsFT+hUlPXyjuXcfXvZ8NFaHs3GJFPYKnMRonH85F9tz9GGFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5r9MkZl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C299606A31D;
	Wed, 16 Dec 2026 17:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5r9MkZl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04CEE1F00936;
	Wed, 16 Dec 2026 17:06:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440790;
	bh=3X/3n9B1mJHMyw9lKtDetyJzbpKB+8PcKo+j3sByErU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k5r9MkZl+/ia3j10vs/PWVwcJLv3dLcnRYmEPeO26D3cWdHUYghcEBPLIJxbHQtFu
	 BacsNhdMk+VRlBBqOWCy4kbqxCBAsZJpFSCAMUtLKGtCS6w2SN6kn6oNkXdSMznZK1
	 7h+EkTk3RIpQafE93oRsDL7x/Tp3T5EWbPTPaeGw8y7TQaqxjSi45Bqruegrxbf2VA
	 jchwSCzbH7bwT621vHBd0L6ISVOJKTR/mX65jc1myJUwx6ViTnCSaoCCzpodr6Fsu1
	 tKBE6Gw8rmfRYeyUJ96k3EVFU5TqbxXHBEYLEPEPMNshGn3YcwZhgwiFA64VNTHJNo
	 1Q6RApBTSNriQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jiri Kosina <jikos@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Sanjay Chitroda <sanjayembeddedse@gmail.com>,
	Archana Patni <archana.patni@intel.com>,
	Ye Xiang <xiang.ye@intel.com>,
	linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 3/3] iio: pressure: hid-sensor-press: Validate raw_len before reading samples
Date: Wed, 16 Dec 2026 17:05:36 +0000
Message-ID: <20261216170556.2647145-4-lee@kernel.org>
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

press_capture_sample() unconditionally dereferences raw_data as u32 or
s64 without checking raw_len, causing out-of-bounds reads on short HID
reports.

Handle 1-, 2-, and 4-byte pressure fields explicitly (returning -EINVAL
on unsupported lengths), and require raw_len == sizeof(s64) for
timestamps.

Fixes: f64a799b8a49 ("iio: hid-sensors: Added Pressure Sensor driver")
Fixes: 3304d2b69a36 ("iio: hid-sensor-press: Add timestamp channel")
Closes: https://sashiko.dev/#/bug/linux-47e5af2a-d772-46e3-a9ec-eef6a3b60420
Cc: stable@vger.kernel.org
Acked-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Add Fixes tag for commit 3304d2b69a36 ("iio: hid-sensor-press: Add timestamp channel")
 - Fold Acked-by from Srinivas Pandruvada
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Use an explicit case 4: with default: return -EINVAL and require
   raw_len == sizeof(s64) for timestamps, per Jonathan Cameron

 drivers/iio/pressure/hid-sensor-press.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/pressure/hid-sensor-press.c b/drivers/iio/pressure/hid-sensor-press.c
index 8b41e1461993..2df8275e0432 100644
--- a/drivers/iio/pressure/hid-sensor-press.c
+++ b/drivers/iio/pressure/hid-sensor-press.c
@@ -8,6 +8,7 @@
 #include <linux/platform_device.h>
 #include <linux/module.h>
 #include <linux/slab.h>
+#include <linux/unaligned.h>
 #include <linux/hid-sensor-hub.h>
 #include <linux/iio/iio.h>
 #include <linux/iio/buffer.h>
@@ -181,12 +182,27 @@ static int press_capture_sample(struct hid_sensor_hub_device *hsdev,
 
 	switch (usage_id) {
 	case HID_USAGE_SENSOR_ATMOSPHERIC_PRESSURE:
-		press_state->scan.press_data = *(u32 *)raw_data;
+		switch (raw_len) {
+		case 1:
+			press_state->scan.press_data = *(u8 *)raw_data;
+			break;
+		case 2:
+			press_state->scan.press_data = get_unaligned_le16(raw_data);
+			break;
+		case 4:
+			press_state->scan.press_data = get_unaligned_le32(raw_data);
+			break;
+		default:
+			return -EINVAL;
+		}
 		ret = 0;
 		break;
 	case HID_USAGE_SENSOR_TIME_TIMESTAMP:
+		if (raw_len != sizeof(s64))
+			return -EINVAL;
 		press_state->timestamp = hid_sensor_convert_timestamp(
-			&press_state->common_attributes, *(s64 *)raw_data);
+			&press_state->common_attributes,
+			get_unaligned_le64(raw_data));
 		break;
 	default:
 		break;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

