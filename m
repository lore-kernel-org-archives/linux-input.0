Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440170;
	b=ifqy9Pca/IKEbG/jQadKuRlSO2rVJSWZmba6za7k8PZWu3OtvaSQ3FSV6GxJx0Y/jaxN
	 kz3gddnuGxOB4TX7vDYdE1fH2FVDUSXhVCESttWggfM+hPuAVJszMVQfHJoE505Xg+cW8
	 TZulPi7Nfk4g3IUmqEJkZ3O3d6sxIsUSiAkaPpO/mDokDfLe9n1WNYKMSKtclthNn7Jzk
	 CxMgILkXa4EhTiekHE4Y8eaSopvxzF6S8L8QB1JLtMrvCxf9roWBYSZEHzSRYX/oRb/aD
	 mTR9G+jDEIi349HX3ifK7tGscxMPbMU8+3pe0vgqrQ0kk4IHMxr0ud1/HY41YW+Re+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440170;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=K3M3pYvTEMMehCkE0Ic8gyOwhu5oLFPO11od9rZ1Ovo=;
	b=my/Ai2oM4aJaEiGqxU03Rf4IyjFIoY4KT745jNEMYpwS3asYREivth97rEHDzp8pgDYt
	 4Z3WyEVNrxSbNiO4Cjd44xEZINuFswU86HaUAA76NCSA0c0ODsRIs5BFCjYDDwHz0zOJm
	 syvS6ibQDbIP2X1b1vJ1taE/6Qu1LViDtX3WQpytYRDeTKQ12f82Uc9ID/DnsYwsF4vzp
	 7d/AqM9f22PdZSyvyaviJDKRlvM/4xXY+Pwz2DzRXb8vLbnt1/BNUd228OaZ8ZwwhrT0K
	 VSbacpqTMPPuXoxMaW0dM4tkW/PH+QTlJ5LebwIkQSfGnYUkOaWwqwlbrGwqYtIvjIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTZI9R6c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7829B606A322;
	Wed, 16 Dec 2026 16:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTZI9R6c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1248F1F01566;
	Wed, 16 Dec 2026 16:56:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440170;
	bh=K3M3pYvTEMMehCkE0Ic8gyOwhu5oLFPO11od9rZ1Ovo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dTZI9R6cKDYTUYXaRbIDMgyjKlefEkHIijpLenIRUx2xcFEOPN08KEGyptVH5qRBr
	 ClL88T4YFNUTIsGpMJw7zMCZ8Hm3Yo6kfao8v8SA5ysHV2f34bTPxLuZsMbk5YMYJy
	 GDVnyEZZzwPuf0zX/KrdhH37BFd17yrl9rMAaXQYm0+I13iiMrSfbBreUFrH2R0A3+
	 taE1ypcySjqvht62Gb58XbOJWAj6GSL1Vha19lcA8lrVxy91wVk3TQo7UJHvk2t75B
	 gNVF9jQ6VmJxnA3uyuEUSjQSu/9WoDWC8yKiDslZ4JPA658D5HUMz6XL4VYCiNVtF9
	 7pSE4dDYr8Oxw==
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
Subject: [PATCH v2 06/19] USB: Reject usbfs connect requests for unregistered interfaces
Date: Wed, 16 Dec 2026 18:55:26 +0200
Message-ID: <20261216-usb-fixes-v2-6-a9e33604eecc@nvidia.com>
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

