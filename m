Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797500559;
	b=tUqIpluOlzcGdahZ7couf5abLqoHYwYM/afBD3dx3lY5MPLyIiSc7CDB2hF5GbHos8MP
	 v3pouLo6gjXVCBTw83r2FdG8ZAkttBtdj3MWWtt18feaRS9tb8nnM9tWAFgED0yxeU67A
	 /eTfW+81r8QlUCIZLHXG9hcB683+uNVOi5hz3bPVr8qxp4qwzPWqBzeoz3haC36FWxI94
	 BshENF7iABc/3usznRUq5RjuZEFZNnuN5TFVhqNglc97e+0fqrjaydHXWvwIA3PQ0z6u2
	 8E4re5oC3IzR4XQ7FpwWEkQ5y0rhAI2Aqgti/UClgxIh3LG49xD4R/RdZp4MjgRklMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500559;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5rEh2GToejDmA4UYMeoqcjPGN5cpdY2JB3AU4qisvCU=;
	b=s6+Fh4IDZkAZ6JoYSyjQESe9KhUrrO/xKm8DyHf36o2SbHW8CGSIa9KhInJeMETqmhme
	 mxjJlFndrseeGe1ieLfWAVlz6tXlHMOjAAdfz4ijEVdHqhUgZW0e8Rz9V5RJTZOJArmec
	 vmrMy9wOb2LrrRd0pisjam/YfDvjjiJ9nW5wtKv0lNtIl1brLytzHf4Rr0M/ZeDwwdFyI
	 Dpl8iP66QdASLa61hjmsn2FiJQyGdAsncH3pm1+kmAw+10TiPABKh2/5NpbzC15T/0s5Z
	 tA1ZCsr34v43ll/OHYrzmgAJ4qCTGmhTO+9qz17bym0qE3YPPLWDpI8bi2vTt4RVH8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VqZo9HcX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6896C606A32D
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 09:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VqZo9HcX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797500559;
	b=rjSzxFcVioEPGQnLr8GNV/ZU3Em75k9IKYdZqL7dyzfy3gCFXMGPW8xeQJnPxUzZaKgv
	 9IGzOIYVNlx96nKOhvPNjjK2DPa1a9xhUIHeHcI4nDS7p7xW9S6A6MIZIad7DYTkDd/Ic
	 d0nSZWj5tXbNApdJp/xF/I5Yc8mKLQDJ1+UoMKL0fcy02nVaq/AXDA/xWA5vzZv4ImbGo
	 /2fN78B/wYggV9Kv1eZgigkS5/Cvwr7/I1ajcMj0qIvU5zqRghyQNCiwDXZNN6yFVP1lc
	 /ghdZAp3k3KOlwG5lhLKaeOfr486CobBNvBkjW567RLNeScvdBA1ElHIQyrgZ14DD5Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797500559;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5rEh2GToejDmA4UYMeoqcjPGN5cpdY2JB3AU4qisvCU=;
	b=OWy9rY3h5lSyNTTr7opfE3Xw2ZQMX0wsCd5yLbfz8wi6DF8kHJ/udboDKsXwQFb0wfx/
	 rIjHhzTMHqonN6Bdr3K+MDFfv32RdwJoSiO7z8lX0KiKc3rPwmYPriW1JTVdCUwn7sEai
	 HkPAoYtfjfGSR01C+7omR+CBoysLIbVJ2tm0uMp3yF7oVc1WbKlyLAwR/hOkGa8om8THF
	 4/h0VCuHTVRna0cHbJ77x7Bt6mIdMvy/pUDyZOyBt5A8GH2rNVT4AbFdGpq8y8LQR68Lt
	 Vw5d1kIApItqlNro4M2qppJdSVRZ5mehzt0J8UXBX2o674t4mI2aOLn5wM0tqvzGAFA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A2B271F01566;
	Thu, 17 Dec 2026 09:42:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500559;
	bh=5rEh2GToejDmA4UYMeoqcjPGN5cpdY2JB3AU4qisvCU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VqZo9HcXiaPKQSS3Z+g8AJJBdMKQqNMDZHbzpKeRaBvbUBae0dgrdMftoG0S0ab0I
	 UGGZyDMwPipXkgmbe9zDWdE1o9xEm9nHYgk/0DRhYoNTWpgLudbD7wCJUbLpnAsnp+
	 ZxiYu/ETYmPlFNR4Q+YyRMvXst7tC3uhGr3ag1otV+cO5NXrhv9VkiC6qmgzZoLMZn
	 8fm59N152B4Q0vsdN7i+Q4hoecbVhPf8iGHNTnAVbCiW2B78KZ2a1S929apQ1VTAE2
	 6LH34YzVK2Zu/w5nr93paKPASwWQFaB+S3p+c0a7rFa20+hT1trGBqABNs5aIE7V6L
	 yeyJR21eLvWOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2E18C54B47;
	Thu, 17 Dec 2026 09:42:38 +0000 (UTC)
From: Veltos-Core via B4 Relay <devnull+veltoscore.proton.me@kernel.org>
Date: Thu, 17 Dec 2026 17:42:35 +0800
Subject: [PATCH v4 1/3] HID: hyperx: prepare driver for additional HyperX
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
Message-Id: <20261217-hid-hyperx-stinger-v4-1-35f3fdac561e@proton.me>
References: <20261217-hid-hyperx-stinger-v4-0-35f3fdac561e@proton.me>
In-Reply-To: <20261217-hid-hyperx-stinger-v4-0-35f3fdac561e@proton.me>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Benjamin Blume <benjaminblume@posteo.de>
Cc: linux-input@vger.kernel.org, Veltos-Core <veltoscore@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797500556; l=3423;
 i=veltoscore@proton.me; s=20261208; h=from:subject:message-id;
 bh=POrkF7SNiFZ7KnTEVhAac+cUqKVw3dO6kOBobzfETPQ=;
 b=IVyLas9aC0V7gR5WxNCyYEpbvbI/yB562m1D2giGoSUlTdkJfHWbYIOdpoAncQTw2NrjaRK7p
 fF95IpXTmf9BHuh8jZOzF4AijPqjY8IdB75p8Xegyy7NkpbUw5VNEGQ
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


