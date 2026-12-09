Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.59.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842596;
	b=hPDbgnHAybASSl6VhwV2OeJrpxfua8yq5Tz8VAeenBU9JkaDn0wXn28Pcbbs8C7nF1J8
	 ZZONy5Gr3hB1VdfAac0zAp9gzczzuSXcyEym1Np+zgq5Jwn5uiPSWriSIkC99RYhijr+m
	 FHSk5lEja0Jnu5RA7m/qIczjCy2epMYmhSn7RL8t9weQgN52mlBWZZeZHubNRA54aTsHB
	 kzuw7xR5byB+/2XfaIykhw2Tp+/iSqkahxqcNl0JBQc198eOHEcb96PSJ62FlV7fjRTDG
	 wkSIiLN2UvZRj23ZXTy3YLCUFzGE0LXuMYIkZFa3tQSqTqntOuB2msKoCNE1zPqYEGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842596;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=U0vzlFKoXz4a3TiOF8b33riBSg0Yt56b4WJv1n/qlqs=;
	b=eY1Nvey3uGGYH0KjvFLVSLiB3/DRpJe3jv0b3itfG2IdV5z6FUSibzTbz/xStMsNvC/i
	 LliCBeNF0KFmLoMudDke43lytB40tBm4C8Yt65Y/zVNemJK5ddTEvUGogQbt8jrOip3xe
	 bDaqhNjKtiMI6jb5mClbeT4pOOLYm8Mun+MK2H7jdfay6Y6wUeWNBV9yUKElHpj2nqcbc
	 tQJHnYdXJLtj7NJU38vLKcw12CfQ1NKWsU80TBaNv3kvoihgk7prfIdZ7o+EfllzmbNXs
	 qJkKK8Y7IiEi32uQaUDrIkXvkNPidaIK1Lb5cMxlN2O4HVs54pExlXFhMXzH7boNg5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=46.105.59.63
Received: from 4.mo575.mail-out.ovh.net (4.mo575.mail-out.ovh.net [46.105.59.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95862606A692
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 18:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95862606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director1.ghost.mail-out.ovh.net (unknown [10.110.37.5])
	by mo575.mail-out.ovh.net (Postfix) with ESMTP id 4jl4n80MBZz5vjp
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 18:56:27 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-gnqgp (unknown [10.109.231.55])
	by director1.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 56549C1299;
	Wed,  9 Dec 2026 18:56:27 +0000 (UTC)
Received: from axos-project.com ([37.59.142.114])
	by ghost-submission-7ccd8bbbb6-gnqgp with ESMTPSA
	id S6ofG1mkGWurRi0A/cY0UA:T4
	(envelope-from <ardox@axos-project.com>); Wed, 09 Dec 2026 18:56:27 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-114S00812d7ac3b-7370-4575-ae91-32d9df0cbdd3,
                    6BD4AAD100884CACF8FCF518D06D915DCB440ED9) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:88.188.1.141
From: LeVraiArdox <ardox@axos-project.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	LeVraiArdox <ardox@axos-project.com>
Subject: [PATCH 3/5] HID: hid-sensor-hub: Fix 1-based enum bounds on Shinetech ASUS HPD sensor
Date: Wed,  9 Dec 2026 19:56:32 +0100
Message-ID: <20261209185634.144123-4-ardox@axos-project.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209185634.144123-1-ardox@axos-project.com>
References: <20261209185634.144123-1-ardox@axos-project.com>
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
x-ovh-tracer-id: 11843059645670484714
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEpj/BQ+xfVL2pyYF/JAd+FSaV8CnlXmIZ4Udr6iz2M6kDgrN45Ods4tfzccdIvaWtdFbO+Rzt9KVTjr+5bdiUFBSzU9yH1i6JBZSRQaZpQ9xeXD7EiSsR+fn6Pldz4LPnq/K7CvBhLo7cES1Db0u8L7otFEY7RidSRo24ixxa7FyO0lVaLRJ0ZXOLrxURVoKLmdNFN2/2QbxfzK0OF895HzPpYKy/3M88xHvKE+hLw84Fnvn8S1kX/POKS2UW0t8vfbFWCc3v7HFgucVDHaKj9njdvDTA1soLJImztLxVJA9aq99Z1ZnfAV29/e8hASNObUbIZRtIzLyZoEVLkgFQLJg1Sbk1VQABw9U6uxe/Qcay78pXjpkWfNnVkqeGht5YRQhqmxpLVoYQuXUSMDRRcKyti6NIMFfIHlRdd3pr4wIKZw8nRXHOikNEWlgwbqnNT9iunLQJE37fVB9TgNOkK3dIz7Wqwq3tTx/IXdWwpWBSIbnEL35g1jCw+1S2fEU4fYwomCWTXWUHBaIo1reIJgklTCYcEO2WZWYyZfPru/GU+83uFjJNqbqwhjzbS9K1kY+nXK9rLUPBQg7Txe26FBRgJ0FT/MTDpWZxwORHVofRtEsFjYTDt4HyGRvgeygkXYxcS1C+xejPtNFDX9x8PRP7vecunr8NDw25JDs1MkA
DKIM-Signature: a=rsa-sha256; bh=U0vzlFKoXz4a3TiOF8b33riBSg0Yt56b4WJv1n/qlqs=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1796842588; v=1;
 b=ZtJobF08GfyDtRz78lo22dA+E4N3CjFSZPikBjG+5Scg4Epos+NEEUMWZInmwf32EPl6tAG2
 rKtQCD/qp3DUXUqy9ba7d4Z0d36A/RYlie9ZTN1inWg0BgU1DtWTfXXm00kr7sUertRUV2i2fRU
 +3i2xtCEKiwKVjSQG4a0bFaGWDcdE+mWtk+NfNJFpVdR9NydbPxN5oY/nCmlbf7SCHjqfmsL6ot
 St6GD1qAGCEyHTfnooqGiIckFUfqXu0Un6ejAjI1GYEukzI389vXhnpxvRTHJfldblwEd5vOjVx
 5MlV+Nd6GPO2IJk7snBDrNsNE27NirqarxsNnTIExJorw==

The Human Presence Detection (HPD) sensor integrated into the Shinetech
ASUS FHD webcam (3277:0059, found on ASUS Zenbook S 16 UM5606GA) reports
1-based enum indices (1..N) in its firmware reports, while its 971-byte
HID report descriptor declares 0-based logical bounds (0..N-1) across
seven enum collections.

Verify the exact descriptor byte patterns at those offsets and shift
their logical minimum and maximum from 0..N-1 to 1..N so HID core and
hid-sensor-hub do not reject valid sensor reports as out of range.

Signed-off-by: LeVraiArdox <ardox@axos-project.com>
---
 drivers/hid/hid-sensor-hub.c | 45 ++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index 3945f2331..1c6cd3798 100644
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
@@ -903,6 +910,44 @@ EXPORT_SYMBOL_GPL(sensor_hub_device_close);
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

