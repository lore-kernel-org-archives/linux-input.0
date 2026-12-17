Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504278;
	b=oypJyGEyrYpJLko6DgU1cP2SnJUvo84TlQpnRMuN0aCrWl9Jw86I8vTtBEgeTr4secGV
	 jN25efzk6YpjyctNNnix0I+Ba2N3pndDZNS3SXS/2BRSWL5lw9y22UekVF+E61C3GRNiJ
	 ZPyKxVl8khlWTTWci7grSUJr7WIm06l+Ud8l5e3PFi33RAatg3d1L/10GYuHOF9kSQ6ZB
	 8qBm0cpWh2hfenZG8Im1xKecumUwKanBECQY3Ua+8hvj6ubQZoA7w6GS3GaB5x12sQT7b
	 7DOVzT/1R8HpuFEEKqkpOEnMWLDWZjw4CRvQ44naVDm5nmMFzLP8etqVZ7rdMBowLwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504278;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MCTtRRLMJnIfir02Fmc0qLNbfHesYAgRX9Q9LISIDPA=;
	b=ToD3sXzHMpUZ3baOBL4b54FojSZFtYDXqxJ8COyE29y4JCvh67Ml1xj8ApshAfQVrE9l
	 t5ToscgfQYOUXO3ru7FTJeT34ETftrjwTcA4LhqL0dIMRvUo7TEcnCAancFIeGHfJgp0L
	 ryQvJ9QGJoKIrhzJRdkhA/ts4VzW86UdxoQQzrbXy3wtkVlCS3HO+rUFa2Amgz2/VnY9T
	 bW4iesAdR8u2nyXIKujIkv591notTL20YbCUxRSi41byk59VT2rP4dpCE7wUj/LEJmKBd
	 F6ENANYjtOLCBaXeizjllKtivyztts9HO0Ra1K8qagVRWtPzfe0y11WXCfMpN/ogSMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="wSgw5k/Y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650CE60A2626;
	Thu, 17 Dec 2026 10:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wSgw5k/Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7797B1F01570;
	Thu, 17 Dec 2026 10:44:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797504278;
	bh=MCTtRRLMJnIfir02Fmc0qLNbfHesYAgRX9Q9LISIDPA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=wSgw5k/Y2Pp+EUMejXal0S3812U+XfYca46ABIF2P957NaOKJluqYTRL32eSeez/R
	 6gtZEvFQf1BZsBo9w0HO3OLEeXSBoSuzItamkgSBF6rPscdBpQAYQJr8yzfsgA7PsL
	 tTa+udPOGLA5wLRPQFvytPDeiNZtTF4fujQcELNQ=
Date: Thu, 17 Dec 2026 11:44:17 +0100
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
	driver-core@lists.linux.dev, linux-input@vger.kernel.org,
	Takashi Iwai <tiwai@suse.de>
Subject: Re: [PATCH v2 00/19] USB and other fixes from device trust series
Message-ID: <2026121701-random-unwrapped-2f0a@gregkh>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
 <2026121743-estimator-selected-a209@gregkh>
 <20261217093727.GO32164@unreal>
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
In-Reply-To: <20261217093727.GO32164@unreal>

On Thu, Dec 17, 2026 at 11:37:27AM +0200, Leon Romanovsky wrote:
> On Thu, Dec 17, 2026 at 10:27:10AM +0100, Greg Kroah-Hartman wrote:
> > On Wed, Dec 16, 2026 at 06:55:20PM +0200, Leon Romanovsky wrote:
> > > This is subset of the fixes collected and two changes
> > > during development of driver trust functionality in
> > > driver core [1].
> > 
> > Ok, I took 13 of these patches:
> > 
> > f68fa45f3168 (HEAD -> work-testing, usb-testing) USB: Drain usbfs when a device is unregistered
> > 1b07ebb7ad33 USB: Unwind interface claims after registration or binding failure
> > ddd257237420 USB: Add helpers to release unpublished interface claims
> > 63d12322789a USB: Pin modules for unregistered interface claims
> > caec44c0ae36 ALSA: usb-audio: Release interface claims when probe fails
> > 7f4755776330 USB: Reject claims after interface registration failure
> > b7dcea1144fc USB: Release interface claims according to binding state
> > 9bd702824701 USB: Reject usbfs connect requests for unregistered interfaces
> > aeefc872a5b2 USB: Reject claims of DT-disabled interfaces
> > b88bb9ec35ce USB: serial: Register USB drivers with their owning module
> > 7dc5d8849a38 USB: Lock interfaces during manual driver binding
> > f07e00eb6dba Bluetooth: btusb: Fix MediaTek ISO claim locking
> > fb16986a2eec wifi: mac80211_hwsim: lock device for manual driver binding
> > 
> > into my usb-testing branch for now.  Given the lateness of the
> > development cycle, odds are a tagged branch isn't needed, let's just get
> > these into 7.5-rc1 and then you can build the rest of the work on top of
> > that (and take the remaining patches through the driver core tree then.)
> 
> Thanks, Greg.
> 
> Could you please consider taking these two patches as well?
>       driver core: Report deferred probes through sysfs drivers_probe
>       driver core: Add a compatibility API for manual driver attachment
> 
> It will allow me to send phy (for netdev CI) and input patches separately
> in next cycle.

I've responded to the second patch above for why I don't think that's a
good idea.

thanks,

greg k-h
