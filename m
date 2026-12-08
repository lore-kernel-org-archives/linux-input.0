Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745723;
	b=RynSc5aWhR5c3L6vFN2wTzuvhUSfzYArJrzxJvEMoFbMjZfvxou6FdFPwmucJZ4V2aCL
	 KA+Y4MREX9To2abCzHJSBTYX0KM2glAp9RJyC6nIj4CJktCpVROI81A7xfS+VD31SMF+E
	 BmWVoj/Mqmb2P1IYyf63/yo8/h1HhZQKe8XqveN/rKj+cYqtUsyqSS8+MtAYS87bXuhmW
	 p6enPo22aZ5hE1mc+1sn40tMihbxsFcyQ8zrGHnFb+yB+qu+MH3x5Tb9Z1FfLsxbzDc4Z
	 OiqtGm3ELE88rkJkbiNNEzgVT32Ja+AlrlOBZlXjJjDxQ4QV+FNcpovoe0xrH8Qd+fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745723;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=yzzw/V7grN8jZc8lzn6DA77xmE2zrOZZVKyOm9TQrkY=;
	b=UEaMY27Q9LNydQGLnwDjc4w409BD6Z7+zBSy9nFcfXSfxfzUH1PZZt5EK0/6k4MY7MSM
	 GYlF7v97BMOeT1DOs6K5bx/zrApDwyNJWvOBEnLJtXuIdJsJHEqIWpEVEs1E+o9XIcncW
	 M0kWcETrfFdvHp4ZuiIdSnD5Xa5k3DGMYLN//EuqnoDa9AftEZG/lUhnY+mMADBbRuUHc
	 wWGJbWjAQw/mXbe2K+qb8Zla1hJkBwsXaeMZw1j4qJer3oEm9M9yjG7v84oxRkhANzrfJ
	 n4YIX5zlAQooNXqWTqQiEUVJvUFGVBYPlt9aFJlZzQ+y9Vg1KXz1eT3+VJc5TsM1yvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZS6LXWPT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95ECC60A2627;
	Tue,  8 Dec 2026 16:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZS6LXWPT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68C961F0092B;
	Tue,  8 Dec 2026 16:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745723;
	bh=yzzw/V7grN8jZc8lzn6DA77xmE2zrOZZVKyOm9TQrkY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZS6LXWPTvQBmH7/hZ4gbmSHin3HWJlRM5it7NgZZBI6DdUz1ttZciGOHDqqg4gLPw
	 SmM01OGFKz8cemT9wKETsd18k1SjOpJaBy1eoPw3N9ahS2KX3IJgQ7d/Yjt1Qu5KuQ
	 3GfX9Pvyfg9JSudV1O+NJBKL75P1WRam+9G2G102ks49Re9Ole1KmoGPr94l32wm7J
	 BGB1v9iu8HcjrLtx1qsB30e1oszHJRqewJmfHlEEjR6FEHkcGlaKJjalSzk5YhY6Gy
	 Wy0kNJK114o9l38moIP1/jUL205cHyUab/U7l9FYPRZwa2VzdGeoL7E2D+WqO0yDfd
	 Y6f1fosvQzG4g==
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
Subject: [PATCH 09/19] ALSA: usb-audio: Release interface claims when probe fails
Date: Tue,  8 Dec 2026 18:01:19 +0200
Message-ID: <20261208-usb-fixes-v1-9-61674379a6f3@nvidia.com>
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

