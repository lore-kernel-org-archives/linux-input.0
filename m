Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499676;
	b=1+qOqpRli2sw7QHidLzNJII5iQnuHY1f35aQ1JofVMZC+4FDFzqhsC16QuY8M0r3nCyk
	 wbUPpKVgU00C/gmmfyVqd2WS5NmzE8zLHA9yDpLTYd6OCilrpPaXssSa/wPU84PkHOKPN
	 k232BQTSkqi5ysCB4qjThE6iDyGLEZGJCPyD6S6h4kzD5iGGmUEovBDEimjqvNbcQGtNV
	 JWrJtlY0/BcbVGNPlMisACT32P3tS52SaUSTqT79+FxsCwZwvAJMfLRNoHNkbn0tJL2ju
	 KAC4HYXEa7K5FcDf3hCjptq69y7r4vbNaKe8NNI2SPUoYJzgKOW359pTDFiuaQunbnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499676;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qg38ELIuAHNlPhtHjhTWkiMJ5Db2O4UfgYIN+vtmA1Q=;
	b=NpWRVYnhjnbM1LJG9fXXHeHnfZoCTA4FEDtrLHh+hv5P0iwqlIxFjaTCIT1t9kEaSB1R
	 kid/AmO+ngtVCy9UKKDYKCRUJi+Tce8YG0E6tU+0/WmkItBZ3Ue73p1TDTMROerGHOnzk
	 vggTwPeVNKQJBDBNXkBIY8pewy6QlJiavwL/4nITgLmvmruHZ66iW+BADEmaIqmKFN1W9
	 8h2uNbgt0GzrEMmQSGGeHyu1MNClnrpR9PLHhYgb0ben8zUVw9fe8txM6VIFSsD6a/lXG
	 QnhbM/MCwjlwuKg4WFlJRmG4YXhLNa8vPcpYXrdqx76x9UzBO5+3YwEUSl85y9rAfHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cIfDCLkO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF04606A329;
	Thu, 17 Dec 2026 09:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cIfDCLkO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98E8C1F00936;
	Thu, 17 Dec 2026 09:27:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797499676;
	bh=qg38ELIuAHNlPhtHjhTWkiMJ5Db2O4UfgYIN+vtmA1Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cIfDCLkOPgu3bWEuxeNlsJW1ZvVNqrDPnrJlnN0/h9qIIsCBDRf935yeo2BIFLd6j
	 J9b02CMHzwnBD8cYl4O7NaZgdluzSF9QZYSjVJmdLwjubulbJ6VKGq/zJYJ0OGouMK
	 gyT6FqYlOotWEm3ymmXaMyjP3d3slyxycelUq2wo=
Date: Thu, 17 Dec 2026 10:27:10 +0100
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
Message-ID: <2026121743-estimator-selected-a209@gregkh>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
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
In-Reply-To: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>

On Wed, Dec 16, 2026 at 06:55:20PM +0200, Leon Romanovsky wrote:
> This is subset of the fixes collected and two changes
> during development of driver trust functionality in
> driver core [1].

Ok, I took 13 of these patches:

f68fa45f3168 (HEAD -> work-testing, usb-testing) USB: Drain usbfs when a device is unregistered
1b07ebb7ad33 USB: Unwind interface claims after registration or binding failure
ddd257237420 USB: Add helpers to release unpublished interface claims
63d12322789a USB: Pin modules for unregistered interface claims
caec44c0ae36 ALSA: usb-audio: Release interface claims when probe fails
7f4755776330 USB: Reject claims after interface registration failure
b7dcea1144fc USB: Release interface claims according to binding state
9bd702824701 USB: Reject usbfs connect requests for unregistered interfaces
aeefc872a5b2 USB: Reject claims of DT-disabled interfaces
b88bb9ec35ce USB: serial: Register USB drivers with their owning module
7dc5d8849a38 USB: Lock interfaces during manual driver binding
f07e00eb6dba Bluetooth: btusb: Fix MediaTek ISO claim locking
fb16986a2eec wifi: mac80211_hwsim: lock device for manual driver binding

into my usb-testing branch for now.  Given the lateness of the
development cycle, odds are a tagged branch isn't needed, let's just get
these into 7.5-rc1 and then you can build the rest of the work on top of
that (and take the remaining patches through the driver core tree then.)

thanks,

greg k-h
