Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504270;
	b=ExhVYfX/84SYLxqVvjUD8ZKVMP8jinnJcofJVF3ryGuni4xQDYWyZvCGYUpSWXTTF8dw
	 Hpji1d2tzfLLa2kzc1DYSO3PSzHpOEE97gGWB2r7wn4vbq/XTvyMOG6Jfv4S7uCUI++BL
	 i1j/CH9irTl8hW/B2PlLM/1K2962dm+fyVzsKbavfSRBClhJYuAiQGYV8/kwB5KgdN3SD
	 j6gFei2JiEEn9aM45xAeLjqGontaq25FaWsBK/UOwVIJslypDEH57q1efN8vuXfASQF1g
	 iIFUp6ws1f1XLZUk6bguTwtCCTof4ShL0SCg3H5YF0+O/THArUTXiIiraF3AHORy1pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504270;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=z+/SAaLgaOTGkeA+r0Q38Fwhv9RJIGRtvB9GcObEs/M=;
	b=RauZ4XBVpRXu+DnBnszrqE6oE7pUkq9qfGTzZiHtk73vWiN47jBmnnQtuw2MYlpNuij1
	 54xgX1luxVIUjgwCyWwwuU2DvyGGFn5WCYAlHtXEjn5r/eDaNrh0U4DA/a1s9nklu7hD7
	 Nvau0IF++oxPtaXapgIgFWcxUDaqXKzreiFLjYw9+sNJ9dbvExWBU+l6JbG+npTivyEQz
	 WlpDV8q4zfZCzPlPjS4h7n+Df++2vy6FtjYoKSo/yPTDkL7FYWFZeCVrezXsQ9ly3kgXP
	 A1jfH7krWn7KcN0cMZ6QwUMHQW822OW10APtlCTnuIABvKyHGz/TheNGeg/WT4KcDyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p5p9a+ac;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA1C606A333;
	Thu, 17 Dec 2026 10:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p5p9a+ac
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 224D91F00936;
	Thu, 17 Dec 2026 10:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797504269;
	bh=z+/SAaLgaOTGkeA+r0Q38Fwhv9RJIGRtvB9GcObEs/M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=p5p9a+acsqt0WaF4pPlCpZjTbbEsylXwF1HZkUidpW+TDcaOmbztZo7b0Mw6mVjKe
	 J7+ifqQSsVB5ekoKwNxE2vb94nd6Sb4EY9X8re7b/HYBreJ/kV3rWHahraM/Ts4ZTo
	 IUGEavRYvenEXDhQKMgiNJwgLDq4/wN3HTJq+bxE=
Date: Thu, 17 Dec 2026 11:36:35 +0100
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
Message-ID: <2026121704-handmade-blunderer-96ba@gregkh>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
 <20261216-usb-fixes-v2-4-a9e33604eecc@nvidia.com>
 <ayOuBBTcI6lHeOFy@hovoldconsulting.com>
 <2026121733-smooth-enclosure-b9cf@gregkh>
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
In-Reply-To: <2026121733-smooth-enclosure-b9cf@gregkh>

On Thu, Dec 17, 2026 at 11:33:25AM +0100, Greg Kroah-Hartman wrote:
> On Thu, Dec 17, 2026 at 10:40:20AM +0100, Johan Hovold wrote:
> > On Wed, Dec 16, 2026 at 06:55:24PM +0200, Leon Romanovsky wrote:
> > > From: Leon Romanovsky <leonro@nvidia.com>
> > > 
> > > The USB-serial core allocates each USB driver on behalf of its serial
> > > module, which deregisters and frees it during module exit. Registering
> > > through usb_register() instead identifies the USB-serial core as its
> > > owner, so a module reference does not retain the driver's allocation.
> > > 
> > > Pass the serial module's owner and KBUILD_MODNAME to usb_register_driver().
> > > Keep the module name separate from the USB driver name so built-in drivers
> > > also link to the correct module.
> > 
> > I'd still prefer a mention somewhere that this is not an issue today as
> > nothing takes a reference to the usb driver owner currently.
> 
> Yeah, and nothing should as it's kind of pointless here.  Which makes me
> wonder why it's needed at all?  What did I miss here?

Ok, I see why it's here now, so it makes sense, but anything attempting
to do module reference counting is going to be crazy, let me look at the
later patches for that...

greg k-h
