Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796965290;
	b=rZQ7e8xESTjcKOi3Jjvt6sj8CmH3Q5e8DlMhquVKyEOGyAu3La3OLM38acdadxe4YEdl
	 EmGGiy9oDbgyWDBCVyBs4TU6zfNyqf1BasHZz/9CFmNAHmeSUji15SNQLpFJYhczpzdpc
	 9DmfVdojZ58RQpqgGgJjoA7no8rwSs2dXmpflEgzXMamkqXSBMP48U6Fq25+ozVCt6yWD
	 Lq4j3KNGSimf9SNdco1zpc8nb0VXBwHcYzkeExH/CYbFvXnQLUV4HWRAJ1rW16CUmpDc+
	 hrQntgKPWEfNG/KBENpaTdQAtqxE87XRnCV+JF5A5CkwNDz6Fz41WGpPWB+11SESAmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965290;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=kd2iX3CyqIrm9IVHBwTfJ7kChtcVhWUnvHm9HIbWm1I=;
	b=hya9fNLJ+VCeoym7CWWmCWRHsfOLx1cLFR9pZSildzuaqPm2MVMVh5WTTgMMfvcPWHy0
	 qc6l8i9pUGC/oarVm4t4ID6ih1IOPDAXVgq8ewIQuf1gb26JxWYm+BlpjdcBmtma+svey
	 wo1Rx/bORnSVa3XX/xor2eew7ysnTkLvxKrIKROI+515H2I6zamDgkZGxkjjlTaPbWUXF
	 ekEqA65fNmnHqYX11FVlty7ajN7IYj/IKJYDmMGGg1moV7u1Bye3S4W4EjK7Ctk6/Ooke
	 tnGk1gHGP4iJQN4bxB5tiUUrKAuk2iG3Pr85QMVFO3LIAvcV8qQb5cydVeiIvqqBusQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=hQYmQEk7;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C701E606A32F;
	Fri, 11 Dec 2026 05:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=hQYmQEk7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796965290;
	b=a4nVnGOh7ILLMRW63JpKy6+CvEiV3B+NQeRLG+nY7+4ECtrvP/PMW9QCDSjgKk6SBJxL
	 Dvmv+ZWEgTte4q4NOeHxWXVtelD0qQ3D8ZsYxxfx2V3ySYfU7c414HZXZMt6Py7z0stCm
	 QUCOo8cHwIAuyLTKSxtviP0k9kd0mE6bZ+njFsY929ButbPbhGsGVbPb4fTOjqneECwIJ
	 ZaPBnbMGarENKiQN7lsKbzAQLcWuxJSJfRo+UaM6CZla97hR5OOfCBIbQqvqrh/FOMYnA
	 jXXN0JB98/GVpJbzQ/Qn4k6LuIrPKoiquzE8/XnZ7bIAnlj13rwQL4hVVAnWzhMPHAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796965290;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=kd2iX3CyqIrm9IVHBwTfJ7kChtcVhWUnvHm9HIbWm1I=;
	b=cIgKD0Za2u24saueilY3l9zxbv2wJRM+j/FX7UxUmMQZStyMrrchak2DSsM0ydSQdq+J
	 YCTzBmsPjtm7NvkWkEL5U0zvOwZgcYBRBuQ7QB44K8pZAdL6ew7BaN5EchC4xT+60wsW9
	 ubKoFWU44/Z8QlFZVudY6MV0F5QUN08Yqo0QcxO4k56PH/lo6H95jDUseHufm1f5ZOdGy
	 Hl6mB9grLPh9pOEq2QLWrd95l6X9Vyh/lxBScqWC8aZXF1BBe1gJAonSkkV9IZ70qVGcc
	 T4wy2xn5882ZykuitcyYpefdOgjJJ4q5Axo73dj64XASKn01mJiRZ+LdQXJcnNnH2fQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5B2EE1F0093B;
	Fri, 11 Dec 2026 05:01:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1796965290; bh=kd2iX3CyqIrm9IVHBwTfJ7kChtcVhWUnvHm9HIbWm1I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hQYmQEk7we2JJP4c6zcUoHv6yEj9vlRTWGj01mi36fvEzbUHGgY5O7mL8BdKe3CeJ
	 ruI7/nxHUJ32ZY94eu5nCSEB4hbEUCe5DFnOEqpEHFXKRYMlzHeiNmO2HKXEFtcXIf
	 WDVnP3nm4IvfDOI9xx8EZPks7ihRTlyAGNjIz/rw=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D7BEC52509;
	Fri, 11 Dec 2026 05:01:28 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Date: Fri, 11 Dec 2026 13:01:27 +0800
Subject: [PATCH RFC 2/2] HID: report characters from the Unicode usage page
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-input-v1-2-f241b15db982@linux.dev>
References: <20261211-input-v1-0-f241b15db982@linux.dev>
In-Reply-To: <20261211-input-v1-0-f241b15db982@linux.dev>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Dexuan Cui <decui@microsoft.com>, 
 Harry Cutts <hcutts@chromium.org>, 
 Peter Hutterer <peter.hutterer@who-t.net>, linux-input@vger.kernel.org, 
 linux-doc@vger.kernel.org, zhanjun@uniontech.com, kernel@uniontech.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796965287; l=4318;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=LKY857sg2Eel5jTTFaCnZjzA6IeQAAPSj2j4pegAmig=;
 b=F8JucZimbMQ25INxY6GBZSUkeRFfF+JddHyS3vbjO+QM3OOCHXsu5u2xCIQrHgnUbrNBmGQ/Q
 r1BEyt6LhQFDSaDmGE/SziBz6DBBqibJVtZ9/Ne209QnKqDbAuPjQEm
X-Developer-Key: i=cryolitia.pukngae@linux.dev; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia.pukngae@linux.dev/20260401
 with auth_id=712

The HID Unicode usage page maps usage IDs to UCS-2 values. Report
these values as MSC_UNICODE instead of translating them to keycodes.

Start with single-selector absolute input arrays in Keyboard or Keypad
application collections. Interpret the report as a selector into the
declared usage list, and report only new selections. Ignore reserved
usage ID zero and releases, and require the logical range to fit the
existing parsed usage table.

This avoids changes to the HID parser or assumptions about how to
interpret a stream of Unicode reports. Variable fields and larger
arrays can be considered separately.
---
 drivers/hid/hid-debug.c |  1 +
 drivers/hid/hid-input.c | 52 +++++++++++++++++++++++++++++++++++++++++++++++++
 include/linux/hid.h     |  1 +
 3 files changed, 54 insertions(+)

diff --git a/drivers/hid/hid-debug.c b/drivers/hid/hid-debug.c
index f44e6e708404..a350ca3daa45 100644
--- a/drivers/hid/hid-debug.c
+++ b/drivers/hid/hid-debug.c
@@ -3542,6 +3542,7 @@ static const char *misc[MSC_MAX + 1] = {
 	[MSC_SERIAL] = "Serial",	[MSC_PULSELED] = "Pulseled",
 	[MSC_GESTURE] = "Gesture",	[MSC_RAW] = "RawData",
 	[MSC_SCAN] = "Scan",		[MSC_TIMESTAMP] = "TimeStamp",
+	[MSC_UNICODE] = "Unicode",
 };
 
 static const char *leds[LED_MAX + 1] = {
diff --git a/drivers/hid/hid-input.c b/drivers/hid/hid-input.c
index a4d3536c7af2..237fe0813bd9 100644
--- a/drivers/hid/hid-input.c
+++ b/drivers/hid/hid-input.c
@@ -781,6 +781,44 @@ static void hidinput_configure_usage(struct hid_input *hidinput, struct hid_fiel
 	case HID_UP_UNDEFINED:
 		goto ignore;
 
+	case HID_UP_UNICODE:
+		if (field->application != HID_GD_KEYBOARD &&
+		    field->application != HID_GD_KEYPAD)
+			goto ignore;
+
+		/* Only single-selector absolute input arrays for now. */
+		if (field->report_type != HID_INPUT_REPORT ||
+		    field->report_count != 1 ||
+		    field->flags & (HID_MAIN_ITEM_VARIABLE |
+				    HID_MAIN_ITEM_RELATIVE |
+				    HID_MAIN_ITEM_BUFFERED_BYTE))
+			goto ignore;
+
+		/*
+		 * The logical range must fit the parsed usage table. In
+		 * particular, do not map a range truncated by the parser.
+		 */
+		if (field->logical_minimum < 0 ||
+		    field->logical_maximum <= field->logical_minimum ||
+		    field->logical_maximum - field->logical_minimum >=
+		    field->maxusage ||
+		    usage_index > field->logical_maximum - field->logical_minimum)
+			goto ignore;
+
+		/* Usage ID zero is reserved, not a character on this page. */
+		if (!(usage->hid & HID_USAGE))
+			goto ignore;
+
+		/*
+		 * Selector zero may select a nonzero usage. Start with an
+		 * invalid selector in this case so the first report is seen.
+		 */
+		if (!usage_index && !field->logical_minimum)
+			field->value[0] = -1;
+
+		map_msc(MSC_UNICODE);
+		break;
+
 	case HID_UP_KEYBOARD:
 		set_bit(EV_REP, input->evbit);
 
@@ -1438,6 +1476,12 @@ static void hidinput_configure_usage(struct hid_input *hidinput, struct hid_fiel
 
 	set_bit(usage->type, input->evbit);
 
+	/* Unicode usages intentionally share one input event code. */
+	if (usage->type == EV_MSC && usage->code == MSC_UNICODE) {
+		set_bit(usage->code, bit);
+		return;
+	}
+
 	/*
 	 * This part is *really* controversial:
 	 * - HID aims at being generic so we should do our best to export
@@ -1601,6 +1645,14 @@ void hidinput_hid_event(struct hid_device *hid, struct hid_field *field, struct
 
 	input = field->hidinput->input;
 
+	if (usage->type == EV_MSC && usage->code == MSC_UNICODE) {
+		/* hid-core reports new array selections as presses. */
+		if (value == 1)
+			input_event(input, EV_MSC, MSC_UNICODE,
+				    usage->hid & HID_USAGE);
+		return;
+	}
+
 	if (usage->hat_min < usage->hat_max || usage->hat_dir) {
 		int hat_dir = usage->hat_dir;
 		if (!hat_dir)
diff --git a/include/linux/hid.h b/include/linux/hid.h
index 8d17b741638c..04202bd0980b 100644
--- a/include/linux/hid.h
+++ b/include/linux/hid.h
@@ -158,6 +158,7 @@ struct hid_item {
 #define HID_UP_DIGITIZER	0x000d0000
 #define HID_UP_HAPTIC		0x000e0000
 #define HID_UP_PID		0x000f0000
+#define HID_UP_UNICODE		0x00100000
 #define HID_UP_BATTERY		0x00850000
 #define HID_UP_CAMERA		0x00900000
 #define HID_UP_HPVENDOR         0xff7f0000

-- 
2.56.1


