Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441112;
	b=Ean+FFfAvQrXx33s1gtx3ah1X+ju4O3oo1tKJfrjIuC5SL7flvv7V/4FfffAshBSDVeB
	 KPGEwFYb+G9ltCjE9P/OHe5XPJWwQ/9RILCb8tgFIGJqXXfbtoJFi3k2fx1rkISaYBlhM
	 aMcXYLRRNALfPpxzWNl6FZ0yR3elejbMHWcs3yLFQG4MVnGl5marEZaM5jK63j+DsOkHj
	 woirIuepyg4A/3mq177VLBwf3h2E9QkOGc6XMhXW7y0H3qSv9pCuPgWUiUyC1jpa4bIqI
	 datCsoRLJVCexpb6PovFKZhguDCKb7Dv0sxKT2FwnK7KY4G9M6bZR1RHiiJn7PjvARw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441112;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pA2zWWrFQ6RCcNsYmn7f3ctW78dB40sGfS5+E6+KKY4=;
	b=ixShKeVPepA2/Qw+rEM1OtkhwRp8EJVqtrXPHh+3AjWWFV3Z4YiiZRl/FUX9uCm7wpYq
	 OmgLMh9vz9FKemM4xlOTV1ekjTFjm9PiyI4dTUhBDo33STzj8VGUpM18WPI02lbBsVYjI
	 h0nmT0RvdCzphxI2zk+OaOjow/OyqBKw/8GxYQ07LcTooYag8WRmPSkwvB5kVGLUGmHm8
	 Hme4+rVKXibloMpW3+0ElyyOF1Yf2jixb1puhcTJQclDlncV2OJFTrCdfLs0lgfda5hnJ
	 iGzCRyBy7jfNFlgOj6Uu0p7BlQpqtD1p8M6iGaXMk1Ts6MU1PjqCcCBRC6HVMXUzCIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbyFBFoq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34903606A31D;
	Wed, 16 Dec 2026 17:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbyFBFoq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42A0D1F00936;
	Wed, 16 Dec 2026 17:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797441112;
	bh=pA2zWWrFQ6RCcNsYmn7f3ctW78dB40sGfS5+E6+KKY4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YbyFBFoquKP0ls0L8IYdTWsVvmd6s1uLsVMvsu4+FNm59m3c31AQF+XRQAszDqKoB
	 BekIzQNZDPG95uSSoUKnO9hFLe9RgQ+QeTNhAXqBYci9DZ4j4I22IoVUK+KzpTyHb6
	 pjVOy75c2lfqD5YX7ybi5akvYp6yXOVUbfxrTbjm/kGHsQUIfHC8xNdMbV0Qa6rBzp
	 A+yf6x8rkzDF13aIh/XH2Dkxh509d8Nr8MmltB7QE2GBqS3qF8UqBS8iNwSHktkIgw
	 OnrQTzyCrM4+ckNIt6u7HsT61dJiN0LPQXD+Wf5Ain04NOOo3N5oMgL12aHN7njXV1
	 jWr3B7fV02qFg==
Date: Wed, 16 Dec 2026 19:11:48 +0200
From: Leon Romanovsky <leon@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-sound@vger.kernel.org,
	linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
Subject: Re: [PATCH v2 04/19] USB: serial: Register USB drivers with their
 owning module
Message-ID: <20261216171148.GN32164@unreal>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
 <20261216-usb-fixes-v2-4-a9e33604eecc@nvidia.com>
 <sashiko-outbox-273562@kernel.org>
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
In-Reply-To: <sashiko-outbox-273562@kernel.org>

On Wed, Dec 16, 2026 at 05:06:18PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] USB: serial: Fixes trailer cites 68e24113457e instead of
>   765e0ba62613
> --
> 
> commit 8918284ecc45e1370800262dc03dd63936239704
> Author: Leon Romanovsky <leon@kernel.org>
> 
> > USB: serial: Register USB drivers with their owning module
> >
> > The USB-serial core allocates each USB driver on behalf of its serial
> > module, which deregisters and frees it during module exit. Registering
> > through usb_register() instead identifies the USB-serial core as its
> > owner, so a module reference does not retain the driver's allocation.
> >
> > Pass the serial module's owner and KBUILD_MODNAME to usb_register_driver().
> > Keep the module name separate from the USB driver name so built-in drivers
> > also link to the correct module.
> >
> > Fixes: 68e24113457e ("USB: serial: rework usb_serial_register/deregister_drivers()")
> > Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
> 
> [Severity: Low]
> Should the Fixes tag cite 765e0ba62613 ("usb-serial: new API for driver
> registration") instead?

It is not important.

Thanks
