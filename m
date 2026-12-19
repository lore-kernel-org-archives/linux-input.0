Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702732;
	b=Upcyj7e3emiIcboynYFtAolxUo+v3R3A1ghVdTzbKPcHrO7FkIdcoe78v3JuIRx++Dg+
	 AFp77ZehgcMT2YkEttFIcj234IiVif2VSzjubDXszs10pSPZALKVfx8ftRhN+wzY8VhyX
	 j90CP96BlsSt1dqHfwc6BC2WWyr2EligRS1pX6LKACDU1w1bFEY2knk58WI36xhhRXg93
	 cMeYmx1/BxjArndLdpQrOsA1GxzK48QY00JLQZxUkewE/VMHnz8N8OxnoGAlR3gJqox9r
	 +LAyxcOqndj1HGHZdIEyQVdW6P2GCSJH0t43I8JzhQU4LYaDk/t10Xuzx/DgJZH98ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sdgWHSY3XOG2Zxw467LK1/3MWjkyM4GpXz0rSNlo/3U=;
	b=pzWjBjkdP1b0gzMg6UqEtAYMYYyvvbCgC2MGIkcES+Xo7EredxakJWG3//mul6EpY8ZW
	 jfFS9FfbMvYThhJWQjjagqP7w1fd87M+6OvS8ZJRrmdKMJ8rj4dePrkPOQrusz2vLsgus
	 ddhuDMIfcjuDXi+MVfT0hRiQhwZF96gMrDmdmHFRg//ckVloO5OoeJ7KcLu/usYciPXC0
	 mdPXK6P6wxF+7htPVyzDXKf5NUrWe6FVrA5vuNltlVhlAON8eR0fFD3wWKKu+YJBK0pBm
	 mcjR8jg0zQmcEsMngWd9Wmwf6gcQCW65WP+ToVWv5Tkp5oXI/50pf8iG5sdv1bly5pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t96pHa7U;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7766E606A334
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 17:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7766E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t96pHa7U
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1408245b3a.3
        for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 09:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702732; x=1798307532; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sdgWHSY3XOG2Zxw467LK1/3MWjkyM4GpXz0rSNlo/3U=;
        b=t96pHa7UllMDBvGqRczOZe7Uqv+WE/Q/AM/6lSdJCkyZHg+UhBDDavBnS6xqCUGb+3
         ASzon9neXIy9n8vuJqHyLszpO2JR3Y8cf8886Qd6Ez97SrO9QD7TMFQy5O6FeErJM2nq
         G+RqXCXO0w8FioTDvQYcnO198cm6HSm6u8922o3dsh7viPf4TJJYRC+ofo6DqHKWp1F8
         bjA8g2JNBaTlSIzEAVYsVzKvOfKy6DHQx3/EvIprhsXwCV3tIen7qefZExDJrTIOiwb3
         cb1wgUlBE695MFsRxEUMkUqS7gj5Yic8f1WhjV1eakChLMt82/RGqWSeQGg4UG10x/2r
         y/IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702732; x=1798307532;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sdgWHSY3XOG2Zxw467LK1/3MWjkyM4GpXz0rSNlo/3U=;
        b=Bx0GAoPH0SZLm8c4gy/9XPAJ8ci2yfFWORoTK0FX50tUWJ3qpgd2JXvOYQKul/xAMR
         RUx8Uq3N/f4V3a7gd2S2UOrkLY88ZoNwvJ+C9ZvlIbgR4hOseStwo9NTm7/KrSXrQ1YH
         5elshGJOyH1pihI9XNciYgblkpGg9Q+dcTNty8yxb3fDYCqPw2a8tyFsUhDDToE0HyHx
         XXGiMesl4Qp7acw/GenRvA0X2sTM8p0IPstDiydRXFRU1LTH3ECULKq7Rq61L2e9s3XK
         f+fV/s/2wYtlM/8tAuAgQthKhRFzRwbZA6aXoY28q0d5uYWjmYWPSYvk+3LygjA6T53i
         QFTg==
X-Forwarded-Encrypted: i=1; AL+hErG8Sb59BWc0DDvnJF1fV8EcYryrui26LBJXAQTvyKZXINDNOxrkNPHgtXx7YLd7gyXRayK6c9YQFfyLHA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH/TzzVQm9IHA0+Oxt2RCdth4ntxZalgLcftpBxEk62zi3Afhzy
	QHzsPzTNoc2/FAQo9LQGeV4p837GO3/QcverkuFeg0LP7T8VnQ/VtWvi
X-Gm-Gg: AZFdTZe99CFKWWmQ13kKc+F7oOdXi3490zfDD8UzhJSNxG8pgd33Qy26A5e7t177axb
	drEcgNFZesLbtkrMtQrrXXm74qnO/AXQdYQtr6Fs3ellpV9tdGJELCpLQ9TzvMGQ9VDfV4hpsH8
	PkRXUkagaWyQFp9RfcPgOr74tzLnAMcWMjDWFKEDgUG8ikkMXu8IdBFzU2iTe31g53dmpnpCQCz
	VSk971MZUIGYXXxNpB9p/Z2CmcwS3BiNZTztOt8zMN5/TRkc3izjS3aJsnmtJODUV7qqVidx+wX
	QPF34sriXyzN5nw0qGTfKKmFdqgm5n/rbIqCocXeZma6CLJoQm0jEg+8dzmvI+XVS3VbI5qwUGG
	n0FEnfjG9ur91w25/KLOvLueGm79OsILnGYu54PPmkW7zAOvbsoxQzztqJ1V+B2CHmuv3wef49/
	llwj6kYmkT1HgA2HGMngkt62c50ngG0QOtnIxkqi+R4EgzlYJoqOUPLcH3diT1BT6isGtHU9HEd
	JfqrdFG1qev3qFrvoxDIjkgVEAwhd5hW5l8PEIrmAx3ERFwrK0l+Az3rPyL450LWCQSmLCM/ssT
	Om+Wv6huWVzTxWPJ8ARrUTN3QGFDk3z5n32eMPNgNzAkBtcALw1b
X-Received: by 2002:a17:90a:dfc8:b0:3b9:c50c:d7bf with SMTP id 98e67ed59e1d1-3b9c50cd8c9mr988011a91.14.1797702731727;
        Sat, 19 Dec 2026 09:52:11 -0800 (PST)
Received: from [127.0.1.1] ([155.69.199.57])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b22abesm5224985a91.8.2026.12.19.09.52.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:52:11 -0800 (PST)
From: Kaixuan Li <kaixuanli0131@gmail.com>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Denis Benato <denis.benato@linux.dev>, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] HID: asus: check HID_CLAIMED_INPUT in asus_raw_event()
Date: Sun, 20 Dec 2026 01:52:08 +0800
Message-ID: <179770272814.4150581.6504016845978002323@gmail.com>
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
necessary"), asus_probe() succeeds even when HID_CLAIMED_INPUT is not
set, for example when the report descriptor maps no input usages.
drvdata->input is then NULL, or, as the comment in asus_probe() notes,
still points to an input device that hidinput has freed.

However, asus_raw_event() still passes INPUT_REPORT_ID reports to
asus_report_input() when drvdata->tp is set, and passes all reports to
asus_e1239t_event() on the Medion E1239T. Both handlers use
drvdata->input. A device with the E1239T IDs and a vendor-page-only
report descriptor crashes the kernel on its first mute-key report.

Guard both calls with HID_CLAIMED_INPUT, as commit ecfa6f34492c ("HID:
Add HID_CLAIMED_INPUT guards in raw_event callbacks missing them") did
for other drivers. Failing the probe again instead would undo the
commit above, which lets such devices keep hid-asus features that do
not need an input device. Leave the remaining report handling in
asus_raw_event() unchanged, as it does not use drvdata->input.

Found by a static analysis tool; the patch was written with an AI
coding assistant. The NULL dereference was reproduced with uhid (as
root) on a KASAN kernel; with this change it no longer occurs, and the
E1239T mute key still works on a device whose input is claimed.

Fixes: 7253091766de ("HID: asus: do not abort probe when not necessary")
Cc: stable@vger.kernel.org
Signed-off-by: Kaixuan Li <kaixuanli0131@gmail.com>

---
Found by Facet, a static analysis tool we are developing. Claude wrote
the patch, and I reviewed and tested it. The test ran in QEMU on a
v7.3.9 KASAN kernel built with clang 21, using uhid with BUS_USB and
the E1239T IDs (048d:ce50) in place of a USB device. With a descriptor
that has only a vendor page, so that no input is claimed, the report
02 e2 00 gives on the stock kernel:

	BUG: KASAN: null-ptr-deref in input_event+0x30/0x80
	Read of size 8 at addr 0000000000000028 by task uhid/68
	 input_event+0x30/0x80
	 asus_raw_event+0xcc1/0x1000
	 __hid_input_report+0x31b/0x3c0
	 uhid_dev_input2+0xaf/0x130

followed by an oops. With the patch there is no report. With a
keyboard-page descriptor, so that the input is claimed, the same
report gives KEY_MUTE press and release on both kernels.

The freed-pointer case was not reproduced. hid-asus.c in current
mainline differs from v7.3.9, but asus_raw_event() and the input check
in asus_probe() are the same, and the patch applies cleanly to
mainline. Denis's ROG Ally series (v20) adds a branch right after the
E1239T call, so one of the two will need a trivial rebase; I can
rebase on it if it is merged first.

I can send the reproducer if it is useful.
---
 drivers/hid/hid-asus.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index 4f5749c..d3f4953 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -507,10 +507,13 @@ static int asus_raw_event(struct hid_device *hdev,
 	if (drvdata->battery && data[0] == BATTERY_REPORT_ID)
 		return asus_report_battery(drvdata, data, size);
 
-	if (drvdata->tp && data[0] == INPUT_REPORT_ID)
+	/* Without a claimed input, drvdata->input is NULL or freed */
+	if (drvdata->tp && data[0] == INPUT_REPORT_ID &&
+	    (hdev->claimed & HID_CLAIMED_INPUT))
 		return asus_report_input(drvdata, data, size);
 
-	if (drvdata->quirks & QUIRK_MEDION_E1239T)
+	if ((drvdata->quirks & QUIRK_MEDION_E1239T) &&
+	    (hdev->claimed & HID_CLAIMED_INPUT))
 		return asus_e1239t_event(drvdata, data, size);
 
 	/*
