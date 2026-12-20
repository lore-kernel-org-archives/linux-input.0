Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764872;
	b=44+pLSV93fL3DRQVAyYVg0/lijnqJjKkVZOonvFfiAR+1ubcOTEHMiINRIwtbuDHsyuv
	 FK9NpKtBMOsdpb08as9B3RJQJ/w4+CuRng9fg+NWNhZsf0XCT4M9rfMxrc158lpErFPKk
	 5XrmQHuj5NEirb0BDWUHnSvsG/q4zUBZb0Qu1AKn9jNYUdg1oDdWnLrNNLXVjqeL2wnyl
	 T9vbb6HYDy1FkT3nII2DZ23CC78ioVZ7F5Bs0GsucnhNzthmedAFnwsjcj2Jo7O61x4cp
	 HP/VWo4juSrB0kdQwDdkZvFRg5K+M6ltB+YUyRp+RXIpDgozPkyhhMgpDfXv6F9s4Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tzi954EkC+6m5ah1nCbV0c8/3BkBUgOM7UMwKCjTyZw=;
	b=lbcX2rRzZW/xed58+0RDJ4I0SvCKvrPXIwKrEcNMKqzeT1YEOYMgI+hZq4BxI04D9D84
	 PH7YDWXcOKKsMVUtkhoMv7sFKtPD9X60DlsOPa71zbgg12vOye/iFUxY09JHIn0BCK6XU
	 fqK2k9RQrFt3alP5PV8Z2dLIqBInes7icFBeH1BZZAgF1b9cWSCheSV3ZjsDQYv2IgtZe
	 kTbSqg65E48vwA4z+oP7K5SBarvg60x6WSTycRwNB8Wh4c+Y85CnQ/YjSDAmpY0IztiY+
	 OWm7ysGax8fxqySxL0o9AnPtdxIb8Jt+84iH/H/e9D1cY7FzWpUcQ8bcNM+/DzuRbMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5jarBok;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06015606A325
	for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 11:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06015606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5jarBok
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso1022453a91.1
        for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 03:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797764871; x=1798369671; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tzi954EkC+6m5ah1nCbV0c8/3BkBUgOM7UMwKCjTyZw=;
        b=g5jarBok8oLwxaDUWv8EnC8ypNZRdbSLEuJPGJRFzjt9yZl3R+eTTJExfZcIXRZ9AE
         YAI/xsZ0eOwAs2DpQ22z3+qcIlUdEjpFADiXzp6j9tZuzxI171Z6Aqq+V9J4reXMs5EJ
         d3DrDB2K11NNCWI7LisJv1CLzE17xISdrLZCjvm5wXVmhjQqaBoGehKlyF6SO0Nc2g3o
         LtWUC1BS6sW/6AP7KwbovSp9SmjdImTPT3m2tmw1IJ9c+QxfwjSSGfkl96cEXMXiVzpV
         /kA7Tww+gxjyJXnhLDYZYhAM5EMBIi4//VkyoY6kWmmv3duW/R53DPp0x6shwcvTg4+L
         cf1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797764871; x=1798369671;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tzi954EkC+6m5ah1nCbV0c8/3BkBUgOM7UMwKCjTyZw=;
        b=FlbdEWbURRknGcyOTcRszBz+Fgdv+nKcinZNG61Z6EJAFUb5gEFockIGYoJCMl6Hw7
         cpF+P0k92K82xarpiE5emwiJbH9m1cfSn8YWAy64i6dHIfnsOwWrwgbBLY7+Eav/oaQ/
         cLt+f6YsTVXZEbcgUTmgkzVW9m23KlR+izFmzVZSEX5c6FEqVwMpFWJv/p9GysJR16Xd
         Yihei+CF9LCrbePxNp0BZDalLRbKOhFGUiEKqmI0cBehtytXzrS4AMknEO1h1GMJe15v
         xYF+FuX0CeVWT6MN/JYthEJDUhgmx39Cx775mSmlg6D5ZmqOfjCjAu5dvw3Q9UANGeeo
         aytw==
X-Forwarded-Encrypted: i=1; AL+hErE07Kss8NUvURkcYCw+23AKJ07t1uQGk7oVTUOPLgBfyk5qXurpW6GdXVzPlWLNPWLLcxV1Ma76gC1Xew==@vger.kernel.org
X-Gm-Message-State: AB4q+uEKUSpPARaYCA1mRaJ9+jUfhQiVjzWfqQb9AtwJ0mdcz7N6HWlj
	ia5oJry4KSiBZHiyEWxVduH40b5ggGu4TZqrb4FQmwmwdWgBYmG5knnVj/w8lsXB
X-Gm-Gg: AZFdTZcJF8Gol5yHZ1KwGN10cRMPbxed6++Ue/ot9lXFzDstIttwZUUSNfVgLQuuYR6
	SqdTJOGJkfCAEMFT30tgsHz1pkaWHzcwAFZickMRTNSdQrsA5p7IsU0IZqJXMCzAcN5W3aQaTe5
	hYeMv/yw4a70kbi5mcY6kEnrx8SUTiPIFpxZ2mvpUYRR//QtRMMCX49LtgwfNxVPaWA0s1QfAp+
	t1F25/QkXz0JvV84BA8wXR4y9gOD8nOhx/3Cg6xYLDux4fSDJNSmvzECRdVXjidkAzav1WyQ8u7
	La6mJId2/GthoxSLvCnU7WlVyo9+ldoSxYmnkspr86SymFylPwEg1Muc4nYExXwwB1n2lKfmRgw
	4Ag7wQNi9K6LFrjzwk0dnyyQwV8J+SoKPWaFyd+Ah0ejoTCEeT/n1oW9soW41MK7V9VTN7P6K6s
	XVbgzkzfFMpsUAC+0cvYpprejkqknSfN+a970w+V47l2I7iLOIzTXOKk+TTbwleOi3lFG2hgvxH
	u56qkK8GoD0/jwB6cwKrh+xSRYHIkpaMlPYU3pchucho6bOIyY8iX9tU4u+Wqt3HQPFaIm8DS9d
	9Wqsfa+6/20HNVfjvxQnF+hApHeepADQBCnpxzPCXTuxHhtm9S+G
X-Received: by 2002:a17:90b:3b91:b0:3b0:9310:b255 with SMTP id 98e67ed59e1d1-3b9b421ca12mr2487497a91.36.1797764871245;
        Sun, 20 Dec 2026 03:07:51 -0800 (PST)
Received: from [127.0.1.1] ([155.69.199.57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098215sm2951980b3a.8.2026.12.20.03.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 03:07:50 -0800 (PST)
From: Kaixuan Li <kaixuanli0131@gmail.com>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Denis Benato <denis.benato@linux.dev>, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v3] HID: asus: check drvdata->input in asus_raw_event()
Date: Sun, 20 Dec 2026 19:07:47 +0800
Message-ID: <179776486701.1401462.8287230315139545418@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Since commit 7253091766de ("HID: asus: do not abort probe when not
necessary"), asus_probe() succeeds even when it finds no usable input
device. drvdata->input can then be:

 - NULL or freed when HID_CLAIMED_INPUT is not set;
 - NULL while HID_CLAIMED_INPUT is set, on the T100CHI (MULTI_INPUT),
   if the descriptor has no mouse report (ID 6), because
   asus_input_configured() only stores the input for that report.

asus_raw_event() still passes INPUT_REPORT_ID reports to
asus_report_input() when drvdata->tp is set, and all reports to
asus_e1239t_event() on the Medion E1239T. Both use drvdata->input.

In the touchpad branch, return 0 unless drvdata->input &&
(hdev->claimed & HID_CLAIMED_INPUT), as commit 1badfc431922 ("HID:
alps: fix NULL pointer dereference in alps_raw_event()") did for
hid-alps. Return from inside the branch, as report 0x5d would otherwise
reach the LED echo filter below. In the E1239T branch, check only
HID_CLAIMED_INPUT: the touchpad toggle key uses tp_kbd_input, and on
the keyboard interface the claimed input is drvdata->input.

Found by a static analysis tool; the patch was written with an AI
coding assistant. Both NULL dereferences were reproduced with uhid on
a KASAN kernel. With this change neither occurs, the T100CHI report
still reaches hidraw, and the E1239T mute key still works when the
input is claimed.

Fixes: 7253091766de ("HID: asus: do not abort probe when not necessary")
Cc: stable@vger.kernel.org
Signed-off-by: Kaixuan Li <kaixuanli0131@gmail.com>

---
Changes in v3:
- Return 0 inside each branch instead of adding the check to the
  branch condition (Sashiko). In v2, a 0x5d report that failed the
  check reached the LED echo filter and was dropped before hidraw,
  which I confirmed with uhid.
- Check only HID_CLAIMED_INPUT in the E1239T branch (Sashiko). v2
  skipped the touchpad toggle key when drvdata->input was NULL. Checked
  in the code only, as uhid cannot present the E1239T USB touchpad
  interface. I did not add the drvdata->input check in the mute key
  branch that Sashiko also suggested: the keyboard interface does not
  use MULTI_INPUT, so once the input is claimed, drvdata->input is set.
- Correct the T100CHI description: the input is stored for the mouse
  report (ID 6), not the touchpad report.
- v2: https://lore.kernel.org/all/179775657898.1401462.14078411280509014962@gmail.com/

Changes in v2:
- Also check drvdata->input, as asus_probe() does. Sashiko pointed out
  that on the T100CHI (MULTI_INPUT) the input can be claimed while
  drvdata->input is NULL. v1 still crashed there, which I confirmed
  with uhid.
- v1: https://lore.kernel.org/all/179770272814.4150581.6504016845978002323@gmail.com/

Found by Facet, a static analysis tool we are developing. Claude wrote
the patch, and I reviewed and tested it. The tests ran in QEMU on a
v7.3.9 KASAN kernel built with clang 21, with uhid devices, reading
evdev and hidraw:

 - E1239T IDs (048d:ce50, BUS_USB), a vendor-page-only descriptor,
   report 02 e2 00: KASAN null-ptr-deref in input_event() from
   asus_raw_event() on the stock kernel. No KASAN report with v3.
 - T100CHI IDs (0b05:8502, BUS_BLUETOOTH), a keyboard descriptor whose
   only report is 0x5d, report 5d 00 ...: the same null-ptr-deref on
   the stock kernel and with v1. With v2 no crash, but nothing on
   hidraw. With v3 no crash, and the report on hidraw.
 - E1239T IDs, a keyboard-page descriptor (input claimed), report
   02 e2 00: KEY_MUTE press and release, and the report on hidraw, on
   the stock kernel and with v3.

The stock-kernel report for the first case:

        BUG: KASAN: null-ptr-deref in input_event+0x30/0x80
        Read of size 8 at addr 0000000000000028 by task uhid/68
         input_event+0x30/0x80
         asus_raw_event+0xcc1/0x1000
         __hid_input_report+0x31b/0x3c0
         uhid_dev_input2+0xaf/0x130

The freed-pointer case was not reproduced. The patch applies cleanly
to current mainline and to hid.git for-next. Denis's ROG Ally series
(v20) adds a branch right after the E1239T call. I can rebase if that
series lands first.
---
 drivers/hid/hid-asus.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index baa8589..569a451 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -499,11 +499,19 @@ static int asus_raw_event(struct hid_device *hdev,
 	if (drvdata->battery && data[0] == BATTERY_REPORT_ID)
 		return asus_report_battery(drvdata, data, size);
 
-	if (drvdata->tp && data[0] == INPUT_REPORT_ID)
+	if (drvdata->tp && data[0] == INPUT_REPORT_ID) {
+		/* As in asus_probe(): NULL, or freed if not claimed */
+		if (!drvdata->input || !(hdev->claimed & HID_CLAIMED_INPUT))
+			return 0;
 		return asus_report_input(drvdata, data, size);
+	}
 
-	if (drvdata->quirks & QUIRK_MEDION_E1239T)
+	if (drvdata->quirks & QUIRK_MEDION_E1239T) {
+		/* Without HID_CLAIMED_INPUT, the inputs are gone */
+		if (!(hdev->claimed & HID_CLAIMED_INPUT))
+			return 0;
 		return asus_e1239t_event(drvdata, data, size);
+	}
 
 	/*
 	 * Skip these report ID, the device emits a continuous stream associated
