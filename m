Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748423;
	b=e5aM8GE0G5BJaQblDZbrbPfy80L/ICzr0LqzO/WGzTzQ5aE0Il8MVAEvyMalvWD5DxjU
	 MuaPj2EcGmPHezCEu70smXwFFuERwDqsgpiVSgbEpqJofsfxpzjx2FRIDS7teyIywYcAd
	 OEc40UHmpIbRRS6VqXLszHgTzka5caL/K0qdQxMZlYtsmcBiPNTfo8PfbjoDKhlq1nXGD
	 oCKtYCFlCSc6h/VaFjduT955EayVy4i162iFMvNd+5475K5PhJpq372/oFY1y1MWH7XWy
	 n5fSQ0ars30VYgy1MSCcWtmFG/1HRPtQA3IYHJz3dXdAr6ph0GLn5+/87aM1RQ/7VYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748423;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SjMD/KWvPCma0s+qscyh+NxDqlAvEJK2kQ1AUxUflVo=;
	b=xEZro0uu9lQqdQKdVaKM6EoGYOa/uIKnnnaJFIUq9d5s5CDd0l2gCbq53FXrdbrHKEqq
	 x87nRZkylAaoa/C9i7VVSpwHxNKIeZoxykKIlD7xYPIuBIP2kLuQDOmiIcItMmZRp5P1J
	 pK+U7LWi28DOAKcs6Rhd0wVGyduPatqrMPLmuJ0kixghvKvQYtRI2VjIyimffj4pltGkg
	 hygRRFPkLxo4/qgUUhNoaDJ0/GPcSXoH31H6IZpwIH9R22Yzcy+vsXDX5rMgFlML9lXJU
	 Z0nBH+FRFKXwDiTvEHVSLSrQYLYxh9y0KyQGs0ELiDpOwOxKuKOTyBmNhy6Iqlr0G5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1SftrFY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA14606A33E;
	Tue,  8 Dec 2026 16:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1SftrFY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 958001F00A10;
	Tue,  8 Dec 2026 16:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748422;
	bh=SjMD/KWvPCma0s+qscyh+NxDqlAvEJK2kQ1AUxUflVo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C1SftrFYGYWbw5BncRrA8T2ZE35+dh8lmEGc/PQKAk1SpQJPYxog3OQ8IjtrSy/qu
	 VnMUVyoQigap1DxT3q2fJKpiZoMZQ7PiRDe5mTtO3dh/Iv5MBjAk8d3h15huth1jDW
	 VBpOvfZKzEr9lisfiB/LVHt6UM35fiAPpEFGryqy525sLNVxJukjpqgyJhoxS6Z1wE
	 uCGzjPGY9TA4ZbNm3lJcXrN1J+seKkFmeOuIwqVaQD+L1rJdBTGNDOL5XCCXsEAq+u
	 tLbI2NROtMuZpsBviPusEzStQ7RYfynv9OrVjnEGiuKjupMRK0nbH+KF+CXfsZB3mt
	 cNCj2NrC36x8A==
Message-ID: <sashiko-outbox-257074@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/19] USB: Add helpers to release unpublished interface
 claims
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Romanovsky" <leon@kernel.org>
Cc: linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261208-usb-fixes-v1-11-61674379a6f3@nvidia.com>
References: <20261208-usb-fixes-v1-0-61674379a6f3@nvidia.com>
 <20261208-usb-fixes-v1-11-61674379a6f3@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 16:47:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] usb: plain dev->driver writes in
  usb_driver_release_refused_claim()
- [Low] usb: missing locking and lifetime docs on new claim release
  helpers
--

commit 1c54f5267d02b83442901fb0b2853682becc5373
Author: Leon Romanovsky <leon@kernel.org>

USB: Add helpers to release unpublished interface claims

This commit adds usb_release_unregistered_interface() and
usb_driver_release_refused_claim() so USB core can unwind early
interface claims that were never bound by driver core or whose claimant
pointer was cleared on bind failure.

> diff --git a/drivers/usb/core/driver.c b/drivers/usb/core/driver.c
> index a03ea60edc501..9dd022c1ca151 100644
> --- a/drivers/usb/core/driver.c
> +++ b/drivers/usb/core/driver.c
> @@ -637,6 +637,14 @@ static void usb_unbind_claim(struct usb_interface *i=
face)
>  	usb_put_claim_owner(iface);
>  }
> =20
> +void usb_release_unregistered_interface(struct usb_interface *iface)
> +{
> +	device_lock(&iface->dev);
> +	if (iface->condition =3D=3D USB_INTERFACE_BOUND)
> +		usb_unbind_claim(iface);
> +	device_unlock(&iface->dev);
> +}

[Severity: Low]
Should usb_release_unregistered_interface() and
usb_driver_release_refused_claim() below document their locking and
lifetime requirements?

Unlike the neighboring unbind helpers in drivers/usb/core/driver.c,
neither function documents that callers must hold the parent USB device
lock and must not hold iface->dev's lock, since both call
device_lock(&iface->dev) and usb_unbind_interface().

usb_release_unregistered_interface() also expects iface to be
unregistered and unbound in driver core, while
usb_driver_release_refused_claim() requires a non-NULL claimant with a
caller-held module reference and returns whether a claim was released.

[ ... ]

> @@ -679,6 +687,24 @@ void usb_driver_release_interface(struct usb_driver =
*driver,
>  }
>  EXPORT_SYMBOL_GPL(usb_driver_release_interface);
> =20
> +bool usb_driver_release_refused_claim(struct usb_interface *iface,
> +				      struct device_driver *claimant)
> +{
> +	struct device *dev =3D &iface->dev;
> +
> +	device_lock(dev);
> +	if (iface->condition !=3D USB_INTERFACE_BOUND || device_is_bound(dev)) {
> +		device_unlock(dev);
> +		return false;
> +	}
> +	dev->driver =3D claimant;
> +	usb_unbind_interface(dev);
> +	dev_set_drvdata(dev, NULL);
> +	dev->driver =3D NULL;

[Severity: Low]
Should these stores to dev->driver use WRITE_ONCE()?

When device_add() succeeds with a refused early claim (for example with
drivers_autoprobe disabled), the interface is already visible in sysfs.
Reading its uevent attribute calls dev_driver_uevent(), which reads
dev->driver via READ_ONCE() without holding device_lock(dev):

CPU0                                    CPU1
usb_driver_release_refused_claim()      dev_driver_uevent()
  device_lock(dev)
  dev->driver =3D claimant;                 READ_ONCE(dev->driver) <-- race

device_set_driver() in drivers/base/base.h requires WRITE_ONCE() when
updating dev->driver against lockless readers.  Plain stores violate
that contract and trigger a KCSAN data race; using WRITE_ONCE() for
both updates avoids it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-usb-fixes-=
v1-0-61674379a6f3@nvidia.com?part=3D11
