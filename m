Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500253;
	b=I++3uS+/G/bSptZygka1vzQoJ7EU7B3Cr2IzPwA0L5YbgwsrAdrStwDO5bTpc3RRYjxi
	 cVzV70ZvVDvPZMk7/dENwvxdRd92DX5ijERhjei8pST5O3xp0OC637utb+1dKs6c50UVy
	 4qlwvIJ3j5E4IBFCVuKk24PaYf/yEddynmOMo3+/C02f0SscLGBBAGwE0OjXVlci2iD89
	 kidNywMc/LvS9C0QAw2OEi1FcKaS3v1LwVmvb2SHPoWHlnpYChdwsHXrm/bBlvJM1Eakk
	 PSHF2/4R9x/hXFkts6f9hwytsueJ9jthdpV34Qn36N+zI/Efi7Lf7HX1YRAMoZVgYhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500253;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cQOHkG2F/I0sugIqvKyPh5d40ifKPva3wlppUL9HMOQ=;
	b=k9dixBeCO0jofxlhYOTmarebyqzaR37+tOH00AX3iC6WbDyX3lUxBoMA0siaHWAlauUH
	 4DoWfCKlWMeFoE5RmwzZ6AEjuwoWjtbaGmK7k2k+CwGGqoBzhS4P26bvxAVjz5QTUIQOu
	 K9G/LvA6+0JENT7ItAX3xF/e9tvLCsfCs4aMnv85ynjseM1H85U9r3PXFQRqyQQ0feENY
	 JT/W0riQdg+2r4BtIq9uxHofHgz1Il+/gTQpVikFB+pV2Ts6UiVY9dwDtPW0B7lQowlVW
	 +tptFg4enBHqR+pFZqMGgoECPn14FK9zReXzVcof89vUjh0InmP8gN5xwboVyhTaTgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHlZ8TfP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E082E606A31D;
	Thu, 17 Dec 2026 09:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHlZ8TfP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A2861F00936;
	Thu, 17 Dec 2026 09:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500252;
	bh=cQOHkG2F/I0sugIqvKyPh5d40ifKPva3wlppUL9HMOQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cHlZ8TfPqtbUkweNFYv6Zn8zW6XJRox3dRUMn5AR1AilpSN/lHa3Mc+l1ZfV7zv3W
	 PMLtI9IlRdG5Qqzzk7g7j8IeavfKKBYD8ZupeNabsRnJmFpRf2gCTlDsAlvF0elof4
	 Nlbz52YnJLHiB7GPJ8iD2UT+xUh1DVB8duVejv3ktKJqzj7+AONB++cKOLsZwHUXPf
	 km4ISYO2Vl71AV0OGneBiW2UBFGdU3aN53mTQMlBXgB+RjV+cJtL8PosZTRuCIcADm
	 ZGUzD/+1UnXMzGbrUaweL/3CFyhzf4go96i10KKHgQ3u6gGqErhraPOfoJSTYHVr5u
	 rXTr3kC8eDO4w==
Date: Thu, 17 Dec 2026 11:37:27 +0200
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
	driver-core@lists.linux.dev, linux-input@vger.kernel.org,
	Takashi Iwai <tiwai@suse.de>
Subject: Re: [PATCH v2 00/19] USB and other fixes from device trust series
Message-ID: <20261217093727.GO32164@unreal>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
 <2026121743-estimator-selected-a209@gregkh>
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
In-Reply-To: <2026121743-estimator-selected-a209@gregkh>

On Thu, Dec 17, 2026 at 10:27:10AM +0100, Greg Kroah-Hartman wrote:
> On Wed, Dec 16, 2026 at 06:55:20PM +0200, Leon Romanovsky wrote:
> > This is subset of the fixes collected and two changes
> > during development of driver trust functionality in
> > driver core [1].
> 
> Ok, I took 13 of these patches:
> 
> f68fa45f3168 (HEAD -> work-testing, usb-testing) USB: Drain usbfs when a device is unregistered
> 1b07ebb7ad33 USB: Unwind interface claims after registration or binding failure
> ddd257237420 USB: Add helpers to release unpublished interface claims
> 63d12322789a USB: Pin modules for unregistered interface claims
> caec44c0ae36 ALSA: usb-audio: Release interface claims when probe fails
> 7f4755776330 USB: Reject claims after interface registration failure
> b7dcea1144fc USB: Release interface claims according to binding state
> 9bd702824701 USB: Reject usbfs connect requests for unregistered interfaces
> aeefc872a5b2 USB: Reject claims of DT-disabled interfaces
> b88bb9ec35ce USB: serial: Register USB drivers with their owning module
> 7dc5d8849a38 USB: Lock interfaces during manual driver binding
> f07e00eb6dba Bluetooth: btusb: Fix MediaTek ISO claim locking
> fb16986a2eec wifi: mac80211_hwsim: lock device for manual driver binding
> 
> into my usb-testing branch for now.  Given the lateness of the
> development cycle, odds are a tagged branch isn't needed, let's just get
> these into 7.5-rc1 and then you can build the rest of the work on top of
> that (and take the remaining patches through the driver core tree then.)

Thanks, Greg.

Could you please consider taking these two patches as well?
      driver core: Report deferred probes through sysfs drivers_probe
      driver core: Add a compatibility API for manual driver attachment

It will allow me to send phy (for netdev CI) and input patches separately
in next cycle.

Thanks

> 
> thanks,
> 
> greg k-h
