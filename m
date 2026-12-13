Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177457;
	b=nThtUTVTEiyt4yvF4vlQxwUfHl2EGjBRbGG/Wu46vDTOcMDeZR5q7v6KgpZK9qCsPjWZ
	 tAC1nxmjNucTvumE3aiqM7AHRWYJBtxFrYcEh1VdKfUuqtfRqzJ/pkpoUG7LwtUOjpmes
	 fxW+1fL1uW77ZHWdxCHqy3QJjZmcxZ1no7ZUiVPrtcPFvBwdpJiSITVTGf8Jc6zKTwSFQ
	 dIObH2PT6D6ordIvcK3sUrCYFQMUMIXA04JAjJJjABJk3jU7+1m3gU+bInCJG8RZCuvNS
	 H4NA0AMUFaut7yyGMzfKdxFZ6viCohth7ukrrw6a5BIOEif1v4BR84sGIIz40KOnOoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177457;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UAKi0vPDRwuCONjNBaZLl6OeV4jhFfsNze4eDbESP4s=;
	b=SiC4d2pOUIclyRUrlG6/u63RqGLezY+fFCeA2Ugz5LPhr2LHNKVn6fksKYfTbp3PXA/W
	 DeSu3nxxdIRRtdvCitRVrWt0DNQRk093ghBfJSJxXuU9RI0Lrryxt0S2R2OVEkjnAwqoN
	 vE0vtOrHYy1E+X+/5XU/RiyTiPNj5MzXKxc7BszW+Mgwk3qUhnkuyb8eX42dv7XxMsv/a
	 eP7rybHqz42rekLUjQYUWdD+tnsLCoxey5qitNhEqY2+L4l0E3GQhizqvGypg+wWV37JG
	 n/IxGmI8IegtJG3rfYI3EdNfWyjgOB3vw2R6xNca1dwBtz3NztqEAfZhqc/iuEK8DkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZKgAAOw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978F1606A31D;
	Sun, 13 Dec 2026 15:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZKgAAOw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22E361F00936;
	Sun, 13 Dec 2026 15:57:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177457;
	bh=UAKi0vPDRwuCONjNBaZLl6OeV4jhFfsNze4eDbESP4s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GZKgAAOw6uOHqncuPqbrsKv/TnL47uo5ThlIE49Zn4e51hAQpjHocZHIDJcRT+Cqb
	 p2cmqe2CMgpQcCnVdXVj5RowmISHFpy/NYJy8qhpr1LmAz7r3ZqAbJpy/mubTMXIn9
	 aFAMIABHorbPblgzJ2rkV9Fp2DqVYghM1qAt0qRUb/UYS07DtBI3MEs7xcjQsrsOpS
	 fCOEyfLP1/W4xMsl//cyiAf5QpzRbs3DEYwM4sx0Wpu/DCVbGdVdotuFx1TD2Ob1rV
	 geduadj7IskOpdUINWPe7IlqGoeQwlM71n4Y35mueW9Tqa9CCC/JsywzKKE3Ybbrot
	 dHwJH8Xb7WioQ==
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
	linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] iio: pressure: hid-sensor-press: Validate raw_len before reading samples
Date: Sun, 13 Dec 2026 15:56:35 +0000
Message-ID: <20261213155700.3055130-4-lee@kernel.org>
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

press_capture_sample() unconditionally dereferences raw_data as u32 or
s64 without checking raw_len, causing out-of-bounds reads on short HID
reports.

Handle 1-, 2-, and 4-byte pressure fields explicitly (returning -EINVAL
on unsupported lengths), and require raw_len == sizeof(s64) for
timestamps.

Fixes: f64a799b8a49 ("iio: hid-sensors: Added Pressure Sensor driver")
Closes: https://sashiko.dev/#/bug/linux-47e5af2a-d772-46e3-a9ec-eef6a3b60420
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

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
2.56.1.987.g2ec0ab4260-goog

