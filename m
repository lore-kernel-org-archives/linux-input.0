Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441038;
	b=N3ApfxcwLiDLiDPMEPXBEd2/gz+OJ7IhbBeYF86wGecYaNXvmnya5dqhcKVXd6ZOohVi
	 klQglpNTqRi86zqYg2xMWnqe2rSgpyjFKHRUQR2f84b4r9W6SDQesRdAAa0HGg3sNgyV6
	 /6Q8ODWH1JlFIl4sX55nz/7HdKx8Ji6Nc8/ZLvLAY5W6ozzbAMNLLCUOBGx6P2Hqtm5c+
	 f/orhzAPdcsQWMXVk+NKmMUd0CSkt4m6J+5I/qmXUe+qlM5G0XLm3bhgtfQO49gJhn2Zv
	 /cMYsPmPSDaYz9TEnH2W5XgV50D+4m3r8n67YvH2XVMbMwO7CTJ8qxiihgC6L5FvlsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441038;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rkM0JzmmxmtY6kA7zw38Vox3PJHnb3ji0BI/eUJUhYg=;
	b=Jm5CXhPNoIH4iirNGFzx6U/c/5RCBpKkvhBRPUYUclNbBxz1aYtjX3Jh+bn129p8mKJv
	 WkVyQ6hydbu2m3H2zOEf9K0k4NmRUPbfTQ4fyVF1//FXDHoYJLBjmIVeMcC6mzbsEJb6e
	 eZ2Ij/aZFm0j/6s4eM1PZyM6ZhM71Wgdi0Gp7QkoaZz/HxeN6x5kPYJn77OxL7+q7r1no
	 bB7Gv3rQI1Ruxudxw44vIUvdVU7tqZGWMUxxJEnO99dHVXUInhXhAf/wqOSAS53rkE9Ez
	 O9pk2WGbkyqEitTpKCzanLKJzzNfNH9OotJTBunaIFgvHb+v6U9dG3YmiO6vM2lRVdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=murot8n8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDE3606A320;
	Wed, 16 Dec 2026 17:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=murot8n8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B63A11F00936;
	Wed, 16 Dec 2026 17:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797441037;
	bh=rkM0JzmmxmtY6kA7zw38Vox3PJHnb3ji0BI/eUJUhYg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=murot8n8kvyC89RYDe4KyUqKq59PM9CwGz/BVjhIahVdbqd6aIgY7MX3N4AsH3ArR
	 jJZAOZGdz2svP5G7Z1p8nGF+6vjNilMWKS3qIlj/42/UDOiD43kWT7IcK5ser98L5+
	 X3O+L9MID8crfe8SzNAKGsCboF1RoFIiTsPXJ1pDkfUSE1IX/xleeJdg0hTv2noBGf
	 fWQf6Sn0ii7oGb5vwynVMsLhRiWnvWjR9SSVA8CeHC0u/vedS4KdJTaoYQ3+B18MxQ
	 cWCzm91XylZyK1nONIXWXgQiRkDWOs5zBb+SPr7N0JkLg0+RGyrHerhtfEAsHeZzCT
	 kSLmCZx6IbDtA==
Message-ID: <sashiko-outbox-273570@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/19] USB: Unwind interface claims after
 registration or binding failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Romanovsky" <leon@kernel.org>
Cc: linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261216-usb-fixes-v2-12-a9e33604eecc@nvidia.com>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
 <20261216-usb-fixes-v2-12-a9e33604eecc@nvidia.com>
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
Date: Wed, 16 Dec 2026 17:10:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: usb_has_claimant() unconfigures whole device and returns
  silent ENODEV
--

commit 1f63cb6e3581239ca505328eb28b4fa4e3348d26
Author: Leon Romanovsky <leon@kernel.org>

USB: Unwind interface claims after registration or binding failure

This commit releases interface claims left unbound after device_add(),
tears down the configuration if the claiming driver still holds another
interface, and releases unregistered claims during usb_disable_device().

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
> +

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
>  		if (ret !=3D 0) {
>  			device_lock(&intf->dev);
>  			intf->unregistering =3D 1;

[Severity: Medium]
Can usb_has_claimant() tear down unrelated healthy interfaces and
unconfigure the whole device?

usb_has_claimant() matches any interface in dev->actconfig with
intf->driver =3D=3D claimant.  It cannot distinguish sibling interfaces of
the failed instance from an independent healthy instance of the same
driver.

On a dual cdc-acm device, if the second instance's data interface fails
device_add(), acm_disconnect() cleanly releases its paired control
interface, yet usb_has_claimant() still matches the first instance and
triggers usb_set_configuration(dev, -1).

Even when sibling claims do remain, calling usb_set_configuration(dev, -1)
disconnects unrelated working functions on composite devices and skips
registering the remaining interfaces instead of releasing only the
claimant's interfaces.

Also, returning -ENODEV when device_add() returned 0 causes callers like
usb_generic_driver_probe() to suppress error logging and leave the device
silently unconfigured, and returning early when ret is non-zero skips the
device_add() dev_err() log.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-usb-fixes-=
v2-0-a9e33604eecc@nvidia.com?part=3D12
