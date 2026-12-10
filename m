Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927787;
	b=LNPdEhrA67ueN8ekymKMoQS1EZzQRPFg3MF0MSgg1Ssjrukocp7KOAqHZg7gc4v34j5e
	 HJ/hmAgfsf7NuvEMHjJCaJ1FrXZcFT1nhis5fC+jdS6oLsia3x2M9HRY9raK9Dta9Y+f3
	 YJa5bUlBQa3Ts+00yFUZ9wqxdQLF3Qz4eO8QdLJmdQMutfB0zoBZSxcZu/+O0gIRAXH3Q
	 wu41SVjqzZrwFa98xIkcjxnym9V25suWvvG5MpgPgQExbG4WnBZOy046brXUKQvae/Z1B
	 mOhB8w0P88fCINoCS1TwvsR7I1K7yAwrYe9soL4Po+c8Flu5ttrp/B8MR+hcuz/P1mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927787;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Lwwf+Z5cbt6ti+xsCUAsY70MmlD9JBcDXqha7+t7uQM=;
	b=QNja+XG8XwJwCmdiVkGf6R55yDYOBQoZGQQn+VJCa/vg+mkDXPms1AMOUQYaNEdsyVyr
	 Kx4zmTg1iHLi7Y1EvmT/4wvxZWeJ63zbhxTXnUyEF9q2w6+Lz8saM5ZefAxIy3d6Rdq1p
	 MtTusj9Yx8sioWh/rTQWzAWsxExyWzkOaQB5NmZ5w1Ged+q+NcCLVQJsEIerr4NEVkIvV
	 XHgkK5u6M9lnvRruo3xQzG0Zu9XdFYlQeA4hJXE5yikLfxkpkXW86C/WDCojTjI4DEAYu
	 OfFgvW3pOTT3sX/YGMnKqOMjYLNOugSTc/clD7RlNRNMxPdnQebpZ44/1dzPRvPx3wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWMwbpkN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC048606A31A
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWMwbpkN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACC2B1F0092B;
	Thu, 10 Dec 2026 18:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927786;
	bh=Lwwf+Z5cbt6ti+xsCUAsY70MmlD9JBcDXqha7+t7uQM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hWMwbpkNSD18gXl/69Mpixw+0o3zp+dXXxHUI6RGcNqBmnUN43gAvt76B4MxA4weY
	 oZMf95aOwanx33wiA7vOQ5fb5cMgZo0utmVDm8X3N9fsOogdapwJJsCTITZ4g+PmaB
	 rcYqzsCo1Esy2SFn8nU8mGBA75jz7dlYD4nJV8BPlHLoSEoaSQ0MPwUMbmoc20mHPU
	 FQ5KDwj6KywMKH24cPY81n94M7O2X/M2pxaP1JEbbCV2O26psVc/fkRuMIXvnQtX+v
	 Cb9JVksSLZto1Or7he/nM3lQrQIAiSi3wdF2+F3fiqqkzXNvjYIdK9xnTn/eeG3T5v
	 l4743k7OlRroQ==
Message-ID: <sashiko-outbox-261863@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 18/19] platform/x86: asus-armoury: pick the eGPU
 activation from the reported GPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261210175858.68422-19-denis.benato@linux.dev>
References: <20261210175858.68422-1-denis.benato@linux.dev>
 <20261210175858.68422-19-denis.benato@linux.dev>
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
Date: Thu, 10 Dec 2026 18:36:26 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] platform/x86: asus-armoury: egpu_enable ABI break and silent
  NVIDIA fallback
- [Medium] platform/x86: asus-armoury: hotplug TOCTOU race sends wrong
  eGPU vendor code
- [Medium] platform/x86: asus-armoury: HID probe race or version failure
  sends 0x0001
--

commit d16fee83bea51b8ff57bdd9787e33d3bc3d89e31
Author: Denis Benato <denis.benato@linux.dev>

platform/x86: asus-armoury: pick the eGPU activation from the reported GPU

This commit parses the external GPU PCI vendor ID from the XG Mobile
version query in hid-asus, exposes it through asus-wmi, and changes
asus-armoury's egpu_enable attribute from a four-value enum to a boolean
that derives the WMI activation code from that vendor.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index c282c4bd6aa72..f50b44ad5967b 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -5663,6 +5690,8 @@ static int asus_xgm_init(struct hid_device *hdev, s=
truct asus_drvdata *drvdata)
>  		hid_info(hdev, "XG Mobile: firmware %s, generation %s\n",
>  			 info->firmware_version, info->generation);
> =20
> +	asus_wmi_egpu_set_vendor(info->pci_id[ASUS_XGM_PCI_VENDOR]);

[Severity: Medium]
Can a missed transfer in asus_xgm_get_version() leave the station stuck
with vendor 0 and cause egpu_enable to send the wrong activation code?

asus_xgm_get_identity() right above this retries three times with
ssleep(1) because XG Mobile stations can miss probe-time HID transfers,
but asus_xgm_get_version() runs only once.  If that query fails,
asus_xgm_init() logs a warning, publishes 0 to asus-wmi, and still
succeeds probe with no recovery path.

On an AMD or Intel station, a later write of 1 to egpu_enable then
silently sends 0x0001 (NVIDIA), and with values 2 and 3 removed userspace
cannot override it without rebinding or replugging.  Retrying
asus_xgm_get_version() like asus_xgm_get_identity() would avoid failing
silently on a transient transfer error.

> diff --git a/drivers/platform/asus/asus-armoury.c b/drivers/platform/asus=
/asus-armoury.c
> index a9926c94eea41..544426f2f4d59 100644
> --- a/drivers/platform/asus/asus-armoury.c
> +++ b/drivers/platform/asus/asus-armoury.c

[ ... ]

> @@ -565,13 +567,28 @@ static bool dgpu_disable_group_visible(struct kobje=
ct *kobj)
>  ASUS_WMI_SHOW_INT(dgpu_disable_current_value, asus_armoury.dgpu_disable_=
dev_id);
>  ASUS_ATTR_GROUP_BOOL(dgpu_disable, "dgpu_disable", "Disable the dGPU");
> =20
> -/* Values map for eGPU activation requests. */
> -static u32 egpu_status_map[] =3D {
> -	[0] =3D 0x00000000U,
> -	[1] =3D 0x00000001U,
> -	[2] =3D 0x00000101U,
> -	[3] =3D 0x00000201U,
> -};
> +/*
> + * egpu_default_enable_value() - Activation value for the connected stat=
ion
> + *
> + * The eGPU switch activation value selects the vendor of the external
> + * GPU: 0x0001 activates NVIDIA, 0x0101 AMD and 0x0201 Intel. Pick the
> + * value matching the GPU vendor reported for the connected station,
> + * and fall back to NVIDIA when no vendor has been reported. The caller
> + * holds egpu_mutex. asus_wmi_egpu_vendor() takes egpu_vendor_lock.
> + *
> + * Return: the activation value for the reported GPU vendor
> + */
> +static u32 egpu_default_enable_value(void)
> +{
> +	switch (asus_wmi_egpu_vendor()) {
> +	case PCI_VENDOR_ID_ATI:
> +		return 0x0101;
> +	case PCI_VENDOR_ID_INTEL:
> +		return 0x0201;
> +	default:
> +		return 0x0001;
> +	}
> +}
> =20
>  /*
>   * armoury_pci_rescan() - Performs a PCI rescan
> @@ -605,11 +622,17 @@ static ssize_t egpu_enable_current_value_store(stru=
ct kobject *kobj, struct kobj
>  	if (err)
>  		return err;
> =20
> -	if (requested >=3D ARRAY_SIZE(egpu_status_map))
> +	if (requested > 1)
>  		return -EINVAL;
> -	enable =3D egpu_status_map[requested];

[Severity: High]
Does rejecting values 2 and 3 here break the existing egpu_enable sysfs
ABI?

Since commit f99eb098090e ("platform/x86: asus-armoury: move existing
tunings to asus-armoury module"), egpu_enable has exposed possible_values
0;1;2;3 and accepted 2 (AMD, 0x0101) and 3 (Intel, 0x0201).  Switching
the attribute to ASUS_ATTR_GROUP_BOOL() and returning -EINVAL for
requested > 1 breaks userspace that writes 2 or 3, and removes the only
manual fallback when hid-asus cannot report the vendor.

Because CONFIG_ASUS_ARMOURY does not depend on or imply CONFIG_HID_ASUS,
any build without hid-asus (or a station outside the two USB product IDs
and GC31/GC32/GC33 model allowlist in hid-asus) leaves
asus_wmi_egpu_vendor() returning 0.  egpu_default_enable_value() then
silently falls back to 0x0001 (NVIDIA) and sends the wrong activation
code to an AMD or Intel station.

> =20
>  	scoped_guard(mutex, &asus_armoury.egpu_mutex) {
> +		/*
> +		 * 0 deactivates the eGPU. 1 activates it with the value for
> +		 * the GPU reported for the connected station. Read that
> +		 * vendor in this section.
> +		 */
> +		enable =3D requested ? egpu_default_enable_value() : 0;
> +
>  		/* Ensure the eGPU is connected before attempting to activate it. */
>  		if (enable) {
>  			err =3D armoury_get_devstate(NULL, &result, ASUS_WMI_DEVID_EGPU_CONNE=
CTED);

[Severity: Medium]
Can a race with asynchronous HID probing cause
egpu_enable_current_value_store() to send the wrong activation code?

asus_wmi_egpu_vendor() releases egpu_vendor_lock immediately after
copying egpu_gpu_vendor, and asus_wmi_egpu_set_vendor() does not take
egpu_mutex.  When an AMD or Intel station is attached or present at boot,
the EC can report ASUS_WMI_DEVID_EGPU_CONNECTED as 1 before USB
enumeration and asus_xgm_init() (which may sleep up to two seconds across
identity retries) publish the vendor ID:

CPU0 (sysfs write 1)              CPU1 (USB HID probe)
egpu_enable_current_value_store()
  lock(&egpu_mutex)
  egpu_default_enable_value()
    asus_wmi_egpu_vendor() -> 0   asus_xgm_init()
    enable =3D 0x0001                 asus_xgm_get_identity() (ssleep)
  armoury_get_devstate(CONNECTED)   asus_xgm_get_version()
    -> 1 (EC sees connector)        asus_wmi_egpu_set_vendor(ATI)
  armoury_set_devstate(0x0001)  <-- wrong vendor code sent

If userspace writes 1 to egpu_enable during that window,
egpu_default_enable_value() observes 0 and sends 0x0001 (NVIDIA) to
firmware for an AMD or Intel station.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175858.6842=
2-1-denis.benato@linux.dev?part=3D18
