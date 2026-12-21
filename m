Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862249;
	b=Znt2rV0vxpZfb/aNwitkoSNZmHELQ5eOPZ9wrrtXxhOJwvPbTMVuShUsSETIa6cYu5db
	 EEbHS9sEANQhy2CdFts2DqOXgiSfXDjYlgk1IhGbhkvJeMNMex5wlr42DCUqhB+Sb+xv3
	 MUqNbAsXBbKYXbHGEDAualJ6vxB0kCz1eU0Jk9qVfkbOnypDB0NJTOCS6258bjAGwCGqV
	 EOTA/8wjqrv655FPtN5zGvhLibBEqzGLoluqU8oSwOW/SQDk1kd5vIT3kVa5+MUkytTRp
	 x+V/PPhtCADg7PTuzHWXix3k2cl4ZJawZxNU+dkwkezSmTdBmOnC8w4XLAVve8jpodQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862249;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bem0v1cAxrq2ZN860jNntZbUAIvkAolhmEaTafAe63I=;
	b=ho1JnKfQyPzCo9HBYpxbEUnxsWLwv/ESac1P/XFGgML7ILKfcU+bEaDitqITi01A4Fhr
	 nXllldjyI7rDP8jV9HJJPaEXYqOsBJWS1r0g6Egi1Nimrqs4U4EA/XyJEL/Nm6PwlLULp
	 maz/pDOGgpjQqZhl83XlP6/iIgs8lGYM2jR3CCspeJ63+1oEcn85R3HOICny671GbKzsY
	 PjhZuxgpzGd2IFPM8CTDftgEEic1dCPg+BvNls/XT9lCodaLBOVn9r669h/pBg1jJ0jb5
	 NHpu31jVbsStZlfaq70Mz5qgxUV4L+iZIcPd5C1Goep7Vz6YcHpcR+vxEMxrh+ggXcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XkKdrERY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998F2606A31A;
	Mon, 21 Dec 2026 14:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XkKdrERY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D4821F000D9;
	Mon, 21 Dec 2026 14:10:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797862249;
	bh=Bem0v1cAxrq2ZN860jNntZbUAIvkAolhmEaTafAe63I=;
	h=From:To:Cc:Subject:Date;
	b=XkKdrERY0i5dHOrKmRD4cp8mg0poQTo6yNzUhXk2hIUi64M+LVzVrUWaq7ebF5YBH
	 PNMczK6+tseEBrMqQmrpIms1/JRCdVCEnKVSAD/8cuTDPJ21r2FBAuFTwncAcf/pgd
	 zbo7vtXVxpg5jgeHfd50BqFTTZdIO+JpUkUgdb+80Y9WY1io9/siJq8wVn6PnfqfJa
	 HWwKgrMRQL5JjrcBWLYfR2pDKfYtxn3lPiGEVUL07QcBKFcdqkMBrIebOPRxZ1KfgI
	 QRpUIrscEU5Xdz9s9zfltLTW2agyiMK3v1cZLX9o8yV9hJmP75HV3m092jCxVQR2fV
	 f20CDyvisFT9g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Vojtech Pavlik <vojtech@suse.cz>,
	Michael Haboustak <mike-@cinci.rr.com>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Alexander Trafimchuk <atrafimchuk@google.com>
Subject: [PATCH] HID: usbhid: Prevent buffer double-free in usbhid_stop()
Date: Mon, 21 Dec 2026 14:10:31 +0000
Message-ID: <20261221141045.4115916-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

Because struct usbhid_device persists across start and stop cycles,
usbhid_stop() nulls out urbin, urbctrl, and urbout after freeing them so
that subsequent calls do not operate on stale pointers.  However,
hid_free_buffers() frees inbuf, outbuf, ctrlbuf, and cr without clearing
those pointers to NULL, and usbhid_stop() clears HID_STARTED
unconditionally rather than returning early when the device is not
started.

If a HID driver invokes hid_hw_stop() twice without an intervening
usbhid_start(), or stops a device whose usbhid_start() failed after
allocating buffers, hid_free_buffers() frees the same coherent DMA
buffers and control request allocation a second time, leading to
dma_pool freelist corruption and a slab double-free.

Clear inbuf, outbuf, ctrlbuf, and cr to NULL in hid_free_buffers() (both
usb_free_coherent() and kfree() safely ignore NULL pointers), guard
usbhid_stop() with test_and_clear_bit(HID_STARTED, &usbhid->iofl) under
usbhid->mutex, move the HID_QUIRK_ALWAYS_POLL cleanup inside that guard
so it cannot race on an already-stopped device, and clear HID_STARTED on
the usbhid_start() failure path so it cannot remain set if
usb_autopm_get_interface() fails.

Fixes: 3d5afd324a4b ("HID: fix oops during suspend of unbound HID devices")
Cc: stable@vger.kernel.org
Reported-by: Alexander Trafimchuk <atrafimchuk@google.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/hid/usbhid/hid-core.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/usbhid/hid-core.c b/drivers/hid/usbhid/hid-core.c
index d9fd0b13710e..91c6822a0f40 100644
--- a/drivers/hid/usbhid/hid-core.c
+++ b/drivers/hid/usbhid/hid-core.c
@@ -984,6 +984,10 @@ static void hid_free_buffers(struct usb_device *dev, struct hid_device *hid)
 	usb_free_coherent(dev, usbhid->bufsize, usbhid->outbuf, usbhid->outbuf_dma);
 	kfree(usbhid->cr);
 	usb_free_coherent(dev, usbhid->bufsize, usbhid->ctrlbuf, usbhid->ctrlbuf_dma);
+	usbhid->inbuf = NULL;
+	usbhid->outbuf = NULL;
+	usbhid->cr = NULL;
+	usbhid->ctrlbuf = NULL;
 }
 
 static int usbhid_parse(struct hid_device *hid)
@@ -1221,6 +1225,7 @@ static int usbhid_start(struct hid_device *hid)
 	return 0;
 
 fail:
+	clear_bit(HID_STARTED, &usbhid->iofl);
 	usb_free_urb(usbhid->urbin);
 	usb_free_urb(usbhid->urbout);
 	usb_free_urb(usbhid->urbctrl);
@@ -1239,15 +1244,18 @@ static void usbhid_stop(struct hid_device *hid)
 	if (WARN_ON(!usbhid))
 		return;
 
+	mutex_lock(&usbhid->mutex);
+
+	if (!test_and_clear_bit(HID_STARTED, &usbhid->iofl)) {
+		mutex_unlock(&usbhid->mutex);
+		return;
+	}
+
 	if (hid->quirks & HID_QUIRK_ALWAYS_POLL) {
 		clear_bit(HID_IN_POLLING, &usbhid->iofl);
 		usbhid->intf->needs_remote_wakeup = 0;
 	}
 
-	mutex_lock(&usbhid->mutex);
-
-	clear_bit(HID_STARTED, &usbhid->iofl);
-
 	spin_lock_irq(&usbhid->lock);	/* Sync with error and led handlers */
 	set_bit(HID_DISCONNECTED, &usbhid->iofl);
 	while (usbhid->ctrltail != usbhid->ctrlhead) {
-- 
2.98.0.rc2.307.g244b56dba8-goog

