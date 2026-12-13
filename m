Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181771;
	b=h9VbKKSMvsYP2JQZWVC1r0L+bwegRlHGkNEmr646hfNJnZwgNvrFYsoKRugcESLAQrNs
	 /KG1dPf8O9/bXG+AZ81/yHg+nhf9xhLdQgdNF9D+IRyBEOeeBmwxnQkkB8iuv0440FxB+
	 JRaJ9owaEluEPzDPK0ZzOtbto/s2aQiRn8MqdwIhpzsI+8TVFpSXWNg2JDKn0YVeEqD5b
	 OEuqOZ3kjFvm8nuD3nveJfloyw01V+aJhM4slYW8qGSPPcDAFtevXLnTA/nRXIyIx52pb
	 jgEW0LqBqqEHEIKoG8CHTQ5QRPpkRt/dbzJFPPYZYR8Zkb+QmJ+fLiLAyXHbl/x70iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181771;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1co87jwL2Aw9ThDZRGmd2hA8Z+RFUZ6OpphU6E9mLzI=;
	b=dpzzX3uUl19RYYJVbR8nsdhYbzCITkzloS5M04hyNWZbUjsEv3fLDhhwTWbdOo1uVhJJ
	 XCEcgtyCVyJDFdb9wy1wuFyn0jo/kf61v8ujKtVIKWxG/ZoJp8gyqoH/zfScxfuUQP7pP
	 qK8SdCv+VEZZEeB6fYTjdy2+Cyz0DXmccJnwvWixH91cPvx2kfTRSGHtsyhD75z9Rshu+
	 pWrA7S9K+JsKzjNV2z0V6x24VO6u0hIzW6/5/I/yDNCaBtQqbio/4dlcWFY9DLhER0tP/
	 eWA2p4lLHXKi4Jqi9HmsABTz5vNpMa8yq90ADdRVvwEIGGEvKuVL7c0B7ud9qZLdY2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Woguasqz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C199D606A334;
	Sun, 13 Dec 2026 17:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Woguasqz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 797D41F01567;
	Sun, 13 Dec 2026 17:09:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181771;
	bh=1co87jwL2Aw9ThDZRGmd2hA8Z+RFUZ6OpphU6E9mLzI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Woguasqzdlutm34k3jnVxxBkXzS+5skr1WI1fuOROs9thTiygbgbQKhd0aVRJHUL+
	 FHD5Ot6RWzB3Zo9kpW0U+WQ/s+lFXYdz8+0uqqsYocX3XwUD2wAtG6jLKjjyx/xe9m
	 ZqJF4KkOja/E5GHUKXltd5MNi7hle9gWkknwoYgn90KBM+kEszO8EHQ7qJ4l0hYhxw
	 HqevW5WsZwMFkPDJkZTU8DYjpnL+JzZq07gUFZ6nTP4+RyTDxxG4+qN/nzmDjD4R+v
	 mQ5pKzqZBoCQA02oJa3C24r187gZcTDApPOjoAzYLWtQxR6jS7mN8wRfnxkGum+zhR
	 Pr+MyeuVPqczQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Vojtech Pavlik <vojtech@suse.cz>,
	Michael Haboustak <mike-@cinci.rr.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/9] HID: core: Protect hid->inputs traversal in hid_check_keys_pressed()
Date: Sun, 13 Dec 2026 17:08:09 +0000
Message-ID: <20261213170910.3500930-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213170910.3500930-1-lee@kernel.org>
References: <20261213170910.3500930-1-lee@kernel.org>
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

hid_check_keys_pressed() is invoked from USB HID interrupt URB
completion in softirq context without holding hid->driver_input_lock.
During driver unbind or device removal, hid_device_remove() holds
hid->driver_input_lock and calls hid_hw_stop() -> hid_disconnect() ->
hidinput_disconnect(), which unlinks and frees hid_input entries from
hid->inputs before hid->claimed clears HID_CLAIMED_INPUT and before the
low-level transport stops interrupt URBs when another user such as
hidraw keeps the device open, leading to a use-after-free.

Guard hid_check_keys_pressed() with down_trylock() on
hid->driver_input_lock, returning -EBUSY on contention.  Update
hid_irq_in() to leave HID_KEYS_PRESSED unchanged on -EBUSY (so
transient contention neither drops a held-key state nor latches
HID_KEYS_PRESSED during unbind), and clear HID_KEYS_PRESSED after
killing the input URB in usbhid_close() and usbhid_stop() so runtime
autosuspend is never left permanently blocked.

Fixes: c4c259bcc27c ("HID: consolidate connect and disconnect into core code")
Closes: https://sashiko.dev/#/bug/linux-bf47a448-239f-4b68-ac24-60b8b6baf724
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Return -EBUSY instead of 0 when down_trylock() fails
 - Leave HID_KEYS_PRESSED unchanged on -EBUSY in hid_irq_in() and clear
   it after killing urbin in usbhid_close() and usbhid_stop()

 drivers/hid/hid-core.c        | 16 ++++++++++++----
 drivers/hid/usbhid/hid-core.c |  7 +++++--
 2 files changed, 17 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
index ceff3c80d996..2ffa0fd2c0dc 100644
--- a/drivers/hid/hid-core.c
+++ b/drivers/hid/hid-core.c
@@ -3221,18 +3221,26 @@ EXPORT_SYMBOL_GPL(hid_unregister_driver);
 int hid_check_keys_pressed(struct hid_device *hid)
 {
 	struct hid_input *hidinput;
+	int ret = 0;
 	int i;
 
+	if (down_trylock(&hid->driver_input_lock))
+		return -EBUSY;
+
 	if (!(hid->claimed & HID_CLAIMED_INPUT))
-		return 0;
+		goto out;
 
 	list_for_each_entry(hidinput, &hid->inputs, list) {
 		for (i = 0; i < BITS_TO_LONGS(KEY_MAX); i++)
-			if (hidinput->input->key[i])
-				return 1;
+			if (hidinput->input->key[i]) {
+				ret = 1;
+				goto out;
+			}
 	}
 
-	return 0;
+out:
+	up(&hid->driver_input_lock);
+	return ret;
 }
 EXPORT_SYMBOL_GPL(hid_check_keys_pressed);
 
diff --git a/drivers/hid/usbhid/hid-core.c b/drivers/hid/usbhid/hid-core.c
index 45c3fa13ca82..a8f4cb22f3a0 100644
--- a/drivers/hid/usbhid/hid-core.c
+++ b/drivers/hid/usbhid/hid-core.c
@@ -291,9 +291,10 @@ static void hid_irq_in(struct urb *urb)
 			 * because most keyboards don't wake up when
 			 * a key is released
 			 */
-			if (hid_check_keys_pressed(hid))
+			status = hid_check_keys_pressed(hid);
+			if (status > 0)
 				set_bit(HID_KEYS_PRESSED, &usbhid->iofl);
-			else
+			else if (status == 0)
 				clear_bit(HID_KEYS_PRESSED, &usbhid->iofl);
 		}
 		break;
@@ -764,6 +765,7 @@ static void usbhid_close(struct hid_device *hid)
 	if (!(hid->quirks & HID_QUIRK_ALWAYS_POLL)) {
 		hid_cancel_delayed_stuff(usbhid);
 		usb_kill_urb(usbhid->urbin);
+		clear_bit(HID_KEYS_PRESSED, &usbhid->iofl);
 		usbhid->intf->needs_remote_wakeup = 0;
 	}
 
@@ -1266,6 +1268,7 @@ static void usbhid_stop(struct hid_device *hid)
 	usb_kill_urb(usbhid->urbctrl);
 
 	hid_cancel_delayed_stuff(usbhid);
+	clear_bit(HID_KEYS_PRESSED, &usbhid->iofl);
 
 	hid->claimed = 0;
 
-- 
2.56.1.987.g2ec0ab4260-goog

