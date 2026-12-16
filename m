Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441176;
	b=CF0rdjSvhfUDa0OcZcT8nXYrMFd24LZiDgyuRT6BCNkVg8o8CHF57HmM87RekwEv9kea
	 X6JqdybeOZL+u27O2AljB4000YONDuz+hx6T3ijyyGFDw16t2Im9C1SstrytKS2JXQgNl
	 4EUiSCJAMf5X1wRjhzkyFTDze9m8iuLGYvtvbSHuME649haWEmZcgE2ZSgfV5mS3w23qp
	 eE40zTzv2gXWDScH/+g1MhjPukob18iQlzm87iT3pMayyZgn5qjAbL9PeFqc0mUQg6X7R
	 hjyLhV/gkCzQYbZgmLmU1HdA4nd2mKGVfHYqqmhN3PizoloeCXgDt3jRIiiSWtWC0IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441176;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WvrQj7ljAQVIsmkysNU07GfCLLZY4q2+fDlGyeVG7ss=;
	b=r0bePTh3TDzRUY58EkSTHjZwTq/Z30kZ6d9HW74IWVc9D5WutbQUpoE8X5/EwNPH71T0
	 gTf9YlzB9efMEamK2m6LB+Zasg7OL2FzIBDcSV5R2li4Gmj3v87sa+XDAPEuQRha8e5Bx
	 /ShXup1pdxEaefDM+TCmNQ9uySxBfBMAtRRbQEsSJ0FtXwownGfs9kkRwSsrZIBSxDQPX
	 47G7qdevUGONSvhltf4fh+ahhzqlQ5q21QbLQaBzAvpkWvm/YK7fnLXtdglcUc/cSY7hA
	 upPEW0ekIOQkz9Xc4UoLS4K44Wfc+PniS+h965deeRv6K3m24ubjmKNHlf5U7y5dHsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFjduhWu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA598606A331;
	Wed, 16 Dec 2026 17:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFjduhWu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E8C51F01562;
	Wed, 16 Dec 2026 17:12:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797441175;
	bh=WvrQj7ljAQVIsmkysNU07GfCLLZY4q2+fDlGyeVG7ss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FFjduhWubf3wz2E9MaMuUD/uRbRBPVB3nLkFnCzcbUs/2xj+YE+//txEsGFqGgq46
	 zG9Thm9DqwiEKoSAJP/qyR9kJrVglU3ZBZj0pvnAauBpe3qAAroxsf0vX/Lh879ube
	 E4g9N+lettnKh3bgYhaQMfyv1V5nXuJi4U38lq+5f+xR2sPIIxGSk7Qfr7ktVstD+o
	 tYWwIIADjrh6/coYZQZFR1+6vYooRJ7bdJLTeFJGvby4nDAxZvYMimaIbvqsYdNQ08
	 MDCW37QZvGp8/lW9jHbb9BgOiuJcDAJTx2azUnARhnWK3F4TN6xFM0RQerB8Y1OJ0C
	 lbCRh3xqIyPnA==
Message-ID: <sashiko-outbox-273578@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/19] USB: Pin modules for unregistered interface
 claims
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Romanovsky" <leon@kernel.org>
Cc: linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261216-usb-fixes-v2-10-a9e33604eecc@nvidia.com>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
 <20261216-usb-fixes-v2-10-a9e33604eecc@nvidia.com>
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
Date: Wed, 16 Dec 2026 17:12:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: core: claim_owner pin UAFs on module init failure and
  misses deregister
--

commit 9bff5b3d954206408c625f2e5666d759ec85e3c0
Author: Leon Romanovsky <leon@kernel.org>

USB: Pin modules for unregistered interface claims

This commit pins the claiming driver's module in usb_driver_claim_interface=
()
when claiming an unregistered interface, storing the reference in
struct usb_interface->claim_owner and releasing it when the claim is unbound
or when usb_set_configuration() registers the interface.

> diff --git a/drivers/usb/core/driver.c b/drivers/usb/core/driver.c
> index a50403820285a..a03ea60edc501 100644
> --- a/drivers/usb/core/driver.c
> +++ b/drivers/usb/core/driver.c

[ ... ]

> @@ -567,6 +574,14 @@ int usb_driver_claim_interface(struct usb_driver *dr=
iver,
>  		goto unlock;
>  	}
> =20
> +	if (!device_is_registered(dev)) {
> +		if (!try_module_get(driver->driver.owner)) {
> +			retval =3D -ENODEV;
> +			goto unlock;
> +		}
> +		iface->claim_owner =3D driver->driver.owner;
> +	}
> +
>  	dev->driver =3D &driver->driver;
>  	usb_set_intfdata(iface, data);
>  	iface->needs_binding =3D 0;

[Severity: Medium]
Can relying on try_module_get(driver->driver.owner) still leave dangling
dev->driver and claim_owner pointers after a driver registration failure?

While mod->init() is running, mod->state is MODULE_STATE_COMING, so
try_module_get() succeeds.  In usb_register_driver(), driver_register()
exposes the driver on usb_bus_type before usb_create_newid_files() runs.

If a concurrent usb_set_configuration() probes interface 0 and its probe
fails after claiming unregistered sibling interface 1 without releasing it
(for example uea_bind() in drivers/usb/atm/ueagle-atm.c failing kzalloc_obj=
()
after claim_interface()), interface 0 never joins drv->p->klist_devices.  A
subsequent error in usb_create_newid_files() then unregisters the driver and
do_init_module() frees the module without waiting for mod->refcnt to reach
zero:

CPU0                              CPU1
do_init_module()
  usb_register_driver()
    driver_register()
                                  usb_set_configuration()
                                    device_add(&intf0->dev)
                                      uea_bind()
                                        usb_driver_claim_interface(...)
                                          try_module_get()
                                          intf1->dev.driver =3D &drv
                                        kzalloc_obj() -> -ENOMEM
    usb_create_newid_files() -> err
    driver_unregister()
      driver_detach() (empty)
      kobject_put(&drv->p->kobj)
  free_module(mod)
                                    device_add(&intf1->dev)
                                      driver_sysfs_add()
                                        <-- use-after-free on drv->p
                                    module_put(claim_owner)
                                      <-- use-after-free on mod

When usb_set_configuration() advances to interface 1, device_add() ->
device_bind_driver() -> driver_sysfs_add() dereferences the freed
dev->driver->p->kobj, and module_put(claim_owner) performs a use-after-free
write on the freed struct module.

Separately, for built-in drivers (where driver->driver.owner is NULL) or
builds without CONFIG_MODULE_UNLOAD, try_module_get() is a no-op, so a
driver_unregister() rollback still frees drv->p while intf1->dev.driver
remains set.

Tracking or synchronizing unpublished claims directly against
usb_deregister() / driver_unregister() in USB core would avoid relying on
module refcounting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-usb-fixes-=
v2-0-a9e33604eecc@nvidia.com?part=3D10
