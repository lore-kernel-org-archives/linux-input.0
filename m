Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797077070;
	b=1ZPfP7o88N3kMJEpD24R2gXIgGTKQG+c5qy8ubUY4eyuyweqj5bxtMThhGa3sdokSL8o
	 ViD95tnaed/inB6aTxY02V1YfEQ3Jlx73wCQ+ByyJqx7Xocc/4bRmIfEVnfkMDMhsl49y
	 WUOuWcAfS/s9JedPobKMGQdJJAynR5rcqKC9NgmdRf6kL65E7lHK3QcyDWYoqeIDLKBfu
	 Xy3Kp9MyxJkxqX1UMFuy1wCFNJybQ8dZW8YXZrHOosE10oi04agI73SqdVHIcGee0qqNy
	 XEKcKXDJ9ZAed69RfUMOusIXbIYg/QMeNM4oQIhqiu5LfbbvmoB5kCmhKPcB2KFLMZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797077070;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5rEh2GToejDmA4UYMeoqcjPGN5cpdY2JB3AU4qisvCU=;
	b=Qlr4m1Zs4opROdRiICRQaT5tlekVB+ZlIvOaePXXbBJiXy5M9B43N8WTowDEldwl/Wlt
	 dkHsj6NZXse+iKDBjmsNSOPs+9v5pklLQCE6hwJYpO9qTwBtfetSPMFPtFf6O05eENTe4
	 3Qo+CJCR5XpJw5m05fG1TiKsJHhvSNEhOxBYwE+ygKEjFGpSGKXRofEzfEpRNqDYE41RG
	 iKNxVydct7d6jRCT+txQ5J0toZbi/HKg4EMj0d6rOaC4tnI+rd+70bec4K+dMZpUeZEgu
	 +/dhebg+PLcggnXJ4N4MUS6mPQmZYf8+7QLUTV3HJRzc/+AKPM3Nqj9497xevGU4hdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eeg6YRZB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 695BD606A327
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 12:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eeg6YRZB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797077070;
	b=d3Y5p5OibFzoZRX2z0bEKzSgn4yCtUMBJ8RC1cfGCXpgTy+PrKH5Ntx1jQEKQqgVclvu
	 3ROKl6LIjHqD/bmzwiUTbARmaWoIneDtv1Ybw/b5ZRJ9iDcTnDIwfJtdE+IS5oEcoFZie
	 NHEbeFElvABLSQv2QBCMEPZkpyLTRFbWkiZE3+N8WwSb7txWMnTf/M/IDCa/P2wW8zv6I
	 gjhnNyrToXdqIvDhghxDbHeVTTmnc4grMAaO37j6fYOCxrNMEKhe0s7aaTHyBkXiSrSQ0
	 vokRPWpd6R8MVHfCsWLRmwnxdKfN2sPw9RZpxim0rMDV+4EV7/58/QMPRauEYdi9a+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797077070;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5rEh2GToejDmA4UYMeoqcjPGN5cpdY2JB3AU4qisvCU=;
	b=o4KVT7Tbs/11KFPj+737kvLt0WMeHAHQEOoYS2OPn8tZqZMrcky6GNJAzV4+oKO5loNS
	 semTzzVXlAq8Dd9HXkUIAfBer9wL0Q8SIDH+V4fLL0eGpi4GL+0PPljxW7yI/Z0+JaMnN
	 4S/fszPXhLJAAqdFmsNTuyIDjCv5kB0fC6/jQ0CVTIHtk2XmIfCp+Qg9gWRnNRyQK/eCq
	 uTj2Iicg30Zn5+ain7oXZRLPKmR0cXC6dGg8boE1DYE219ZQzyoyMWz2wGXnmriY+xTpn
	 NFZsp624xxuMoymgYeHo1OnceJPHkvuDLxsumaob5IXd/8dMLNiz/0zEGCahGTs8mXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7EE5A1F01562;
	Sat, 12 Dec 2026 12:04:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797077070;
	bh=5rEh2GToejDmA4UYMeoqcjPGN5cpdY2JB3AU4qisvCU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Eeg6YRZB76ylccVt+O9u9HXNCp4P+uu0xZig862zLdfTK3TtTpnESm5aDgvI8IUaZ
	 NqWB2AKxXPLLbqrK4vX6y3x9XhECpLXM6733MdTRiGx3+hUOaJGI5o7hl8mczazjzw
	 tKnV/znDppWw2Fe5wkVnzSM8pYUeV2nHW2Qv8OwENNNH0Ae4rOhmHnlGOgCT94a3Dh
	 OywruPGqhldwuDdrtCvMrJ2IEvuLCP8A8ycqa0qFc0jPu8AFxXgCmRI/QzHX9Tufbq
	 QAOXDDH0Cs4vNEfc6TliQZ9BKtmYCoJJgAMh8RniHDCV0BLwYB1fHyn3f3bQFAdPEu
	 rRdy3TsGsLglg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 02C7652E36;
	Sat, 12 Dec 2026 12:04:29 +0000 (UTC)
From: Veltos-Core via B4 Relay <devnull+veltoscore.proton.me@kernel.org>
Date: Sat, 12 Dec 2026 20:04:26 +0800
Subject: [PATCH 1/3] HID: hyperx: prepare driver for additional HyperX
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
Message-Id: <20261212-hid-hyperx-stinger-v1-1-f8a97dee9508@proton.me>
References: <20261212-hid-hyperx-stinger-v1-0-f8a97dee9508@proton.me>
In-Reply-To: <20261212-hid-hyperx-stinger-v1-0-f8a97dee9508@proton.me>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Benjamin Blume <benjaminblume@posteo.de>
Cc: linux-input@vger.kernel.org, Veltos-Core <veltoscore@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797077067; l=3423;
 i=veltoscore@proton.me; s=20261208; h=from:subject:message-id;
 bh=POrkF7SNiFZ7KnTEVhAac+cUqKVw3dO6kOBobzfETPQ=;
 b=O4rRBYQV52XxszuMR8esWGNyjUwEXBO8l6mH31CsVeiKP50vFTW4bqoa4vrUmhfG3ETXrEMvq
 FDEdHnsZRq7AiX8Hrm/8Cfd4Vj+AtVaawYSGpK1HgQ1v2TkC8bKZFHR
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


