Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745710;
	b=i5W0ctOnbMOvFj3J0mPgraTMeVmR9aiWkO0OPEotlpHOvG2+6ECMoLBxXguTUTP3Gksk
	 kxidYF/NGZ57VEMnpvbkLX2MJYD5Q/YnMmy2RYiT3Fb9e/lZGjFkXC9NgXIQ53432o4Pe
	 sQhlrnY5zSDbhtdvDjCxSGMageUL4uNKMqTOrdoC1gf55mmgFD8pljtgXrrVpn0QJ/d8S
	 Jyu4/b7jO9jMUEurvpjqI7zPRX2OTUlWimIAKiJA/VB+6tDd2pYQWCn25UHPF146/YgEW
	 3vjo27rIjVJ7MupT+LHB5T86I6A6ZuKTdeRyRK4pZUdf8U7FgSEBxU/1D77SetG+pEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745710;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=IGzkv42454hgpwkCGCs2lF0tuk9nzzCiuD68E9MyKaw=;
	b=pv7Wv1n4n0Frj2VuECE7whdmNr32nlW9q4dkkKVtufxOy4j78HFnDDh4hwjPZFiem64k
	 V3qdF0gNjETuyxiNnusHZcw6HeEZjOYtkf7cuRkxzXrBHhwN6HS3ycFfuMZs6tWiwfdfP
	 ENHY0MBjgrdhanBHsxue9XkM/FHbxqCV9wkmIHocI9vP09NzsMsnE8rtnBo6QIEBMcXLX
	 ql25yEWer11CxTr9jawkcTvQjEj1f4NTJbCSmTZcdgwBcjfrx3DOsdxGeBbeVLtv9pYvF
	 EawPcMaVDakWyh7p7kmerd16Lha1vs40M0ADZSci/QzMOdyBWNzgDVNr73FrNz8cl3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D03cr1Sm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A936B606A330;
	Tue,  8 Dec 2026 16:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D03cr1Sm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 662411F00A14;
	Tue,  8 Dec 2026 16:01:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745710;
	bh=IGzkv42454hgpwkCGCs2lF0tuk9nzzCiuD68E9MyKaw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D03cr1SmtXLr9ANjz80YQMZJXHRWl/4fva9LeaH18cZSpb8CtvHVkYUPdPrnjQM74
	 KJx8lDSK0WSZirnkqjYyvhiRUKSioLLZQmYoR1za7u3fgjqYQHZdGWcnB6vuBDPoQQ
	 7XYySwXMDXafPBBevdMIdGNrRl8J4grgnoJKxS4GhsMVyErjDy5mzBiZRvdv8/w5N+
	 LSQVD/tciukI6h/psK5dBbyhd7eHS/6WQ8srNHT5GDmQ+wFfhDcbpAFnJzfGicmJsM
	 efjJNmL+2V69sHF9GiPW007/PgEHYyQRhM2K19KKpQkulL1jsQg/UrGnGZDgDjJYkh
	 xPnlFAMUEV/7g==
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
Subject: [PATCH 05/19] USB: Reject claims of DT-disabled interfaces
Date: Tue,  8 Dec 2026 18:01:15 +0200
Message-ID: <20261208-usb-fixes-v1-5-61674379a6f3@nvidia.com>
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

USB core skips registration of DT-disabled interfaces but keeps their
objects available to sibling drivers. A CDC-ACM control interface can
therefore claim a disabled data interface: manual claims check USB
authorization without checking Device Tree availability.

Fixes: 01fdf179f4b0 ("usb: core: skip interfaces disabled in devicetree")
Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 drivers/usb/core/driver.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/core/driver.c b/drivers/usb/core/driver.c
index e1de348cc0ca..735ae3310b45 100644
--- a/drivers/usb/core/driver.c
+++ b/drivers/usb/core/driver.c
@@ -28,6 +28,7 @@
 #include <linux/device.h>
 #include <linux/slab.h>
 #include <linux/export.h>
+#include <linux/of.h>
 #include <linux/usb.h>
 #include <linux/usb/quirks.h>
 #include <linux/usb/hcd.h>
@@ -560,8 +561,8 @@ int usb_driver_claim_interface(struct usb_driver *driver,
 
 	device_lock(dev);
 
-	/* reject claim if interface is not authorized */
-	if (!iface->authorized) {
+	if (!iface->authorized ||
+	    (dev->of_node && !of_device_is_available(dev->of_node))) {
 		retval = -ENODEV;
 		goto unlock;
 	}

-- 
2.56.1

