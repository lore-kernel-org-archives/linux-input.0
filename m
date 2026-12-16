Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440197;
	b=0ZPtXMqGEytvMN55VsXeReRJUKUQzZO7IA+brlC7lH/CLfeNDN1D7WO5ioALelXOefPE
	 ashUUpMaDRdbvdp1qfWGZeX2bOphLKT3RMlxIbEVTzT64qHZmlMvkmdxYTxTSb2QCg9cX
	 K3iqxDdHxn6gAWzxQN3M1W+ISAg+oXpu31Cqyg5q0mE6Wu6WJ7L2tYLk/HdCAq+4HKaOd
	 OuBa4TbyyoP9B7t+eZxdD2SPy2nJM/qYGzqfVtozqIzGDpJ3YSwAjPcZhUTgwKnExTz6t
	 wjUMKKoZCp/kLZghYNMDk0oVdFrOaNMtHmWokc5EWvjfEkqGTS0q6YtXN5jJr4E1wcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440197;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=GMZkvQvuRm2foY15tai88L8bD05lS7NeKm3V5iYMmUg=;
	b=xSOMF7rJPXRwzRdSvqKX7QMZLoHCu/RY+719ljDW2UDkpCBh+LwNJBsekUweLNNgOWbS
	 Zcwmu+nHu9mENkRpju1rcugncUVD9e6jlLNYr/5Fzq3v9HOPpZZQ3l0P5tliDj/fPZK90
	 X5wnB1J8c8cB0v/5Osb0t6nobdnfAl8Gy0FteguNd7OPHp4nSk7gGPkGPS8NAmY4hTOXG
	 8gqqoxKCMSm82RylE6kRRntXB+UInCNhNAyAvBHjnYPphmiskiXnr3PYGPzAwLHPsMXa8
	 8NguP0P/QXRwSbQKrDVpZOz9wZArcq75LQraB6UK9PMrhixv/yl7MlZ0irfWa/I+y+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nVoNJePl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E22D9606A322;
	Wed, 16 Dec 2026 16:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nVoNJePl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C37A21F0156D;
	Wed, 16 Dec 2026 16:56:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440196;
	bh=GMZkvQvuRm2foY15tai88L8bD05lS7NeKm3V5iYMmUg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nVoNJePls/gPOIzv4ERv3ca5n8nJ3gMyBsPubNArosb5wvOnHIK/XmCZvcdFtSung
	 XM9++Wsi2mYRWPvVydDhARBCbOy0dJQhAJ/1FLRG3/0yyIcuObZ4eZElx8FNQxPzqQ
	 hiLLr6RseTpj921Fkj7cpOqSofWpeB+DKucfhlqTkP9eWTlDI825uuKH+ZyxwL+7pb
	 dVcDlBCdYFzPKZDINES3s8xM/x7EnOmZNqWGAGLERy/WgbOIfwnM3dCzVhkvhGnRko
	 R3Isa7awfNxyTJgJIeUVywcxle2thLu5NPHaSYkHHtOaE4VInMDbUXaLfVUXcNEQR9
	 fxtjguKqvFg0A==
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
Subject: [PATCH v2 13/19] PNP: Attach card devices through the driver core
Date: Wed, 16 Dec 2026 18:55:33 +0200
Message-ID: <20261216-usb-fixes-v2-13-a9e33604eecc@nvidia.com>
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

