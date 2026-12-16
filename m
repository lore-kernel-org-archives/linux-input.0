Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440204;
	b=v7FtBFxyPb3CWe8o/QbYql+uETNycqg3Eo0w2Oi5GkRKNQN6rmPO9rdAmR8TuS8sWl/C
	 J7K5NFRgTD5NHEiWt+xETR+5J0l73GjlE1iabMRE1Eyw6b9xPYqEvtWMRF19IWFWrkePb
	 kBVnVoJmYqfM+wpHY5Mz+DOwZYLSOseZo5lww7KNffKLWFfXyjrQ3bdhmeA0jk7dgnfPN
	 6bbc6zN8GAgGl3rCQKoo7PX2lrwhzi7zh/QV/TCo6ubWFYEk1TjgQ6JTxYw9F57LyA9md
	 UU0BhasRqyCe+lieUUNMBo+Yhp+c+ITg/4aFOh81/gCsezL5dWUlD2yT03gqKEOcxlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440204;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=ZKJ5ReCk0cQwXMZMPUrJmvQy1eRQa8mvgRfHO711X/Y=;
	b=Np8lS3ZgtAfiHmdn71rBOfs+Kw/m4QjWg+4fsz3290krfL8kpt7vOsCdmyhbnErL3P5w
	 FjZE64SPaLT3ul5CUl2QHmhgiXvfjNc6zjHef2uSJctCgNKBW9O4rb23wBBS1ZIn5mk7r
	 L2pebFSe5aX7MOBjb/XBr7o2vpWpDKSkAdU6UvCEY7QOUKmOaSmjqauLxOggEiWsoPnMO
	 nrOLGRlA63h/obR3Rvx2Utiob0jgkuh2Pl75hyZdOX924we3ohk66JN+8sq7QmEwIZ8cQ
	 1RZSG09T6YJ3QGvBlMGNZUf+hq2ZcxaAjcG1/ZZ1H7JjqkMpGyyryKihHpF70q3EXWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkWoNihS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC7D606A324;
	Wed, 16 Dec 2026 16:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkWoNihS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E59E1F00936;
	Wed, 16 Dec 2026 16:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440204;
	bh=ZKJ5ReCk0cQwXMZMPUrJmvQy1eRQa8mvgRfHO711X/Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LkWoNihS1IJA0YIARm815wfDusiHoL7zU7XG/eV4R2yAcBDLmD0dcZXN1MwReaIno
	 L04AsBegqv+w0dAlw244oM8C33My2xNhzDCCbGgzG5QRHben7gL4t8lb+rko3o29UT
	 isskhlF6CUowyOQBOhuk3uLNBGC0KAQ16XDiqUu0z8nL2YUyDXkLF3rUrKn4SrV5yw
	 /stU7YjhlWJli7fueWngoAKfQtApOc3S0r088NJ2kxhHqLUBl+E4VQpkt1BKGZs+95
	 pPNENeW7+k28GOlpGufEhVaX2EPWDe1tSHpoBkGiZWNwJx6Rd+CookbQZxQT6jhzR5
	 LkhE/uybBL9Eg==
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
Subject: [PATCH v2 15/19] driver core: Report deferred probes through sysfs drivers_probe
Date: Wed, 16 Dec 2026 18:55:35 +0200
Message-ID: <20261216-usb-fixes-v2-15-a9e33604eecc@nvidia.com>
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

commit b8c5cec23d5c ("Driver core: udev triggered device-<>driver
binding") introduced the concept of "Systems who want to control the
driver binding with udev" can use the drivers_probe sysfs to trigger a
driver bind based on the kernel's match list.

If attaching the driver is deferred before its probe callback runs,
userspace sees EINVAL and cannot tell it should try again, maybe after
loading other drivers.

Map that deferral to EAGAIN and add missed documentation for the
drivers_probe sysfs. A deferral requested by the probe callback itself
is still not reported.

Fixes: b8c5cec23d5c ("Driver core: udev triggered device-<>driver binding")
Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 Documentation/ABI/testing/sysfs-bus-drivers-probe | 14 ++++++++++++++
 MAINTAINERS                                       |  1 +
 drivers/base/bus.c                                |  9 +++++++--
 3 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-drivers-probe b/Documentation/ABI/testing/sysfs-bus-drivers-probe
new file mode 100644
index 000000000000..ed8828e55d6b
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-bus-drivers-probe
@@ -0,0 +1,14 @@
+What:		/sys/bus/.../drivers_probe
+Date:		February 2007
+Contact:	driver-core@lists.linux.dev
+Description:
+		(WO) Writing a device name requests driver attachment on this
+		bus, even when drivers_autoprobe is disabled. A successful
+		write does not guarantee that a driver bound. The driver link
+		can appear before probe completes; a bind uevent signals
+		successful binding.
+
+		EAGAIN means attachment was deferred before the driver's probe
+		callback, for example while a supplier or the device itself
+		is not ready. ENODEV means the device was not found. Other
+		attachment errors return EINVAL.
diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb2b8..12dce8e0e9ed 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8151,6 +8151,7 @@ M:	Johan Hovold <johan@kernel.org>
 L:	driver-core@lists.linux.dev
 S:	Supported
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git
+F:	Documentation/ABI/testing/sysfs-bus-drivers-probe
 F:	Documentation/core-api/kobject.rst
 F:	Documentation/driver-api/driver-model/
 F:	drivers/base/
diff --git a/drivers/base/bus.c b/drivers/base/bus.c
index 396097fdb316..ecff32c3704b 100644
--- a/drivers/base/bus.c
+++ b/drivers/base/bus.c
@@ -310,13 +310,18 @@ static ssize_t drivers_probe_store(const struct bus_type *bus,
 				   const char *buf, size_t count)
 {
 	struct device *dev;
-	int err = -EINVAL;
+	int err;
 
 	dev = bus_find_device_by_name(bus, NULL, buf);
 	if (!dev)
 		return -ENODEV;
-	if (bus_rescan_devices_helper(dev, NULL) == 0)
+	err = bus_rescan_devices_helper(dev, NULL);
+	if (!err)
 		err = count;
+	else if (err == -EPROBE_DEFER)
+		err = -EAGAIN;
+	else
+		err = -EINVAL;
 	put_device(dev);
 	return err;
 }

-- 
2.56.1

