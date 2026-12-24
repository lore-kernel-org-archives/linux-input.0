Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798088143;
	b=2SXYGueEynCyAaVJXQm9b8P6q+hVYhLihjm+XPzD3RvMiQm9Yv43KbYmqjjMNhIZvZEv
	 Wl8eZJ4F0Y+oPcDrWzOLwCZUHR/r7pNMBf/1SvPhT6654sMvVeHT26NyR3evxzNrbXINd
	 gkC9MWr654V37R1Bkp8LkJpAYb3ELKNIrHwwHOEOIs2lwhFQ66x5fs0oS2vMOn65a7CIO
	 XZ+QktH73dP1iY+O152mpPeDKhwBsfPrfJDfVEjaSEDICnvbfMZWBMIIorDggSKQf3raD
	 UMXirMBp+ps9mzI2sfoLz81ijfhmjNdaZUvbWUC8K3WzjgIlKnkH3Jh5Vkya90GKH2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798088143;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=Mk3ROoFztQlQii7d/LLuR2D8ZsBtV3hQuoxpVZl6Bmw=;
	b=PS7zD+BMzMzd86B72U8NwPdRQMf6llcf0ycAZ8gSMMSssvEp+LCepi3XKOWHrA9r5twz
	 QitOMj9MsMVwWUoJHnvrlA+Senedb0WBphSX5YBWICqU3vPRzNeiV8JqklxZ47LozSOAx
	 OXn51LzKZWaE7vW8UZBLYj8Glj/odwdQ1d/AW0rDgeRMQLH//yjSibDbfUom8eQRHoqVD
	 QKDws/Z5INGaxVhKt3Zr6R7H1sWlpVdG/IwWhs0NP8+NAuGzVfx4XKmQDtWLVNJlII4Xu
	 6DzonHJSJJCCZS7SoeQLkmA5dq0wmh+1mLAYcmxunsOtXdRvSCKUonuXzSQzDcv2evA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=EiOlvtUO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.109
Received: from sender6-pp-e109.zoho.com (sender6-pp-e109.zoho.com [165.173.180.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74E2606A31A;
	Thu, 24 Dec 2026 04:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D74E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=EiOlvtUO
ARC-Seal: i=1; a=rsa-sha256; t=1798088138; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=OJK1osBfhDyXdW1Jlcj/BOsHRxfvcz+t+ub9iRzv7R0QCcttwlEu6c12KUjypJVWfa8GhD2Tchi/1Km4mrlhsJCfrTnsqduyGRnj6r3/DBodIAd3qE2jHncUJtbSSZ5/pZdOuxy+Mlk7LHnM2z3pPmnHtfpVbGIweG5STjne9Xo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798088138; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Mk3ROoFztQlQii7d/LLuR2D8ZsBtV3hQuoxpVZl6Bmw=; 
	b=iFfYe5O4bLQuljOQmIRI81+DCGt4Ngi1ckFEEHoruW4gIdZkOvrJLQAvPFLATQPkOoMloVX4T7MNrN8C/njy1KZUZv2eiebL/cnBVdqtMMgGJqh2IheLuXmdLaVpIeXRyotnb7y2KxXejxoMW+c3L9BsYlMSPTigRjJpZo/g3Tg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=EiOlvtUOKfWK046TxNf4+B7kfzTle56uCWagN6nzy0ebmBCPtdpNCKB05hVjkxMJHlvEomOHghrJMThlOJkV+VO2B44vkDfl7MBRpuuV9GzfmlkL61MZgV3RAY36d4kw+G/SewgtPS60iaWpZxHur5/IhnPbKN5m05klcZzTUMU=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=Mk3ROoFztQlQii7d/LLuR2D8ZsBtV3hQuoxpVZl6Bmw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798088135255564.7327079664436;
	Wed, 23 Dec 2026 20:55:35 -0800 (PST)
From: Brian Mak <brian@bmak.me>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Jiri Slaby <jirislaby@kernel.org>,
	linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Brian Mak <brian@bmak.me>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] HID: core: Keep the device powered while removing a driver
Date: Wed, 23 Dec 2026 20:55:19 -0800
Message-ID: <20261224045519.615749-1-brian@bmak.me>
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
X-ZohoMailClient: External

Unbinding the HID driver of a USB device through sysfs, or removing its
module, can race with runtime suspend of the device. The interface stays
bound to usbhid, so usb_unbind_interface(), which would resume the
device, is not called. hid_suspend() can then use memory that
hid_device_remove() has already freed.

Unbinding and binding hid-generic in a loop, while the device suspends
and resumes, shows this:

  BUG: KASAN: slab-use-after-free in hidinput_count_leds+0x29b/0x340
  Read of size 4 at addr ffff88800670a018 by task kworker/u8:0/11
  ...
  Workqueue: pm pm_runtime_work
  Call Trace:
   ...
   hidinput_count_leds+0x29b/0x340
   ...
   hid_suspend+0xeb/0x600
   ...
   usb_suspend_both+0x234/0x9d0
   ...
   usb_runtime_suspend+0x37/0xe0
   ...
   pm_runtime_work+0xe7/0x120
  ...
  Freed by task 41:
   ...
   kfree+0x13d/0x550
   kvfree+0x29/0x30
   hid_close_report+0xf2/0x480
   hid_device_remove+0xf3/0x1d0
   device_remove+0xbd/0x170
   device_release_driver_internal+0x339/0x520
   device_driver_detach+0x38/0x50
   unbind_store+0xdd/0x100
  ...

In other runs, KASAN instead reports usb_kill_urb(), called from
hid_suspend(), using an URB that usbhid_stop() has already freed.

usbhid cannot prevent this on its own, since usbhid_stop() only runs in
the middle of the removal. Call hid_hw_power() around the whole removal
in hid_device_remove(). For usbhid, this takes a runtime PM reference on
the interface. It waits for a suspend that is already running, resumes
the device if it is suspended, and prevents a new suspend until the
driver is removed.

Fixes: c500c9714011 ("HID: hid, make parsing event driven")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-input/sashiko-outbox-276314@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Brian Mak <brian@bmak.me>
---
 drivers/hid/hid-core.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
index 32b3c11a7ce6..d247f06eee3f 100644
--- a/drivers/hid/hid-core.c
+++ b/drivers/hid/hid-core.c
@@ -2888,6 +2888,15 @@ static void hid_device_remove(struct device *dev)
 {
 	struct hid_device *hdev = to_hid_device(dev);
 	struct hid_driver *hdrv;
+	int ret;
+
+	/*
+	 * Keep the device from suspending, since the PM callbacks of the
+	 * transport driver can use what is freed below. Do this before taking
+	 * the lock, since input reports are dropped while it is held, and
+	 * resuming the device can call a driver callback that waits for one.
+	 */
+	ret = hid_hw_power(hdev, PM_HINT_FULLON);
 
 	down(&hdev->driver_input_lock);
 	hdev->io_started = false;
@@ -2908,6 +2917,9 @@ static void hid_device_remove(struct device *dev)
 
 	if (!hdev->io_started)
 		up(&hdev->driver_input_lock);
+
+	if (ret >= 0)
+		hid_hw_power(hdev, PM_HINT_NORMAL);
 }
 
 static ssize_t modalias_show(struct device *dev, struct device_attribute *a,
-- 
2.56.1

