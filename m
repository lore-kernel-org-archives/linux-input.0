Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659279;
	b=cIXvOWEG4ivI8BQOVsHCL+rK8hc354/lw2qOdFo4fOqTGQrUwy3sW2FHzomjIVxIrviL
	 LtDosXNDFlVANKih3zlNbdY/461G5ihn40skrBnm8Io2qja0lKof9c6xPNz/sOFAvcbFQ
	 ouzNdpm0JC68Rkgp5YT9fNsdQ9Qr5wp6qTekoI3VHUaVCWUwXZ5YFkwC862+1xHxJMoXH
	 GrhgKYLeOe0OY9061LRz/k92TqFt4D/yErNLNBrsGKJ2JZt1n8QW2RtBnhgkN2TLAws+Y
	 X2tycbRySYgXxbrxH1pFsJPe0CPV2D8d1Pq/2b4xPi8JYSuP3LBPnW4qp2rCBJ8I+2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659279;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=thh9qgvsi/z/IgmvqVnrkfdZf8GPQjlE2MBEZ4zEcc4=;
	b=TwnwFQPh4xU2V9Wosgf28Bfn94l5apPUIKMGw08z9B1E+Q0K6hX2lYwDG7IrXaftDAAw
	 apUBUl/ePxTFV51a6WJW+ov3L86F7bzUvjlLsElXt0rpQF+EH/RqrEf8iJRSnuJE0sCTC
	 ULuvIexFC6fnYnpeoquAFSDQzTqSM0SoCTazVKeWcCHpTkyzPiL6AFzJ0skiJoaeyR0pH
	 Axy+Muho++RJFVSOMfl5tIx+iecZAObhBdqrC1QqiQGOUat/hNZYKqdP5TPkWaZH8Cx5x
	 Uw1HDcPCh3crx7DMM2ZO34cYqfUohevZKJcc/NRTjfLYfBzQCCzWuRSSt0nZL3c2pMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GhJzETWi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0803606A31F;
	Wed, 30 Dec 2026 19:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GhJzETWi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F1201F000DA;
	Wed, 30 Dec 2026 19:34:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659278;
	bh=thh9qgvsi/z/IgmvqVnrkfdZf8GPQjlE2MBEZ4zEcc4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GhJzETWiHajCyFrxoBhPmtgfPqCP9v1s0Px7Nz1ixL1ftLp9v+BLsjl37HxpK1R/s
	 rfACikPKK6zXWafQ0XKZkBjMrJIAO+8RHJ7cPs6UlBDNUWcEcCC+CkRD53caYIdPPK
	 wgz39/pBlWj776TwgQJnCE5TKe6GOJj/+VGXR/eR8om3VMUnkHuhnx6FQ2We3OraMB
	 ad8vxm0ttm9I24vquPtFGy9c4xxCOl58LzVgL68RHyzWaz1oHBv8huNIKDDkfOMu4u
	 Jw4ypHWj9LrM9M+OWUCGyhF8sYwudH+Yk7vr14h/lJxUKse2jsmBEvMdPG/WWDIKKI
	 ofWP3xJeiK4Uw==
Message-ID: <sashiko-outbox-293250@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] hwmon: (acer-aspire14-ec) Add platform profile
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ethan Jimmy" <duhxu0@gmail.com>
Cc: linux-hwmon@vger.kernel.org, linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261230192459.252105-1-duhxu0@gmail.com>
References: <20261230192459.252105-1-duhxu0@gmail.com>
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
Date: Wed, 30 Dec 2026 19:34:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hwmon: acer-aspire14-ec: NULL deref if probed with
  acpi_disabled
--

commit 3ec8643c2ead13bfa5f3d379d5da5b2ee68ca838
Author: Ethan Jimmy <duhxu0@gmail.com>

hwmon: (acer-aspire14-ec) Add platform profile support

This commit adds ACPI platform profile support to the Acer Aspire 14 AI EC
driver, mapping quiet, balanced, and performance profiles to the EC's silen=
t,
normal, and performance modes.  It also moves the HID feature report exchan=
ge
into a shared helper serialized with the hwmon lock.

> diff --git a/drivers/hwmon/acer-aspire14-ec.c b/drivers/hwmon/acer-aspire=
14-ec.c
> index 58a60f1c6d4d9..9141b772532b1 100644
> --- a/drivers/hwmon/acer-aspire14-ec.c
> +++ b/drivers/hwmon/acer-aspire14-ec.c

[ ... ]

> @@ -187,15 +302,28 @@ static int acer_aspire14_probe(struct hid_device *h=
dev,
>  	else
>  		hid_dbg(hdev, "initial fan speed %ld RPM\n", rpm);
> =20
> -	hwmon_dev =3D
> +	data->hwmon_dev =3D
>  		hwmon_device_register_with_info(&hdev->dev, "aspire14_ec", data,
>  						&acer_aspire14_chip_info, NULL);
> -	if (IS_ERR(hwmon_dev)) {
> -		ret =3D PTR_ERR(hwmon_dev);
> -		hid_warn(hdev, "failed to register hwmon: %pe\n", hwmon_dev);
> +	if (IS_ERR(data->hwmon_dev)) {
> +		ret =3D PTR_ERR(data->hwmon_dev);
> +		hid_warn(hdev, "failed to register hwmon: %pe\n",
> +			 data->hwmon_dev);
> +		goto stop;
> +	}
> +
> +#if IS_ENABLED(CONFIG_ACPI_PLATFORM_PROFILE)
> +	data->ppdev =3D platform_profile_register(&hdev->dev, "acer-aspire14-ec=
",
> +						data,
> +						&acer_aspire14_profile_ops);
> +	if (IS_ERR(data->ppdev)) {
> +		ret =3D PTR_ERR(data->ppdev);
> +		hid_warn(hdev, "failed to register platform profile: %pe\n",
> +			 data->ppdev);
> +		hwmon_device_unregister(data->hwmon_dev);
>  		goto stop;
>  	}
> -	data->hwmon_dev =3D hwmon_dev;
> +#endif

[Severity: Medium]
Can this trigger a NULL pointer dereference on acpi_kobj if the kernel is
built with CONFIG_ACPI_PLATFORM_PROFILE=3Dy and booted with acpi=3Doff?

Unlike ACPI or WMI drivers, acer_aspire14_init() only checks DMI, which sti=
ll
matches with acpi=3Doff.  When acpi_disabled is set, acpi_init() leaves
acpi_kobj as NULL and platform_profile_init() returns -EOPNOTSUPP without
registering platform_profile_class.

If a matching HID device probes (for example via i2c-hid-of),
platform_profile_register() still reaches sysfs_notify(acpi_kobj, NULL,
"platform_profile"), which immediately dereferences kobj->sd.

Checking !acpi_disabled before calling platform_profile_register() would
leave data->ppdev NULL, which platform_profile_remove() already ignores,
while keeping the keyboard and fan sensor working.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230192459.2521=
05-1-duhxu0@gmail.com?part=3D1
