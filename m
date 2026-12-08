Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745736;
	b=4AEwJHE5+rsVG7hxwZ8SVzkX31Dd2BXy9Sq6G4grXFbgNooSKRea7McnAYxwSRbrHvcM
	 1v1wrMQ6GywYlaUwL1Tq7HTsOVzpEvGGRB/rK7wrcE0uYMJ0hKruLHxTs+HXD7ItZyWvD
	 57bvNt1ASgNJbufd/yWEWcgeTxRUb+MFynVkJBodvJeXJxc1zQvWZnGFk1FAPXmTTU44+
	 OnveMM8UGi3WA0q75S7QUB43EIK1CSAwSMV3rY+jNThmv6vPVv1PlSIUknS/pXV9jOG11
	 KEuctaAEzp+yjGG6G9Z+k+c4lRHOQq5vZaxTM94I+lOHBw3rjFDGZQYdPtmwSkntm7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745736;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=GMZkvQvuRm2foY15tai88L8bD05lS7NeKm3V5iYMmUg=;
	b=AHd/XBphJRspdhRwASczeN+fVKAK6KEmBFNcD9zyjnvK+l/u59bIJMR8KICebyo9xcxs
	 7WIB6s8PEE+pFZhXIbbdyPOUaZDcRk1aIspUKoSzatm2FpEGXv1hXMilRB8xDh0c0r9Gl
	 DT5msmnlubXxSZAgl8Ll7ZuV34oZBiBkRp2nkdDNu01ncmCMFClWLpabrygHgI1gHChlH
	 00dq2l8EuJOt1+fwWnpqb/Pml7xDPAyF4mbYQAT/Rb8qW381DECXfjKB3xxioFv073q1U
	 I2+UjFmAqCzwN747IRJjdgSEK7EOmLqxEJ+Vw6dnIw/fQh4aC/TPrdc0u+/5SbVtpwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJ5wXLhQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6597460A2602;
	Tue,  8 Dec 2026 16:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJ5wXLhQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3626E1F00A1B;
	Tue,  8 Dec 2026 16:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745736;
	bh=GMZkvQvuRm2foY15tai88L8bD05lS7NeKm3V5iYMmUg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RJ5wXLhQ015exkxeqvHEPgw9fhH5a+ToibBiudtKzM41TWyAtQuKyya+GpLbmIxCk
	 lMd8z6TeRirVEM5d4ms7Zdjyn6o0EuqTu+Bdka/I0f9Rd257K9+mchunXO/LE7fuG9
	 na6pcCP2qiMjz/0bADQJtpBcXmBpW70fdjT2gzwlLqsEPcIiI33kND8xacloNguhhi
	 FeonGQXi1FqQlw0yRJdpTFjoJAUt3vzXyZfTdwacdlg/AeEhGMctDeCB20SWgswMy7
	 PtVmn5rFQtACv1feu6Ix6lbrsaka1I8OE1PFxssKwQobwV7fNmZYl3dUq4ghPByxc3
	 ep5JJordEr1nQ==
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
Subject: [PATCH 13/19] PNP: Attach card devices through the driver core
Date: Tue,  8 Dec 2026 18:01:23 +0200
Message-ID: <20261208-usb-fixes-v1-13-61674379a6f3@nvidia.com>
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

pnp_request_card_device() calls the PnP bus probe directly, bypassing
the driver core's supplier checks and power management setup. If
device_bind_driver() then fails to create the sysfs links, the device
remains attached and may stay active, but the caller receives NULL and
cannot release it.

Use device_driver_attach() for synchronous probing with the driver
core's setup and error handling. Preserve the card link until binding
completes, so probe cleanup and CONFIG_DEBUG_TEST_DRIVER_REMOVE cannot
clear or free a link still owned by the enclosing card probe.

Fixes: bfc7ee207078 ("[PATCH] PNP: handle sysfs errors")
Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 drivers/pnp/card.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/pnp/card.c b/drivers/pnp/card.c
index df5e3d3cbf6c..9aaaa03d5ffa 100644
--- a/drivers/pnp/card.c
+++ b/drivers/pnp/card.c
@@ -52,13 +52,17 @@ static const struct pnp_card_device_id *match_card(struct pnp_card_driver *drv,
 
 static void card_remove(struct pnp_dev *dev)
 {
-	dev->card_link = NULL;
+	if (device_is_bound(&dev->dev))
+		dev->card_link = NULL;
 }
 
 static void card_remove_first(struct pnp_dev *dev)
 {
 	struct pnp_card_driver *drv = to_pnp_card_driver(dev->driver);
 
+	/* The card probe still owns its link until this device is bound. */
+	if (!device_is_bound(&dev->dev))
+		return;
 	if (!dev->card || !drv)
 		return;
 	if (drv->remove)
@@ -331,16 +335,12 @@ struct pnp_dev *pnp_request_card_device(struct pnp_card_link *clink,
 
 found:
 	dev->card_link = clink;
-	dev->dev.driver = &drv->link.driver;
-	if (pnp_bus_type.probe(&dev->dev))
-		goto err_out;
-	if (device_bind_driver(&dev->dev))
+	if (device_driver_attach(&drv->link.driver, &dev->dev))
 		goto err_out;
 
 	return dev;
 
 err_out:
-	dev->dev.driver = NULL;
 	dev->card_link = NULL;
 	return NULL;
 }

-- 
2.56.1

