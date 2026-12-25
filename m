Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798197641;
	b=P+4q8UxzyFIptpM19ThPp3PD+n2X8dSnWzafjGklYSB5wqb+fa2FUBHDk/Zva4L+9xJ+
	 OJMDwGsaCREMMXJfEgwGoNbI1Vr2x49Bn2kPEj2SO38FAbxKNK+uUWpghjwEprPHOAfbR
	 2KE++UaIS4oPjdZ1r/qt6ws0rRBKXKwiE6MD29jdf/f2HjTAbz2dfA352p+z8D3HgNXJj
	 l/PoTf5NpoYy4g6n4AXS5U4Cin98IvWdg+yOI5LTwH2pRwt/GSk1mpaUWPa7QGCowzZun
	 oJH/wlJOVPBlKaNc7xtV8CC1V5fhafMAPMfzmJygoEIl+0hc3vuBm30XBKG9XvowTdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798197641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Oj2iVSRlDpf4uMjlUFfLt2/yHGENmT48KRkK9/BPbrc=;
	b=C3eU/Zgc13eQ6soBy0wY20tv6pC21Rw4N4Woi2HMramABZWrjEiVO/fN53KvrNWXIDM7
	 LE+SB1xszjBXySin3FBr0P4r+rsE615nX7rrvfY3/yEnPtMSVRKoD//w+ZyoEXcg9Wp/k
	 Xuzyz0MH/1/LQayr2hIOLcL9NGqhxXzmjSd+dyfpfY29J/4pnRKYvACExDUIQJUM7J1jX
	 eiwRK07txU8VfOvpIr2SB2WRbq4pX8ZGX6tvM58hHrdhRqwfcuKjwg5HPAexu1MegsGG7
	 vgt1avafbQkuKDnwAoxnHVYFe0UWAXPeyT1dNeSYBDnaqdTQs/hxCQ1gkBCiJwHMNZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TmTt5jvW;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE875606A31A
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 11:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE875606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TmTt5jvW
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab58f2d41so7960476eec.0
        for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 03:20:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798197640; x=1798802440; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oj2iVSRlDpf4uMjlUFfLt2/yHGENmT48KRkK9/BPbrc=;
        b=TmTt5jvWgi/AMEEAGtSNIMjmNr/ka1s1Ya72yRqimnjlodIXR/TfJBRvWfpucdsbSh
         3w9FlMsjB85H4Wgp1bI6klo0zLyisYnoAKQvc7cWR6Ye0Dz99NddLzkbI7pkiJlcmGB5
         F9tWtnVidwFbaIFJ69pYhKQtaWFsMPYu3AHerq74tGNsc/CQ9SqBooxT4JV6UaUCVgI0
         RjttV5tdlDQtD3igE7rA6eC+s944UENMETPsBIt8FrYOySQzSuwJBC3LXZImVo6EvWi8
         kao9FtxYstxNASO3TTcR1YOfElPQSilPpsekdB6simUNM4c0iqhCYVbF0nDMwpAlSrgS
         c+kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798197640; x=1798802440;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oj2iVSRlDpf4uMjlUFfLt2/yHGENmT48KRkK9/BPbrc=;
        b=lKoBZ16GnAD+2y1HblJViziJ7aAqfbi/Q44dm8HjNAECnrjnRM9pIXZ1hK0hv2SPE5
         ojHEv/GRmrc+rhetF6MKeLvU0CoIQ+KtT4xyxxSDMV/uq1csv8+eopVu5zAhEpn0DPZW
         FVGnZm9nVmxKWbWC7khgWl3SRzQpriYyppFXYCYBklsOmTrJX1i4C76HV+LqK7WvvaaW
         ZdgY3iJmetF8hV9TlLxTdDhnCSIUuvSlZRmGAIrHDQlRTEoI0Mi+O82jMDqSE7SYYcdw
         jsTFtiZUGWTnsnlwprCMpzcjmeNQOgJazqI/Dgk3SlNZT2Vtzdan3JFrsuzTclttq42E
         MNMw==
X-Gm-Message-State: AB4q+uGJR09r6MQ6mT4oaI0sYpJ5QQFkrYeHg+KeJYOR7AKOVmVIjuGP
	D+XL+xcQUoUpLIUYHnlkWg8XBHEOwIeIBnOLuRpPFIU+CcukziD9h3xq
X-Gm-Gg: AZFdTZffI2L7245hrJzGN3eFEuolVkmZVmWCK7ZjfFgyg66gQILRBTaroU8+kAeug/b
	Q88cj463MhZkXBB1rMyoxIfDGHKemME6w/lzlyvfeorDMsXa7AYF4Qe3hQMiRq1NqVXhiCZQE38
	31eOz/NlD5bKDpECKh8ZkqRvC36hx4kwB/Pgym1tDl2PxFOkZaZV7UVsrrjKvdVGJki1EXBHzZ+
	nIeZ6ZFiMvU3SP92DBqQzuVhkoveEBmzSGP401wWPeGqFhIxXAg9ZbF7qx4aftq5Ju7DthlIUZF
	bH5e6mlml9/isvI5gdwXft9NV1rG7p2i9TB8jgh+gROic33P1ms66haZAyPB7JsyHEDrDgc2h73
	uwYEkArpIspsA9Azlz+C1js6PlkNK/R9+BSM9u7zq3rrqJMHCVjCSUcrf+qjuUDsjc6UADkU5Ja
	MrE2EYGkeXCFOBnxo63HLSkpP7Eoc3gofpUjB6k2tEiSpHJo+dW6ENYGqJE9nzJakJ1Ycz3DPMb
	JLdv3+4X/UFk2G8H6xubsuFzWGccbERYXNOCOeWPQh3Oyv4lADxtcbD0zVWyZMgaEvDZwZiEpY/
	AY74l3JYaq5Oj5KKoRNjYNrezCZLCboq9/tDaBjSGy/u7XzosiQyF1FKx5LG7J5RKhAgP9kXVi4
	bDElXetX/XOpwYWemRZEQqwjwhre76EuLtRgAYg==
X-Received: by 2002:a05:7300:3b1a:b0:38d:8e2:1cae with SMTP id 5a478bee46e88-38d08e2207fmr11792239eec.26.1798197639486;
        Fri, 25 Dec 2026 03:20:39 -0800 (PST)
Received: from fedora ([2400:2410:5f2b:700:6bda:eb8:32f0:3372])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm59934564eec.18.2026.12.25.03.20.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 03:20:38 -0800 (PST)
From: Vishnu Sankar <vishnuocv@gmail.com>
To: "Derek J . Clark" <derekjohn.clark@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	Vishnu Sankar <vishnuocv@gmail.com>
Subject: [PATCH v2] HID: lenovo: add Fn+F7 display switch support for X13 Folio
Date: Fri, 25 Dec 2026 20:16:47 +0900
Message-ID: <20261225111710.7861-1-vishnuocv@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On the ThinkPad X13 detachable keyboard Fn+F7 reports the Super+P key
chord, which behaves differently from Fn+F7 on other ThinkPads. In
particular it gives a shorter on-screen display time, making it harder
for users to select their preferred display mode.

Newer X13 keyboard firmware lets the OS configure the keyboard to send
the standard Fn+F7 KEY_SWITCHVIDEOMODE code used on other ThinkPads.

Suggested-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Signed-off-by: Vishnu Sankar <vishnuocv@gmail.com>
---
Changes in v2:
 - scope to X13 only (the one model with released firmware); drop X12
 - only re-send on the probed interface (guard on drvdata)
 - add .resume so the mode survives s2idle, not just reset
 - reword commit message
---
 drivers/hid/hid-lenovo.c | 80 +++++++++++++++++++++++++++++++++++++---
 1 file changed, 75 insertions(+), 5 deletions(-)

diff --git a/drivers/hid/hid-lenovo.c b/drivers/hid/hid-lenovo.c
index c53e2143c6c7..d9bae25f48a8 100644
--- a/drivers/hid/hid-lenovo.c
+++ b/drivers/hid/hid-lenovo.c
@@ -45,6 +45,7 @@
 #define TP_X12_RAW_HOTKEY_FN_F10	0x00000803
 #define TP_X12_RAW_HOTKEY_FN_F12	0x00000403
 #define TP_X12_RAW_HOTKEY_FN_SPACE	0x18001003
+#define TP_X12_RAW_HOTKEY_FN_F7		0x00000815
 
 struct lenovo_drvdata {
 	u8 led_report[3]; /* Must be first for proper alignment */
@@ -608,6 +609,37 @@ static int lenovo_send_cmd_cptkbd(struct hid_device *hdev,
 	return ret < 0 ? ret : 0; /* BT returns 0, USB returns sizeof(buf) */
 }
 
+/* X13 folio Fn+F7 reporting mode: feature report 0xa4, [id, mode]. */
+#define TP_X12_FEATURE_HOTKEY_MODE	0xa4
+#define TP_X12_MODE_DEDICATED_HOTKEY	0x01
+
+/*
+ * Select how the X13 detachable folio reports Fn+F7 (display switch):
+ * a dedicated vendor hotkey (report ID 0x15) instead of the default
+ * Super+P key chords.
+ */
+static int lenovo_send_hotkey_mode_tp10ubkbd(struct hid_device *hdev, u8 mode)
+{
+	unsigned char *buf;
+	int ret;
+
+	buf = kzalloc(2, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	buf[0] = TP_X12_FEATURE_HOTKEY_MODE;
+	buf[1] = mode;
+
+	ret = hid_hw_raw_request(hdev, TP_X12_FEATURE_HOTKEY_MODE, buf, 2,
+				 HID_FEATURE_REPORT, HID_REQ_SET_REPORT);
+
+	if (ret < 0)
+		hid_dbg(hdev, "Fn+F7 hotkey mode not set: %d\n", ret);
+
+	kfree(buf);
+	return ret < 0 ? ret : 0;
+}
+
 static void lenovo_features_set_cptkbd(struct hid_device *hdev)
 {
 	int ret;
@@ -791,6 +823,10 @@ static int lenovo_raw_event_TP_X12_tab(struct hid_device *hdev, u32 raw_data)
 		case TP_X12_RAW_HOTKEY_FN_F4:
 			report_key_event(input, LENOVO_KEY_MICMUTE);
 			return 1;
+		case TP_X12_RAW_HOTKEY_FN_F7:
+			/* Fn-F7: switch/extend external display */
+			report_key_event(input, KEY_SWITCHVIDEOMODE);
+			return 1;
 		/* Power-mode or Airplane mode will be called based on the device*/
 		case TP_X12_RAW_HOTKEY_FN_F8:
 			/*
@@ -933,11 +969,22 @@ static int lenovo_raw_event(struct hid_device *hdev,
 	 * Lenovo TP X12 Tab KBD's Fn+XX is HID raw data defined. Report ID is 0x03
 	 * e.g.: Raw data received for MIC mute is 0x00020003.
 	 */
-	if (unlikely((hdev->product == USB_DEVICE_ID_LENOVO_X12_TAB ||
-		      hdev->product == USB_DEVICE_ID_LENOVO_X12_TAB2 ||
-		      hdev->product == USB_DEVICE_ID_LENOVO_X13_TAB) &&
-		      size >= 4 && report->id == 0x03))
-		return lenovo_raw_event_TP_X12_tab(hdev, get_unaligned_le32(data));
+	if (unlikely(hdev->product == USB_DEVICE_ID_LENOVO_X12_TAB ||
+		     hdev->product == USB_DEVICE_ID_LENOVO_X12_TAB2 ||
+		     hdev->product == USB_DEVICE_ID_LENOVO_X13_TAB)) {
+		/* Existing 0x03 vendor hotkeys (8-byte). */
+		if (size >= 4 && report->id == 0x03)
+			return lenovo_raw_event_TP_X12_tab(hdev,
+				get_unaligned_le32(data));
+
+		/* Dedicated-mode display-switch (F7): 3-byte 0x15 report. */
+		if (report->id == 0x15 && size >= 3) {
+			u8 pad[4] = { data[0], data[1], data[2], 0 };
+
+			return lenovo_raw_event_TP_X12_tab(hdev,
+					get_unaligned_le32(pad));
+		}
+	}
 
 	/*
 	 * Lenovo ThinkPad T14s gen6/7 snapdragon version filter out spurious
@@ -1572,6 +1619,11 @@ static int lenovo_probe_tp10ubkbd(struct hid_device *hdev)
 
 	lenovo_led_set_tp10ubkbd(hdev, TP10UBKBD_FN_LOCK_LED, data->fn_lock);
 
+	/* Best effort; older firmware stays in the default mode. */
+	if (hdev->product == USB_DEVICE_ID_LENOVO_X13_TAB)
+		lenovo_send_hotkey_mode_tp10ubkbd(hdev,
+						  TP_X12_MODE_DEDICATED_HOTKEY);
+
 	ret = sysfs_create_group(&hdev->dev.kobj, &lenovo_attr_group_tp10ubkbd);
 	if (ret)
 		return ret;
@@ -1669,6 +1721,19 @@ static int lenovo_probe(struct hid_device *hdev,
 	return ret;
 }
 
+/* Re-send the F7 mode on resume, only on the probed interface. */
+static void lenovo_restore_hotkey_mode_tp10ubkbd(struct hid_device *hdev)
+{
+	if (hdev->product == USB_DEVICE_ID_LENOVO_X13_TAB && hid_get_drvdata(hdev))
+		lenovo_send_hotkey_mode_tp10ubkbd(hdev, TP_X12_MODE_DEDICATED_HOTKEY);
+}
+
+static int lenovo_resume(struct hid_device *hdev)
+{
+	lenovo_restore_hotkey_mode_tp10ubkbd(hdev);
+	return 0;
+}
+
 static int lenovo_reset_resume(struct hid_device *hdev)
 {
 	switch (hdev->product) {
@@ -1686,6 +1751,7 @@ static int lenovo_reset_resume(struct hid_device *hdev)
 		break;
 	}
 
+	lenovo_restore_hotkey_mode_tp10ubkbd(hdev);
 	return 0;
 }
 
@@ -1775,8 +1841,11 @@ static int lenovo_input_configured(struct hid_device *hdev,
 			}
 			break;
 		case USB_DEVICE_ID_LENOVO_X12_TAB2:
+			input_set_capability(hi->input, EV_KEY, KEY_PERFORMANCE);
+			break;
 		case USB_DEVICE_ID_LENOVO_X13_TAB:
 			input_set_capability(hi->input, EV_KEY, KEY_PERFORMANCE);
+			input_set_capability(hi->input, EV_KEY, KEY_SWITCHVIDEOMODE);
 			break;
 		case USB_DEVICE_ID_LENOVO_X9_MOUSE_RECEIVER:
 		case USB_DEVICE_ID_LENOVO_X9_MOUSE_BT:
@@ -1847,6 +1916,7 @@ static struct hid_driver lenovo_driver = {
 	.event = lenovo_event,
 	.report_fixup = lenovo_report_fixup,
 	.reset_resume = pm_ptr(lenovo_reset_resume),
+	.resume = pm_ptr(lenovo_resume),
 };
 module_hid_driver(lenovo_driver);
 
-- 
2.56.1

