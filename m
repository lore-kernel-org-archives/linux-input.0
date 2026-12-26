Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=150.95.12.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798279493;
	b=mG5A8dqkuIwr+fnpLf2VdZ7wRFOFouSBBcAJFx4ITDoWub7dqHjlIYpxh+0Gu3jYuVIn
	 sDJBAC2U4h4og2+tiCh9chUVSvZl7LHDxZNyhE1nfIGdnPY7+kY8pOF5sWKHG5UDUEE8f
	 lqDjQXivO8YmT+nUDdSLhb84Ch0LlJ+33G7pBfSmcV3AfD1UaaWxbhTiIQAAS5EVc3b1g
	 BWMHgNeI7VLjETixSJUagpi+6YwJKsfpenJ34DjR2OSRQujPs9UmQ2Quzzyk3kFE0t8Je
	 K8Bx0DHRMP3jLVvVTxUG+XRws36owsAigUnKSx6npnpLeD6hxucwXkMSF5SBHIJNlVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798279493;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7vwzvrCL6lnIl0B3FvYeb/6lJYxOxoqlOVjhKPu7cGw=;
	b=XF0RDSK0zoLqEE20hP9oK+mW0XYkj7d4QZPbJFITh90GkT/Sxz0diGOyuCty2W4SBRit
	 lfIjbHGb/sRQ03mq1Eus4WblIgWOEF8N4wuRang9EUedQ2MxGDtDNNQD21ntwc6CKdwj7
	 Kq1axOLsGCyBATYT4wWkWT2vsmTWbB78JG/KB3UwjzG2OfCwGiXsW01ymg2gVnJenMKLW
	 ewouMlgsaY5qfdCeNb5wh580ibellkLqjPj7Epr3k5uorbcIJkRRgaq3rrN06BHAiav5N
	 hcagTEENuevhA/5RCVBzXwFYFeaZLJuai3v1OIDpJDnO3A0qn7fcG5D7DIqJhUvOddw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gott.jp;
	spf=pass smtp.mailfrom=gott.jp;
	arc=none smtp.remote-ip=150.95.12.136
Received: from smtp17.gmoserver.jp (smtp2162.gmoserver.jp [150.95.12.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407F8606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 10:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 407F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gott.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gott.jp
Received: from konata.flets-east.jp (M106072168066.v4.enabler.ne.jp [106.72.168.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp17.gmoserver.jp (Postfix) with ESMTPSA id B101280093;
	Sat, 26 Dec 2026 19:04:43 +0900 (JST)
From: Takeru Goto <gott@gott.jp>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org
Subject: [PATCH] HID: quirks: add ALWAYS_POLL for the Keychron Orca echo
Date: Sat, 26 Dec 2026 19:04:28 +0900
Message-ID: <20261226100432.63893-1-gott@gott.jp>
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

Switching layers on the Keychron Orca echo (3434:048d) can stall
keyboard input for several seconds over USB. Tapping either Fn1
or Fn2 reproduces the problem.

The keyboard reports layer changes on a separate vendor-defined HID
interface (usage page 0xff60, usage 0x61). With the Keychron Launcher
closed, usbhid normally leaves that interface unpolled. Holding its
hidraw node open prevents the stalls, even without reading from or
writing to it. The stalls return after closing the node.

Booting with usbhid.quirks=0x3434:0x048d:0x00000400 also prevents
the stalls on the physical keyboard. Set HID_QUIRK_ALWAYS_POLL so
that usbhid polls the interface even when no application has it open.

Signed-off-by: Takeru Goto <gott@gott.jp>
---
Hardware test: On Arch Linux 7.2.15-arch1-1 with the Launcher closed,
layer switching stalled keyboard input with the default settings.
With the boot parameter above, switching layers worked normally.
Suspend and resume also worked with the boot parameter enabled.

Kernel test: Booted the patched x86_64 kernel in QEMU with dummy_hcd
and a USB HID gadget using the keyboard's vendor report descriptor.
With hidraw closed, all 12 reports completed for 3434:048d. With the
quirk overridden to zero or the product ID changed to 0xfffe, the
second report timed out.

AI assistance: OpenAI Codex helped investigate layer switching, draft
the change and commit message, and build and run the USB gadget test.

 drivers/hid/hid-ids.h    | 1 +
 drivers/hid/hid-quirks.c | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 9134e3ef7..eea7b2a2e 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -824,6 +824,7 @@
 #define USB_DEVICE_ID_KS_SLIMBLADE	0x2041
 
 #define USB_VENDOR_ID_KEYCHRON		0x3434
+#define USB_DEVICE_ID_KEYCHRON_ORCA_ECHO	0x048d
 #define USB_DEVICE_ID_KEYCHRON_LINK	0xd030
 
 #define USB_VENDOR_ID_KWORLD		0x1b80
diff --git a/drivers/hid/hid-quirks.c b/drivers/hid/hid-quirks.c
index 25ca41c89..2a08b3e85 100644
--- a/drivers/hid/hid-quirks.c
+++ b/drivers/hid/hid-quirks.c
@@ -122,6 +122,8 @@ static const struct hid_device_id hid_quirks[] = {
 		HID_QUIRK_ALWAYS_POLL },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_JESS, USB_DEVICE_ID_AULA_MINI_60_HE_PRO),
 		HID_QUIRK_ALWAYS_POLL },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_KEYCHRON, USB_DEVICE_ID_KEYCHRON_ORCA_ECHO),
+		HID_QUIRK_ALWAYS_POLL },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_KEYCHRON, USB_DEVICE_ID_KEYCHRON_LINK),
 		HID_QUIRK_ALWAYS_POLL },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_KYE, USB_DEVICE_ID_PIXART_USB_OPTICAL_MOUSE_ID2), HID_QUIRK_ALWAYS_POLL },

base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
-- 
2.56.1

