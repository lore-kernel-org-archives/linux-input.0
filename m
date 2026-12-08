Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749269;
	b=nO+A3o3B2wOpmdg/NXmpgs2rR7ZgfVh3a7Mrp7gg3UMM9+quHtK0LFigQuuJVYffNPKX
	 0NjGbHh7dNVyFbyohYNQoyGo2WIJeSJUEnzJuEmA7o//1+ihtdWyFGrHeJS/RJKlKnMit
	 rLw6bMjScYcVxITBf9LWzWneg4D1DHKNur81OPYek0E5sHMfFoLq+Tk+UIr5kXIeR6rr9
	 UKmMcPfYG0hvqXpkTUOCLmEypxRvI24tNxEtP4qdMVcdwe/4LJLhoLqV1Kxhjwps8gs5o
	 R52K43Y+/qwKGjFt9fDxFnggDmDLNUUGZczyErO5YR8fZIBol7eAm8hUkZXA0/OdnZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749269;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V735t1eGDuCr9DAg2PXk6+jLF17nnHM30tfSfBGJdh8=;
	b=YL2csaCiY4UqzDiKa6Smw1aywif1t0+eobX590tjHrcnpPcM/kjV5+vhsConpaOOZcLY
	 RENkhXpnqob6bqstb3DV8s2R28uZLIcHjwgHBgugDPIPGwr3NW0Ue+6/sWibQPb/RZs/N
	 1ga+F+pryIQ3uqOBRrKjOjycimy9i2kIZ0hSnxzo51Yy9x2h/AcoOGtetuXLA/czeppOp
	 Ut1KAHvZD9r4pms0KKW+/kkx0mZ12WhooeSH1tqHtEfQX0ff4ZV02wjtb87j6Vye04e9B
	 kqv3zosK/6geg0vu2QnJquWgqAW55y3ANJgWaWYk6E2i1klM+YgSUG5ZO0jglZRYz5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ykdv/nwH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB65606A33F;
	Tue,  8 Dec 2026 17:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ykdv/nwH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C15C51F00936;
	Tue,  8 Dec 2026 17:01:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749269;
	bh=V735t1eGDuCr9DAg2PXk6+jLF17nnHM30tfSfBGJdh8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ykdv/nwH2/lQcuNznYtChW2nFyDp5b1fyrEEoWNc6z4eSTGgCyuvu38GoBL0HyjPH
	 yBWxPIw9g5sF50N4iwcrwfEPHt0+UTMJ5/Drg5SIcDGMXNt7pW1r18vpq6fbZrHqvZ
	 00nAQdBpHsirN9N1uhI8wDez7kUwFPdzNiHBYVfJsnj0g+XfV9Q9hfn4c6womXGjvG
	 ZaTmRXh+OYE8kjeq2jaAOKsp+c839WeTefrpWLuoAVsO8KJfOst4wXt3532WgkYTYI
	 nivl7oexo9Qw9k74r+aWmNEhimmyhwcGKGF7vvupQpa0Mtl/92lohvl9vHkSeuDnwB
	 8dYtMNeXdWKLQ==
Message-ID: <sashiko-outbox-257125@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 16/19] driver core: Add a compatibility API for manual
 driver attachment
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Romanovsky" <leon@kernel.org>
Cc: linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261208-usb-fixes-v1-16-61674379a6f3@nvidia.com>
References: <20261208-usb-fixes-v1-0-61674379a6f3@nvidia.com>
 <20261208-usb-fixes-v1-16-61674379a6f3@nvidia.com>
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
Date: Tue, 08 Dec 2026 17:01:08 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] driver core: AB-BA deadlock with rtnl_lock in
  device_bind_driver()
- [Medium] driver core: dev->p UAF in device_release_driver_internal()
- [Medium] driver core: device_driver_attach_unrestricted() bypasses
  defer_all_probes
--

commit d75e72733c2e44ee0669db7e2d36249ef91bbfbe
Author: Leon Romanovsky <leon@kernel.org>

driver core: Add a compatibility API for manual driver attachment

This commit adds device_driver_attach_unrestricted() and a per-device
driver_lock mutex to serialize manual driver binding with normal probing,
removal, and deletion.

> diff --git a/drivers/base/dd.c b/drivers/base/dd.c
> index 52123251965de..6ac1486b9fbb5 100644
> --- a/drivers/base/dd.c
> +++ b/drivers/base/dd.c

[ ... ]

> @@ -545,16 +560,85 @@ int device_bind_driver(struct device *dev)
>  {
>  	int ret;
> =20
> -	ret =3D driver_sysfs_add(dev);
> -	if (!ret) {
> -		device_links_force_bind(dev);
> -		driver_bound(dev);
> +	mutex_lock(&dev->p->driver_lock);
> +	ret =3D __device_bind_driver(dev);
> +	mutex_unlock(&dev->p->driver_lock);
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(device_bind_driver);

[Severity: High]
Can locking dev->p->driver_lock here cause an ABBA deadlock with rtnl_lock?

CPU0                              CPU1
----                              ----
lock(rtnl_lock)
                                  lock(&dev->p->driver_lock)
lock(&dev->p->driver_lock)
                                  lock(rtnl_lock)

 *** DEADLOCK ***

CPU0: ndo_open() -> ... -> phy_attach_direct() -> device_bind_driver()
CPU1: __driver_attach() -> __device_driver_lock() -> phy_probe() ->
      phy_setup_ports() -> phy_sfp_probe() -> sfp_bus_add_upstream()

phy_attach_direct() calls device_bind_driver() while holding rtnl_lock(),
whereas normal PHY probing and removal hold dev->p->driver_lock across
phy_probe() and phy_remove(), which acquire rtnl_lock() via
sfp_bus_add_upstream() and sfp_bus_del_upstream().

Because device_private_init() sets lockdep_set_novalidate_class() on
driver_lock, lockdep will not warn about this inversion.  When hit, the
global rtnl_lock is permanently wedged.

[ ... ]

> +int device_driver_attach_unrestricted(const struct device_driver *drv,
> +				      struct device *dev)
> +{
> +	int ret;
> +
> +	if (!device_is_registered(dev))
> +		return -ENODEV;
> +	if (!mutex_trylock(&dev->p->driver_lock))
> +		return -EBUSY;
> +	if (dev->p->dead) {
> +		ret =3D -ENODEV;
> +		goto unlock;
>  	}
> +	if (!dev_ready_to_probe(dev)) {
> +		ret =3D -EAGAIN;
> +		goto unlock;
> +	}
> +	if (dev->driver) {
> +		ret =3D -EBUSY;
> +		goto unlock;
> +	}
> +
> +	device_set_driver(dev, drv);
> +	if (dev->bus->probe)
> +		ret =3D dev->bus->probe(dev);
>  	else
> -		bus_notify(dev, BUS_NOTIFY_DRIVER_NOT_BOUND);
> +		ret =3D drv->probe(dev);

[Severity: Medium]
Should device_driver_attach_unrestricted() check defer_all_probes before
probing?

During reboot or poweroff, device_shutdown() calls device_block_probing()
with userspace running, then releases device_lock(dev) without setting
dev->p->dead.  Because defer_all_probes is not checked here, a concurrent
sysfs drvctl write can probe and bind a driver onto a shut-down device.

With CONFIG_SUSPEND_FREEZER=3Dn, the same bypass lets dev->driver be set and
cleared concurrently with unlocked dev->driver && dev->driver->pm checks
in device_suspend_late() and other late/noirq PM callbacks, risking a NULL
pointer dereference.

Omitting probe_count accounting and wake_up_all(&probe_waitqueue) also
lets wait_for_device_probe() return while an attach is in flight.
Checking defer_all_probes (returning -EAGAIN) and updating probe_count
around the probe and bind section would close both gaps.

[ ... ]

> @@ -1374,6 +1462,9 @@ void device_release_driver_internal(struct device *=
dev,
>  				    const struct device_driver *drv,
>  				    struct device *parent)
>  {
> +	if (!dev->p)
> +		return;
> +
>  	__device_driver_lock(dev, parent);
> =20
>  	if (!drv || drv =3D=3D dev->driver)

[Severity: Medium]
Can this unlocked dev->p check race with device_add() error teardown and
cause a use-after-free or NULL pointer dereference?

CPU0                              CPU1
device_add()
  bus_add_device(dev)
                                  unbind_store()
                                    bus_find_device_by_name()
                                    device_release_driver_internal()
                                      if (!dev->p) /* non-NULL */
  dpm_sysfs_add(dev) fails
  device_set_driver(dev, NULL)
  bus_remove_device(dev)
  kfree(dev->p)
  dev->p =3D NULL
                                      __device_driver_lock(dev, parent)
                                        mutex_lock(&dev->p->driver_lock)
                                          <-- use-after-free / NULL deref

Previously, __device_driver_lock() only took dev->mutex and
__device_release_driver() skipped dev->p when dev->driver was NULL.  Now
__device_driver_lock() and __device_driver_unlock() unconditionally access
dev->p->driver_lock, while device_add() frees dev->p without device_lock().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-usb-fixes-=
v1-0-61674379a6f3@nvidia.com?part=3D16
