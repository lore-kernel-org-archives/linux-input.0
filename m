Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.60.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928579;
	b=WxEO0wS1JGmbzhokZuIrT90Z6jc8wdklNvbJVii5vjG7TSHE++RGODg4eQeu8j6OmLp6
	 txlvAHZ4GLi6Gn+IHnIydPIPymYZnJpyrIT5CMdDwObdHMxtZum7pz9bxcKJpdx0ZbrKJ
	 l4RrLwXp7rSAFZZsJit/PoZ4BhpKd8tfUPVi5pL1CAbDZlMHA0o6lP6VvAk+9tkbu4mbQ
	 B58Z9Zx/e21whBWhlwl7HreuZEvF+TrIQmFv6RspyNCMXhhZD0HqSYUZh9QrUO86ffPBg
	 LH8ntvUpfF/I3b/557ODguxmHvJj4T2AHG8wYPWIBcL3N3afnBZsifJcS2TYkovLjiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928579;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=Tr2mD2EvmPe5Q54utpnZoeh4PkKnYILCUJ53qfYAcgc=;
	b=1jg19Pnd6txsBZjG7fR/lxUxC9RlN0wnaNMFJqPH+DgbMFXp2xJa2tTEXyp/HLJ/DGi0
	 MSTHbYHSx3y2NnKX4DZcC8fFV2pxjaYOQ9oZ1yqQV+MF7hFJxoCEOWqZo2ALlVfDhPouv
	 Vv4u679AsewhkKejQy6oIBVtkmzcnucIVX97lGO8zA95K2tYdIJUM5E0EP6gTtzdzmWGl
	 Q8viXJC6aAvJC31WnSDpk212mnS6GQlGoUbGACG3FLvLQ0bt69Jy4roJMotyWSK4WDQsv
	 XiEHpQyVmSXaZ0T6cPxNI41VLFFBr4MrJF8R8e/xoxU+RTCtoSt+XtaIOC+lVAriFaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=46.105.60.232
Received: from 3.mo550.mail-out.ovh.net (3.mo550.mail-out.ovh.net [46.105.60.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E016606A6A2
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E016606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director4.ghost.mail-out.ovh.net (unknown [10.110.0.129])
	by mo550.mail-out.ovh.net (Postfix) with ESMTP id 4jlhZf5tKzz5ypJ
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:49:30 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-6sgp6 (unknown [10.111.174.226])
	by director4.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 50D73C2443;
	Thu, 10 Dec 2026 18:49:30 +0000 (UTC)
Received: from axos-project.com ([37.59.142.110])
	by ghost-submission-7ccd8bbbb6-6sgp6 with ESMTPSA
	id jY4vFjj0Gmv4QS8A3IVX6Q:T3
	(envelope-from <ardox@axos-project.com>); Thu, 10 Dec 2026 18:49:30 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-110S004e7d8ff03-ca32-4d51-9852-498566d09ab7,
                    6D0831E5C9A758DA2E89FBCDFB80E6B5C633EC0C) smtp.auth=ardox@axos-project.com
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
Subject: [PATCH v2 2/4] HID: hid-sensor-hub: Fix 1-based enum bounds on Shinetech ASUS HPD sensor
Date: Thu, 10 Dec 2026 19:49:08 +0100
Message-ID: <20261210184910.14167-3-ardox@axos-project.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210184910.14167-1-ardox@axos-project.com>
References: <20261210184910.14167-1-ardox@axos-project.com>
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
x-ovh-tracer-id: 17598378496563866346
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGSmClWVEqQOWO9iJYF5NT18K1ki9lzoCC/7dG6aPp+EdKvmFRCayRb/ypCqNmpM+VIuNXEJ/kZ23P5Odh0oe0+eo7VGfnpcyAFz4EydA+7lI5zUzws93aLzQg/NkS9EtOVAedvUyqA7oatp3CUWmO4YKwQ7g5SChel/TggJi+SyZBrx6+V8RbGyyO7NjnTsjKnAKvmDEvvyyQDC1mauQMrGNgM3E3eHJaRlODY1oTLH9H63pVMKDbE5LK+ECBm0OiJI/PkM0gmtu7RdqzP0Zvdj0PDoOuwR9vHk63OSIvq1V3HlB85XwHConLgBLeYjxovOQ55adTtsWkqZGn5RJdTA9mubmHbrjspmEEiXwlIxQ/F6MmRg+5Adr8hVfNh/50oFE7Bn3XH4xZVkbVvY4fsJCntAqQMrJUieQ/4oWq1+tn+1fRHXsYoJmeQzSYTW+7gwsB0tKV6CdnNRsw5Q7vzZDy5PWk2JdSczJ1WOYpexUfQwA6e6ASp3yy2yrjv0JV7FA1JD17YOTe+0H8u3b1VqU3sZcV5BoiLxl1tfNJqEXEgD0ElAzmqBxhV0dnGIwj3FOr/IED8H1MmwhicZPkEnlTE+/i+aobvym0SCBqt3bn+3qSDoAt/9f3aCUwPv3baiB9clndn78lVhsCCFzA2lUwy+6p7k4tDS8M2JuCc4g
DKIM-Signature: a=rsa-sha256; bh=Tr2mD2EvmPe5Q54utpnZoeh4PkKnYILCUJ53qfYAcgc=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1796928570; v=1;
 b=0KIny9b9qS2NbFlJ8pB9O08gY9kdUBw+a2o+1kKv/e2NDGMrj6fZiFrrFFSn5sXTDD0EL+yR
 kHdgbw6soIpXRwZT602qrBOMiLHgkHJWkmID/2exXrjslAMmPcgcdda+Mlepm0nf8UK7OHL5m6k
 HLwLyp0nsu2A7cYYsJPHAGIoEKIzQZ8bt0Hqa42jmk2O3zRh/vDbNPNdFEGtriyD3ZTtrXzeG71
 oyGUuNIg/XWjtRdMaW3k+8//7MiTxWRpE5AEPks9UBSnNVguyG1LIBau8yZ9xZkBy4nTtQpLQdQ
 meU6k2l6w5AW8RF5PlIJIVZkFHd4hECasTg9l7dUxkerQ==

The Human Presence Detection (HPD) sensor integrated into the Shinetech
ASUS FHD webcam (3277:0059, found on ASUS Zenbook S 16 UM5606GA) reports
1-based enum indices (1..N) in its firmware reports, while its 971-byte
HID report descriptor declares 0-based logical bounds (0..N-1) across
seven enum collections.

Verify the exact descriptor byte patterns at those offsets and shift
their logical minimum and maximum from 0..N-1 to 1..N so HID core and
hid-sensor-hub do not reject valid sensor reports as out of range.

Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
---
 drivers/hid/hid-sensor-hub.c | 45 ++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index 28d5faa3e..971685f46 100644
--- a/drivers/hid/hid-sensor-hub.c
+++ b/drivers/hid/hid-sensor-hub.c
@@ -17,6 +17,13 @@
 
 #define HID_SENSOR_HUB_ENUM_QUIRK	0x01
 
+#ifndef USB_VENDOR_ID_SHINETECH
+#define USB_VENDOR_ID_SHINETECH			0x3277
+#endif
+#ifndef USB_DEVICE_ID_SHINETECH_ASUS_FHD_CAM
+#define USB_DEVICE_ID_SHINETECH_ASUS_FHD_CAM	0x0059
+#endif
+
 /**
  * struct sensor_hub_data - Hold a instance data for a HID hub device
  * @mutex:		Mutex to serialize synchronous request.
@@ -889,6 +896,44 @@ EXPORT_SYMBOL_GPL(sensor_hub_device_close);
 static const __u8 *sensor_hub_report_fixup(struct hid_device *hdev, __u8 *rdesc,
 		unsigned int *rsize)
 {
+	/*
+	 * Shinetech ASUS FHD webcam (3277:0059) HPD sensor uses 1-based enum
+	 * indices (1..N) in firmware, but declares 0-based logical bounds
+	 * (15 00 25 0X = 0..N-1) at 7 enum collections in its 971-byte report
+	 * descriptor. Shift all 7 ranges to 1..N after verifying the bytes.
+	 */
+	if (hdev->vendor == USB_VENDOR_ID_SHINETECH &&
+	    hdev->product == USB_DEVICE_ID_SHINETECH_ASUS_FHD_CAM &&
+	    *rsize == 971) {
+		static const unsigned int enum_offsets[] = {
+			19, 44, 72, 106, 140, 450, 487
+		};
+		bool all_match = true;
+		size_t idx;
+
+		for (idx = 0; idx < ARRAY_SIZE(enum_offsets); idx++) {
+			unsigned int off = enum_offsets[idx];
+
+			if (rdesc[off] != 0x15 || rdesc[off + 1] != 0x00 ||
+			    rdesc[off + 2] != 0x25 || rdesc[off + 3] < 0x02 ||
+			    rdesc[off + 3] >= 0x7f) {
+				all_match = false;
+				break;
+			}
+		}
+
+		if (all_match) {
+			for (idx = 0; idx < ARRAY_SIZE(enum_offsets); idx++) {
+				unsigned int off = enum_offsets[idx];
+
+				rdesc[off + 1] = 0x01;
+				rdesc[off + 3] += 1;
+			}
+			hid_info(hdev,
+				 "Fixed Shinetech HPD report descriptor 1-based enum bounds\n");
+		}
+	}
+
 	/*
 	 * Checks if the report descriptor of Thinkpad Helix 2 has a logical
 	 * minimum for magnetic flux axis greater than the maximum.
-- 
2.56.1

