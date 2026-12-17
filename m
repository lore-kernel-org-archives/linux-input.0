Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517809;
	b=cWqO+PMNyEC+ucqj2vI5sdhh+awA7/gZSErzJsA6PicWAGBAaAfDXvlmPmbOxWkHi7Fu
	 t7cP/QuWcnfLi/HESFY6VQPy06B6DWnGac7wmq7wITUCYtLtQkM4PFu54I+XU3A82LJLG
	 kzx4Y6X0iHVS+jcdQQRT4LeimS5RXuTX8AhFQjmEcG1ZlJtseOpRNPoHu5Hs3e5yW3bVd
	 ctBv15CWWCeh6ypy488ieJlW/O5KoIBGXA+/kotuAl+pa9whMWa2UZiN24mnV+GMDnkAs
	 KqBkYyE3Fi1/fzb+nBrRqrMZxMHa+KuXBlTr3kAtSBdKpu4mQh1fZxV8UdMi54HklxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517809;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xL/WJ8Cn0rrNIc24oTwtcYXD306OxR5sHEy9uiUP0Wg=;
	b=2TYoTwWT+T1BDu/v8xoJGWxvbeQPjscnkMcg+W1qzUNx6MECENJUsOs/8gy19cClq/uj
	 IAf5ebH6YH2XvWarJW9tgqsHLsCKaFBm1jBEHVP9M9W/ER+1ifn7CZwQ0NPF9cS2afWrN
	 M6gmLl6xiLh1wHWF6gsQXEdQW1mzefQZiO7R5lvP8JZ/GsZKYh6eHfHGjjLRINt3wRowU
	 Y/Yl//CF669Bh/r/GQablixZtQjJYbeZRx6tst//kuUqJXEB/d7hFfMoy7J7Uo2kQY++c
	 fZWoPp7p4UxYK+yB+gIt66aBtBH84Z1KOB7ryd5yGfZkoz6aXM6R6c4CIktiFeyX/NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="CdVin/NR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5078C606A338;
	Thu, 17 Dec 2026 14:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CdVin/NR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29B9D1F0156B;
	Thu, 17 Dec 2026 14:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797517808;
	bh=xL/WJ8Cn0rrNIc24oTwtcYXD306OxR5sHEy9uiUP0Wg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CdVin/NRWAX1Fut/OwJtdKHy3hVUK3P+RTMeD03w/pNO/EEthBiw2B67RwWHordyE
	 BHUI023wZjtOduAx3TKx6o7mLKSp/eU3EcH08acYp6R7rTCjGbm9GEZhYGjk6KG5EF
	 z3BPwJ6djekI6MD9xmdrzC69LVgVmuJPhTfPWvds=
Date: Thu, 17 Dec 2026 15:13:24 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Leon Romanovsky <leon@kernel.org>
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
Message-ID: <2026121707-cotton-shopping-d28e@gregkh>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
 <20261216-usb-fixes-v2-16-a9e33604eecc@nvidia.com>
 <2026121705-math-reptilian-ef20@gregkh>
 <20261217114236.GR32164@unreal>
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
In-Reply-To: <20261217114236.GR32164@unreal>

On Thu, Dec 17, 2026 at 01:42:36PM +0200, Leon Romanovsky wrote:
> On Thu, Dec 17, 2026 at 11:44:00AM +0100, Greg Kroah-Hartman wrote:
> > On Wed, Dec 16, 2026 at 06:55:36PM +0200, Leon Romanovsky wrote:
> > > From: Leon Romanovsky <leonro@nvidia.com>
> > > 
> > > Manual attachment can race normal probing and removal, releasing another
> > > probe's resources. Callers cannot always acquire the device mutex under
> > > subsystem locks.
> > > 
> > > Add device_driver_attach_unrestricted() with a binding mutex shared by
> > > attachment, removal and deletion. Trylock it to reject competing
> > > transactions. Supplier-status reads must avoid sysfs lock inversion and
> > > private-state access after registration failure.
> > > 
> > > This compatibility API must not be used in any new code: it prevents use
> > > of the device trust authorization infrastructure. New code must use
> > > device_driver_attach().
> > 
> > I'm loath to add a compat function that will end up being used in
> > places, as we will get new users and we should not have multiple ways of
> > doing the same thing.  Why not just move all existing users of this to
> > device_driver_attach() instead, preventing the need for this at all?
> 
> I tried that approach, moving to a generic, common interface, in v1, but
> the maintainers responsible for the code objected.
> 
> My proposal to change the input:serio code:
> https://lore.kernel.org/all/20261105-device-trust-core-v1-2-1e536825b4eb@nvidia.com/
> And the response:
> https://lore.kernel.org/all/auzno3uoL5Pfojfl@google.com/
> 
> My proposal to change the PHY code:
> https://lore.kernel.org/all/20261105-device-trust-core-v1-3-1e536825b4eb@nvidia.com/
> And the response:
> https://lore.kernel.org/all/9866a873-e71d-48cd-9153-be1bfce51eda@lunn.ch/
> 
> I'm not in a position to overrule their decision, but I'm happy to proceed :).
> If you ask me to use a single interface, device_driver_attach(), and
> convert them, I will do so. However, I need to know that someone will merge
> the changes.

Ok, the maintainers are right there, those are "tricky" things.

So, for your "compat" api, mark it as such, only export it under a
namespace that is horrid (i.e.
"DRIVER_CORE_THIS_IS_LEGACY_CODE_NEVER_CALL_THIS_IN_ANY_NEW_CODE_THIS_MEANS_YOU")
or something like that, and then I'll be glad to consider it :)

thanks,

greg k-h
