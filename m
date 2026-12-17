Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507761;
	b=k7PlS1lW3npm5TOjPSQewB9uJPCg8X4RBtIjJgdglQ7sj967YUdU+ETfI3FVuclUrHFL
	 3f385UGYv5oY0SyFLOtAAVTTSrdMeXTBBpw/W870cvQkyuU3oMWD+8b/bwPsuKLbkQds9
	 gY0jS3XVUJpdDJP8TZHEvrUzsYsR1ap/e0BVquwwD58b97e7oJZxzBczPyNRaAWJpDKDX
	 dk00UdZ+Pkg4B5mkanw1gcneWaQweXKB2JidqrCz6RVs86iu5CNAn2Ydwv1DOfHwTwiym
	 OngSUflzCD/ZFuxxSZBMHR2JtiCyb1ON9l2afz/jnr4WJPt/XylKxuMJtW/93E0j40w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507761;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6jd5htYeNaPyxBUQ3Ex9GUGOZSsfNyXFyWPGBMQ3c9s=;
	b=N4Qct2vIrsSnuk2pdSgz1dXTYSYy8mQF2edjsFEUsqmv9jTzBRY85Jx+A2bwJgxi5Zpu
	 YyBZPNb+OFmGFO8L0fonZ7k8qc7rPRwEPPGa/DQcQhUZBkfKaCtE/t6BgKJ7/Khm7+Kjf
	 Jt7xfGg0ELc8SizeNTxVS6CbWGZV+Ra8dQ0PREuryruzgEB9sxr86tPncJG0/BoFieU+N
	 hpZaxQ+iRZlsxnh07ytIW1BMJ2LNwdsuHNmx4E2omS4IQmOdLQG97ovcjSkgPDylC/H0d
	 kh7VfEe399R++EVIDg5NrU0tBVHziprOhowxPNVjH218aoP3eY4vWOaFvY4+Rw4wFjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7xoJAIy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 758F4606A329;
	Thu, 17 Dec 2026 11:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7xoJAIy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46CF51F01565;
	Thu, 17 Dec 2026 11:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507761;
	bh=6jd5htYeNaPyxBUQ3Ex9GUGOZSsfNyXFyWPGBMQ3c9s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j7xoJAIywwD3lK9xmldJzIhTQAuA38+Q+LzDDIC2qkFH7z8BPY5TwZgC5lVLVT/oO
	 ckDwOUu63N5FqEPYNLM1Wofx18V4XxsZyDGDV1rpeQTpYj445VtITY/ULg4n+1Mej4
	 0oRwqDcnzXgtSlD9qDpCcSxwgq+J0DekZ0FDultQodXnGgropLUODZThBDkSWsxao7
	 IXpELOtZP0Zaw0DW0Q+S1ra85A/AiOr+CoJnRNZ1J2R/Q2dXKvbxbrr+TM4NEHuTqk
	 7K0sPR+GYZIyhUz4ip+Zz4NzyZapFsYVExwC4e3dFfnd7v8FNNOd1YiADdyoQnfIOg
	 pi6QDnCC+Pqrg==
Date: Thu, 17 Dec 2026 13:42:36 +0200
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
Message-ID: <20261217114236.GR32164@unreal>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
 <20261216-usb-fixes-v2-16-a9e33604eecc@nvidia.com>
 <2026121705-math-reptilian-ef20@gregkh>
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
In-Reply-To: <2026121705-math-reptilian-ef20@gregkh>

On Thu, Dec 17, 2026 at 11:44:00AM +0100, Greg Kroah-Hartman wrote:
> On Wed, Dec 16, 2026 at 06:55:36PM +0200, Leon Romanovsky wrote:
> > From: Leon Romanovsky <leonro@nvidia.com>
> > 
> > Manual attachment can race normal probing and removal, releasing another
> > probe's resources. Callers cannot always acquire the device mutex under
> > subsystem locks.
> > 
> > Add device_driver_attach_unrestricted() with a binding mutex shared by
> > attachment, removal and deletion. Trylock it to reject competing
> > transactions. Supplier-status reads must avoid sysfs lock inversion and
> > private-state access after registration failure.
> > 
> > This compatibility API must not be used in any new code: it prevents use
> > of the device trust authorization infrastructure. New code must use
> > device_driver_attach().
> 
> I'm loath to add a compat function that will end up being used in
> places, as we will get new users and we should not have multiple ways of
> doing the same thing.  Why not just move all existing users of this to
> device_driver_attach() instead, preventing the need for this at all?

I tried that approach, moving to a generic, common interface, in v1, but
the maintainers responsible for the code objected.

My proposal to change the input:serio code:
https://lore.kernel.org/all/20261105-device-trust-core-v1-2-1e536825b4eb@nvidia.com/
And the response:
https://lore.kernel.org/all/auzno3uoL5Pfojfl@google.com/

My proposal to change the PHY code:
https://lore.kernel.org/all/20261105-device-trust-core-v1-3-1e536825b4eb@nvidia.com/
And the response:
https://lore.kernel.org/all/9866a873-e71d-48cd-9153-be1bfce51eda@lunn.ch/

I'm not in a position to overrule their decision, but I'm happy to proceed :).
If you ask me to use a single interface, device_driver_attach(), and
convert them, I will do so. However, I need to know that someone will merge
the changes.

Thanks

> 
> thanks,
> 
> greg k-h
