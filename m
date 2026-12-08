Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747637;
	b=IAAeKQDYBO46z8P4EaAd+NKViPdeOsm+yQVeFq7DDUUgyPfxvvYILosg0vVoKxYJxNV9
	 bns3dTiJl8cdunF3n/WMSnhzPPsfDWIQjsiu0ZBw05yzgPVPsiPAD9sK8LNA44BVsp+4Y
	 9XxKxlnkORiwyDe3bhKSgjP/VeJ+RizELComuNpL6vcYQC1vq0cSSKSF56P8rr0/uyTt3
	 1Rxa1U8am/0LxJvSoFvPnQ13Rm62Y5BNNuNIn4/e0pVLRf9S1tO0kuAXVORJoXgM0R81q
	 xydpjImoiieQCpBWqH8OmCG256G2dJ116Q5Q1KdBE5wGnbXcESNQUeRwcBSgf7DKZ/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747637;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xOUAS7PxTT1g8yQWypM9AIbStk3PyVyx3fRFFDfLQ5k=;
	b=G6XLhwL+c2z91WOr9c0VuyeJcVtw5xG7YHf0NDACY8vbUeqY7itPSRFQeT2gEfNRnwXI
	 ukpJfH0elC123ET1gVhtzZjRAtnItObFslkh+Q4LWhh+m9FHSGY/CCv4Qd2iKJK1K8pI1
	 9g8NRg9YhH/ykdZ5bZaBLaKq2vq7hwbPcXV7QLYD7oyVzbu1eJwvUZzzBR+2xyrQLRcXx
	 3b7tVbmUyfZ4VwMGHw0FoJM8PrJsY0xXMDaCOUhNuwmXuGDRPSk1VH0ld+s0HHpncbHcz
	 fyuQUY0rBoH81FlHzH0K6jZ09dzQKJi5pTxLiV/mDGp1vmXKNd0H75N4IlqniMzbx5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPDB5l7k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE99606A330;
	Tue,  8 Dec 2026 16:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPDB5l7k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D8FE1F00A04;
	Tue,  8 Dec 2026 16:33:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747637;
	bh=xOUAS7PxTT1g8yQWypM9AIbStk3PyVyx3fRFFDfLQ5k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HPDB5l7kVYF2DmefDxG6pAjuifcMAmUErpZ9ZJV0wGc9RQ1kc1AuaLrYgmakBNZi6
	 76uUfo4iLMOqobJIxW1YMrgMU27kbYRQWGmKv3Q0Nc6F2RgtcVPVNrY/DvYYbHBFXs
	 1/N7XoAcitelwEeuyjXl3+dccErvqA0qK/US0Gb1Ksj2YSIUttmsaDoJ8kVv7BuovD
	 tu7hlhUFeZOiB5xH6w5G8ZqFu/noR1h7+BsJxSu9LICllCASIqjo6arWMgG/g6VM84
	 L7QyS3TJIcmpC6FELVhcoATEiDmtysy42u0c4w8r21YGiYIxJVXaXRXErlR3mcOppE
	 g8p5kL3u+mHgg==
Message-ID: <sashiko-outbox-257038@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/19] USB: Release interface claims according to
 binding state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Romanovsky" <leon@kernel.org>
Cc: linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261208-usb-fixes-v1-7-61674379a6f3@nvidia.com>
References: <20261208-usb-fixes-v1-0-61674379a6f3@nvidia.com>
 <20261208-usb-fixes-v1-7-61674379a6f3@nvidia.com>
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
Date: Tue, 08 Dec 2026 16:33:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: missing WRITE_ONCE() clearing dev->driver in
  usb_unbind_claim()
--

commit ca20d807830ca08a879ef3543c480b48e6232c7a
Author: Leon Romanovsky <leon@kernel.org>

USB: Release interface claims according to binding state

This commit updates usb_driver_release_interface() to check
device_is_bound() instead of device_is_registered() under device_lock(),
falling back to a new usb_unbind_claim() helper when the interface is not
attached to the driver's bound-device list.

> diff --git a/drivers/usb/core/driver.c b/drivers/usb/core/driver.c
> index 735ae3310b45d..d902708416d06 100644
> --- a/drivers/usb/core/driver.c
> +++ b/drivers/usb/core/driver.c
> @@ -612,6 +612,15 @@ int usb_driver_claim_interface(struct usb_driver *dr=
iver,
>  }
>  EXPORT_SYMBOL_GPL(usb_driver_claim_interface);
> =20
> +static void usb_unbind_claim(struct usb_interface *iface)
> +{
> +	struct device *dev =3D &iface->dev;
> +
> +	usb_unbind_interface(dev);
> +	dev_set_drvdata(dev, NULL);
> +	dev->driver =3D NULL;
> +}

[Severity: Low]
Should this use WRITE_ONCE(dev->driver, NULL) instead of a plain store?

Previously this manual unbind path only ran before the interface was
registered.  Now usb_driver_release_interface() calls usb_unbind_claim()
for any unbound interface, including ones already registered and visible
in sysfs.

CPU0                            CPU1
usb_driver_release_interface()  uevent_show()
  device_lock(dev)                dev_uevent()
  usb_unbind_claim(iface)           dev_driver_uevent()
    dev->driver =3D NULL;               READ_ONCE(dev->driver) <-- data race

dev_driver_uevent() reads dev->driver without holding device_lock(dev), so
a plain store here causes a data race and possible pointer tearing.
Driver core's device_set_driver() uses WRITE_ONCE() on dev->driver to
pair with these lockless READ_ONCE() readers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-usb-fixes-=
v1-0-61674379a6f3@nvidia.com?part=3D7
