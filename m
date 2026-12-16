Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440178;
	b=IraJDELFNZd96+XyTsa3BEv7Ame1aAFePHE0pSUiaDL9e9Hfra9uNYRL1aDVEzQiveKd
	 IT5rC5gRQNBQ5ljhMdlhOXKocSS//MmbMPKkCowkSIULLpgKT+fOqelM+UliT7JhrWyW0
	 OcKnjzb+IDfNhWp0Nz47QBOsusSmsyuW/N2meceakRqT93DrHlYT2My8qsBjfvNz4VkMA
	 BL3Xj66VX3YJsnc0O6duu3qIDkjgpYd2o8yr7JD960QYXfcvCVqr4kV2bqgyMPavecfcp
	 Eh30MxCe2z0yW86dv9KoRre0spxq6JyP7+i4+wvH7s2Y3m2BoESxNapZWY3N73SnTfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440178;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=ll5a2bhaI6x+pyaqX2Mg3rD00XulPd4ajzvFPXWb5b8=;
	b=IzWEnpjNU3ecF5CKILouThuGr56AMKA5b0zuM3eJf9AVj8bveVgAFMl+PgOPeudLv1lv
	 5N6FWN4Se6D2TEoKbQxjB5Pn/EiFaNtY8i/OzPSCL7QUYkDp4d26B1pHjW0a3IgpoIqs3
	 3UW5lOd6oYWSR/m4Tw7f6xXeX7ulkrQhQRdSl2AZbLO7pwSYaB+XfDQSRiEy2KUB+87iC
	 CYYR+wp/lut1g065iWoHo5x6VaMG48pvFSQxhbW5rlkD+b+GIpPDqTPqnck0Tl7lwVifa
	 a06MZZHSR+3VG/tuyvKUHq7i2zcXS3WU5679gQTExhcsxsh4DnEDDfRdmbCn17aU8fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=deyFAZoR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E670A606A31D;
	Wed, 16 Dec 2026 16:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=deyFAZoR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7F001F01566;
	Wed, 16 Dec 2026 16:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440177;
	bh=ll5a2bhaI6x+pyaqX2Mg3rD00XulPd4ajzvFPXWb5b8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=deyFAZoR4UYjlYnN9zQ4szlpb66q8Ri5VkENQcs4NmZRDjGjYTqNSrByHXE+5Cv0S
	 A7WbXX1sR4GTgkrIu+enylexu5Q5Ma3XLd04pE1I9qulbAleTWCYYy/bw7DdKfhMxt
	 D18IzBQdo0aFOHWOtj2465LWBGGf8Pp4kQVUfXa40k6rpDj9UD3WQaWa7UUkri3IdN
	 nH6bk5r6FhA5j7cOX3q+cgc8hrJk3nbrrE9Fm/RQMmu6L+wbaMbPDPYqEclqCftm5F
	 yDylW1yT8aVGR3QHb9A+BZIp5VtP8ASWL/C4azsDrPJQ2Sb7ACAkhOT6obab5SR0PU
	 od1zZzNuO6BdQ==
From: Leon Romanovsky <leon@kernel.org>
To: Johannes Berg <johannes@sipsolutions.net>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Chris Lu <chris.lu@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Johan Hovold <johan@kernel.org>,
	Mans Rullgard <mans@mansr.com>,
	Dan Williams <djbw@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Lukas Wunner <lukas@wunner.de>,
	Alan Stern <stern@rowland.harvard.edu>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Cornelia Huck <cornelia.huck@de.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Andrew Morton <akpm@osdl.org>,
	Jeff Garzik <jeff@garzik.org>,
	Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	linux-bluetooth@vger.kernel.org,
	linux-usb@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@suse.de>,
	linux-sound@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-input@vger.kernel.org
Subject: [PATCH v2 08/19] USB: Reject claims after interface registration failure
Date: Wed, 16 Dec 2026 18:55:28 +0200
Message-ID: <20261216-usb-fixes-v2-8-a9e33604eecc@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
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
X-Mailer: b4 0.17-dev-d2b70
Content-Transfer-Encoding: 8bit

From: Leon Romanovsky <leonro@nvidia.com>

After device_add() fails, the interface remains in the active
configuration, so usbfs can still claim it. Configuration removal skips
unregistered interfaces and never calls the claimant's disconnect
callback.

A driver can claim an interface before USB core registers it. If
registration fails, reject further claims because USB core will not retry
registration of that object. Changing the device configuration creates
new interface objects.

Fixes: 86d30741e480 ("[PATCH] USB: Usbcore: Don't try to delete unregistered interfaces")
Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 drivers/usb/core/driver.c  |  2 +-
 drivers/usb/core/message.c | 12 ++++++++++--
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/core/driver.c b/drivers/usb/core/driver.c
index d902708416d0..a50403820285 100644
--- a/drivers/usb/core/driver.c
+++ b/drivers/usb/core/driver.c
@@ -561,7 +561,7 @@ int usb_driver_claim_interface(struct usb_driver *driver,
 
 	device_lock(dev);
 
-	if (!iface->authorized ||
+	if (!iface->authorized || iface->unregistering ||
 	    (dev->of_node && !of_device_is_available(dev->of_node))) {
 		retval = -ENODEV;
 		goto unlock;
diff --git a/drivers/usb/core/message.c b/drivers/usb/core/message.c
index a738d03c23ea..a645858b25d9 100644
--- a/drivers/usb/core/message.c
+++ b/drivers/usb/core/message.c
@@ -1468,8 +1468,13 @@ void usb_disable_device(struct usb_device *dev, int skip_ep0)
 		 * bandwidth_mutex, we have to mark all the interfaces
 		 * before unregistering any of them.
 		 */
-		for (i = 0; i < dev->actconfig->desc.bNumInterfaces; i++)
-			dev->actconfig->interface[i]->unregistering = 1;
+		for (i = 0; i < dev->actconfig->desc.bNumInterfaces; i++) {
+			struct usb_interface *intf = dev->actconfig->interface[i];
+
+			device_lock(&intf->dev);
+			intf->unregistering = 1;
+			device_unlock(&intf->dev);
+		}
 
 		for (i = 0; i < dev->actconfig->desc.bNumInterfaces; i++) {
 			struct usb_interface	*interface;
@@ -2279,6 +2284,9 @@ int usb_set_configuration(struct usb_device *dev, int configuration)
 		device_enable_async_suspend(&intf->dev);
 		ret = device_add(&intf->dev);
 		if (ret != 0) {
+			device_lock(&intf->dev);
+			intf->unregistering = 1;
+			device_unlock(&intf->dev);
 			dev_err(&dev->dev, "device_add(%s) --> %d\n",
 				dev_name(&intf->dev), ret);
 			continue;

-- 
2.56.1

