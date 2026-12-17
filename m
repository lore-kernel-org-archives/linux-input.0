Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518783;
	b=4TLQbs6q6VK9cD/L872QpTbWwLC5XEIj/QDvgJdqARdrJSmLPK/ySVAq+X+FaYuKDnjA
	 vAJzFTMZXMs5Kxr0fKisgRJeGAdtcFbD1Z48mQNfWhhxXTgnQqZZO1xaVpVmXaOoVtLVY
	 Sg3tZQ8LeNVmKoh3PplIdybEIXQzDAAPfBBj2eomcJQ0HuD5EDP4ltOqFj7IRXEdeZs8p
	 ihlflfWGYpwpzbqoO+xZXJj9cM0mhIW8C2h6x58mFhzEiK7Kl1v4MJnTwqKR10S3wQpW4
	 VBysvQW6mSkiQ4VHwg5OVJjuJTMiEDZ6DSAY0uRy1/kX9I5InUDSNrsEhVoZbS4KJ0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518783;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=tLWLxyZfxSawPaMKHlM77A5Jdzs+CZ8Mj92Tq5xn7TM=;
	b=oC/IB28mSKbmUA7LjTSHEdGYCIaF+BjlIb3A7bLe3GiEop7QtiESsRbrM7qq+6Q+UXAW
	 eKsKWFXOdmXJF8cWVTIgyGba9Hds1dcH1b7/+pDAtalfwPAD5DMet9lIf75LxV9OlWLJg
	 WkY57aC3/NC0gqdoMyj4lBhDciqox6uF4/LmnILWnZ+WPYSjAC7W2tm+SnyhKVZKw5ytV
	 I5TQIdlNoLsaVr51oVFGwabMnUc99xL4G3Jtndkw6SSDrQRMwjGyGshS+mHiJdO1e14iL
	 VJkWifcQyNyHdIRb1CLIyJrQhI//o7ei9IXztz2MR2PNZ8dF/xq2Sv+jzaiyY+GAv4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GbJn4B0o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E98606A31D;
	Thu, 17 Dec 2026 14:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GbJn4B0o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D49241F00936;
	Thu, 17 Dec 2026 14:46:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518782;
	bh=tLWLxyZfxSawPaMKHlM77A5Jdzs+CZ8Mj92Tq5xn7TM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GbJn4B0oyvmjP42c4u+zT8WSk9l/B4N16Jdn0vU0WUQD/BJ8DdETe/Dd/KV3V0+wu
	 Are8EPTI4GaOGZRbik2mo+foK/HyziwFmiqLA5lF7k2VN6eqkzrQTzgJC7LpTDs2mb
	 eM0zZ94Mw/TtU1EO2QZ7EeqL7FU9ruF9oowrIRweIX8dRbPDT3RVGD0fcvtA1HWcrz
	 sfV491Jv+hTS1XjDCCTWQshKiQhEAFyzGWspTHlhpLwpp0LB5MYeKuXXseo/UaoYxj
	 bSSzTK2/BM1gkmL8fAOBYI0pl6wpkrZ5/dpJAqofcm2AfZ3pfOqPJRliBeo0Myzaz1
	 nY6bQBUvcaVzg==
Date: Thu, 17 Dec 2026 16:46:18 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Chris Lu <chris.lu@mediatek.com>, Johan Hovold <johan@kernel.org>,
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
Subject: Re: [PATCH v2 16/19] driver core: Add a compatibility API for manual
 driver attachment
Message-ID: <20261217144618.GB32164@unreal>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
 <20261216-usb-fixes-v2-16-a9e33604eecc@nvidia.com>
 <2026121705-math-reptilian-ef20@gregkh>
 <20261217114236.GR32164@unreal>
 <2026121707-cotton-shopping-d28e@gregkh>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <2026121707-cotton-shopping-d28e@gregkh>

On Thu, Dec 17, 2026 at 03:13:24PM +0100, Greg Kroah-Hartman wrote:
> On Thu, Dec 17, 2026 at 01:42:36PM +0200, Leon Romanovsky wrote:
> > On Thu, Dec 17, 2026 at 11:44:00AM +0100, Greg Kroah-Hartman wrote:
> > > On Wed, Dec 16, 2026 at 06:55:36PM +0200, Leon Romanovsky wrote:
> > > > From: Leon Romanovsky <leonro@nvidia.com>
> > > > 
> > > > Manual attachment can race normal probing and removal, releasing another
> > > > probe's resources. Callers cannot always acquire the device mutex under
> > > > subsystem locks.
> > > > 
> > > > Add device_driver_attach_unrestricted() with a binding mutex shared by
> > > > attachment, removal and deletion. Trylock it to reject competing
> > > > transactions. Supplier-status reads must avoid sysfs lock inversion and
> > > > private-state access after registration failure.
> > > > 
> > > > This compatibility API must not be used in any new code: it prevents use
> > > > of the device trust authorization infrastructure. New code must use
> > > > device_driver_attach().
> > > 
> > > I'm loath to add a compat function that will end up being used in
> > > places, as we will get new users and we should not have multiple ways of
> > > doing the same thing.  Why not just move all existing users of this to
> > > device_driver_attach() instead, preventing the need for this at all?
> > 
> > I tried that approach, moving to a generic, common interface, in v1, but
> > the maintainers responsible for the code objected.
> > 
> > My proposal to change the input:serio code:
> > https://lore.kernel.org/all/20261105-device-trust-core-v1-2-1e536825b4eb@nvidia.com/
> > And the response:
> > https://lore.kernel.org/all/auzno3uoL5Pfojfl@google.com/
> > 
> > My proposal to change the PHY code:
> > https://lore.kernel.org/all/20261105-device-trust-core-v1-3-1e536825b4eb@nvidia.com/
> > And the response:
> > https://lore.kernel.org/all/9866a873-e71d-48cd-9153-be1bfce51eda@lunn.ch/
> > 
> > I'm not in a position to overrule their decision, but I'm happy to proceed :).
> > If you ask me to use a single interface, device_driver_attach(), and
> > convert them, I will do so. However, I need to know that someone will merge
> > the changes.
> 
> Ok, the maintainers are right there, those are "tricky" things.
> 
> So, for your "compat" api, mark it as such, only export it under a
> namespace that is horrid (i.e.
> "DRIVER_CORE_THIS_IS_LEGACY_CODE_NEVER_CALL_THIS_IN_ANY_NEW_CODE_THIS_MEANS_YOU")
> or something like that, and then I'll be glad to consider it :)

I expect all code to be reviewed and/or written by AI at some point,
so I added the following lines to the kernel-doc section to flag any new user:

+ * This compatibility API must not be used in any new code. It prevents
+ * devices from using the device trust authorization infrastructure.
+ * New code must use device_driver_attach().
https://lore.kernel.org/all/20261216-usb-fixes-v2-16-a9e33604eecc@nvidia.com/

However, let's be more precise and use
EXPORT_SYMBOL_NS_GPL() instead of EXPORT_SYMBOL_GPL() limited to three
users:
➜  kernel git:(b4/device-trust-core) git grep device_driver_attach_unrestricted
...
drivers/input/gameport/gameport.c:      error = device_driver_attach_unrestricted(&drv->driver, &gameport->dev);
drivers/input/serio/serio.c:    error = device_driver_attach_unrestricted(&drv->driver, &serio->dev);
drivers/net/phy/phy_device.c:           err = device_driver_attach_unrestricted(drv, d);
...

Thanks

> 
> thanks,
> 
> greg k-h
