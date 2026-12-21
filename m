Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797835138;
	b=hIl8sFJzN6MZwej5ZM6d3rDvB6541CiMVtOqnfZmkRnkLoEJhtYkTUNDziv5H2uhwIQP
	 ura+abP65aJOywHgGVoiIqDn4vzBCZDQ2Yr5DyuEvKBUq0K0b0NW1ZQH5G52IU/rav8C/
	 U+WfhdioGpaxbqPIOYIkbd3FLOO/DMKEq/mByYjahh2Mn/+vkqRg693nZrvAXpQJseOk7
	 L1hVNuB5WCwVjEE4AD1tTUJ3za2VltwJs5g6qRMYwsDri2owzFaDiDvfnv1IMUIV/yu6Y
	 TxrB3nYRmhXovvwpxWJeHvHNgwk+YSmhoLmW97kpf+5nFj5OPnUt8KXPuBL1jZ623Bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835138;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=3TbEP/WIOwt4BrmxwK5+5H5X1OdpfCpzpzodq/TsCv8=;
	b=1HgeXsmLHCzBi8FeTibmoXwguhyM+eXZ80BzMbWJaVqKNJCWpcdqBgD+jhA8ocivjBAY
	 1DPDdFy84lNRhMm9I2oV5xeniDPSow/6nJ9e76NjykatUA/N7EphFs26HmbrDeXhFWP9i
	 CRpDzQg+TmXM+KA/cFp372048PEzVYBOKTHU2kjociucaAENK8jzOrbvzu4L6w1dh+t7j
	 AEU88TARIcxXfw0c0tx+OlW9vfYgdtzp8e+WikOEFDOtOINIewMRDSDahhAREDqBagCZT
	 bSq/by3dvv7CYQp4kdeHOLFxnto+6E7cDBls5EEyYbLTa6bgKZxXPe8rktuftnpwz1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=MmJQ2rLn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7058A606A33D;
	Mon, 21 Dec 2026 06:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=MmJQ2rLn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797835138;
	b=TUSE0H7oP5Dd/N4kBTtQG1lOsJMVYgHrIc+hUYKIsZoPhrybv3yKbcCk6TCFyOkLLAaG
	 HeBewVqyq5ybMFUyTgCq6D5QRV8xR4/TqVLNom9PFwnOg+ETbB986EdstA8gKDnrohfa1
	 Arwcb7TcM+3j5Y0ap9KG5vPrOmupSILPFgtLbNjNMIUxbPOd53YujPq9xZqc+DF01EVbb
	 jLAxGiNjspDQJjOfYfeuEZKfDHohp3JIIjQjdnAhvQJ9NgROcYLRI18U6LNO4ofh9TM3m
	 3HKZxcPRJ8AmtBAOSKoLEqA5qDD44NLB4J4IpaSncU606rcciB4+CJ/Q8Nyp8vbPsVw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797835138;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=3TbEP/WIOwt4BrmxwK5+5H5X1OdpfCpzpzodq/TsCv8=;
	b=tbJuji21xQFLo1zy1Zbp1idOzgjqx17kRhekFhzd/OoukPvM3gQmrqdBTTjp+QxiJaI4
	 b/xA4F9cTGojK3U+Y/zzoeI3GB7ZyJH6GuEF132Uur/9zY+U8Hd5vZsd6+EN44yRkUs26
	 OA9kGaII8lqAT8IELV6sxOWVIgP/bBTzotqtW5unUABURgphx+uzwAmXElAF4vyE7qzLi
	 6AizFv+wI7TtEcVRhUJeqoHs4rXNKzSKdaWC/dBde0xLHCTqxpTu+eGdhBjPyCRND4GmX
	 yS7JiosT6gmR0/XGEJCTSXZmyoHBbaMEF7Kb/0P1ehG7EQr8hF5swIMJg3mOvXxS4qw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2CCF41F000DD;
	Mon, 21 Dec 2026 06:38:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1797835138; bh=3TbEP/WIOwt4BrmxwK5+5H5X1OdpfCpzpzodq/TsCv8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MmJQ2rLnwATPM+xa+358pS4x0On5jwHI6MJlGq2nQt8GEkQiZoZgfR4oRyG2e2cu0
	 SkSxJaRkoiz/ePRDC3VPgG6aLjGMuGqgr3W1njkz2vcJ4qTY4G1DEb9scATpBX+fr8
	 bqaDHeCue4TsIxTgeLeVARRKQRLIGBAd0UIy4aaY=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B2D9655F4F;
	Mon, 21 Dec 2026 06:38:56 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Date: Mon, 21 Dec 2026 14:38:46 +0800
Subject: [PATCH v2 2/2] HID: report key events from the Unicode usage page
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
Message-Id: <20261221-input-v2-2-bf0391d6103d@linux.dev>
References: <20261221-input-v2-0-bf0391d6103d@linux.dev>
In-Reply-To: <20261221-input-v2-0-bf0391d6103d@linux.dev>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Dexuan Cui <decui@microsoft.com>, 
 Harry Cutts <hcutts@chromium.org>, 
 Peter Hutterer <peter.hutterer@who-t.net>, 
 Qingyan Li <soragoto@soragoto.io>, linux-input@vger.kernel.org, 
 linux-doc@vger.kernel.org, zhanjun@uniontech.com, kernel@uniontech.com, 
 Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797835132; l=4506;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=BhKrjT+ZSt7RuDCozBM09FVO2s2aULtM1NlDop9mZ54=;
 b=AqjN9yOlDEtGCZcrNheRxWio/dPRgmlO98j+AEC5GqgRYUz9ykZXYzqxsJ/aU4cI1cYCUhAod
 6o0mEUNa51+C1xBLLqheUMsI/rY30lAdrKu6VQR09/ZK5KocP4rMTGp
X-Developer-Key: i=cryolitia.pukngae@linux.dev; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia.pukngae@linux.dev/20260401
 with auth_id=712

The HID Unicode usage page maps usage IDs to UCS-2 values. Report
Unicode array selection changes as MSC_UNICODE presses and releases
instead of translating them to keycodes.

Start with single-selector absolute input arrays in Keyboard or Keypad
application collections. Require the logical range to fit the existing
parsed usage table, including single-entry ranges. Ignore reserved
usage ID zero and surrogate code points.

This avoids changes to the HID parser or assumptions about how to
interpret a stream of Unicode reports. Variable fields and larger
arrays can be considered separately.

Suggested-by: Qingyan Li <soragoto@soragoto.io>
Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
---
 drivers/hid/hid-debug.c |  1 +
 drivers/hid/hid-input.c | 53 +++++++++++++++++++++++++++++++++++++++++++++++++
 include/linux/hid.h     |  1 +
 3 files changed, 55 insertions(+)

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
index a4d3536c7af2..12c0fe98283c 100644
--- a/drivers/hid/hid-input.c
+++ b/drivers/hid/hid-input.c
@@ -781,6 +781,45 @@ static void hidinput_configure_usage(struct hid_input *hidinput, struct hid_fiel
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
+		    field->logical_maximum < field->logical_minimum ||
+		    field->logical_maximum - field->logical_minimum >=
+		    field->maxusage ||
+		    usage_index > field->logical_maximum - field->logical_minimum)
+			goto ignore;
+
+		/* Usage zero is reserved; surrogates are not scalar values. */
+		code = usage->hid & HID_USAGE;
+		if (!code || (code >= 0xd800 && code <= 0xdfff))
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
 
@@ -1438,6 +1477,12 @@ static void hidinput_configure_usage(struct hid_input *hidinput, struct hid_fiel
 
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
@@ -1601,6 +1646,14 @@ void hidinput_hid_event(struct hid_device *hid, struct hid_field *field, struct
 
 	input = field->hidinput->input;
 
+	if (usage->type == EV_MSC && usage->code == MSC_UNICODE) {
+		/* hid-core reports array selection changes as key events. */
+		if (value == 0 || value == 1)
+			input_event(input, EV_MSC, MSC_UNICODE,
+				    ((usage->hid & HID_USAGE) << 1) | value);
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


