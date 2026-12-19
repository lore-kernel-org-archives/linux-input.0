Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797693349;
	b=kAzyGNV39yc9SfQjKgdytYfQlkNuZcPwzsH67DsdWVoMNdeKfiI4JB0/Sw0oAw3pY6i+
	 oj1qtpDhhKvbRsi8W///szM5DbCjqvWiXl+3rSQY8marfES/MStJPiY7A0QmimrJWKcC8
	 ybNIxzCM4DQ3zbeKECSJwNnAKoWXLPZaqrMQALXEcBTHkljFAoOgWPmEVkhRl15epRR0X
	 gVaK2xJSOQ9TiygD/xpMwnmiVBlyYk0pvJTcZpZfnk2b57WD1GjFQTHxUd4hW2l8A9PS/
	 6uokvGrZyTw9Rzr1uYTe6TBwDBT2GWj1d6n5dnejc0lBVNxMzxpC+mi6hORsW9Ow16w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693349;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5rEh2GToejDmA4UYMeoqcjPGN5cpdY2JB3AU4qisvCU=;
	b=aUacyp3QohphsM7RX2mHMYU7ffAc6deAJTzHKZujmkKlD70sWOPudwf3fo0IvZyyk8hT
	 RObd0zPTYagUjx27lJD+Fzrlf/KAEm+Ryd/V9/ORBcZ1QufWPqamkzNA742WIkg81XNh7
	 wd0dKGcXDB3SJGyAmms+BiR//w5PQsXX4sHAvsqs9TtxtXuMUpC69KgCqUAGAAoRKFi7n
	 etuXtOZPgDiXQqv9QT14WeHD6Sw6UB3tEjYha4f9TyGkN1Q0p6zmtl0IpzcxAPddp98A4
	 YYdkAn53C1X7PAH1W+ML0Qy6gHGuaWU3VBQ8BMzZxMMZmgqDU6E0HMaDTqZ129RqFVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H/xpjNZT";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA69606A32F
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 15:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/xpjNZT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797693349;
	b=z/RKlO8qqtrgsTiGrmF3/iObxuhkSy6Fat+SkyDCKl7Ck6omaLjtwQPyRWIusKz0MkKK
	 Mi7eQcgyWAw3Iob6mj/xbRRBazRC3jkhJGIDUJAyjVcj5lN+z9kh2jfA0OdJely6dwCtO
	 e2jpScinfJ+/z3bvPY4CEIAcGn6RndV/i2ONO/zR6Xv1E/WjnUV/ZNGvymQB/74DfMVOw
	 s0+Z5ImVnN59v7chQYbljjcZ/qgUoD2HAhO5D/3zmBbSqTuc/hrtIBcNMQq0kizTy8hRN
	 jik77gv+HPlkbbdqbq50nDWCmOEd6WJl8IIfMZHNIeOan3YUUQAvhs9JwVIqtfyISiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797693349;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5rEh2GToejDmA4UYMeoqcjPGN5cpdY2JB3AU4qisvCU=;
	b=JT2UZaNd1/EAGc8nd4vLUVrGSO0tSQCAkaiOWqNBfJZ8V1anoH+iUqBkAqEOQoKB5n9X
	 yQZr7OcuH3ehSebAkYU7kGSHv97Y/DUlnHGX1YhXE/Mkz2lzsqGdufFv0qsNlA+wR3l0p
	 Y0301h/53Z8qChlCSMhXTW3C/mtBuCwR7Y+fqe8e4MxBqxJMsiQ5x1XUcASxzSWxogKTW
	 TuT2kN2tgZIr9puQSTBmH7+D1VbssTwfNbNVGxUAMtTuDNxFKfYkeKk8SHA3fuIPLxa74
	 b91KjJNJImHN4y54R4Ji0j0Fzxp9KKXn4GwBFU/spl6CewA4c4BsJ1h2a7we/YmJYQg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 00FA41F000DB;
	Sat, 19 Dec 2026 15:15:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693349;
	bh=5rEh2GToejDmA4UYMeoqcjPGN5cpdY2JB3AU4qisvCU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H/xpjNZTZHELsdoOePWWD1FavMkN//UcbxnquHe6Gt7JDKLxK6Be65JzhorB4m90g
	 UygsS1HPyRkolpBOecthB2KhMxxgbNmghkVZ4FAZb6K3VY0mVeH4tsLw4HwS7z9rZy
	 kSyZxiq1zO2Xm3JaVg26FoXMmlOeb5lvVGihWINsZebdP37jWIewXt/APqGHAExWVT
	 QZHoJmg/HFVKtgzBRgV7ybKI2zRdJ8WtdvDRgADC3loesFUmsmOTQa86Epy6oX+zIp
	 V/AtBPoGwjAUW2jmYjNBwqdHw4V9hOMSelahMDZ5RhHdKnOkjW/0ozWCJns01oll3r
	 7GAAYYEWP7Asg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 80D435590F;
	Sat, 19 Dec 2026 15:15:47 +0000 (UTC)
From: Veltos-Core via B4 Relay <devnull+veltoscore.proton.me@kernel.org>
Date: Sat, 19 Dec 2026 23:15:46 +0800
Subject: [PATCH v5 1/3] HID: hyperx: prepare driver for additional HyperX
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
Message-Id: <20261219-hid-hyperx-stinger-v5-1-efea142cfcd5@proton.me>
References: <20261219-hid-hyperx-stinger-v5-0-efea142cfcd5@proton.me>
In-Reply-To: <20261219-hid-hyperx-stinger-v5-0-efea142cfcd5@proton.me>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Benjamin Blume <benjaminblume@posteo.de>
Cc: linux-input@vger.kernel.org, Veltos-Core <veltoscore@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797693346; l=3423;
 i=veltoscore@proton.me; s=20261208; h=from:subject:message-id;
 bh=POrkF7SNiFZ7KnTEVhAac+cUqKVw3dO6kOBobzfETPQ=;
 b=n+QTwuaLXG6xmC5m51DP4zEf8KS1aMHWIQE8SYEuAYGSZut42Sk618YMkRgFOYU5THbVGlXpo
 yRJ0zoYQNZFAMsbA7arIWQvVhPuotDOSh0PB0Ozf7Q0DrVL1fvvdRgD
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


