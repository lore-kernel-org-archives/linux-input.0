Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762974;
	b=TZMg9M+51MYFRISJdHqapjbMul8jdZO/LTI9jqHJ9f3LuyyynUGn67BbO8qdRrzgin6x
	 GME9RN5zJ6Wyl0RsQpinwrZXLI7lTH2bHjd2HYN55iiMn6r4QynbYyVf8kM50y0hMRkae
	 gdAZGdyk2TZywfGv/xDeERkECXHJAeTsGKtO7wtVeO3by6GI2zOEgUBMPCzpCxQuMboe6
	 WmzPSdRhbuGoxGZiPhKORCTwyYxAsDqKzQ+/qDMOU4GNz8RzUXID7kbZVpJMNLRaRaAIy
	 TNIPDVPVGgXvqxH/gNhX/OaWz9WidAPbryNiAP8o101HFL9VyEbWP68sdtrMHuaNFvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=FiiAJi7QHOGTgVSgN6GZP6peNpvbSiF5ElQyB3tQUSc=;
	b=jqLpSCwliwf1/C+KrTOkkE07S8nuvNxXFFU6q7nDASn35Yv2smRmeqS++dxTB2HsrCaB
	 DI0EWht04QiUatKyWd5yCXr3eaCvCm9JwB4UhCQbhb4+4GXCQAFpXNSLh/2mstcEtxTe9
	 AbFcXEbvqWhm44mEqRDZfRZud0EsXn/gPswFC0YNg/CeynrAnUxjw44FhGWTAHtxzHITp
	 aClbSl13QrQ4qIguB8VjR2PdNAryJoRp02sWZSclugaAn56M1uDauErfieoxA+amTn8EI
	 MbW2861FJWTEw08FfiSubL6jOocE2ljxgMkSiHzZJfYT/Pz0IqDlFxRgDHV3gmyyDcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BSy0IKZd;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A172606A684
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 00:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A172606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BSy0IKZd
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso77532695e9.0
        for <linux-input@vger.kernel.org>; Thu, 31 Dec 2026 16:22:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762972; x=1799367772; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FiiAJi7QHOGTgVSgN6GZP6peNpvbSiF5ElQyB3tQUSc=;
        b=BSy0IKZd8Yu/UGZbO8tKxGAxqYwdpkKuvGPQ808LxqSXsyC0hPQhZVPhKyvOClMIbC
         m5Vosz01gs90ALLkCw4fwISy5urZ5uIq+rK2VOcg73B74cp0cMU9rHZq1ZWkqNnxYAZx
         nB1ApdzqmgPrXz9ZuLgfckQD+x47RR9Q8bBkwfHd8MChCfD6jwTvtVvLMhj3HAVSshu1
         ckiUHJHpzsTu5DBS5YSCqmoTclA85vL6s8ghsZ5ngqdA+9zCdRtl93/OhNZ9nJX5oXuJ
         Q9XgyubyY6vnOaH3Us1lz7KDiZMyyMpd8CAJO16ZrSMPoqLX+WI3OR6we6uj/yWRhU5R
         TNuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762972; x=1799367772;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FiiAJi7QHOGTgVSgN6GZP6peNpvbSiF5ElQyB3tQUSc=;
        b=okmrweW+d/4fjnmgYvog4fSX6jatpsqxSsIGLH0dOQwdtWyxiJUwMwBifYxHD2d+fE
         lPUI6+ibcBszwJEtp1TnUzUKS7F2gj25qBaQDTvnzJaickTPMoXZwnpeZlJS+mldc63L
         CdNxlIdmgjQElntEkrC90HDwdQ6tRpZOzt/DZzqVHjgXacCXTTPXggdfurf/FBHtgDVM
         EmK2C0Oa6XIwlYC4gb1ZIEx0PVJJZA9w3RvZPBC1t+vXfCHxtTxuP6ySClakQXK5JR1H
         tiG2sSck2lBFUeIA2iBTt5gn/++DUr0DHXcGMBjeXvdvQxF7Ou2avoCZC3I6Er8SGQxw
         LJrQ==
X-Forwarded-Encrypted: i=1; AL+hErFB4oHSQ/AS7/vYcOM0C9nX2cJFbYVxXkQKrf7EfCDqQQHfmpIqZsbyXqwqYpIvDLAMWl0rQzBF9P6jcA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGjSz30gjItDttwvgr2xHg2YI+PqcYvqqyxIFINoTJzk6hQtMHN
	sYKBwHUeoB/Vmz1Re7A15yE147/wAun8oSfuvuqmzb1a4kgUA7sLIsC4BNpEqdh/
X-Gm-Gg: AZFdTZdHESTEIMPB2XPZqbrIGENdQUIMIj0TpVjLIWUK1cMdV06R3n0hbBGJQDdqqir
	SLsLwTtKLZAdEwZV2+70+9U69kre2lXUBi+3Xv5Vz0zJVL51Glf+2pLnc0lEImJJxnu8Hu8kZER
	VxkDn8uusQFddryzbbH4G2Rm0s94642QN3+dX3pvTcYJt7BREoCDqeR3GwsMEC896vdxJgJ7j3u
	ONvNrFxAtCfgkLBCrL2cFeiYpynIlsQRyEyqbixjsp/Hm95UjyOTDpQWtk32TOJnHyYnfU2Z7RZ
	vMI+aWKBRAJXoA+GBArm8XvB1fprYO0sohWFvQ4+Gcs17YdeBDu732fD5iHIq0DWaLIdq9XlBil
	ROxXh+doEGjRWv2bQ1vwWIInhveMcuGy2Bxnw3HUJw89co+B3Sv86z5TbfEPWaNjx/jiySrtHYu
	VxQxU9VvXZgbsk2M/l0CxfpDFuj9OYp0uhjM1sGPWEXGAqa+J3wbiLw53aPUK+LSj8SYTAvHlfc
	vsrnZSHMKc7nJiN34VAFM++JAS/bHJcJh5P2tv3JNacdVcl/IhOV94MDh3fRmCtGya8R9+gbWJz
	lrEKuOwlv6YQLMq/6ssEl5rSUAy6H/f1yQ+9SAthMOuyglQxupb2eo4ivA==
X-Received: by 2002:a05:600c:870e:b0:4bd:8248:bb01 with SMTP id 5b1f17b1804b1-4bdcf8ce606mr453850155e9.20.1798762972400;
        Thu, 31 Dec 2026 16:22:52 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm978755785e9.12.2026.12.31.16.22.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:22:52 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:22:46 +0300
Subject: [PATCH] HID: asus: Don't take a runtime PM reference in the
 reset_resume handshake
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-hid-asus-reset-resume-v1-1-6f38fd933980@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ6CMBCE4Vche3YTuiJGX8V4KO0AayKaLjUmh
 Hen6GWS7zD/QoakMLpWCyV81PQ1FbhDRWH00wDWWExSS+vk6HjUyN6ycYJh3jc/wYJT9M350gU
 JVL7vhF6/v+7t/rfl7oEw7zFa1w2xZAZheQAAAA==
X-Change-ID: 20261231-hid-asus-reset-resume-2e5da479bc2c
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Hans van Essen <hans@kilurion.com>, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762971; l=5249;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=oY/H5KfrpLDTBtND+fwlk8jab8qNYPkkm72or/6B4tg=;
 b=YI5c5YHLbXJJ39/kbpXEz0fG/TLjYjxftzkbH9GWHGOVdn79mhX1yHMttCkgxCEshAmyrZZf1
 5vqcrUWWa6YAp/zBNTZ2wKlG11vPawLjqEzztjxsiDkDqruEk7lbc8T
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

Since commit 7c2f5e907f23 ("HID: asus: Resume the device before sending
feature reports"), asus_kbd_set_report() calls hid_hw_power(), which for
usbhid is usb_autopm_get_interface(). asus_reset_resume() sends the
handshake through asus_initialize_reports() -> asus_kbd_init() ->
asus_kbd_set_report().

When a runtime resume of the USB device ends in a reset-resume (the
RESET_RESUME quirk, the port no longer being enabled, or the device not
answering GET_STATUS after resume), ->reset_resume() runs from
usb_runtime_resume() while the USB device is RPM_RESUMING. The interface
has no runtime PM callbacks and is still suspended, so rpm_resume() on
it resumes the parent, and rpm_resume() on the parent waits for the
RPM_RESUMING transition to finish. That transition is the one that
called ->reset_resume(), so the task hangs. This is the same problem
commit 2dc4e4317684 ("HID: apple-touchbar: avoid nested runtime PM in
PM callbacks") fixed for the Touch Bar.

Split the request into asus_kbd_set_report_active(), which expects the
device to be awake, and use it for the handshake. Take the reference
around asus_initialize_reports() in probe instead, where the device can
be autosuspended if hid-asus binds after usbhid, and leave
->reset_resume() without one. asus_kbd_set_report() keeps the reference
for the deferred backlight writes the commit above was about.

Fixes: 7c2f5e907f23 ("HID: asus: Resume the device before sending feature reports")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
The hang needs autosuspend enabled for the keyboard (power/control set
to auto, as TLP and powertop do) and a runtime resume that ends in a
reset-resume. A USB device that claims an ASUS ID can force the latter
by not answering GET_STATUS after resume. Resumes that don't reset are
not affected, because asus_resume() only queues the backlight write.

I only followed the runtime resume path. I haven't checked whether a
system resume of a keyboard that was already runtime suspended can end
up in the same wait.

7c2f5e907f23 was also queued by AUTOSEL for 7.3, hence the stable tag.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
x86_64. Not tested with real hardware.
---
 drivers/hid/hid-asus.c | 38 ++++++++++++++++++++++++++++----------
 1 file changed, 28 insertions(+), 10 deletions(-)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index e41874df54..5d1fc9b0b6 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -629,9 +629,10 @@ static int asus_raw_event(struct hid_device *hdev,
 	return 0;
 }
 
-static int asus_kbd_set_report(struct hid_device *hdev, const u8 *buf, size_t buf_size)
+/* The device must not be runtime suspended */
+static int asus_kbd_set_report_active(struct hid_device *hdev, const u8 *buf,
+				      size_t buf_size)
 {
-	int ret;
 	struct hid_report *report;
 
 	/*
@@ -649,17 +650,24 @@ static int asus_kbd_set_report(struct hid_device *hdev, const u8 *buf, size_t bu
 	if (!dmabuf)
 		return -ENOMEM;
 
+	/*
+	 * The report ID should be set from the incoming buffer due to LED and key
+	 * interfaces having different pages
+	 */
+	return hid_hw_raw_request(hdev, buf[0], dmabuf, buf_size, HID_FEATURE_REPORT,
+				  HID_REQ_SET_REPORT);
+}
+
+static int asus_kbd_set_report(struct hid_device *hdev, const u8 *buf, size_t buf_size)
+{
+	int ret;
+
 	/* The device may be runtime suspended, e.g. for a deferred backlight change */
 	ret = hid_hw_power(hdev, PM_HINT_FULLON);
 	if (ret < 0)
 		return ret;
 
-	/*
-	 * The report ID should be set from the incoming buffer due to LED and key
-	 * interfaces having different pages
-	 */
-	ret = hid_hw_raw_request(hdev, buf[0], dmabuf, buf_size, HID_FEATURE_REPORT,
-				 HID_REQ_SET_REPORT);
+	ret = asus_kbd_set_report_active(hdev, buf, buf_size);
 	hid_hw_power(hdev, PM_HINT_NORMAL);
 	return ret;
 }
@@ -674,7 +682,11 @@ static int asus_kbd_init(struct hid_device *hdev, u8 report_id)
 		     0x65, 0x63, 0x68, 0x2e, 0x49, 0x6e, 0x63, 0x2e, 0x00 };
 	int ret;
 
-	ret = asus_kbd_set_report(hdev, buf, sizeof(buf));
+	/*
+	 * Runtime PM is up to the caller: ->reset_resume() can't take a
+	 * reference, as that would wait for the resume that called it.
+	 */
+	ret = asus_kbd_set_report_active(hdev, buf, sizeof(buf));
 	if (ret < 0) {
 		hid_err(hdev, "Asus handshake %02x failed to send: %d\n",
 			report_id, ret);
@@ -1702,8 +1714,14 @@ static int asus_probe(struct hid_device *hdev, const struct hid_device_id *id)
 		return ret;
 	}
 
-	if (!drvdata->tp)
+	if (!drvdata->tp) {
+		/* The device may be autosuspended if hid-asus was bound late */
+		int pm = hid_hw_power(hdev, PM_HINT_FULLON);
+
 		asus_initialize_reports(hdev);
+		if (pm >= 0)
+			hid_hw_power(hdev, PM_HINT_NORMAL);
+	}
 
 	if (asus_has_report_id(hdev, FEATURE_KBD_REPORT_ID) &&
 	    ((hdev->product == USB_DEVICE_ID_ASUSTEK_XGM_2022) ||

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-hid-asus-reset-resume-2e5da479bc2c

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

