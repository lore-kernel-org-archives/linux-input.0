Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500424;
	b=mVla70BCDxLSfm0GYX9Fih6Zg3HCqLId6krJIi3sYTyU5nMzpax4R9naz3njjiYZt32E
	 ChMlLvJhsXkxVDUIiDDmiwI4XdWIzBCH4ysFxzSbp++27bLn5s6IpES3WMLIVUUuIL/oB
	 3a36t/AyUu8Fm3NgKptdnxvQaP8FWIYMQc8xtjwA0Kdc4IKSJZ4BkyTEpNojnKZVPFzSY
	 z4bQZ3yJIkBHpsMEDWpqFlypmkdQE8iyzGNqBxIFM/lmh0B+LQacB6lkfxxWT4tHTK67O
	 dowD6ryTMifOFrPnkSfntKdOLOX5NMSgNrxeYMXJy+KYEIE6DcJ5Mn24ActjnXDFphA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500424;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6+r0TBbbh9QSmwDOO+BUdlug2MqovRxRfeiFos3y5iM=;
	b=4X6Nm3DHvTwVjEJyLJAlKbOtd0lcl3xrVUiXMKMnMv93KRaIJBUV/K+IuwEaA1HAhe3p
	 2jD4acH2CSjAccCBgiS+zEFl4MtqVOGEGabvWoNZHCbz63iNZdu3kucXXO32QCLRjAkEU
	 gfbnkk4QJaVtPXymBiLhI60qQgV7ARvO8kl0IUUpgGhbJvfH4TFLdXB7UW92AfGPoe7rn
	 vGDVQajmD5CM0TPvYq4MStYyE4/rHFjEqWCwRnZBbwdttOxMJYxdNojVhMAtZuKzUsEZd
	 LcUXKQ4Vv+TBrWISQK8u2D/OPVxj8zq+1aiAMWe1qSSyRHGiSDMu+wyTnWANqSzSEnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSn22ED5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3799606A31D;
	Thu, 17 Dec 2026 09:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSn22ED5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 112C01F01566;
	Thu, 17 Dec 2026 09:40:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500424;
	bh=6+r0TBbbh9QSmwDOO+BUdlug2MqovRxRfeiFos3y5iM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LSn22ED5OMmuOv5jrZ4NBXAARzyuELC6bUA1DK8BU+/iE3AQbQ/2uG74iduXMaFbv
	 6PrGc7+wJ3tDGszX8Kq3vdZaPLHA4mJstruiRtcsoBAfEl6gMdiNTwmQLvVYePeM+n
	 uPOquWewocdgnBlVxzNiu5Lkom3os0TIDWktd9FMfSBF+83ghT4KOrxInCuo+g2M36
	 MIpiPlscY92M6E22q+bs76m91gNb7xcfMtokJf/vq8B+OhD6B+b+ubg9a8x0mNLWRl
	 /pD3xYVyGYCA/s8AiCCJzcjSPWqNuPl+3XZE3rFTiB8OvpY85YoQ9jum7A0LYcRcaq
	 5kRZbrWN9PFXw==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xe7yG-0000000CoQs-37Qu;
	Thu, 17 Dec 2026 10:40:20 +0100
Date: Thu, 17 Dec 2026 10:40:20 +0100
From: Johan Hovold <johan@kernel.org>
To: Leon Romanovsky <leon@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Chris Lu <chris.lu@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mans Rullgard <mans@mansr.com>, Dan Williams <djbw@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Lukas Wunner <lukas@wunner.de>,
	Alan Stern <stern@rowland.harvard.edu>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Cornelia Huck <cornelia.huck@de.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Andrew Morton <akpm@osdl.org>, Jeff Garzik <jeff@garzik.org>,
	Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	linux-wireless@vger.kernel.org,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	linux-bluetooth@vger.kernel.org, linux-usb@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@suse.de>, linux-sound@vger.kernel.org,
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev, linux-input@vger.kernel.org
Subject: Re: [PATCH v2 04/19] USB: serial: Register USB drivers with their
 owning module
Message-ID: <ayOuBBTcI6lHeOFy@hovoldconsulting.com>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
 <20261216-usb-fixes-v2-4-a9e33604eecc@nvidia.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-usb-fixes-v2-4-a9e33604eecc@nvidia.com>

On Wed, Dec 16, 2026 at 06:55:24PM +0200, Leon Romanovsky wrote:
> From: Leon Romanovsky <leonro@nvidia.com>
> 
> The USB-serial core allocates each USB driver on behalf of its serial
> module, which deregisters and frees it during module exit. Registering
> through usb_register() instead identifies the USB-serial core as its
> owner, so a module reference does not retain the driver's allocation.
> 
> Pass the serial module's owner and KBUILD_MODNAME to usb_register_driver().
> Keep the module name separate from the USB driver name so built-in drivers
> also link to the correct module.

I'd still prefer a mention somewhere that this is not an issue today as
nothing takes a reference to the usb driver owner currently.
 
> Fixes: 68e24113457e ("USB: serial: rework usb_serial_register/deregister_drivers()")
> Signed-off-by: Leon Romanovsky <leonro@nvidia.com>

But since Greg has already picked these and the change itself is fine:

Acked-by: Johan Hovold <johan@kernel.org>
