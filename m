Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440158;
	b=yVSKq3MclPlB5D9UC1SztWSb2dpcXdPNo8wgiuRRAAnF4JBlG0N6mn6bzkbiXDvZ2CVZ
	 wJoEYTZ/ePkEbSYuX2P48CODRgk0++kWx/6aJc84SvTZ4E+iijFvoRlkR2S61qyAwYz0i
	 fUWbBeKOtxOA+nkyv1o36o7tNDQKCGTFdK5y9WWXyeEyxJPx+nAC6gBxSGbgZ+InqpAZn
	 UrH3Nm4yiEjTIN6R5QZv8FsOKWH+rbsJRvgSCdQMklL5Rq+U4fye8oOhevpeGk12xlZqn
	 S5dLs/Uod9Mpd/wUYhdB8fS+q2/i2O7r+fWJqNw4gs/d4uI7wVOEaJaZpGaqr8pLL4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440158;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=T82KAllVp+QZ5b8Kn/AuutiQFrhRqyP5dQk+lQ/Y+8E=;
	b=kZP8jQSEvKlaaV7fAFtQ5BwMbW6jRK13RISRuQJadRVNeCviSNMKIIlJNwAbcbTHK2fv
	 MXtNLowb5vQA4tl+++dln3wNiLcTW9gu74N3fM1T439nRaEXI9mC1lkEFBOVlCGkOqUvZ
	 /PGJZzzNSNcMjMzc9MBDoZGQM7Z+Tf01IbV3gDZy62yNAfV/So6SMvwfCf3SrW6fxpBiY
	 fr76uNgQOOIp31idOPDhVG0ETl4s52pZSU+R4y1jM6BzzU6b539CopYGvVSoRVRnTrypk
	 8B7/7axWYSU0nQ8mdTOkw9P259NJ0gtJrr04jQX/9FYWSJRUArZLA163y7ZwieifZ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IC5MiKgi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D270C606A322;
	Wed, 16 Dec 2026 16:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IC5MiKgi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AE491F00936;
	Wed, 16 Dec 2026 16:55:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440158;
	bh=T82KAllVp+QZ5b8Kn/AuutiQFrhRqyP5dQk+lQ/Y+8E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IC5MiKginFWmQ9sU5ccsl7Tbe6a3eG4c203AQ4PjD8UvIlhdYD8KMhfc7rkSJvZ5k
	 sGxtBTJoOoKD16W1zphouVKvJuRqXNhPkFQWk9nAdbAEx9utCltrV37nsaSDJn+ZnZ
	 t6whJphvMvRjrehJHWJtLvHAbJto9m4ehP6XD3eyyK9QVYD4Pu1fzx74dM+zzD/pw2
	 Uk7Kw47mZY0WE/eqmFgUjxbcuvyM2UbK50ssVilNCcK/gSKVZuOMexMtDnqEJE7rLU
	 YGrBJd5KcWQYabDGwtAtGqzPF8ZEPHQtzULlyTg/OKQAWBBd3PPI0HXawFgNchT9ha
	 xfkQLIeiIOhCQ==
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
Subject: [PATCH v2 03/19] USB: Lock interfaces during manual driver binding
Date: Wed, 16 Dec 2026 18:55:23 +0200
Message-ID: <20261216-usb-fixes-v2-3-a9e33604eecc@nvidia.com>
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

Driver core requires the claimed interface's device lock during binding.
The parent USB device lock alone does not satisfy this requirement.

Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 drivers/bluetooth/btusb_main.c |  2 --
 drivers/usb/core/driver.c      | 15 ++++++++++-----
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 935db139176b..fe538dffbfa5 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -3026,10 +3026,8 @@ static int btusb_mtk_claim_iso_intf(struct btusb_data *data)
 	if (err)
 		goto put_interface;
 
-	device_lock(&btmtk_data->isopkt_intf->dev);
 	err = usb_driver_claim_interface(&btusb_driver,
 					 btmtk_data->isopkt_intf, data);
-	device_unlock(&btmtk_data->isopkt_intf->dev);
 	if (err) {
 		/* MT7663 and MT7668 leave interface 2 to Wi-Fi. */
 		bt_dev_err(data->hdev, "Failed to claim iso interface: %d", err);
diff --git a/drivers/usb/core/driver.c b/drivers/usb/core/driver.c
index d3a61ebc6afb..e1de348cc0ca 100644
--- a/drivers/usb/core/driver.c
+++ b/drivers/usb/core/driver.c
@@ -540,9 +540,8 @@ static void usb_shutdown_interface(struct device *dev)
  * No device driver should directly modify internal usb_interface or
  * usb_device structure members.
  *
- * Callers must own the device lock, so driver probe() entries don't need
- * extra locking, but other call contexts may need to explicitly claim that
- * lock.
+ * Callers must hold the parent USB device lock, but not the claimed
+ * interface's device lock.
  *
  * Return: 0 on success.
  */
@@ -559,9 +558,13 @@ int usb_driver_claim_interface(struct usb_driver *driver,
 	if (dev->driver)
 		return -EBUSY;
 
+	device_lock(dev);
+
 	/* reject claim if interface is not authorized */
-	if (!iface->authorized)
-		return -ENODEV;
+	if (!iface->authorized) {
+		retval = -ENODEV;
+		goto unlock;
+	}
 
 	dev->driver = &driver->driver;
 	usb_set_intfdata(iface, data);
@@ -602,6 +605,8 @@ int usb_driver_claim_interface(struct usb_driver *driver,
 		pm_runtime_set_suspended(dev);
 	}
 
+unlock:
+	device_unlock(dev);
 	return retval;
 }
 EXPORT_SYMBOL_GPL(usb_driver_claim_interface);

-- 
2.56.1

