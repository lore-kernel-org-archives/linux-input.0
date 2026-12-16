Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797392764;
	b=jPhT5Pm6t97tESBu4vAzVykrPlNcGoB8cUh0RS0HYTnbIVVOzfw4UCPXOZ5DUkLxwsMU
	 Rpg8ti63bKInkUPetCP5wZ/vXF2jtYyPdLy6kn/HRcfA4kO06yE8saPtZXwPkwSFFE8Oh
	 WRRlqdtPY9VNL/g6sReAARiLcV0/skGBKijnb/lweOwrBdKNIMT5MpVJGgXBrmBnbBLIq
	 jKy3M1Q4OVFsY6tUQ9onsBT/IGTfQU7o58dSuSWB2veu9ga95DL9QyUzZJO42AyYi4u64
	 ZRcCBzi/r1BWSSOsHSOzdz90T9e40phamPNhaYqGq0epKSTFrC44ICrM8OlsqY1uRtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392764;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5rEh2GToejDmA4UYMeoqcjPGN5cpdY2JB3AU4qisvCU=;
	b=abagGWJgOIgRzIMxkaOJwuX2g6WrTjBETfJ6f0QRcY5ws/QmsqAGwKe5z47nF50/Kfqv
	 JcK503aJGR+viFRf4sEVN+AapmUAGCc+VrSO0UQybGGNi9ReEq/yTs/KjjtvKSClYdnOU
	 f00zSjYSISq67PNvZzl7jSzFeENHJBpcD+0HUPLFrQMq9F18PwskoI3SoBldEtDpFMex4
	 UZyzSEgGO0Udkn67k4BZI3eV4GaBdFhbG5KX8rnoHaSBKdO4KmQOB4rY/trq0WSodeA3f
	 VzIcahRSIKo1K22i96spdKTNXq56GVwenVfQ8STDdTX/+ZqwsUdAjcl5ee123sSkNCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXgpDTc+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2170606A321
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 03:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXgpDTc+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797392764;
	b=e1OIF90gSzm1LgpCe3H8n027HRncvXqDb1/zlm4VBsd8/JTh2Tq2CW+mw7WEfzg/8TNk
	 1/OH4gbArpc512oD2IrCuViWsIPjCLGh0HwY5+u6e6euY+H5wZ7u6duTLnK/nML8Q2tLA
	 XKt6qenufNQLrmIxVNGKNYP7toCMOUtMAzeXA2janOXLMfU+t/YaKOaDQB4Esy9naFE8N
	 0hzIcbdplfzVXZ+gOSzQT76HEGhcqypRvqJV49yiVeaVBZLm+3kW1GhBSq9np1gQz/dJ7
	 bp8duq3aOueKLpfENKU0lgUifYexT2ejoQsgS/UR+sOb+sCzNMyCiJbcXCHKLEjP3XA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797392764;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5rEh2GToejDmA4UYMeoqcjPGN5cpdY2JB3AU4qisvCU=;
	b=GA0RCiEOL2/EKR7XeJn6DKeaGGHFwL3qMKDqMrDBLQM448IpfomusBCtARFmWTPO+8A8
	 wPeVOjk4v8SE6g9HzPh/87OY5qc5A/+ri4GECcrJflQof+yoX1oDdeWC+rL2NuRP/lNbv
	 3DeYTVLG9vs4lqRWGcGerqEMDnnhEcOZ/Ly0jdf3txQEgfidyXs8iPFpkeUsgXMjvevHP
	 0vFjmlnt5IVqtgldnC2ksfSvBVBTv0ebD2gxtyLMWmbfUCuaI5uAKapxZDm3+SqHrfQPD
	 Z+UEgtFvo2txyIQeefcf5gP/+PSnMzBuGsR48fd0UgF+f6RBshYzrEa14/TI8MWuW0w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 005001F01562;
	Wed, 16 Dec 2026 03:46:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392764;
	bh=5rEh2GToejDmA4UYMeoqcjPGN5cpdY2JB3AU4qisvCU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NXgpDTc+8i21czAnzzQhsTfkiR/0qG0MSuIbWL0kG1Anu/2dlMqB2/DUMwBEOMTp5
	 wYp0y5EtSsUnC4U2cAkTNR4s3HeFXgOk8Y+/qYBHMpI02cYRrqQ4O58RP/UNbsoJL3
	 VFeuuDBoxjnqZhW6h4IzcLpOnSz4MF4a4ACQMxj90ywKevvnbUjxUz6yp23UFfl1qA
	 nZ4W5baM/61OhQTzVkAwHkcJDq+sVwdy7ONzVEtTS6r5frLg6wAUQwc2mvjfpOv1RT
	 FXuOYWJLT0GymCaSq69/iDix+yTFLfT1U4PxwNBOH/C67jJU2dU18zbXM2Id6UoO0M
	 OR0q57TRMpn/w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8357C544B4;
	Wed, 16 Dec 2026 03:46:03 +0000 (UTC)
From: Veltos-Core via B4 Relay <devnull+veltoscore.proton.me@kernel.org>
Date: Wed, 16 Dec 2026 11:46:02 +0800
Subject: [PATCH v3 1/3] HID: hyperx: prepare driver for additional HyperX
 audio devices
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-hid-hyperx-stinger-v3-1-bcf874e06a1d@proton.me>
References: <20261216-hid-hyperx-stinger-v3-0-bcf874e06a1d@proton.me>
In-Reply-To: <20261216-hid-hyperx-stinger-v3-0-bcf874e06a1d@proton.me>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Benjamin Blume <benjaminblume@posteo.de>
Cc: linux-input@vger.kernel.org, Veltos-Core <veltoscore@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797392762; l=3423;
 i=veltoscore@proton.me; s=20261208; h=from:subject:message-id;
 bh=POrkF7SNiFZ7KnTEVhAac+cUqKVw3dO6kOBobzfETPQ=;
 b=DsyP0uLuBLkrfa+L6vRGYXaN+s0ZStrOH/719yWMZjiCsK30GtDTekbPhRl/2akzH8hTEciw5
 5NhujyrjChfAznmw8hTtgo8cg+uP+o+K3U3N8OOmdubYiP/QNE+Xuah
X-Developer-Key: i=veltoscore@proton.me; a=ed25519;
 pk=eVwJgZqZkdElt45bqpJ//w9AtRhTrkiLwaeIzeV08QM=
X-Endpoint-Received: by B4 Relay for veltoscore@proton.me/20261208 with
 auth_id=1796
X-Original-From: Veltos-Core <veltoscore@proton.me>
Reply-To: veltoscore@proton.me
Content-Transfer-Encoding: 7bit

From: Veltos-Core <veltoscore@proton.me>

Factor out KEY_MICMUTE state-change emission into hyperx_emit_micmute()
and store the hid_device pointer and device type in struct hyperx_drvdata
via driver_data so additional HyperX audio devices can share the driver.

No functional change for the existing HyperX QuadCast 2 microphone.

Signed-off-by: Veltos-Core <veltoscore@proton.me>
---
 drivers/hid/hid-hyperx.c | 57 +++++++++++++++++++++++++++++-------------------
 1 file changed, 34 insertions(+), 23 deletions(-)

diff --git a/drivers/hid/hid-hyperx.c b/drivers/hid/hid-hyperx.c
index 8a79c3d2a..f16d542df 100644
--- a/drivers/hid/hid-hyperx.c
+++ b/drivers/hid/hid-hyperx.c
@@ -21,12 +21,40 @@
 #define HYPERX_QC2_EVENT_MUTE	0x06
 #define HYPERX_QC2_MUTE_LEN	3
 
+enum hyperx_device_type {
+	HYPERX_QUADCAST_2,
+};
+
 struct hyperx_drvdata {
+	struct hid_device *hdev;
+	enum hyperx_device_type type;
 	struct input_dev *input;
 	bool muted;
-	bool have_state;
+	bool have_mute_state;
 };
 
+static void hyperx_emit_micmute(struct hyperx_drvdata *drvdata, bool muted)
+{
+	if (!(drvdata->hdev->claimed & HID_CLAIMED_INPUT) || !drvdata->input)
+		return;
+
+	if (drvdata->have_mute_state && muted == drvdata->muted)
+		return;
+
+	drvdata->muted = muted;
+	drvdata->have_mute_state = true;
+
+	/*
+	 * The device reports the resulting absolute state, while KEY_MICMUTE is
+	 * a momentary key that userspace acts on as a toggle. Emit one
+	 * keypress per state change.
+	 */
+	input_report_key(drvdata->input, KEY_MICMUTE, 1);
+	input_sync(drvdata->input);
+	input_report_key(drvdata->input, KEY_MICMUTE, 0);
+	input_sync(drvdata->input);
+}
+
 static int hyperx_input_configured(struct hid_device *hdev,
 				   struct hid_input *hi)
 {
@@ -49,32 +77,12 @@ static int hyperx_raw_event(struct hid_device *hdev, struct hid_report *report,
 			    u8 *data, int size)
 {
 	struct hyperx_drvdata *drvdata = hid_get_drvdata(hdev);
-	bool muted;
-
-	if (!(hdev->claimed & HID_CLAIMED_INPUT) || !drvdata->input)
-		return 0;
 
 	if (size < HYPERX_QC2_MUTE_LEN || data[0] != HYPERX_QC2_REPORT_ID ||
 	    data[1] != HYPERX_QC2_EVENT_MUTE)
 		return 0;
 
-	muted = data[2];
-	if (drvdata->have_state && muted == drvdata->muted)
-		return 0;
-
-	drvdata->muted = muted;
-	drvdata->have_state = true;
-
-	/*
-	 * The device reports the resulting absolute state, while KEY_MICMUTE is
-	 * a momentary key that userspace acts on as a toggle.  Emit one
-	 * keypress per state change.
-	 */
-	input_report_key(drvdata->input, KEY_MICMUTE, 1);
-	input_sync(drvdata->input);
-	input_report_key(drvdata->input, KEY_MICMUTE, 0);
-	input_sync(drvdata->input);
-
+	hyperx_emit_micmute(drvdata, !!data[2]);
 	return 0;
 }
 
@@ -87,6 +95,8 @@ static int hyperx_probe(struct hid_device *hdev, const struct hid_device_id *id)
 	if (!drvdata)
 		return -ENOMEM;
 
+	drvdata->hdev = hdev;
+	drvdata->type = id->driver_data;
 	hid_set_drvdata(hdev, drvdata);
 
 	ret = hid_parse(hdev);
@@ -98,7 +108,8 @@ static int hyperx_probe(struct hid_device *hdev, const struct hid_device_id *id)
 
 static const struct hid_device_id hyperx_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_HP,
-			 USB_PRODUCT_ID_HP_HYPERX_QUADCAST_2) },
+			 USB_PRODUCT_ID_HP_HYPERX_QUADCAST_2),
+	  .driver_data = HYPERX_QUADCAST_2 },
 	{ }
 };
 MODULE_DEVICE_TABLE(hid, hyperx_devices);

-- 
2.56.1


