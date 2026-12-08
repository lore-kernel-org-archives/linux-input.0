Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745730;
	b=vLWgyQjT3P7eYrAY/k8nHiXKgnN0siqRDEnBJiJEKsQEUkip7mM+zNE67QBDt41r6/q1
	 f6l7e4HZEPCDDCFgJEBwxdFsf/f9AnzSVO7hgS+Q5roBLNL9LSrLejPOn5gr+0PrqtsBq
	 DVdJ3zybWJPdyHd4O5+JbQArJfRTkCXTukCjIIYxTbNx6b+gliBNksAwL9UZjF/rdFAfs
	 Ze5n0uvNd33j274dXsnIzLcwPnje3Tss1OuxjmGXUw1DWCiVFvwOgHNLMy9yFcLfRHGke
	 ShS7HyBLOqWQOUkcOS2FCRykKr+uImM7y47WSz77J1MlL2x+e9E1KMVxATltisjcGBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745730;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=K3M3pYvTEMMehCkE0Ic8gyOwhu5oLFPO11od9rZ1Ovo=;
	b=CSPk9mw5mJgSsV77Ep5zYHTRKNqn3G15YFgibwUBhe7XWud1ERofAK22dhUeLjKzydVU
	 3fJM+Ypjoe+66+vakP/EdwNGrBjpATf8Mpa7RIBkXDQOpEgL/GO6kyrQJRnharCgro29X
	 kaEB9Uwn9KU8/ieNBZUFLMLfCFpsUn/Hti/OIQazsacSssxN8DbTR5nUFNTThfHb1RbDU
	 EEgIzC6qqbY4p3euFbRCqHPVRSQP2fJOnkYOYZ6JWJuaLWJ1lfh4klMcyGGY1TdK+ixvK
	 tukJ7zvNo6cL8cnhc9WlR6HVaRcz/5JORiDqMsCDjOmdlc8Y0kN6zfZz/LYlNo7Jm1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mz5Cyp3H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F263960A2639;
	Tue,  8 Dec 2026 16:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mz5Cyp3H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDA411F00A04;
	Tue,  8 Dec 2026 16:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745729;
	bh=K3M3pYvTEMMehCkE0Ic8gyOwhu5oLFPO11od9rZ1Ovo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mz5Cyp3H+GCbZNxDKi08Dx6ysoHp9XO7Fph28yCG5Yj+fuzF6m3jxq1W91TE2g5gQ
	 337TRTlI/SHM2wF05BrfTds9xnYzRS8kuoUHSs1ShJuYz/s4FBGCqIc1ZLSrKpzJja
	 9goZ0Sj3JUwZnEJck7q60Jl2XPMfqnLoAou3xC4rUO/hOCESXvqK8Jr+opgvmN+HZ/
	 ep12vXIl9h3uQxYnERETWD3HhbXH8rTe2nMNYZRykEUQEdRaMvqRIigFaVEIyhvKmu
	 bD3E/vJECWvQTz0fJsBPf8sOUmrUFqqbZOFJnLerf0220PsHy7VpgMJEAdqdwMC6mF
	 7dbzthYJ62thg==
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
Subject: [PATCH 06/19] USB: Reject usbfs connect requests for unregistered interfaces
Date: Tue,  8 Dec 2026 18:01:16 +0200
Message-ID: <20261208-usb-fixes-v1-6-61674379a6f3@nvidia.com>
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

USB core does not register DT-disabled interfaces, and an interface whose
registration failed stays in the active configuration. USBDEVFS_CONNECT
still asks driver core to attach a driver to such an interface:

proc_ioctl()
  device_attach()
    __device_attach()

The interface has no driver-core private data, so the request
dereferences a NULL pointer.

Return -ENODEV for an unregistered interface. An interface claimed by a
sibling driver keeps reporting -EBUSY.

Fixes: ef0ff68351be ("driver core: Probe devices asynchronously instead of the driver")
Fixes: 654888327e9f ("driver core: Avoid binding drivers to dead devices")
Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 drivers/usb/core/devio.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/core/devio.c b/drivers/usb/core/devio.c
index 101cb9425480..1491ba015bcd 100644
--- a/drivers/usb/core/devio.c
+++ b/drivers/usb/core/devio.c
@@ -2366,10 +2366,12 @@ static int proc_ioctl(struct usb_dev_state *ps, struct usbdevfs_ioctl *ctl)
 
 	/* let kernel drivers try to (re)bind to the interface */
 	case USBDEVFS_CONNECT:
-		if (!intf->dev.driver)
-			retval = device_attach(&intf->dev);
-		else
+		if (intf->dev.driver)
 			retval = -EBUSY;
+		else if (!device_is_registered(&intf->dev))
+			retval = -ENODEV;
+		else
+			retval = device_attach(&intf->dev);
 		break;
 
 	/* talk directly to the interface's driver */

-- 
2.56.1

