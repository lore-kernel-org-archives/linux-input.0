Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003135;
	b=LGCs8co7q1GLeOqQgzSCB6zqvSzShmqj9OIRgGZhj/7t8Y+CaGFDxyrBb1UBERJGZFEu
	 PXdATlMQYnBd2WwgUfR+s1lgELyDkDYazQo8cx3oY934AfqG13iUobxv+qV6fpDp7TVkF
	 TYcvHRqDQVmjLqAFanbB+Z0DQALbyqXTBf82igd4U+DCK14f89O5ZMcoGVzknlStxkMxo
	 Cb9obSmTOQCcuHBDqlJgRpuB6M1iIuaQxgxsoSwr1ONG1fs16c3+NZ7DOCAtY3xtxnFKw
	 G82ZFy/oTGHcfnjPb1JSaYRmXSrTdpvp1Ss/Aakh6EGUZspAmpoYnx6sdX8o4J8dZVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003135;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=McI/xOfYAHEiQFhbZaI3mIqHaUjUGiqK9IQyeOtF+PY=;
	b=UoFQQyJCAgkEoWyD0DyGZcHkSrHB+cliwygmDukEIBAXb9MmHkqoWBwbZU0JP8h4xF0I
	 4lmPtiPcoNUdDqUSBuOdAIe8YJbsc1dS4OPc5S9WWwGHFcHj6pDJrl7DOApoBtUaEXGod
	 uwdkWEd+ohncJUtJkMS+IwV24vy/RF9tp6QlGIM/FEzUepq6LHklNMy+hY+eKEF6V2jiR
	 T8BbBqMJPQbiQcpBJzbFkNLkR66k66FWkp2VB0hPwXWuFOWZn718SXv0/gkJpUVHx/Zk8
	 Dy75Oa0RqO7QfkcAysNec9uorS1Nhh/SbwnDPb6qvq4XNKuI0pPv4FehTWQSURgpkLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="o00IXN/E";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9695C606A31D;
	Fri, 11 Dec 2026 15:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o00IXN/E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 505C91F01564;
	Fri, 11 Dec 2026 15:32:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003135;
	bh=McI/xOfYAHEiQFhbZaI3mIqHaUjUGiqK9IQyeOtF+PY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o00IXN/EH2bugMF+PX0MtClADa0FHEvgWbkMM/hg8G9TrEyR+yTrEE4ys+JwC9ZKw
	 bfX99NJsX5um5YuXsRKD3+h5aGSrm6yKp9YScqH/9ctgz1gr8XLh7C1qrRPf2XzBN/
	 DniiGUY5BxumVdJ6YSzGiOzxKBpASyTxMGCoBOQRD6ihH3D29Ahi7NdMcMEsV75p1Z
	 ACIJCqjfEweIxwwj3r8bCtgD2pJ1ekyI1Pyog+775BejpOzJvW5m9/FpmVjVZQ5ar+
	 kSLI4JQUIOHUocsxzNpDWjhfxAPDJZz4M4t1icKxpMVDP8BFlvU195clVXTmCFXf7H
	 QwQ3Nli44RYVA==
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
Subject: [PATCH 12/12] iio: pressure: hid-sensor-press: Validate raw_len before reading samples
Date: Fri, 11 Dec 2026 15:29:26 +0000
Message-ID: <20261211153035.4095032-13-lee@kernel.org>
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

press_capture_sample() unconditionally dereferences raw_data as u32 or
s64 without checking raw_len, causing out-of-bounds reads on short HID
reports.

Handle 1-, 2-, and >= 4-byte pressure fields (returning -EINVAL on
unsupported lengths), and require raw_len >= sizeof(s64) for timestamps.

Fixes: f64a799b8a49 ("iio: hid-sensors: Added Pressure Sensor driver")
Closes: https://sashiko.dev/#/bug/linux-47e5af2a-d772-46e3-a9ec-eef6a3b60420
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/iio/pressure/hid-sensor-press.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/pressure/hid-sensor-press.c b/drivers/iio/pressure/hid-sensor-press.c
index 8b41e1461993..e15dfda34cfa 100644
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
+		default:
+			if (raw_len < sizeof(u32))
+				return -EINVAL;
+			press_state->scan.press_data = get_unaligned_le32(raw_data);
+			break;
+		}
 		ret = 0;
 		break;
 	case HID_USAGE_SENSOR_TIME_TIMESTAMP:
+		if (raw_len < sizeof(s64))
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

