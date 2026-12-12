Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797103413;
	b=5WUfVW0u+bTtDtz6xhO3N2UeAqquZXI7uFOmZdcZu3MibSA50g8q7vqPir1xiVa8MW99
	 4pPXxADwgICGsB4/tBL5fxG8w0GvHfpN7azpddlgYKGe1/1kLBZ9nKH3LuXxqsHrAgFbq
	 QAs145ZM0YZE8K4iI4HFZMlrD8cdi5MadRPyZMq4sVoLVfcAvjqRPTzrQJlgxnCvz8a91
	 yYs5KdYTcikM9xUdGB843Y9LLh88O1yhPpqM22MMHFwjpbcVglXmkyQAqls5JGXt+VcWw
	 ujM0UR+pI7g1K2d5n1sWql2wjZgNPL9nP9jO2UFN2Yf35o7ERDydth53JfUsQHX+tOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797103413;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S+lS+aAy1Ch6BZNdzPulvyNHfRa/SC1wDtGpenLVEps=;
	b=dbzRvUIywI9Rk5n2CH4oCadRnRlyEzB3J/WDeEZd2KFoS3oHOvq5lAHtzrfZufzudEA5
	 ao8BA8SLhrViesLMP1XybiGr9n6MRgA6Q4K2iOFgDoqqM62Dnc9KFl4SZ/G605cM81WuY
	 cjX90gsWiHPa/f7MRQbzhVKSty4kb+lwcqQJ4NWbkotpI8P9uJwnNXajwzffJm+bqIqKT
	 beHNuJQRYGDV6shnXOQYWuIGBMHaHmRLtRVTy3GhifK1lM3sBbwleBajQ0rFKKeo2N00v
	 0SYoco1HfW5MuEGgZ9y3d3aYRIW9XXY/CDpqq4cKUdfY9t8g47US9z4CvtME/ZrcdHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWMItKTN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBAE8606A31A;
	Sat, 12 Dec 2026 19:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWMItKTN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2801F1F00936;
	Sat, 12 Dec 2026 19:23:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797103413;
	bh=S+lS+aAy1Ch6BZNdzPulvyNHfRa/SC1wDtGpenLVEps=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QWMItKTNWGOFbbcHOJSpuVr7je9C+NlLizHxQl+IvqF9RE5w5qwdGhopzi0yp409W
	 we6x9bla3NNEcERgyx2qvkaGqN/ykC/0rghum8iSW1s6UEAIHAqbG5Lyk1PnM2Oiv1
	 ciHqDYUSKtYuimcIHaMkVPdDUvldXGcTg/vft/+BVNph7bR8OCU5lq8ZAGROQj0/w0
	 V9u0DR+XGJYO/Vgd4uvtK/M6jOsyZmmRerqLg8D7AoSp5QKp3SGSaBgOUrvJcVlzFc
	 KrP2nRh8bczBZkjBW4GNNYPa0DHdDRDsbMN7GJewPCQbca5IzCnGnIktdbh95x+Kql
	 VqkNezfkXsiCQ==
Message-ID: <sashiko-outbox-265957@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] hwmon: (acer-aspire14-ec) Add platform profile
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ethan Jimmy" <duhxu0@gmail.com>, linux-hwmon@vger.kernel.org
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212191400.6926-1-duhxu0@gmail.com>
References: <20261212191400.6926-1-duhxu0@gmail.com>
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
Date: Sat, 12 Dec 2026 19:23:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] hwmon: acer-aspire14-ec registers platform_profile directly in
  drivers/hwmon/
- [Low] hwmon: unconditional depends on ACPI narrows acer-aspire14-ec
  COMPILE_TEST
--

commit 875996e69dad10eac5ea77e4067bb6344e38755e
Author: Ethan Jimmy <duhxu0@gmail.com>

hwmon: (acer-aspire14-ec) Add platform profile support

This commit adds ACPI platform profile support (quiet, balanced, and
performance modes) to the acer-aspire14-ec driver, sharing a common HID
exchange helper serialized with the hwmon lock.

> diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
> index cd1478ada259c..287f8dcb24653 100644
> --- a/drivers/hwmon/Kconfig
> +++ b/drivers/hwmon/Kconfig
> @@ -68,11 +68,13 @@ config SENSORS_ABITUGURU3
>  	  will be called abituguru3.
> =20
>  config SENSORS_ACER_ASPIRE14_EC
> -	tristate "Acer Aspire 14 AI EC fan sensor"
> +	tristate "Acer Aspire 14 AI EC fan sensor and performance profile"
>  	depends on HID
>  	depends on X86 || COMPILE_TEST
>  	depends on DMI || COMPILE_TEST
>  	depends on I2C_HID_ACPI || I2C_HID_OF || COMPILE_TEST
> +	depends on ACPI
> +	select ACPI_PLATFORM_PROFILE

[Severity: Low]
Does the unconditional depends on ACPI break COMPILE_TEST builds on
non-ACPI architectures and CONFIG_ACPI=3Dn configurations?

The preceding lines allow non-x86 and non-ACPI build testing and list
I2C_HID_OF, which becomes unreachable without CONFIG_ACPI.  Gating
platform profile support on CONFIG_ACPI_PLATFORM_PROFILE (or splitting it
into an auxiliary driver) would preserve non-ACPI build coverage.

[ ... ]

> diff --git a/drivers/hwmon/acer-aspire14-ec.c b/drivers/hwmon/acer-aspire=
14-ec.c
> index 58a60f1c6d4d9..1fe2bb8703307 100644
> --- a/drivers/hwmon/acer-aspire14-ec.c
> +++ b/drivers/hwmon/acer-aspire14-ec.c

[ ... ]

> @@ -187,18 +282,30 @@ static int acer_aspire14_probe(struct hid_device *h=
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
>  		goto stop;
>  	}
> -	data->hwmon_dev =3D hwmon_dev;
> +
> +	data->ppdev =3D platform_profile_register(&hdev->dev, "acer-aspire14-ec=
",
> +						data,
> +						&acer_aspire14_profile_ops);

[Severity: Low]
Should the platform profile handler be split out into an auxiliary device
driver under drivers/platform/x86/ instead of registering it directly in
drivers/hwmon/?

Hwmon policy is to delegate secondary non-hwmon functions to auxiliary
drivers in their own subsystem directory (as drivers/hwmon/ltc4283.c does
for GPIO).  This would be the only driver in drivers/hwmon/ calling
platform_profile_register(), bypassing platform-driver-x86 review.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212191400.6926=
-1-duhxu0@gmail.com?part=3D1
