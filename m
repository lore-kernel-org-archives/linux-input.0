Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748598;
	b=p7kX15WMbBuQ8L9S29nVTNpSGu2nZgg3h8VWHQQuEnTC30zjBCOmTTwBI4iTJWBpYa5E
	 LTaFix0idv1H/Y6CJCbc5SEacSipnZW+Xj7UTRmnJ8z1K96WE7uc5dOlyg37L1VU/3uzs
	 TIjcCSpBPK4kBmiXZilYmluhJqcLkIKrgFPCC1J6S9JKIDzY2FzpxMblTCjOMJnqrBEZf
	 LJOjCTOnumvt3b58XCpkD9RB2b0pm9cG6Ou6Idk+OdF/ow5FLuAHLMkXFeUafSmnjYmle
	 PFxjA3pqgy0VNqmKBxhXjeG2zaO260ic3wGLuCl88Xk7aOZoLu6mqgapqY8PFJsX+wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748598;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2BPNoXmeKXEIaLdP5zW6EXdS3d74qyRym2IjPgFznRQ=;
	b=PHUxPDUBFMhY5hx+yJKsbM6ATopdIhutvlkk2rnq0DYX2cgVUS9vUBISBWFZjhXgpKux
	 QZgo2b5ZoHzFFmcfOIBxWCkLEvgBDa5yd8oo2JeW2ICHtfFBe6Bp9MkmxImk2AEfsF00w
	 rf0JUHE5AZlNqcDR+8xAj7WS2TeEiSLL7vpFqAzdBAUZcF0w+LAEfNe8vQJlp1WzFOWjq
	 EH9eqCXDKdjQZ5Md+NYcsBIcLDWrZjd0uT0HglghfQMjYubRQrO1Gz7Yr9G2vDiEznE44
	 cIfOym0HNR7/0oNuouuZoR6KV31gEbNpZ+j+Yg+r20roru+moLhmkRdHkqcniTkERnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDCWBZi4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE0B8606A687;
	Tue,  8 Dec 2026 16:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDCWBZi4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E5971F00A04;
	Tue,  8 Dec 2026 16:49:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748598;
	bh=2BPNoXmeKXEIaLdP5zW6EXdS3d74qyRym2IjPgFznRQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UDCWBZi4sSU9uiHAq3vSuYnT0wNZOqEp+zkfQQJkduqXPbC5mxrsYNqSmYiEJ7w2u
	 e32P9kq0teYWV0QuHtSbruR43IB+T8SWegmLpurioGe1T9UThHsLc7XRQYGY0aBDOD
	 6JBp3NUP4Qgoh6iyZIrE+RhAzyKtwYjupcUhWWuUMRZ7nFA5Fc2+Vq11U4XsbS0T4I
	 e0s9zTlE7e9QAXJoCHmzZBQs4EBUZhHW8SCyQYGcYAnkX9a2a8wxp6EqC6J3VgGcb2
	 Xy3h+NwG2pUrcmPE7OG7sAdVzRpZFKglMcPumvC0ZmwNx97VOd0RGzdEljVFM59w8R
	 tIzpCWNoNLZlw==
Message-ID: <sashiko-outbox-257099@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/19] USB: Unwind interface claims after registration
 or binding failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Romanovsky" <leon@kernel.org>
Cc: linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261208-usb-fixes-v1-12-61674379a6f3@nvidia.com>
References: <20261208-usb-fixes-v1-0-61674379a6f3@nvidia.com>
 <20261208-usb-fixes-v1-12-61674379a6f3@nvidia.com>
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
Date: Tue, 08 Dec 2026 16:49:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: usb_has_claimant() matches unrelated instances and
  unconfigures device
--

commit fa49e349de65692c51cd37bfc7c1c7f427d74103
Author: Leon Romanovsky <leon@kernel.org>

USB: Unwind interface claims after registration or binding failure

This commit releases unbound interface claims after device_add() fails or
leaves a claimed interface unbound, removes the configuration if sibling
claims remain, and disconnects unregistered claims during device teardown.

> diff --git a/drivers/usb/core/message.c b/drivers/usb/core/message.c
> index cfb4cbdbe76fa..e7a23e406f8a2 100644
> --- a/drivers/usb/core/message.c
> +++ b/drivers/usb/core/message.c

[ ... ]

> @@ -2020,6 +2023,25 @@ int usb_set_wireless_status(struct usb_interface *=
iface,
>  }
>  EXPORT_SYMBOL_GPL(usb_set_wireless_status);
> =20
> +static bool usb_has_claimant(struct usb_device *dev,
> +			     const struct device_driver *claimant)
> +{
> +	struct usb_host_config *config =3D dev->actconfig;
> +	int i;
> +
> +	for (i =3D 0; i < config->desc.bNumInterfaces; i++) {
> +		struct device *intf =3D &config->interface[i]->dev;
> +		bool claimed;
> +
> +		device_lock(intf);
> +		claimed =3D intf->driver =3D=3D claimant;
> +		device_unlock(intf);
> +		if (claimed)
> +			return true;
> +	}
> +	return false;
> +}

[ ... ]

> @@ -2285,10 +2308,26 @@ int usb_set_configuration(struct usb_device *dev,=
 int configuration)
>  			intf->cur_altsetting->desc.bInterfaceNumber);
>  		device_enable_async_suspend(&intf->dev);
>  		device_lock(&intf->dev);
> +		claimant =3D intf->dev.driver;
>  		claim_owner =3D xchg(&intf->claim_owner, NULL);
>  		device_unlock(&intf->dev);
>  		ret =3D device_add(&intf->dev);
> -		module_put(claim_owner);
> +		if (claimant &&
> +		    usb_driver_release_refused_claim(intf, claimant)) {
> +			bool unconfigure =3D usb_has_claimant(dev, claimant);
> +
> +			get_device(&intf->dev);
> +			if (unconfigure)
> +				usb_set_configuration(dev, -1);
> +			module_put(claim_owner);
> +			put_device(&intf->dev);
> +			if (unconfigure) {
> +				usb_autosuspend_device(dev);
> +				return ret ? ret : -ENODEV;
> +			}
> +		} else {
> +			module_put(claim_owner);
> +		}

[Severity: Medium]
Can usb_has_claimant() match an unrelated, healthy instance of the same
driver and tear down the entire device configuration?

usb_has_claimant() checks only intf->driver =3D=3D claimant across every
interface in dev->actconfig.  On a dual CDC-ACM device (interfaces 0+1
and 2+3), if interface 3 fails device_add() or binding, acm_disconnect()
cleanly releases interface 2 via usb_driver_release_interface().

Even though instance 2 leaves no sibling claims behind, usb_has_claimant()
still matches interface 0 from instance 1 and triggers
usb_set_configuration(dev, -1), tearing down the healthy first instance
and any other functions on the device.

Even when sibling claims do remain, calling usb_set_configuration(dev, -1)
tears down unrelated functions on composite devices and skips registering
the remaining interfaces.

Also, when device_add() returns 0 (for example on a binding failure or
disabled drivers_autoprobe), returning -ENODEV causes callers such as
usb_generic_driver_probe() to suppress error logging and silently leave
the device unconfigured in USB_STATE_ADDRESS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-usb-fixes-=
v1-0-61674379a6f3@nvidia.com?part=3D12
