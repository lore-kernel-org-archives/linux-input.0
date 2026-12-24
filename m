Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079574;
	b=i79ZKXDnofAeV48wJfJlm0SNQg5xqdknTkvIFRAs8W/i2VwY8XUuT+LZ+wdYivjfWsLd
	 eM3A4cOjliwhxcHLUvQv2/yxlkdjVFf1kWWY3NxQMzVzYhZnQe2IIku5+bUjIMMCBXhV8
	 HBOOwDHC/Ieeg7rY8zD5OYzkiNVRgtOT1oI8mWWdv5j+3VE7/UF8lDjNVlE3QGQVhZIi3
	 lLA0t60aPQHNi3/ekVPcG29ANKA9wQfhxkhPCcDBNqaDm0ZTTM83SxNAeG8y8mG1QxE4t
	 pR3voLAN6oV7wM8CW1PvxEu+A0heHG4V9ZW90oj5P7nX2KVl2tt7r3hD+v+p4VfwDWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079574;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Nk0cVDetXPUhKIO0rPLclZ9O8UUxwPK+xV5TVKcon7A=;
	b=motZoPWZVzzKL5mztiydN4zhTL8vqLaPkv1UfwqwlqoKdbhuEfbd3+wh9RqoKOZb/Tg6
	 JmbFuvg+9CqZU/7VcJks66nruMieclcPfxG61akN8Lgitpu7qSrxHG2y/wTd05YFnE4ub
	 4Ik9tCEYas3xUL20o4bwHK2y/5l2ZGmmsQb11agx5fqn7RUnx9oVL7t9NmZMapxPMENxr
	 9Bl7xcA20NbpUXwWDUrq6OW2d6CenMV/yIGnzvt2P7GwUgmfDbk88WzcNxIOwPnVjxgSQ
	 WBzIIWJl0KFpbn7my8WBPko51OAOuVBZovoza+aNCG5Wl4x+KDtASgSehFyjM5uPiBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xb5OYmrc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB2A606A31A
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 02:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xb5OYmrc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACA911F000D9;
	Thu, 24 Dec 2026 02:32:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798079573;
	bh=Nk0cVDetXPUhKIO0rPLclZ9O8UUxwPK+xV5TVKcon7A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xb5OYmrcBSdEGXdnDL7JaoC8D28bDpExeV6iSfc01ZrfaOIe03fr+T+XIzetrFnw+
	 wvqLxDkQEiMuPqcek/rKKqwI9EWAcsNFQaqNBifNDWp3I/KZKgWpndewvOPCfmvlic
	 4xKcW+aGwkpDHUS+j7Ky+owcV0DaGIgP/dS/yBLNn9FalHMRa3NzioidpOfE01TJ71
	 9nkn/SRAdK68I6qlgk8cDI8eWZTYP2QUXJNPZymdRPFqzIMZWXCBnaF1p+4iHMvxyP
	 5xklmu98kwG/diip1UVp7Nrl9f77DHSvR/fOCCHMhM9l+xU6zv+eclMD9zjNFFwsT2
	 IHbZjPk6GVamA==
Message-ID: <sashiko-outbox-286764@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Input: drv260x - supply missing Yoga Book actuator
 properties at probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261224022339.1755098-1-mauriziocasciano7@gmail.com>
References: <20261224022339.1755098-1-mauriziocasciano7@gmail.com>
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
Date: Thu, 24 Dec 2026 02:32:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] Input: drv260x: premature put_device() on GPIO provider
  before fwnode lookup
- [Low] Input: drv260x: hardcoding Yoga Book DMI and GPIO quirks in
  generic driver
--

commit 16b55d1771b71c8d9b269c3956da68145e252def
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

Input: drv260x - supply missing Yoga Book actuator properties at probe

This patch adds ACPI and DMI matching for Lenovo Yoga Book YB1-X91F/L in
the drv260x driver to construct a temporary software node with the missing
mode, library-sel, and enable-gpios properties during probe.

> diff --git a/drivers/input/misc/drv260x.c b/drivers/input/misc/drv260x.c
> index 49dc84245e955..06b3d09fa87c5 100644
> --- a/drivers/input/misc/drv260x.c
> +++ b/drivers/input/misc/drv260x.c

[ ... ]

> @@ -441,9 +444,60 @@ static void drv260x_power_off(void *data)
>  	regulator_disable(haptics->regulator);
>  }
> =20
> +#ifdef CONFIG_ACPI
> +static struct fwnode_handle *drv260x_create_node(struct fwnode_handle *g=
pio, unsigned int pin)
> +{
> +	const struct property_entry props[] =3D {
> +		PROPERTY_ENTRY_U32("mode", DRV260X_LRA_MODE),
> +		PROPERTY_ENTRY_U32("library-sel", DRV260X_LIB_EMPTY),
> +		PROPERTY_ENTRY_GPIO("enable-gpios", gpio, pin, GPIO_ACTIVE_HIGH),
> +		{ }
> +	};
> +
> +	return fwnode_create_software_node(props, NULL);
> +}
> +
> +/* ACPI enumerates the two actuators but omits their configuration. */
> +static struct fwnode_handle *drv260x_yoga_book_node(struct device *dev)
> +{
> +	struct device *provider __free(put_device) =3D NULL;
> +	struct fwnode_handle *gpio;
> +	unsigned int pin;
> +
> +	if (!ACPI_COMPANION(dev) ||
> +	    (!dmi_match(DMI_PRODUCT_NAME, "Lenovo YB1-X91L") &&
> +	     !dmi_match(DMI_PRODUCT_NAME, "Lenovo YB1-X91F")))
> +		return NULL;
> +
> +	if (!strcmp(dev_name(dev), "i2c-DRV2604:00")) {
> +		provider =3D acpi_bus_find_device_by_name("INT33FF:00");
> +		pin =3D 79;
> +	} else if (!strcmp(dev_name(dev), "i2c-DRV2604:01")) {
> +		provider =3D acpi_bus_find_device_by_name("INT33FF:01");
> +		pin =3D 47;
> +	} else {
> +		return NULL;
> +	}

[Severity: Low]
Does this Yoga Book DMI matching, Cherryview ACPI GPIO controller lookup,
and pin mapping belong in platform/x86 board code rather than the generic
drv260x driver?

Hardcoding x86 tablet quirks here couples a cross-architecture peripheral
driver to board-specific firmware omissions and splits property and GPIO
lookups in drv260x_probe() between dev and the temporary node.  To avoid
modifying a live client or reprobing, drivers/platform/x86/touchscreen_dmi.c
shows how an i2c_bus_type BUS_NOTIFY_ADD_DEVICE notifier can attach a
managed software node before probe.

> +
> +	if (!provider)
> +		return ERR_PTR(-ENODEV);
> +
> +	gpio =3D acpi_fwnode_handle(to_acpi_device(provider));
> +
> +	return drv260x_create_node(gpio, pin);
> +}

[Severity: Medium]
Can dropping the provider device reference on return from
drv260x_yoga_book_node() cause a use-after-free in drv260x_probe()?

fwnode_create_software_node() copies the PROPERTY_ENTRY_GPIO() payload with
memcpy() without taking a reference on gpio or provider, and
acpi_device_fwnode_ops implements neither .get nor .put.  Once
__free(put_device) runs on return, nothing pins the underlying
struct acpi_device across the sleeping regulator calls before
devm_fwnode_gpiod_get() resolves the reference:

CPU0                              CPU1
drv260x_probe()
  drv260x_yoga_book_node()
    provider =3D acpi_bus_find_device_by_name(...)
    return drv260x_create_node(gpio, pin)
    put_device(provider)
                                  acpi_scan_drop_device()
                                    ...
                                      acpi_device_release()
                                        kfree(acpi_dev)
  devm_fwnode_gpiod_get(dev, node, ...)
    ...
      fwnode_handle_get(refnode)  <-- use-after-free

Retaining the provider device reference in drv260x_probe() until after
devm_fwnode_gpiod_get() completes would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224022339.1755=
098-1-mauriziocasciano7@gmail.com?part=3D1
