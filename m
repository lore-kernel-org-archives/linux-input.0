Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746235;
	b=E4GlvpvAGQ0xmV6AUmjT37B/cDm1wYhoy/YBkmL7WNOry/8fCWvtlLV+nWcaxqJFL2sh
	 caqmqClWJa9uLkGUPU0XF4HKSOowM1QAfN7U6x0mQ1FFE1/r4dnVWaMjkuswWwaDEQhrf
	 jyMMetYm3ba4IFEC8SEFBX62Jd7y052Og+rywkRFJEgnA78N1eZAYyKXmxvjNOClwM+9H
	 eY6C9rq0FmPjdqd479YWXz7KJoqxkibcdZ2JR3qIO3Z0W+hC5P4cinaarcc/2vXi6ifHR
	 vOsn00ob5neu1fcxYmu8tFtWJkiu71isOb3LFZi7r4b/NiqqwENNG5B2p61nATJE87g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746235;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ai0rWmcUAa+pKUcROmU9E0VbNMxhnLEPlJCo3NpNfAA=;
	b=oxXAZcuSawFMwrIGmL1VrN62gnLbDPUtGJ4IbNhm4aZ3+c5BcBQiQzSGpP7VCoZKDPpI
	 zgeA5fC6JREy49cAo/4tTQW1JWxGANHthBxyTZSLSClxITy33ksMBMKqMDIjutwbcBzob
	 ubURBMkgTnxaDcEKfpIZwhLh81RQINtGb18KAVdTzxEAVVjHK+81lF/7MrGdcfG/o5XjW
	 loLk/9y096H/IVPHQy10XBpfHeT/GAH3xS8Pgw/79XoAdDtJJuWgJ0PsIPMNAcyHlVO9H
	 EkKHYHy5DU9URsOAwvyXhY331Por5Cdvfh0FilVRA+c9xIB/k6SRt9AzKrUnAyEEOkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c4X5Be/B";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13549606A31D;
	Tue,  8 Dec 2026 16:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4X5Be/B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEF431F00936;
	Tue,  8 Dec 2026 16:10:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746234;
	bh=ai0rWmcUAa+pKUcROmU9E0VbNMxhnLEPlJCo3NpNfAA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c4X5Be/BJh8+obryOtUqux6ZWY5lC6CFStwUxcfna1Rlw2FE6i2E/Vq5pAWs3jhkY
	 ZJN7H7+ie3ld4iwS5DKx99hwFawjilB/Vpr/aPGlkfLVhNNLartpSqTbyhOxlfroEs
	 mnulUkqTX+h2B28J7VqnKp7mIIFjAS676vGJTJQ3ScHpthymvIHALEuwBmnFSx85+Y
	 qCt7aQA6e+9HX7XgBlgCWLdxh5ujl0RV0yv4j0HwN/pQy51tCWI9pzDvuhB9imQQFr
	 +A1qJHnqbakyAX6hVOc1ramvVQh49+9Yxw9siROIfGC958BjVlFwiu1jTlKu5tm+ak
	 rZBpBR4/KqPNw==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xaxlv-00000007idc-12Wx;
	Tue, 08 Dec 2026 17:10:31 +0100
Date: Tue, 8 Dec 2026 17:10:31 +0100
From: Johan Hovold <johan@kernel.org>
To: Leon Romanovsky <leon@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Chris Lu <chris.lu@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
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
Subject: Re: [PATCH 00/19] USB and other fixes from device trust series
Message-ID: <axgr98eF__O2vcL5@hovoldconsulting.com>
References: <20261208-usb-fixes-v1-0-61674379a6f3@nvidia.com>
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
In-Reply-To: <20261208-usb-fixes-v1-0-61674379a6f3@nvidia.com>

On Tue, Dec 08, 2026 at 06:01:10PM +0200, Leon Romanovsky wrote:
> This is subset of the fixes collected and two changes
> during development of driver trust functionality in
> driver core [1].

You seem to just have ignored my feedback on v5:

	https://lore.kernel.org/all/axZnukR7a9XCpXm5@hovoldconsulting.com/
	https://lore.kernel.org/all/axZqQY8bMV_-exyY@hovoldconsulting.com/

Please address that.

Johan
