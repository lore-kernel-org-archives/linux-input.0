Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441181;
	b=XIpeGncGAQaE6tGp0C9Vh0OFLy01ad/EgIbBh0dhQlhZi8FUQ+n0sVw+gKaVnOgaC1Dh
	 LIePe/WF+rdPqXklbEKFFDPb8PChhKwIvLrisrP8tVTG22LLdcs4jjy8f/kHQocQmHVO8
	 DnCDBbI3xDEW2ftBL0Kwtk8FhaQfVdvEk6EuWpnZbwyVnOfOdGemNBC3BPtGOOSYskB40
	 e+iDOOPvuvcYboUAHJpWVcBT1V/iqpxk29TGdzgjX3SHA5zVLAEsHQBYniNdbqe6GRHuS
	 DTdFxFEGwqzSkewB7KrrrjDBl1iiKQQs9da4NxBGrwPVlbmyx1RY40YlWfSexwSFyXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441181;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r+gyItt8fa0EZ+t87dOa/LsyHktkjmPVwlUExGH5VXk=;
	b=tZWZAGAhNdaVCB+p+35b834YnZfPGbjLEZ9ndE2r757IIEaZ82jJGHi81/4Pj3pGaVc/
	 9yKN4RahCb+UD8191KX1Dj8qk4PFx1nT0ua8PR5AR+9jaaqjGWEe6u8HTZreqH0xHMtaU
	 nWJVR3jK81Vsn8vNz1/qmIb22HFqfypgKPurJipAb3vdeVs1f4/Ecx+3fi265GgQDxuJL
	 vYLpKhseSZBtoeTwS2OeNq1xAwZocPsk1CkJvVtehbTp3eaDReaBooA47LopNyZV1P8Mm
	 XGmfWJX25WAC1Osd1I8ZEO/OiIkXVspzMpeOoFzWXCIFNJtBekeetBGHi/0VfzVSAyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WprKDThD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CD1606A33D;
	Wed, 16 Dec 2026 17:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WprKDThD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CB6C1F01562;
	Wed, 16 Dec 2026 17:13:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797441181;
	bh=r+gyItt8fa0EZ+t87dOa/LsyHktkjmPVwlUExGH5VXk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WprKDThDD6zimxFcPDOlNeVw8Tq1NcOUb3OVqWJTTKrGQGThhWcZJAlFspP6TsCr0
	 0QZ4+uDhb9INPAaefHR5GcwUmpALDjARN5nGIAuGfEiBDiL43bKNGRfqitKwlBCbRA
	 PEPz7pYZQldnpLDmI34b3oPdzhm8Br0bkq5LoPJAQXbu4DeBPbinTEn3qp/99PirAR
	 w98gd3f3LX+2Or2Y3y4gmosIkg+w9OMugwOzt1V1ByGre8Y+9Pj2MeKynZq9pPTqg+
	 56Qfak1xqJOkD1DWxG+ij1r4tQZ9N4QrXDZ+v/E48u1XttPG9RO6JoYQYK5s71b7WY
	 6D5OJcOngZCjg==
Message-ID: <sashiko-outbox-273579@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/19] USB: Add helpers to release unpublished
 interface claims
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Romanovsky" <leon@kernel.org>
Cc: linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261216-usb-fixes-v2-11-a9e33604eecc@nvidia.com>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
 <20261216-usb-fixes-v2-11-a9e33604eecc@nvidia.com>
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
Date: Wed, 16 Dec 2026 17:13:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] usb: plain dev->driver stores in
  usb_driver_release_refused_claim()
- [Low] usb: missing locking and lifetime docs on new claim release
  helpers
--

commit 755f76b3e3237d933e2f463e5b48fbf6c4e4ec82
Author: Leon Romanovsky <leon@kernel.org>

USB: Add helpers to release unpublished interface claims

This commit adds usb_release_unregistered_interface() and
usb_driver_release_refused_claim() to unwind early USB interface claims
that driver core never bound.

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
usb_driver_release_refused_claim() document their locking and ownership
contracts, matching the neighboring unbind helpers in this file?

Both acquire device_lock(&iface->dev) internally and call
usb_unbind_interface(), so callers must hold the parent USB device lock
and must not hold iface->dev's lock.

Their ownership rules also differ.  usb_release_unregistered_interface()
expects an unregistered interface with non-NULL dev->driver and drops
iface->claim_owner.

usb_driver_release_refused_claim() requires a non-NULL claimant and a
caller-held module reference because it does not drop iface->claim_owner,
returning whether an unbound claim was released.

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
Can these plain stores to dev->driver race with lockless readers?

Once device_add() exposes the interface in sysfs, reading its uevent
attribute reaches dev_driver_uevent(), which reads READ_ONCE(dev->driver)
without holding device_lock(dev).  Driver core uses WRITE_ONCE() in
device_set_driver() to avoid KCSAN data races and store tearing.

Using WRITE_ONCE(dev->driver, claimant) and WRITE_ONCE(dev->driver, NULL)
matches that contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-usb-fixes-=
v2-0-a9e33604eecc@nvidia.com?part=3D11
