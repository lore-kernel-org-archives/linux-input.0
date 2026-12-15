Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797337193;
	b=Ul05NjGm+JT5Yi+F1dnebAxxy0a7HxjHfKLzzx7vOXz9JEYxibs+b6N+wiWkU+7qLeuX
	 lXgeHnG5VurD1HcVxKgpJ0jmNytn4q0htn6WV3by6G8rwCJfiTTRtD3kb91f+0Yqjneq5
	 xTS/YR5+HfPOTXqYMPI2ZnHZPgz7ss4JXC1VVuSN4nKYhU3p+mF3DuImcTJQ5jXl70aPE
	 9VKg0sExGvrJdlQ3sfEx6CgRPvhPSZ+gmQHzyBMmAsZUh1uS7v2DxKa7QqHhUQDoOJw8S
	 2c4v0jBbINPu+Jw41SJLJTjWkPQAApYW/uOXiPPCNYzQrreABw9ZqBMLBX7V3/2RgoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337193;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5rEh2GToejDmA4UYMeoqcjPGN5cpdY2JB3AU4qisvCU=;
	b=VYdK7GU5EpKh4BLVbTdBjmiHFGi4Lem0ppQv7yV9amLFi8KPlYAdOi4ZLb60pJs7SS09
	 Xk1+USVJp9dHhGE1juXNCLFx3mX1QTcbl3YaJWQrSr7NfwSBosLTei70Pim3ZKuAsluBB
	 9xDYR+2+yPCHdDIRtihskx/6I3iBRWQGZm0SgMq5yzD9c+3V0XTkWNgt53PIkZDn/r10E
	 +xgQJcBNmDTW/7nsp5hRE8YEeWrUwL6hucFl96gzZ2WCBja9c97avRpKUT00g9nuRM3GT
	 LxgIwrmgjozw+Zfm7i6EexteCWGwBtSsGKmluoyQLTVWYPvXuM/8zCaSQECxqBSmVug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLGKjUoz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5501606A321
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 12:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLGKjUoz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797337193;
	b=pwawyk73GsGSo9kFx9ozGX74O+mq022JFJVXkDfDfvAMJGOfJXZcr4Yk/dDq3wWAOc0U
	 rxdkitG0FBNQGRwDZdZ6KnF5VYVhAAuNDK/AwS+pHJZx0QZ61CH9sQp2tcXN2XYVmo3nl
	 CLlskmYROtWnM60WcAih/Ek/B8Vl+Y1n6TSQGVCvHyBUrM+oQTDtWuswUbd0w2hFVVt2U
	 zJQl8+KK/TjpVq1loCzsKmwH3XmU57KcxdPrzCNMw11GTOx+w7R4tXP3crQZmaKGiRc+m
	 0UGftjVO/BylKJ/QA4BtlLpZrfY0JOvu28d7a8hVB/78mY2Dp6ad6TBMpudnZ9W4f/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797337193;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5rEh2GToejDmA4UYMeoqcjPGN5cpdY2JB3AU4qisvCU=;
	b=b5/oWmkLi0zkUCopc8tzKOycbrSvTr2Gi//xr0a6TLtPsN+rd1sqH7DC3lvFZrgUAmMY
	 v31CmO6gRPX5LNfVM02i520RKLRfdf3+hGlahZMF9I6jKH/dqsjR/t0QwnLeUYgGxAsx6
	 cKZhNuHpMZcOJfJQiIlGpm7tGqjRzIjKA+czt6bqx6HA10T70cxhe+N+hyiUZfs4U8EF3
	 gis+98+LuFCxsSTDv0/bcMqCCAUtc3SvvTMgPooHQPJnPd3K2710qNe1sGMxvR8R3Q3EL
	 cxzRND/vUDBTbtjg/K4QJaEUhgHswHBUJNlWDCmP1PNH+DFEiHsdv2aWGBLRPeTEYrg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C53D11F01564;
	Tue, 15 Dec 2026 12:19:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337193;
	bh=5rEh2GToejDmA4UYMeoqcjPGN5cpdY2JB3AU4qisvCU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HLGKjUozJbU7OznqIeNVxrTP13Nr3sZZF/tHRFs3a9zn6qJb9tFJQdvkv2QX0rGyM
	 O6ZKIAogFrknuFCdTWO6Hw26qZg8UP4S8We02l2C+ih+J69Y7LLb/59FtNnYhaw5lQ
	 X0svkvmKi9a26PrDeHfH5j9+KxK3aiGAuV7qTlFrjJGGVNOxaahfj6XMTZN6rowqz2
	 9UIFr70wvpwI+9woWRCWt5kCS5C/iH/scrMOPNaz9eTe5p6gLzV6+Oaqu0uMyMeUse
	 BXKgDLQfUiWb3N6Hwr5bdicT/rHH21iwndN48NW4GqzOJIoVmH49DbZ0pdi1jjZSwX
	 qQkgzx1zipEvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4F65E54107;
	Tue, 15 Dec 2026 12:19:52 +0000 (UTC)
From: Veltos-Core via B4 Relay <devnull+veltoscore.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 20:19:50 +0800
Subject: [PATCH v2 1/3] HID: hyperx: prepare driver for additional HyperX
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
Message-Id: <20261215-hid-hyperx-stinger-v2-1-71c37bbd1e09@proton.me>
References: <20261215-hid-hyperx-stinger-v2-0-71c37bbd1e09@proton.me>
In-Reply-To: <20261215-hid-hyperx-stinger-v2-0-71c37bbd1e09@proton.me>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Benjamin Blume <benjaminblume@posteo.de>
Cc: linux-input@vger.kernel.org, Veltos-Core <veltoscore@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797337191; l=3423;
 i=veltoscore@proton.me; s=20261208; h=from:subject:message-id;
 bh=POrkF7SNiFZ7KnTEVhAac+cUqKVw3dO6kOBobzfETPQ=;
 b=ytfigIUkhhGegk3FAvhc+fOpQFVLdS8DPp1L5jHxLmiS8AzkbrZJ4O8I30dNbAMEX/55Ppecj
 9nNB+MqEc0tDRPP7WEnB+OM/sM4gYnhGn7qpL1CIH7Y3QGubAR1lpY8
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


