Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440151;
	b=PsOaVz7gB5Nr6+NpYulU+62MUEoDFrOtL7s6sDnpU84S+eeqhn5qCM6qdX+ll61AgDJW
	 BmwQ84Mc74fhOXbIDX+rMczhH8bLIVeZTGdWkmvy2w6iYA3nVPDky1+fwd/CiHHFemKla
	 0hzrso+glaFnv43mQ4iRn065tnfuaqzj7MVM3arsOM5+JkE5Z1nlP776LuVPisfv49Ku3
	 v7HE0AgNSX3i9pfc9gDUJGyZmzZfS6MGSyeu5jgryuvufMtvKxDUyRdmMZhizXn0t2+/p
	 HilI3AjoLmW9yOE+v1dwqwb4Q6ClM506FqiA1tRHepUE/i4IwePhrA9cRTZt2Yb8gFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440151;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-Change-ID:X-Mailer:
	 Content-Transfer-Encoding;
	bh=8kFQt1ZdvLMtheBWSdBxfuYWwoZCEyVa0/roX6riL5g=;
	b=hJjS7kBY1AaFKHi6/z3FAc9eLMc6qKYs6WKejG9PYKb6Wlir6nWX/8zfLxG9vAdCtM40
	 M7o7W4i9uSv2S2V9nhP6hr/IQ0F/5SFaJAnI3ct0tRqE9RKB/bsXewTNvK3C5Pg7s/rDR
	 DttVKNQZZfVJAVEohR3Qiowj0WOe0wd1hJ/hvGZ1cKSuLY8LXYqP1CouL4V9vNPRkN2Er
	 SRyKl9dkPhZNogE9KdiCAWBVIsQOYtRNLX8DGI0HX65/n4GCuLVP68EULL5mZTTfUiS+p
	 go/DzmHO5bnhAnb7o6I3pNWz3QFbIx4gol4qJ8s9DFpLGifLxgf9JHeA61f+Zk+HPOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIlun5b9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE9F606A331;
	Wed, 16 Dec 2026 16:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIlun5b9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BAAC1F01576;
	Wed, 16 Dec 2026 16:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440150;
	bh=8kFQt1ZdvLMtheBWSdBxfuYWwoZCEyVa0/roX6riL5g=;
	h=From:To:Cc:Subject:Date;
	b=nIlun5b9O7zhRXEQ/mXoFazxkODDgtfDC1H/9Nxj+T/CFZoN2dsheZ1ZGAew/3Uq7
	 TE0MhGMNHZ8KvIofk4jY5CnX8/+Tayel2SW5NKTY4T+L3whGzItFOAM//V02vt/hU2
	 laTJhKszsMkRyydPao9xdCqhQGABticbAG8LuD8KxRpzJPybEr39GCVdl/GG3Qquf4
	 /odaiwlu2SlVN2yRD3WpNKTMslYTH24VFBzhMUEQjbGHJV1X13WFU68O94+Gd1RA6N
	 IwAvqBD4qBTqeV7sGSp3uFU5apNQ6Focl5nBcEjrzczjfW+GJnhjYkSyBFgIiLxABp
	 9QPKwEQIF5UIA==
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
	linux-input@vger.kernel.org,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH v2 00/19] USB and other fixes from device trust series
Date: Wed, 16 Dec 2026 18:55:20 +0200
Message-ID: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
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
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261208-usb-fixes-a47f5a040967
X-Mailer: b4 0.17-dev-d2b70
Content-Transfer-Encoding: 8bit

This is subset of the fixes collected and two changes
during development of driver trust functionality in
driver core [1].

Thanks

[1] https://lore.kernel.org/driver-core/20261203-device-trust-core-v5-0-485cc6eddd46@nvidia.com/

Cc: linux-wireless@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Cc: linux-bluetooth@vger.kernel.org
Cc: linux-usb@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@suse.de>
Cc: linux-sound@vger.kernel.org
Cc: linux-acpi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: driver-core@lists.linux.dev
Cc: linux-input@vger.kernel.org
To: Johannes Berg <johannes@sipsolutions.net>
To: Marcel Holtmann <marcel@holtmann.org>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: Chris Lu <chris.lu@mediatek.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Johan Hovold <johan@kernel.org>
To: Mans Rullgard <mans@mansr.com>
To: Dan Williams <djbw@kernel.org>
To: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
To: Alexander Duyck <alexander.h.duyck@linux.intel.com>
To: Bart Van Assche <bvanassche@acm.org>
To: Lukas Wunner <lukas@wunner.de>
To: Alan Stern <stern@rowland.harvard.edu>
To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
To: Cornelia Huck <cornelia.huck@de.ibm.com>
To: Andrew Morton <akpm@linux-foundation.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
To: Andrew Morton <akpm@osdl.org>
To: Jeff Garzik <jeff@garzik.org>
To: Nipun Gupta <nipun.gupta@amd.com>
To: Nikhil Agarwal <nikhil.agarwal@amd.com>
To: Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>
To: Danilo Krummrich <dakr@kernel.org>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>

Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
Changes in v2:
- Patch 4: Pass the module name immediately after the module owner in
  __usb_serial_register_drivers().
- Patch 10: Explain in the commit message how driver deregistration can
  miss a CDC-ACM data interface claimed before registration.
- Link to v1: https://patch.msgid.link/20261208-usb-fixes-v1-0-61674379a6f3@nvidia.com

---
Leon Romanovsky (19):
      wifi: mac80211_hwsim: lock device for manual driver binding
      Bluetooth: btusb: Fix MediaTek ISO claim locking
      USB: Lock interfaces during manual driver binding
      USB: serial: Register USB drivers with their owning module
      USB: Reject claims of DT-disabled interfaces
      USB: Reject usbfs connect requests for unregistered interfaces
      USB: Release interface claims according to binding state
      USB: Reject claims after interface registration failure
      ALSA: usb-audio: Release interface claims when probe fails
      USB: Pin modules for unregistered interface claims
      USB: Add helpers to release unpublished interface claims
      USB: Unwind interface claims after registration or binding failure
      PNP: Attach card devices through the driver core
      cdx: Propagate DMA configuration errors
      driver core: Report deferred probes through sysfs drivers_probe
      driver core: Add a compatibility API for manual driver attachment
      Input: gameport - use the compatibility driver attachment API
      Input: serio - use the compatibility driver attachment API
      USB: Drain usbfs when a device is unregistered

 Documentation/ABI/testing/sysfs-bus-drivers-probe  |  14 +++
 MAINTAINERS                                        |   1 +
 drivers/base/base.h                                |   3 +
 drivers/base/bus.c                                 |   9 +-
 drivers/base/core.c                                |  32 ++++--
 drivers/base/dd.c                                  | 117 ++++++++++++++++++---
 drivers/bluetooth/btusb_main.c                     |  55 ++++++----
 drivers/cdx/cdx.c                                  |   2 +-
 drivers/input/gameport/gameport.c                  |  22 +---
 drivers/input/serio/serio.c                        |  29 ++---
 drivers/net/wireless/virtual/mac80211_hwsim_main.c |   2 +
 drivers/pnp/card.c                                 |  12 +--
 drivers/usb/core/devio.c                           |  12 ++-
 drivers/usb/core/driver.c                          |  98 +++++++++++++----
 drivers/usb/core/hub.c                             |   3 +
 drivers/usb/core/message.c                         |  57 +++++++++-
 drivers/usb/core/usb.h                             |   5 +
 drivers/usb/serial/usb-serial.c                    |   6 +-
 include/linux/device.h                             |   2 +
 include/linux/usb.h                                |   2 +
 include/linux/usb/serial.h                         |   6 +-
 sound/usb/card.c                                   |   7 ++
 22 files changed, 381 insertions(+), 115 deletions(-)
---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/rdma/rdma.git for-rc
change-id: 20261208-usb-fixes-a47f5a040967

Best regards,
--  
Leon Romanovsky <leonro@nvidia.com>

