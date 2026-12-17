Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475405;
	b=w6VVj1uPyXaiTs92o3VLLYu6RLoSAtw7dzzeJSRTK3RU4bzTl+oMY1fBvy9SvycTz3at
	 6bMtEaLxqd0mld/N2e4Tnk563CMzGhdNr8xwp2z6nbMOUU/adVdvxgwHvk50rzIrCqYWt
	 d3IcxZ3ephVQjBUfP76zH3Wmv3TwUMoQtOsRja7Ddw28BhboPLoU1QHuPaKUtklJEeEvd
	 ZT9o1fu97q8tydBubVWkSYMaO64epJB8GmwZkKnP3Fx7lUAt68oqhDAsRabUm/F/j7iKb
	 dw7acqh7leRzbDyGXT6vmUhOz7D+nTtgpNUdXo2bBmIbRM4Hv6v3LHvyY4JMCEWZ1QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475405;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L38gZjjzEMuw5UMdyHJh5A6bmT+pB/DsQPKFP06gg24=;
	b=i4KU4B7yOjRfkACPn+9dqlj6TVesEySazyXwRtieE2VanTbbcPgngQ286CwJJMl698A7
	 ukTTWYUhZY5NQ4tw/jWQui4lxACmKy4bm9PM2dq8ftScE8y7RkGCYp51GpLOAqyZAWPc6
	 wZwcrmakaZODaEoMkAXDhW23lZAH+vpId/Ry6l6kDxB42XYRZNeQs3/lBh2d+jMEXiu7u
	 h1SCQAfTRObKiRVm3Zy1KsLJpFLiQoQ6Qrs6Yi2v5FKWwx6YBB7b6s72vG9olWDchWivc
	 fL5WZYcUDmYa0wIQAj9k71XpspFN8ZEv/sIA/fNGUS1dbyEQLMalzl7My/Wfehwzy0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8FIOgiA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECEF606A31D
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 02:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8FIOgiA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9125A1F00936;
	Thu, 17 Dec 2026 02:43:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797475404;
	bh=L38gZjjzEMuw5UMdyHJh5A6bmT+pB/DsQPKFP06gg24=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T8FIOgiATxgsXix6DnNPJ1xFaEjj3MOtys8SITphhbM2tm/f1WJygV/PdJut7csrX
	 7Ta5sYZrW4tt4aI6DpRYpt6FF2xNJSzxeAAhTqMzVFZ+XWl3weyjCYr7XUexYJlL58
	 kX0ILeKEf6GhBKba0GZyuyxRSJEkdEUCjjwjBPgQ/CrtRfMBtCw8RFKIrLOxjXyBLE
	 Rjr9ZB/goUjKnzkhN/huMI0WpYhx+5VlOHpmaRGPR3WWgNXxGQEh1zcYhO4kmPp16/
	 jPQIpP31QO8fiesbLMVPtl7/835iVzXrct6fGvR+I27Hdk+jd1yGObJFSsNuSJ7baN
	 pVInGt2BvVPDQ==
Message-ID: <sashiko-outbox-274375@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] HID: Intel-thc-hid: Defer probe until the wake GPIO
 is ready
Reply-To: sashiko-reviews@lists.linux.dev
To: "Even Xu" <even.xu@intel.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261217023610.1419268-3-even.xu@intel.com>
References: <20261217023610.1419268-1-even.xu@intel.com>
 <20261217023610.1419268-3-even.xu@intel.com>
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
Date: Thu, 17 Dec 2026 02:43:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] HID: intel-thc-hid: unbounded -EPROBE_DEFER blocks probe
  without GPIO driver
- [Low] HID: intel-thc-hid: missing Fixes trailers for Wake-on-Touch
  enablement commits
--

commit 1792d74393fb02b0717eeda84748ce61b78b6d7c
Author: Even Xu <even.xu@intel.com>

> HID: Intel-thc-hid: Defer probe until the wake GPIO is ready
>
> Handle -EPROBE_DEFER in QuickSPI and QuickI2C probe paths in case GPIO
> controller is not ready so the driver core can retry probing after the
> controller becomes ready.
>
> Signed-off-by: Even Xu <even.xu@intel.com>

[Severity: Low]
This fixes a probe-ordering bug in Wake-on-Touch initialization.  Should
it include:

  Fixes: 3fdfa1e1fae3 ("HID: Intel-thc-hid: Intel-quicki2c: Enable Wake-on-=
Touch feature")
  Fixes: 60c9fca90e33 ("HID: Intel-thc-hid: Intel-quickspi: Enable Wake-on-=
Touch feature")

> diff --git a/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c b/dr=
ivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
> index 04bff0f3cfacf..3b24bb47d9d31 100644
> --- a/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
> +++ b/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
> @@ -454,14 +454,16 @@ static struct quicki2c_device *quicki2c_dev_init(st=
ruct pci_dev *pdev, void __io
>  	if (ret)
>  		return ERR_PTR(ret);
> =20
> +	ret =3D thc_wot_config(qcdev->thc_hw, &quicki2c_gpios[0]);
> +	if (ret)
> +		return ERR_PTR(ret);

[Severity: Medium]
Can propagating -EPROBE_DEFER from thc_wot_config() here (and in
quickspi_dev_init()) permanently block the touch device from probing
when no wake GPIO controller driver is present?

CONFIG_INTEL_THC_HID does not depend on PINCTRL, so a kernel without the
platform Intel pinctrl driver can still probe a THC device whose ACPI
table exposes a GpioInt() resource.  With no matching GPIO device,
acpi_get_gpiod() unconditionally returns -EPROBE_DEFER.

thc_wot_config() returns that -EPROBE_DEFER without checking
driver_deferred_probe_check_state(), so even after initcalls finish or
deferred_probe_timeout expires the driver keeps deferring and normal
touch input over PCI interrupts never comes up.

Checking driver_deferred_probe_check_state(thc_dev->dev) in
thc_wot_config() and falling back to disabling Wake-on-Touch once no
GPIO provider will appear would avoid regressing those configurations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217023610.1419=
268-1-even.xu@intel.com?part=3D2
