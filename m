Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504267;
	b=4vGrcRbz1JGxS21wfqbhu9UYUGjdOKfN5cG+IY0upu1zhK8hkR0lmPTpLnfm+RwcpH+w
	 Vmnb57qD6sI63vE506yoL8DA6K7tDijuOudn29CHTya78vKKi/w/bFaim9w2JKD79bqKH
	 +PheImCnqCKPhD5v3ZwcTYhqrJYkulW1ZLciMUNo0FhgF/fE1L3j15IH+FBhe+7BGLqKi
	 ZSPxFACRl0q/nacqP1WvbGcze0XuSzuAOmL641lHplIzi+WkHek0qdqiDcE36l0yDXnNC
	 jLMMv1UL/Ek1uJQPLiTBKnkZRkv3wE5TwIh9Iu0yLPiIPAp74ymHthH6WxHB9+tPP1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504267;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Q448ShcuIOC7v2BeSfQKQlV6KYk45xmfyLAjYnlwNEQ=;
	b=w7Ny2HvU8/JOGeDTti+Z+11I54JkhHPv90oE2km+9qbql//V/eqGu7QB4I6Ft/51Q/ep
	 06LMcts7g6/V7gbtavLLdgkb8gL7xM/hbYTzm2y+zI2X+WOOY5jsMFRF3qPL91rHzbXwf
	 T7dZIJ51hIWmrvCVos4s+HcXTiq6tJQcfC87I4mjX71mx3k5uFixXlDpMYELYDvNktmdp
	 B2sVeiqZMwTCapaMvvUGrVyeLIxdCk2SVrFvmlf1cBQi0SyZKhBfZHwFRQ+dP+Ung1iRP
	 sWPQsS7ncpHmLjRmnHF7597e3O6xBKao5aXQU+mfizpo+rbs2+XNf7Gp5/bbwIRwS/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I7ULAZiS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B589606A32D;
	Thu, 17 Dec 2026 10:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I7ULAZiS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BF1B1F00936;
	Thu, 17 Dec 2026 10:44:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797504267;
	bh=Q448ShcuIOC7v2BeSfQKQlV6KYk45xmfyLAjYnlwNEQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I7ULAZiSQqF+6UPq9pUX6hFAXAuo24P97SIu0I7UvRoU8hIB6enSAdG+srUT76gur
	 QHhrGvb7Q1A/mEBIpWKMeXDVFxYxZigLq4L5F5vt8dskhiuLYQ4gfR3tnw8bxH67i9
	 cltFRRQuupNXCwoPhtSeeGSXjP+9K3e4oNxpsLkk=
Date: Thu, 17 Dec 2026 11:33:25 +0100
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
Message-ID: <2026121733-smooth-enclosure-b9cf@gregkh>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
 <20261216-usb-fixes-v2-4-a9e33604eecc@nvidia.com>
 <ayOuBBTcI6lHeOFy@hovoldconsulting.com>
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
In-Reply-To: <ayOuBBTcI6lHeOFy@hovoldconsulting.com>

On Thu, Dec 17, 2026 at 10:40:20AM +0100, Johan Hovold wrote:
> On Wed, Dec 16, 2026 at 06:55:24PM +0200, Leon Romanovsky wrote:
> > From: Leon Romanovsky <leonro@nvidia.com>
> > 
> > The USB-serial core allocates each USB driver on behalf of its serial
> > module, which deregisters and frees it during module exit. Registering
> > through usb_register() instead identifies the USB-serial core as its
> > owner, so a module reference does not retain the driver's allocation.
> > 
> > Pass the serial module's owner and KBUILD_MODNAME to usb_register_driver().
> > Keep the module name separate from the USB driver name so built-in drivers
> > also link to the correct module.
> 
> I'd still prefer a mention somewhere that this is not an issue today as
> nothing takes a reference to the usb driver owner currently.

Yeah, and nothing should as it's kind of pointless here.  Which makes me
wonder why it's needed at all?  What did I miss here?

> > Fixes: 68e24113457e ("USB: serial: rework usb_serial_register/deregister_drivers()")
> > Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
> 
> But since Greg has already picked these and the change itself is fine:

I'll drop the fixes line, and add:

> Acked-by: Johan Hovold <johan@kernel.org>

But let me go look at these again...

thanks,

greg k-h
