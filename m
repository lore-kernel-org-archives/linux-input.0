Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440212;
	b=flBO4cKwYDZrJaypEWahr/MV6+WCm6DyCbw+JthR9Uo6BJnFrnULZhIZETR2W/fs33Kp
	 z6ImT/fDvXm0lBaa0wNQjywrp/l32IatTXcxYod3s0UNaPvuTSu7QlEbQVxHhjo+ts+0f
	 3KLmd1llSyVLwkqO/sksDZ3SFKq6ZrUk/14tO6Bbgr6HZ+r/2Bvi6r61asGfyS6L3pDLr
	 ofAJ+8hfxf2jS2jJe1BrgKIwh+bGdG6MCJMAHJAhAp02rhUAFaoT3mAIJjfx4Jtj8Cnf0
	 /Y4OM2poaV76zd8+5Aoo/mob7RqJewtFEJCfPrkqJHsunmNIBtyJdnskAwye6A7hZUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440212;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=GX3k/yvLLpPBUvCdBQg7fAxkT9P4BE3TrARoKLvsmNk=;
	b=Q9S8evxH/ZD/PIGq+b5orG/1rFvq/JpuAEOiO0elFurM3j41+ebxUjP3m+lfpsc+T+ee
	 5V9//92Ud0N6I/wjdy7tFfogRxKHSqcDG03a1pwdZfvvrkpoTX8V81ueEJR3Sq91quahH
	 SzqHFhqeFZo40r6DjBBhQ7nZ2Fzv34lJt4MpRHTnsjii0PWgVZvzNvLQF5uvLRc2Ds3z9
	 JGhz6p90ks/oyQ2AYCnPwcxAF9pxNhifSkIPVsGsDWzjptnFHf/ga9WS7XA7r8FCpA3lH
	 AN+axkvWTjWsM6cJH5yIzbvTA/jrGZ7x493b5AGypdZrsJNHQvkA4ZqHFZlqvtbgtZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXANFWZY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C45AC60A2617;
	Wed, 16 Dec 2026 16:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXANFWZY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA6141F01562;
	Wed, 16 Dec 2026 16:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440212;
	bh=GX3k/yvLLpPBUvCdBQg7fAxkT9P4BE3TrARoKLvsmNk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BXANFWZYdcoNYnzCdTuEHXFtkdRKoP7BcBHO0i4OePq7MbClWQnyeQHdIzawlY1LM
	 WBJ6gey7FXXJsIdBCxqn7TsLbm10tcOfg+6P08whgEmkq7udm51nb+Ubr7N+OoH7ex
	 5GZM7VDPjfuLkr98m+anPn70X4pZlWYsj2ibcKGpqiVUlgPgR2kVMdj84+u1GJ93Hf
	 nsQir4MHJj+xx7cgFxe+MuxrQTNhZByNio3PhVJ/9gTMRVYN1R/+ZnehLhnz3KeCpD
	 PQPT5g3xddCqhCQb1Fw9hfEFcI9YPURZeMPpC6uaqgOb90Rfgcmr7QwRBF3AI+D3oG
	 KqZLezqOlzGAg==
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
Subject: [PATCH v2 12/19] USB: Unwind interface claims after registration or binding failure
Date: Wed, 16 Dec 2026 18:55:32 +0200
Message-ID: <20261216-usb-fixes-v2-12-a9e33604eecc@nvidia.com>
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

A successful USB-audio control probe can claim unregistered playback and
capture interfaces. If playback registration fails, releasing its claim
alone leaves the card active, its disconnect callback returns immediately.

usb_set_configuration()
  device_add(control)
    usb_audio_probe()
      snd_usb_create_streams()
        snd_usb_create_stream(playback)
          usb_driver_claim_interface(playback)
        snd_usb_create_stream(capture)
          usb_driver_claim_interface(capture)
  device_add(playback) [fails]

Configuration removal skips unregistered claims. Binding failure can
clear dev->driver without disconnecting the claimant, and disabled
autoprobe leaves the claim unbound.

Release every claim that driver core left unbound, remove the
configuration if sibling claims remain, and disconnect unpublished
claims before freeing interfaces or dropping the module reference. A
bound claim is on the driver's device list, so unload waits for its
disconnect.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: 86d30741e480f ("[PATCH] USB: Usbcore: Don't try to delete unregistered interfaces")
Fixes: c6a46696f97ff ("driver core: don't fail attaching the device if it cannot be bound")
Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 drivers/usb/core/message.c | 41 ++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/core/message.c b/drivers/usb/core/message.c
index cfb4cbdbe76f..e7a23e406f8a 100644
--- a/drivers/usb/core/message.c
+++ b/drivers/usb/core/message.c
@@ -1489,6 +1489,9 @@ void usb_disable_device(struct usb_device *dev, int skip_ep0)
 			device_del(&interface->dev);
 		}
 
+		for (i = 0; i < dev->actconfig->desc.bNumInterfaces; i++)
+			usb_release_unregistered_interface(dev->actconfig->interface[i]);
+
 		/* Now that the interfaces are unbound, nobody should
 		 * try to access them.
 		 */
@@ -2020,6 +2023,25 @@ int usb_set_wireless_status(struct usb_interface *iface,
 }
 EXPORT_SYMBOL_GPL(usb_set_wireless_status);
 
+static bool usb_has_claimant(struct usb_device *dev,
+			     const struct device_driver *claimant)
+{
+	struct usb_host_config *config = dev->actconfig;
+	int i;
+
+	for (i = 0; i < config->desc.bNumInterfaces; i++) {
+		struct device *intf = &config->interface[i]->dev;
+		bool claimed;
+
+		device_lock(intf);
+		claimed = intf->driver == claimant;
+		device_unlock(intf);
+		if (claimed)
+			return true;
+	}
+	return false;
+}
+
 /*
  * usb_set_configuration - Makes a particular device setting be current
  * @dev: the device whose configuration is being updated
@@ -2270,6 +2292,7 @@ int usb_set_configuration(struct usb_device *dev, int configuration)
 	 */
 	for (i = 0; i < nintf; ++i) {
 		struct usb_interface *intf = cp->interface[i];
+		struct device_driver *claimant;
 		struct module *claim_owner;
 
 		if (intf->dev.of_node &&
@@ -2285,10 +2308,26 @@ int usb_set_configuration(struct usb_device *dev, int configuration)
 			intf->cur_altsetting->desc.bInterfaceNumber);
 		device_enable_async_suspend(&intf->dev);
 		device_lock(&intf->dev);
+		claimant = intf->dev.driver;
 		claim_owner = xchg(&intf->claim_owner, NULL);
 		device_unlock(&intf->dev);
 		ret = device_add(&intf->dev);
-		module_put(claim_owner);
+		if (claimant &&
+		    usb_driver_release_refused_claim(intf, claimant)) {
+			bool unconfigure = usb_has_claimant(dev, claimant);
+
+			get_device(&intf->dev);
+			if (unconfigure)
+				usb_set_configuration(dev, -1);
+			module_put(claim_owner);
+			put_device(&intf->dev);
+			if (unconfigure) {
+				usb_autosuspend_device(dev);
+				return ret ? ret : -ENODEV;
+			}
+		} else {
+			module_put(claim_owner);
+		}
 		if (ret != 0) {
 			device_lock(&intf->dev);
 			intf->unregistering = 1;

-- 
2.56.1

