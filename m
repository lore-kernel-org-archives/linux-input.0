Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504273;
	b=mpo5nxlhGuBD+t2+PfLWs4k2XXQoJtXcY3Xj8ZSE3PQyCq7lxBjWgoZApUi7OwEY86IQ
	 xz+KDoVpbtlUwjQ7lVQ4F9L+oEI93Q0rQcASc014jcjhycBDmiUcd2VtaypWc+BK2Xq+4
	 JvvFk4C8I+CE+Rm21xajCR7n5XVIjqGtM5VSYrd69xX+OpdHB+5OSYqEn49q9UnBfB4Pt
	 XH0wYiVBFYmqIN7Lno1cxKSzUlJ0hkv8hY9MMEXwgXj8cr8S6tawrzxdTQDDtK4+5JATy
	 M1rDBqs9YdryRb0rFkwjGMtEID3xbKwwhkWBWUxZzdTu8fvbbq61xtbzUZZubs9gRcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504273;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zJZH1EAObXogIGkgmBc/DvYn723UEh+FImPkQiEZCDk=;
	b=e2deHLIvKitOODD03nkPC2bEV73yYg32i6VSpI3rqycxnvNe9Ay2GOm2guDhjYsq1mOr
	 L0zOYsny0itRcicLu2Wlbuf6PallCcpK1XyNgTzrI+oFxxikrm/YX7g4ifwtkXq0xJNox
	 OEmNrWuLRLnFpJiRAh9u8/nESeUzIps8jf6oJWqgptpa/784aP9rWqcDrpZBbZAt1PrlT
	 bBU9nkUhKd3YYg2zAbBcfSdLBEb+5RSiaR2XncrKdERw56XnUl+/zwbW2HsV2gxcKVLLu
	 4v5YohtX+KCjJhvyQ3UkgUNTc8CR4DdzsHE6ZcdrvgEa00kva/loQdTKgpiLM9V2zvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YrQldhsB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC3D606A688;
	Thu, 17 Dec 2026 10:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YrQldhsB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E56481F01567;
	Thu, 17 Dec 2026 10:44:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797504272;
	bh=zJZH1EAObXogIGkgmBc/DvYn723UEh+FImPkQiEZCDk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YrQldhsBy2073Q1fo8d+U3NyrnFsp57gH5oBuUDaegBw48URS9IENd+KTSJyXzK0d
	 epr4HPw9Z07ii20WWxVVkMF0hJIgsa/4fnAN9TfxIzNEeC5a813VS5w1LISFeK7nzI
	 iNKGSeyJ566Ch1f4U8p54IsQw7uytl1B9aOh+sDQ=
Date: Thu, 17 Dec 2026 11:41:05 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Johan Hovold <johan@kernel.org>
Cc: Leon Romanovsky <leon@kernel.org>,
	Johannes Berg <johannes@sipsolutions.net>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Chris Lu <chris.lu@mediatek.com>, Mans Rullgard <mans@mansr.com>,
	Dan Williams <djbw@kernel.org>,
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
Message-ID: <2026121743-prorate-desktop-b8d6@gregkh>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
 <20261216-usb-fixes-v2-4-a9e33604eecc@nvidia.com>
 <ayOuBBTcI6lHeOFy@hovoldconsulting.com>
 <2026121733-smooth-enclosure-b9cf@gregkh>
 <2026121704-handmade-blunderer-96ba@gregkh>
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
In-Reply-To: <2026121704-handmade-blunderer-96ba@gregkh>

On Thu, Dec 17, 2026 at 11:36:35AM +0100, Greg Kroah-Hartman wrote:
> On Thu, Dec 17, 2026 at 11:33:25AM +0100, Greg Kroah-Hartman wrote:
> > On Thu, Dec 17, 2026 at 10:40:20AM +0100, Johan Hovold wrote:
> > > On Wed, Dec 16, 2026 at 06:55:24PM +0200, Leon Romanovsky wrote:
> > > > From: Leon Romanovsky <leonro@nvidia.com>
> > > > 
> > > > The USB-serial core allocates each USB driver on behalf of its serial
> > > > module, which deregisters and frees it during module exit. Registering
> > > > through usb_register() instead identifies the USB-serial core as its
> > > > owner, so a module reference does not retain the driver's allocation.
> > > > 
> > > > Pass the serial module's owner and KBUILD_MODNAME to usb_register_driver().
> > > > Keep the module name separate from the USB driver name so built-in drivers
> > > > also link to the correct module.
> > > 
> > > I'd still prefer a mention somewhere that this is not an issue today as
> > > nothing takes a reference to the usb driver owner currently.
> > 
> > Yeah, and nothing should as it's kind of pointless here.  Which makes me
> > wonder why it's needed at all?  What did I miss here?
> 
> Ok, I see why it's here now, so it makes sense, but anything attempting
> to do module reference counting is going to be crazy, let me look at the
> later patches for that...

Ok, it's due to the crazy interface grabbing stuff, so yeah, it's ok.  A
mess, but seems ok, ugh...

greg k-h
