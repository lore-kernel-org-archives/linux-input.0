Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745698;
	b=azZ6ICTSEp4Oh4R2trlWomMQHeByRKvdOap+LZ+qe2aCmW88o1lwU6D4lG4rQSq2qfhh
	 RgkFHTe0PjgO9RIl3HwQIJSa/XvTf/MUz3XBoclScOhJOxjRFCvPf6zNiCZK8a9tuuRcJ
	 GR5ISjSVqsDsiECfILlGUvYPgiJZnsZQjAUFX4MdEzXowhIBRaNdMarK0VFafyxv2z8uA
	 f93OcPYiBeaBee8MF8IQa32cmHqadYXlfiz2qjScn8mdiwF7jgxz5tWi7i+s0bHKbSkV1
	 voTHBxItzF6NJVo5nC5EyUudfiGLkPJZDzh2HZrtFqO8nSEjvn5feaK1+hWnPKjyWkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745698;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-Change-ID:X-Mailer:
	 Content-Transfer-Encoding;
	bh=zmc3jm7HkMG9Qezh71+fFEO4UjvZZRfOMMVCYjPtPlg=;
	b=yuFZKfG+Y/sELN8sBI0SRVd06m2un9mVneKjAjByHsAUVyWzhqwzMRutSj3oEgP9oRPc
	 ze/smi4ZfWaC5UE5kMQPVaMlad72qZU5T0oeaAzfcplupDCi3rPzhGNxFidMFLGexxxFU
	 NMOwP+XqCmtzhfrtGXzOE1KtBfyDCpBEZxiKcaBN0sXoD7HCUkgXTh9m/kILPuqm8ddtQ
	 g1IjHYnrNe8kEpezE0H32kkPSHft5MXJPhfqYHWW3KF7qgyyH0h68Fb1WVdpP8TD9Itx5
	 mplXt/XnzVEd/QkFXffC9yG5IYYgK2qIu0df6QLoWv4KI7UnbbGgzPOV2PnA+nu9oZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGDQ82tO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 056CB606A31D;
	Tue,  8 Dec 2026 16:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGDQ82tO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C48101F0092B;
	Tue,  8 Dec 2026 16:01:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745697;
	bh=zmc3jm7HkMG9Qezh71+fFEO4UjvZZRfOMMVCYjPtPlg=;
	h=From:To:Cc:Subject:Date;
	b=kGDQ82tOfOU8RKTZskhAGvpWnBuiJCURCR9N7Z6GpzW7+/kdbIoza/PoV/aiPf0BQ
	 3Z1sK8KKCit3D6KV4IRCmHspTLflml6ccNWYkgcCsvHWTS/SFJm3yBxUxB8YTUAmC1
	 hSVZClbgBT6eAxQAT0/RMUhgZNsL6dbESPuYXiqHi6fUH2uukESEsQh3vBv8i9fSeC
	 aDn8forWAmzhvUItQ4X/md7KYrJ1NbDC8B/40vG7ESWsdnS9J2F/HkFimc4V3kQshn
	 bgR5zBeDalIeQzlcibebnxK+hJRlgs/bsEK1rNISFaS5rpmPv1ZphZCt6F9FzNvWCE
	 L+gcQuBrtIG5A==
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
Subject: [PATCH 00/19] USB and other fixes from device trust series
Date: Tue,  8 Dec 2026 18:01:10 +0200
Message-ID: <20261208-usb-fixes-v1-0-61674379a6f3@nvidia.com>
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
 drivers/usb/serial/usb-serial.c                    |   4 +-
 include/linux/device.h                             |   2 +
 include/linux/usb.h                                |   2 +
 include/linux/usb/serial.h                         |   4 +-
 sound/usb/card.c                                   |   7 ++
 22 files changed, 379 insertions(+), 113 deletions(-)
---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/rdma/rdma.git linus
change-id: 20261208-usb-fixes-a47f5a040967

Best regards,
--  
Leon Romanovsky <leonro@nvidia.com>

