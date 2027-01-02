Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.165.45.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798922136;
	b=CEiq5GOSNEwCBOtfD44FkwBjO8abiCFIUE22WZ9N4NQigYZvp0GGEL92U/SISEXrN6d7
	 vAFWa/aFDEjQzIxTIJO3e8ObH2OVOOfOFi738PQJa/xkkgCYtxwPVj1CxkiehabBTBHm/
	 qpNDGLWuiXmwR+k47pttcg2ztw7jkJPdTlLpCIpeHeYZDlezhImyu8S1SQCNhOawfdKAK
	 miBNlGO/Ve9GBDsXR7BO2utaZsIt5GueU82+oOkifRO05bnTqwFW7g7Szv84IUBS9Pb/g
	 TmRiHEP7lUA9+IMu+KUB65GlZfjkQDf28+TbhZX+vthnkoAGJtqP+/Tl+kA35HdwGQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798922136;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=4bUYl0+eBREXvbAA0Am5ri0R+fZTp3AXLrq+AJ4L+6E=;
	b=nE5SeddKMDvjhRZd66jZ0BqC6DnL/ta1AIMpyDaEVVZV6nJKfiTn8kJzxLQ7pt8Te/Ek
	 yRyj7nE4LNcCaAEhZAtujAl0q4ySk1SR9VoAR1XcwVlrzWo1k53Q+gAJ5hyKkdESQXb8m
	 grFQ8ULrq71fzsJ6jsTREulQdaO4KSAVmRLUA7xfIvLdLxLzG390DEMwaDhsVrUX5o8XB
	 gJ6jDXGAJ1gvIrdPb7w1uJSMMw+vgMTZNQxbD/WQKQ9E9YW6cy9NAnt5cpqjM18NJjOwf
	 q2DHuYMgOsbaJMmCUWXuHNrH1ZqQ1F3tfkw02aYCY39HRX5YSiIhN48KANxn+0zk/5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=188.165.45.168
Received: from 20.mo550.mail-out.ovh.net (20.mo550.mail-out.ovh.net [188.165.45.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2D5606A691
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 20:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D2D5606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director7.ghost.mail-out.ovh.net (unknown [10.110.37.10])
	by mo550.mail-out.ovh.net (Postfix) with ESMTP id 4k1srJ1hf6z5wpr
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 20:35:28 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-6qr2b (unknown [10.109.254.51])
	by director7.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 10227C00DF;
	Sat,  2 Jan 2027 20:35:28 +0000 (UTC)
Received: from axos-project.com ([37.59.142.103])
	by ghost-submission-5ff4cb4fd7-6qr2b with ESMTPSA
	id k/erIY5fOWsgIwgAMpkrLg:T4
	(envelope-from <ardox@axos-project.com>); Sat, 02 Jan 2027 20:35:28 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-103G005f522c513-a2d8-453f-b951-c80ea2a4acbb,
                    522AEA16A9A85BEF1BECC592E57EFC721AC52E62) smtp.auth=ardox@axos-project.com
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
Subject: [PATCH v5 3/8] HID: hid-sensor-hub: Fix 1-based enum bounds on Shinetech ASUS HPD sensor
Date: Sat,  2 Jan 2027 21:35:39 +0100
Message-ID: <20270102203544.8354-4-ardox@axos-project.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102203544.8354-1-ardox@axos-project.com>
References: <20270102203544.8354-1-ardox@axos-project.com>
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
x-ovh-tracer-id: 6886003834136750826
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTE+h53HAFchd2jz1R6PHUHHWTYkSIBirp6jITZ1RkcS7kuAGA9swryOiZ3OGd7zLlLpIrIK5Sdk9sqzdawlBflKalxP7eaANXsv7vPra6mX83lbP1l1AmuoH3QI38kW4pvboV0Rk4nJ/wXCn4oEYCegnMJxa6M8DgUYMpwrHL6nZuigk+oP5gb09OPQGAU+b6M3m0IrI28GkZuaTf6K62KgDgJ+Oa/CQVROru0D7E4X0DY+tinUwl3r1I8fCF1PM16Kydq2rDLYVIijHnABhylprgvN4bErtkkl/zKxCyBzBFexjiBFuZxpkod+XeWrzreW9C6YdzUx61qsmvLN8U2dPPrx1yNZr5vCm0YowxsAcwnAW2FlBRw493OLGWZC3YEsO+bDgUu09TR/17n5WAF+u25w9l7FnGN6RZ2rxEUD2aqrey7fwoafXY9MKGWem4JnBEDix6wDtdFUH7KXvNvVkckfFMGCAimBii7KYWK+wd8D4vqHtnZLIqKSCcejd+1hZu/XfG3Lzr8tSdh6xxEXNck2mudWeowmha3FhH+EQyU3vrg0ot9G0bqv/n+8f8Ejw2ugOCeI5njSUeP3dBkc8Tk/K9Grl0h5pUTnXNoRuQxm+Q9tXgVf8yeCxj1uwRcq3uuXA7T3zcd3HP2TPTk7JBsCzVuDaEvW4HVHv/W1bw
DKIM-Signature: a=rsa-sha256; bh=4bUYl0+eBREXvbAA0Am5ri0R+fZTp3AXLrq+AJ4L+6E=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798922128; v=1;
 b=ZpjDdidDJiXQam9iTY6AmKOGMcLBm5Uu89O6Msh0SlOTKQSExCh7kL5ryW5R866zSlDIk5vF
 4D2RAI49OjT7UqOIZHtZhefNffWKLAuoYSUIgi+BVjb4i8tzCYjW/qyQuAR5xapDaSxTCnb+Apr
 H/enYr4yy/08giqkRIqST4RqL1278+IyBaXRLmbrFYMRQFiWx4n/p2SjHx7doLYt1GHWCQ2IYEN
 quYlw8qSMZ76HIKzDZPBxtdahOdz+0AcZ9ebKQha6mhNPVn75Fn4lKbS8wlxtLI6qirAho46sZJ
 Kn7R5XAXUFNMjzNfd7htyIACm/OhhrN/O++sWKzo/zzHg==

The Human Presence Detection (HPD) sensor integrated into the Shinetech
ASUS FHD webcam (3277:0059, found on ASUS Zenbook S 16 UM5606GA) reports
1-based enum indices (1..N) in its firmware reports, while its 971-byte
HID report descriptor declares 0-based logical bounds (0..N-1) across
seven enum collections.

Add the Shinetech USB IDs to hid-ids.h, verify the exact descriptor byte
patterns at those seven offsets, and shift their logical minimum and
maximum from 0..N-1 to 1..N so HID core and hid-sensor-hub do not reject
valid sensor reports as out of range.

Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
---
 drivers/hid/hid-ids.h        |  3 +++
 drivers/hid/hid-sensor-hub.c | 37 ++++++++++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index cb7f16d75..140add7fe 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -1311,6 +1311,9 @@
 #define USB_VENDOR_ID_SENNHEISER	0x1395
 #define USB_DEVICE_ID_SENNHEISER_BTD500USB	0x002c
 
+#define USB_VENDOR_ID_SHINETECH		0x3277
+#define USB_DEVICE_ID_SHINETECH_ASUS_FHD_CAM	0x0059
+
 #define USB_VENDOR_ID_SIGMA_MICRO	0x1c4f
 #define USB_DEVICE_ID_SIGMA_MICRO_KEYBOARD	0x0002
 #define USB_DEVICE_ID_SIGMA_MICRO_USB_MOUSE	0x0034
diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index 84aaed925..b793e78e4 100644
--- a/drivers/hid/hid-sensor-hub.c
+++ b/drivers/hid/hid-sensor-hub.c
@@ -944,6 +944,43 @@ EXPORT_SYMBOL_GPL(sensor_hub_device_close);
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
+
+		for (size_t idx = 0; idx < ARRAY_SIZE(enum_offsets); idx++) {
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
+			for (size_t idx = 0; idx < ARRAY_SIZE(enum_offsets); idx++) {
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
2.98.0

