Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522003;
	b=OGGMtPkf1QE95qRrBSEkGmrYABFdFVMomykWXBrUJMemIinD4+Jv9oocnrdYpT6/6hYg
	 xhTKjBck2b5oFRK8FLZlNd+rKu2vDeXZNPNPX0YhrI94vffLKwi+Br3BNyyfBoS2w21hy
	 Q9T1qPMchMW13+PZTv8uwQ9wAShO57gQlYEiHLKwj3cfSKgy9SA/e0sw1zu+5Lj84x04U
	 IeYtbkjitcg7qJMNJPlIESnhRWaNH5RIuR4k7Bc3Ed3FZbCk/TfmtoQb0TGSuJm9YN7Mz
	 IiueoBuArbxUWxsKi2gphaCmn3m/57A9w4Xbvj+PfI/a9FcKf7GwMVNAlSsH6k1L6Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522003;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=r7Mp6DgObMa/Cqds0LVoQ6aZLsW3ZhjKKXaO9yLXvA0=;
	b=PE0VcSjeReMro+Oh8AEAm6YLSxhI6NDvR/VTpQ+tdNyaw/troqpA3toh+HGjKrBYdmBe
	 Dcno/0zbzX/Y2tCaehh4Ig4J2UZUZ0JI1vN1+08+GCKFP6OoYqwaujbRM37dwrXsxvJ01
	 NDw03bWATLf3ZLVzjlcOWKCk1gUwJSCZylFcBI/oM6/lVf72nhKrZJsNZJ+dndJvQgxeF
	 3MuBlS6iv0RfFHmMEN7O3JDHSQ5fsyHUdfgMzhaQzpAY3K4cigt7xLj746ahLpTYGb2cw
	 dtR7wwCl1DCDc+OwfaJny48xCV/q9RXOkevRCdtQqlAzhVXovUtpba7eWgU4V2PoBTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jw5pa3Aj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FCBF606A31D;
	Thu, 17 Dec 2026 15:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jw5pa3Aj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86B711F000D9;
	Thu, 17 Dec 2026 15:40:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522002;
	bh=r7Mp6DgObMa/Cqds0LVoQ6aZLsW3ZhjKKXaO9yLXvA0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jw5pa3AjPEvB1wzpKVuyau64WvEWMSmah9uOAVZti2kUjwQEUG2YBuiR67/RQ93aJ
	 bAaujskdhrP3bgknpUyinkZf5xJf34r6PF6C2xX9ekkLwGeZA9uikHENAJzfZGSVax
	 JD9o9lX1rXi8sF9OLF45ei8IvkMUsDugx/t1mxLyDDMBcyaMaxecKbYZEpI7f76Tyd
	 r4WJUDZIxT3pGG/7Ln3zlZPIYQFziPrMvIkPGZj7DYZ+CGud+U5RxXFPBS57hY0bMw
	 2KzEK+YdF2Det6hvZ64xeLRowfE92CRklnnP3/VPo3Y/bxa6BDB8H8/2b0Eula/6P0
	 1ccGnUQtm151g==
Date: Thu, 17 Dec 2026 17:39:58 +0200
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
Message-ID: <20261217153958.GC32164@unreal>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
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

Done. I added
+EXPORT_SYMBOL_FOR_MODULES(device_driver_attach_unrestricted,
+                         "gameport,serio,libphy,device-trust-test");
to allow existing users in the trust_level series. The
-DALLOW_DEVICE_DRIVER_ATTACH_UNRESTRICTED CFLAGS flag catches built-in
users.

Thanks

https://lore.kernel.org/all/20261217-driver-attach-legacy-v1-0-64c90fd93600@nvidia.com/

> 
> thanks,
> 
> greg k-h
