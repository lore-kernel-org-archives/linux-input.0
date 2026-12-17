Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504275;
	b=KzKWFOUarnk9e3ZQjIsJfcbXS/bIE/pnKiMd3mavwvvfd4H9g9FMtxV4LXPoTvgJ5VGj
	 6D3mLLp2pytP7SLjCOvRghGV/xbedCZrtW4hy7OxuAdW5Jor54p9/VyOrfwnJiLghh9da
	 orMEA3AyOM9nOxheU8WRRobLC/wjRs/Ak66vhWn1vDes58yWU5IcRBF0LO5fYL28JXoWq
	 iHFCsXBYCc3AJilv5F3ZhV9W96dEa+ok1c2EN5hn6RK7jSavx2/dmDV1wUWpdlHv9z75G
	 vlbU6D1CyxzmX8WWytKFddOAZD5V9wCOj/lJ+4GXxtGtclHw/XU+ZlJib8/vtd9soeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504275;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=G541RvswvF/wHQ7AulMoJi3uTty/67VN27u99M4Pce0=;
	b=0nmSpOsPODYkNgQJcR9uDb1ecwqRWqlWobl+2Nh4pIBQOqUCYMyge52U+H0ubCJDkMsO
	 WVUyC2s1j1c6kogAxzRrRAaem4cpv6JAEfHlGWwn7YT1K5hHMX7BsC8jjZ6R85f3JzGkM
	 xXKtIrvjazpa3YyO5BtMF4c8ubg0i6qz7c05lo7Lt0W1r047qY/XR4Lzvdcoirx5WAmFN
	 J2ARtn+AHZKKtFrWQ8qgfEhlkE45maUtmdiPs1VqklEML8Cz2eRb53asCYunY8D9dg16u
	 TtS7IFK+pwgR0111ziATcz/kOpDPKNjuQraF83fP7Z7SqHPaIegc5vza7aITjvt81QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jI7SWSv6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D7B2606A6BB;
	Thu, 17 Dec 2026 10:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jI7SWSv6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC0D91F01803;
	Thu, 17 Dec 2026 10:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797504275;
	bh=G541RvswvF/wHQ7AulMoJi3uTty/67VN27u99M4Pce0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jI7SWSv6dtYDOWSuI6/FOl7zSfqKp/6Hai9R1wID5TTd2yMQ7WHkOnZl6Om0OkCI0
	 zlBYD0Cl6fosqSWmZUHhjm2GpkNfG1tCX0yFhTo+bJt8Nfk8Y4iRO3lf6OkAZmKPOp
	 qlclGnv+rimXnyp8g88qIG6z4DTZgq5OLSMxIEy0=
Date: Thu, 17 Dec 2026 11:44:00 +0100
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
Message-ID: <2026121705-math-reptilian-ef20@gregkh>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
 <20261216-usb-fixes-v2-16-a9e33604eecc@nvidia.com>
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
In-Reply-To: <20261216-usb-fixes-v2-16-a9e33604eecc@nvidia.com>

On Wed, Dec 16, 2026 at 06:55:36PM +0200, Leon Romanovsky wrote:
> From: Leon Romanovsky <leonro@nvidia.com>
> 
> Manual attachment can race normal probing and removal, releasing another
> probe's resources. Callers cannot always acquire the device mutex under
> subsystem locks.
> 
> Add device_driver_attach_unrestricted() with a binding mutex shared by
> attachment, removal and deletion. Trylock it to reject competing
> transactions. Supplier-status reads must avoid sysfs lock inversion and
> private-state access after registration failure.
> 
> This compatibility API must not be used in any new code: it prevents use
> of the device trust authorization infrastructure. New code must use
> device_driver_attach().

I'm loath to add a compat function that will end up being used in
places, as we will get new users and we should not have multiple ways of
doing the same thing.  Why not just move all existing users of this to
device_driver_attach() instead, preventing the need for this at all?

thanks,

greg k-h
