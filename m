Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440181;
	b=ajX/j71QPM0K1O97BfczoRJMVK9bPE98PmD9GnaHCjRIMTyqjDRE/s3kdS7//AXFkY+O
	 +cm8mk3pO3xXpW4b2CCT4mA+Uv3Hx1ky+7F6Z9PQKv9zZtEFY9dT6D1KT5uJej/26yidQ
	 wxiiBdtT1oltSP5/vpTk8drhSAEnQLyRWQiVIX4K4W06rLw9dwTwkN8GCu6AMRld9KdG0
	 1eiU4tSlCxmhbqszf5hMszI1hiXisKP7lIXn1ATfoALT4GNdbIgaRxpuYZlzJrULgciGc
	 sQngNEUXIm0s3inmdjcfAlUDtQ+TXQAyzg1a29bBWR+fkz7yRSmycGI2hDNFDRfhXkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440181;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=yzzw/V7grN8jZc8lzn6DA77xmE2zrOZZVKyOm9TQrkY=;
	b=jwtyaqLoX/SUHrljdpGzvl/rKQtXaOvQYBEtH6pQhUEYkuzITBDOEvEFWT7ZDP8cTO4m
	 6M+1gINjJLncWPZRKnbgharw3ZUBE3I2q7vV1nzj0rjKsIH0yNOxQLJUqzYeTNUfgtPrW
	 y2XJJQW+PhrbjOjC8JxdDg8vFt0hr8dVOEeiqSV9ZT5YBWyOsSK1ElZJnoicGiATLduEu
	 EefpTkXB3trnuIWGjVPhzLKErL5wsDX10yPo9V/EYOMkSzZcFnMURHK8kU2UOTh4KtSrT
	 7LTJiqoOdpgZ86dvJFkXWWVmu99r7JbrZKOsQrnrhpLRoUWjI34eIPJGB2kKi4Da+7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R95Zh0Li;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D64BC606A322;
	Wed, 16 Dec 2026 16:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R95Zh0Li
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3C791F00936;
	Wed, 16 Dec 2026 16:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440181;
	bh=yzzw/V7grN8jZc8lzn6DA77xmE2zrOZZVKyOm9TQrkY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R95Zh0LiU0e2BfphiqembUv191UAx4peucr7STqmJVpd1G/Gyk+wCj0yWqeT9fBlA
	 j0WwHlO066y4Yp3c6/wxdD92klKLnPXZvJb4sGHzSMYcWGA/fYgpGIhX7it+jMeNJ4
	 yXu57PayleJO2QBzyXTkDgLp0FHOCajqFwzBtGitNM4Uc4l5tihuVmdzHqRZ+agtnc
	 3QTboyu9jSiEijee8HuemnRcjflMehsHxgX0P/08QGSBEJuGOy6vD+1BfxG3E1mMNK
	 ubKUMjCmYG6sEZSEC5ZcSCIZ/SYYzh8eFhdcri2/MJ8Qw3piJnQJOD/c3j9co+wraU
	 R68R179KRj/Jg==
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
Subject: [PATCH v2 09/19] ALSA: usb-audio: Release interface claims when probe fails
Date: Wed, 16 Dec 2026 18:55:29 +0200
Message-ID: <20261216-usb-fixes-v2-9-a9e33604eecc@nvidia.com>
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

If the first control-interface probe fails after claiming streaming or
MIDI interfaces, freeing the card leaves those claims behind. Module
unload can then race with registration of the claimed interfaces and
leave dangling driver pointers.

Release auxiliary claims when discarding a newly created card. Preserve
them when a failed secondary probe leaves an existing card in use.

Fixes: 9ad3d6ccf5ee ("[PATCH] USB: Remove USB private semaphore")
Reviewed-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 sound/usb/card.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/usb/card.c b/sound/usb/card.c
index 59979b793fe9..56ebdd61f72e 100644
--- a/sound/usb/card.c
+++ b/sound/usb/card.c
@@ -1090,6 +1090,13 @@ static int usb_audio_probe(struct usb_interface *intf,
 		atomic_dec(&chip->active);
 		if (!chip->num_interfaces) {
 			usb_audio_disconnect_components(chip);
+			for (i = 0; i < dev->actconfig->desc.bNumInterfaces; i++) {
+				struct usb_interface *iface = dev->actconfig->interface[i];
+
+				if (iface->dev.driver == &usb_audio_driver.driver &&
+				    usb_get_intfdata(iface) == USB_AUDIO_IFACE_UNUSED)
+					usb_driver_release_interface(&usb_audio_driver, iface);
+			}
 			snd_card_free(chip->card);
 		}
 	}

-- 
2.56.1

