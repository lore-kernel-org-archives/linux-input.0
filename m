Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745717;
	b=EWaqKSmgd9X5qpqP98WTeX1iSo246Pe0Tjy+1DVK7+fxYONC6WLkkLyo7ISuFpfvTQ7C
	 kuGI8IdsqTDt19w05hLBMSi46/tanmvfotNjzgPclm/tpMKMbDCPxAmi8tSMRT+4fCM5Y
	 tgMbW92llupzuJ6dsAhJJ67pAOzW2RByiOIICf6vg9iBGPqboj+KfxQc9JeJyqseK9bp8
	 dQ7qOVNN/tOXAP6KVtQXj9lP83Stc39RY6Iyv3MpD1ssq0eyO+lrb7pcPw4FRq/ow/4bk
	 X5YrI+g6yxZnrpshbq85SzinQXNXmQLP6bSTWyAMuVzTUWNDmDQkY4dnspATT418BFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745717;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=zYRk0Z3JkJjCV1+3rineSGYAuWTBHCz4IyiPSmBw3aE=;
	b=OmhOda0NAj7pOdC2ucPGwWSx28MlhbqNk9M2+yVL3/tulJtnJzyKVuCGBDUfJKlen7TH
	 yPHCf+//PGwA0d4wvSNPfxp5o3eM0IUGYR9Ye36N2uKQEcZFvXXt1bfEZ8udjdXpFKM4P
	 GL/oX5/mKxjlNMwvE2k9G3q/8/oe/w51LAkejapXvxOvL0aiu61U4uZZIEOMcrVRf2MLI
	 SVez4yvhP3LoQdu8RuIFkizspRTDMps2GLYqdQYCs/y1hGO89uGWxD9811S5UM7O7oWv4
	 Wo6+FbKjiTghbp012l+ySMxVLGAhr3b8Qd8cz6M46Iijw7xb3yrdtNsVP7zj6zW7x3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="naSe/UVQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D6D7606A338;
	Tue,  8 Dec 2026 16:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=naSe/UVQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 118591F00936;
	Tue,  8 Dec 2026 16:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745716;
	bh=zYRk0Z3JkJjCV1+3rineSGYAuWTBHCz4IyiPSmBw3aE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=naSe/UVQlw2tf5D1NtxD10YV1eJ6hQIeRxcPxFQ+ghULKyQ3PJcBu3guyIO+Uj1Ix
	 C1X6j2mmT7M7RPdvgW7MBEQdvxS8jtfdddTIUG5xTdA0YTDF0i7UPzMV834Hm8lB2T
	 WxwzcAH++5I3Z6IikS2GtdpcvwRoXZQZjHe9q/2U+i333wH1Nu/WD3+BE30NbE9S+8
	 UyTCIqabb1YZw4HWP/rroCxZ/4qp/XcbvWqxOdBa6LnI2JYUAnXIIXwTAL/Y/Rjn7/
	 NnYZfq3nNNCp+AJF2iSPDgJx3d7mednDRpE5C8nA8DmZVpKYq1IHTxxvWBdhjx9wFQ
	 OedLLmPnJoAFw==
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
Subject: [PATCH 07/19] USB: Release interface claims according to binding state
Date: Tue,  8 Dec 2026 18:01:17 +0200
Message-ID: <20261208-usb-fixes-v1-7-61674379a6f3@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-usb-fixes-v1-0-61674379a6f3@nvidia.com>
References: <20261208-usb-fixes-v1-0-61674379a6f3@nvidia.com>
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

A driver such as CDC-ACM can claim a sibling interface before it is
registered. Disabling USB bus autoprobing between the claim and
registration leaves dev->driver set without adding the interface to the
driver's bound-device list.

Releasing that interface through driver core then attempts to remove an
unattached list node, causing a NULL pointer dereference.

Fixes: b8c5cec23d5c ("Driver core: udev triggered device-<>driver binding")
Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 drivers/usb/core/driver.c | 37 ++++++++++++++++++++++---------------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/drivers/usb/core/driver.c b/drivers/usb/core/driver.c
index 735ae3310b45..d902708416d0 100644
--- a/drivers/usb/core/driver.c
+++ b/drivers/usb/core/driver.c
@@ -612,6 +612,15 @@ int usb_driver_claim_interface(struct usb_driver *driver,
 }
 EXPORT_SYMBOL_GPL(usb_driver_claim_interface);
 
+static void usb_unbind_claim(struct usb_interface *iface)
+{
+	struct device *dev = &iface->dev;
+
+	usb_unbind_interface(dev);
+	dev_set_drvdata(dev, NULL);
+	dev->driver = NULL;
+}
+
 /**
  * usb_driver_release_interface - unbind a driver from an interface
  * @driver: the driver to be unbound
@@ -631,27 +640,25 @@ void usb_driver_release_interface(struct usb_driver *driver,
 {
 	struct device *dev = &iface->dev;
 
-	/* this should never happen, don't release something that's not ours */
-	if (!dev->driver || dev->driver != &driver->driver)
-		return;
-
-	/* don't release from within disconnect() */
+	/* Avoid recursive locking from disconnect(). */
 	if (iface->condition != USB_INTERFACE_BOUND)
 		return;
+
+	device_lock(dev);
+	if (!dev->driver || dev->driver != &driver->driver ||
+	    iface->condition != USB_INTERFACE_BOUND)
+		goto unlock;
 	iface->condition = USB_INTERFACE_UNBINDING;
 
-	/* Release via the driver core only if the interface
-	 * has already been registered
-	 */
-	if (device_is_registered(dev)) {
-		device_release_driver(dev);
-	} else {
-		device_lock(dev);
-		usb_unbind_interface(dev);
-		dev_set_drvdata(dev, NULL);
-		dev->driver = NULL;
+	if (device_is_bound(dev)) {
 		device_unlock(dev);
+		device_release_driver(dev);
+		return;
 	}
+
+	usb_unbind_claim(iface);
+unlock:
+	device_unlock(dev);
 }
 EXPORT_SYMBOL_GPL(usb_driver_release_interface);
 

-- 
2.56.1

