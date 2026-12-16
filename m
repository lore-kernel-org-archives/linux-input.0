Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441821;
	b=f+cnz7HHXiKoqmwXTJPktVXoZwV9gzmjJCECLl2ZlbOLR212ee9bf12mrFw6fdu/68r4
	 i8njykD2eQBMZWZTsVjdBkzeqGfIa+K0toDHk0JkDijaFwDbyigicu2shUVfkXdP6iRQO
	 x9y9+yAkfPkloQgQgXPMkfJ0y+pOleB/XcK5lvxlGvEqt9urXMyP9GD/Ur2V9PncewLGu
	 CIQVJs4lmryoj7ECAMfxxi82pjSYWuDLMJRguGYeBbfV/9/AOjawJEq9vBxoQSgRvRa5J
	 1rWQ+R/GdlEGJIwwttulheOaz5IyyMihOneWuFsKerq54onpcpr3znOtw8/mDb36h+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441821;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pFS0zHhCt813t80d3k8BxFfb0F/yefzzzDWo3KJSuL4=;
	b=sTE73elGZgFvKpvgSY1i2FmLULacoTGIV6fXfXVUu0X+GObpX2gLFbKbvX2mTZ3GXPZA
	 5A5d6MoTRwQGZnb0IEFLahy9ddEU/wjIKvij4keHUyvfmtfP4sQoiIkjxzmsSj8zQb5Zx
	 nIZIGDF1LRqqS0JSbSn2edoIKJ+4ggQSrZsscnk1xM1xwBJb/Hx1SnkaBlR/aAqmKHYhn
	 3nckNnJAZFkulkT+XwgMU/Gf3jJBDgytk46wGRolpjkKgaPUFYVtlsXCsGvBz6a7A6SID
	 PVS14sxtjR3ic5Xf0ZtGI74yaRE2odxCVDvG7Jhx9yXhOp7uGzFY0Dq1ci/6FYg22Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeDPSlxM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7543F606A320;
	Wed, 16 Dec 2026 17:23:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeDPSlxM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F9E41F01565;
	Wed, 16 Dec 2026 17:23:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797441821;
	bh=pFS0zHhCt813t80d3k8BxFfb0F/yefzzzDWo3KJSuL4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WeDPSlxMaHZNdF2WWIrTYTEErlsuln4V/ONk7SY6ZoFjeObPfqTKGBWDfemTy6cyZ
	 mZqdL5g6BPaotxd/Sbi3WZOnVA5v4WacVyzNzbfS/uLcUM0/JHubSfkSzN6gu/WfSS
	 x0tx7j2yQEiPhKCsAeKkFJuH1mcE9ubJO6oe6CSIBhfOs4wXKAxC8nxn3cGFXqZheT
	 fc1tGC4Ldqxjb0/NXAzEbWt8iwbp93CpDALHpJ5E6itqEracGTLK8vhTwWEobfQtsG
	 0jhC/fzy8jpFzV5fm404XmNoh3mOgfVX2JUoja/VZlhPqgYTLx671t2fWGvSm6w1W8
	 uXSPz2dXMz2EQ==
Message-ID: <sashiko-outbox-273594@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 16/19] driver core: Add a compatibility API for
 manual driver attachment
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Romanovsky" <leon@kernel.org>
Cc: linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261216-usb-fixes-v2-16-a9e33604eecc@nvidia.com>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
 <20261216-usb-fixes-v2-16-a9e33604eecc@nvidia.com>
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
Date: Wed, 16 Dec 2026 17:23:40 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] driver core: AB-BA deadlock with rtnl_lock in
  device_bind_driver()
- [Medium] driver core: dev->p UAF and NULL deref in
  device_release_driver_internal()
- [Medium] driver core: device_driver_attach_unrestricted() bypasses
  defer_all_probes
- [Medium] driver core: dev->p UAF in
  device_driver_attach_unrestricted()
- [Medium] driver core: device_driver_attach_unrestricted() omits
  drv->dev_groups
--

commit f374faa75053b96d47258fe10edac4f932019971
Author: Leon Romanovsky <leon@kernel.org>

driver core: Add a compatibility API for manual driver attachment

This commit adds a per-device driver_lock mutex in struct device_private
to serialize driver binding, removal, and deletion, and introduces
device_driver_attach_unrestricted() for callers that cannot acquire the
device mutex under subsystem locks.  It also updates
waiting_for_supplier_show() to break sysfs active protection and check
device readiness before reading private state.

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
Can taking dev->p->driver_lock in device_bind_driver() cause an ABBA
deadlock with rtnl_lock?

CPU0                              CPU1
----                              ----
lock(rtnl_mutex)
                                  lock(&dev->p->driver_lock)
lock(&dev->p->driver_lock)
                                  lock(rtnl_mutex)

 *** DEADLOCK ***

CPU0: mvneta_mdio_probe() -> phylink_of_phy_connect() ->
      phy_attach_direct() -> device_bind_driver()
CPU1: __driver_attach() -> __device_driver_lock() ->
      driver_probe_device() -> phy_probe() -> phy_setup_ports() ->
      phy_sfp_add_upstream() -> sfp_bus_add_upstream()

phy_attach_direct() runs under rtnl_lock() and, when !d->driver, probes
genphy and calls device_bind_driver().  Concurrently, normal probing or
removal on a PHY with an SFP cage holds dev->p->driver_lock via
__device_driver_lock() and calls rtnl_lock() in sfp_bus_add_upstream() or
sfp_bus_del_upstream().

This permanently wedges rtnl_lock, and lockdep_set_novalidate_class() on
driver_lock in device_private_init() hides the inversion from lockdep.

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

[Severity: Medium]
Can device_driver_attach_unrestricted() hit a use-after-free or NULL
pointer dereference on dev->p if device_add() fails concurrently?

CPU0                              CPU1
device_add()
  kobject_add()
                                  device_driver_attach_unrestricted()
                                    device_is_registered(dev) /* true */
                                    mutex_trylock(&dev->p->driver_lock)
  dpm_sysfs_add() /* fails */
  kfree(dev->p)
                                    !dev_ready_to_probe(dev)
                                    mutex_unlock(&dev->p->driver_lock)
                                      <-- use-after-free

device_is_registered() becomes true at kobject_add(), before later
fallible steps in device_add() that unwind to name_error: and free dev->p
without taking driver_lock.  Checking dev_ready_to_probe(dev) before
dereferencing dev->p avoids touching dev->p while device_add() can still
free it.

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
> +	if (ret)
> +		goto clear_driver;

[Severity: Medium]
Should device_driver_attach_unrestricted() check defer_all_probes and
account for probe_count?

Unlike really_probe() and driver_probe_device(), this path neither checks
defer_all_probes nor tracks probe_count, so wait_for_device_probe()
returns without draining an in-flight attach.  During device_shutdown(),
userspace is still running and device_lock(dev) is dropped after each
device is shut down without setting dev->p->dead, allowing a concurrent
drvctl write to probe and bind a driver onto an already shut-down serio
or gameport device.

Under CONFIG_SUSPEND_FREEZER=3Dn, a concurrent attach during the lockless
late or noirq PM phases can also race dev->driver assignment and
error-path clearing against the unlocked dev->driver && dev->driver->pm
check in device_suspend_late(), risking a NULL pointer dereference.

> +	ret =3D __device_bind_driver(dev);
> +	if (ret)
> +		goto bus_remove;
> +
> +	mutex_unlock(&dev->p->driver_lock);
> +	return 0;
> +
> +bus_remove:
> +	if (dev->bus->remove)
> +		dev->bus->remove(dev);
> +	else
> +		drv->remove(dev);
> +clear_driver:
> +	devres_release_all(dev);
> +	device_set_driver(dev, NULL);
> +	dev_set_drvdata(dev, NULL);

[Severity: Medium]
Does device_driver_attach_unrestricted() omit creating drv->dev_groups?

Unlike really_probe(), this path binds the driver without calling
device_add_groups(dev, drv->dev_groups) or creating dev_attr_state_synced,
even though device_remove() expects to remove them on unbind.  When a
serio driver such as atkbd or psmouse is attached via drvctl, its
per-device sysfs attributes are missing.

The clear_driver: path also omits drv->p_cb.post_unbind_rust() before
devres_release_all().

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
Can device_release_driver_internal() dereference a NULL or freed
dev->p->driver_lock when racing with a failing device_add()?

CPU0                              CPU1
device_add()                      unbind_store()
  bus_add_device()                  bus_find_device_by_name()
                                    device_release_driver_internal()
                                      if (!dev->p) /* non-NULL */
                                      __device_driver_lock()
                                        device_lock(parent) /* blocks */
  dpm_sysfs_add() /* fails */
  kfree(dev->p)
  dev->p =3D NULL
  device_unlock(parent)
                                        device_lock(dev)
                                        mutex_lock(&dev->p->driver_lock)
                                          <-- NULL pointer dereference

bus_add_device() exposes dev on the bus klist before later fallible steps
in device_add().  For a USB interface pre-claimed by
usb_driver_claim_interface(), unbind_store() can pass the unlocked
!dev->p check, block on device_lock(parent), and dereference dev->p after
device_add() frees and clears it; without parent locking, dev->p can be
freed while driver_lock is being locked, held, or unlocked, causing a
use-after-free.

Moving driver_lock into struct device alongside dev->mutex would give it
the same kobject-pinned lifetime and remove the need for the dev->p check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-usb-fixes-=
v2-0-a9e33604eecc@nvidia.com?part=3D16
