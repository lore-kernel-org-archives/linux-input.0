Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407126;
	b=ZsWLrjaA1nxsgqRFB2kc850frkFRC0RpuC43LCFSXwu7bC+W1UFkKSA7aWlc2v3EKrqO
	 R+F4jyCwJZMQTZ+MDk5X+C27k0Rur7eArORGyIchMpWqrH4cvJ8G3O6EuA18NRTYmMtzj
	 9rnLd/FkZCmR8T/zYtZS2gKDGXl7/UHuJb0ZV0/NLEUC0n7nVg9NNs7MSie5h82a6luSU
	 wSWRciJ0xGNXuomjexI6um0es9j0z9T2aWCvyMLoTK4rQxIWyYamuiv4JkMjwLtbYjJ/b
	 8NLeAxa92yVr8rlQ3JyDR8q5kNNelHMMgshNqQjBhHmSDUyKmfdc84Sg0rdYGLUr/rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407126;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Dujz07QiTmzoKfBWPAuD0doxmHzxavf/mmE3iiqNklA=;
	b=C77X+v6uI2KpKKDvjDIBXQjVGkNPPJWkO78dN0nzEPLOlVTmZ5K1iBPh6GNYqhWmkXL9
	 WQr4vAlIsHUEdjBMdeRk7to/cUpkyxrEoYThTauOqEzQfJw8jNxIY8LQQ39EZHEuHaQHB
	 yC+639Ojysut2bFGBeyguKRNgofPdr4iZyHd6uFCABFO6mL7O9hi45Tqgg9BiJ119NVUM
	 dlAGwRtwHy+A36YI2RzHsj9Ogmgr+XNqZLKImLB5sVPDW7Jl0k/7S1oSGaVjp+ZJmHotm
	 l9eO/PcZjtxYMVrphP2cLaak2VvYrmJjHW0E7tUiIGd4oc/0jfFKP2LtUf8gIuFv2jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vq12y7XU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31B4606A320;
	Wed, 16 Dec 2026 07:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vq12y7XU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9B81F01569;
	Wed, 16 Dec 2026 07:45:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797407126;
	bh=Dujz07QiTmzoKfBWPAuD0doxmHzxavf/mmE3iiqNklA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=vq12y7XUbqIlwS2tuXbB1Zp2UV96sVxs4lhGUT50yhpgiuPDAH2ZylIVg+Izg8MDV
	 f7+jcOShySH/WdByfTAwi6uhPybLxjYTHnIf1cvRWXpIKeBHXDoUsvEFUrkpUuAcLj
	 u6P1nTobp5aBvjHmzWM33eX+rZ5c2zG4pVj985Ik=
Date: Wed, 16 Dec 2026 08:45:16 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Zixun LI <admin@hifiphile.com>
Cc: Jiri Slaby <jirislaby@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Samuel Thibault <samuel.thibault@ens-lyon.org>,
	linux-serial@vger.kernel.org, linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] vt: keyboard: kbd_start() resets the LEDs of every keyboard
Message-ID: <2026121639-surrender-nimbly-dc51@gregkh>
References: <CA+GyqeZdUb0DVrXG5EA_A7kEK49f2jf8emX3tv4oyR6SPF3RPQ@mail.gmail.com>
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
In-Reply-To: <CA+GyqeZdUb0DVrXG5EA_A7kEK49f2jf8emX3tv4oyR6SPF3RPQ@mail.gmail.com>

On Tue, Dec 15, 2026 at 03:53:29PM +0100, Zixun LI wrote:
> Hi,
> 
> With CONFIG_INPUT_LEDS and CONFIG_LEDS_TRIGGERS enabled, kbd_start()
> sets the lock LEDs of every keyboard to the lock state of the
> foreground VT, not only the LEDs of the keyboard it is called for. The
> input core calls it when a keyboard is opened, when it is uninhibited,
> and when a process that grabbed it (EVIOCGRAB) releases it. So
> connecting any keyboard, or ending a grab on any keyboard, rewrites the
> LEDs of all the others.

Is this a new bug, or has this always been this way?

> This breaks the LEDs under a Wayland compositor. The compositor owns
> the VT and drives the LEDs itself from its own keyboard state, which
> usually differs from the VT's: NumLock is OFF on the VT by default but
> often ON in the session. When kbd_start() runs, the other keyboards'
> LEDs switch to the VT state, and the compositor does not write them
> again because its own state has not changed. Those keyboards then show
> NumLock OFF while NumLock is ON. Users press NumLock to "fix" the LED,
> and that turns NumLock OFF. This happens often in practice: remote desktop
> tools create a uinput keyboard per connection, and barcode scanner
> applications grab and release their scanner.

How does this work properly under x.org?  Odds are someone would have
seen this by now here, right?  What is different to cause this?

> Reproduced on Debian 13, kernel 6.12.121+deb13-amd64

That's a very old kernel, can you test the latest version?

> (CONFIG_INPUT_LEDS=y, CONFIG_LEDS_TRIGGERS=y; every input*::numlock LED
> has [kbd-numlock] as its active trigger), with KDE Plasma 6.3 (KWin,
> Wayland). I have not run mainline; I read the code involved in
> mainline 741be8d29b7e (after v7.4-rc7), and it is unchanged.

Still, testing the latest would be good.  That way you can send a patch
to resolve this issue on that tree if it is still present there.

thanks,

greg k-h
