Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100594;
	b=EoB9EQPnnbKz0nAXzuo+EPo2NLFND0wO/k490Q5ZCQ4uM9RGQWEbkIifHjdCxr0jACy9
	 euw4soF/HyQvg5j3Y7W6X40QbAfGuOr/SdcEZNiuZcY50iHUWx3pmXg81kQd2kqxPysoh
	 oTGlHjb88RpFf1ii2iZnvnPaDZpJ9zCtWEEgnWfnR4Jj589AcvmKBZqi/vujs21A5hWj8
	 N3ta380E4H234U7pW+YiKaCgmGtRDqK1Fyd1xFCx6G4vlMkLtOt59vB1Z42PUtPIoJrSp
	 h4igXKEOTYrGfxEH/KT2xHdlrvYChQbriEUFy+zg8Onr+1m002lzMIM0/9nqlEL3Vgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100594;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2qySofYWFNasYbrsbIWZ2LytC+P52KATuCa1LLTa5kM=;
	b=x4ZpYbmJnDFkKTnyw8PXMPkGbTHBGc9SXRMK5Z731gBoFqtbHZwTfiH+yf14CPk3Df3N
	 EYfj8F5SSaHkiPtwRGi9OOzOk+jwxvlISM2rUtRxl+0rAAGTybmvEzjxLPI375Ib6NQNs
	 LkmLcz1vjK+3ZCzqcQyfSbHegjQicacY+uKay3myjpzlpue+sBHJTNysj/DZJ0+YVNQfP
	 xFOeoI4rz7nRyZazHsv01GRb19sh4tXNHEemGqfO06dWDbCidnwUE+JYe33S9FQKi9UIE
	 SOuEhVM51YT8JOiA0SUhr3il68+ovn99/EEk225kSfuIiycN2h8FJ/wR7F3kwdz7y5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3+ogi5c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75FB606A325;
	Sat, 12 Dec 2026 18:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3+ogi5c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B78391F00936;
	Sat, 12 Dec 2026 18:36:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797100593;
	bh=2qySofYWFNasYbrsbIWZ2LytC+P52KATuCa1LLTa5kM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F3+ogi5cMBBzGc8MS/CGgTF+xUEqP+AUOLvhxWsL/bJfRrLBl3Kk89Ug6jvTfVMOx
	 lWsPaleD9cEmrdzNbSGCthMi9jI+eyTN4mP5fwdejyq+emXYUOXP9cceUMQH6iQeLg
	 oPLQTlPFl1YUkaom12lnq/vXKWMlKh03MU2yoiNbr8gcVofohwHnKPVTX2YMm2W1v9
	 5towITJtTVPggWciBx7fq5J927rvadIlc4iGY0pyoXd+yQXhU4qXW1GrzMdgcr/FLV
	 BJb4SLvfCNytJtFJ8MoDuvJuW8JTtaERskkTHw/MaeCpm9wVoQ8XrBcYNcZkE+XtXt
	 wfz16hv1g/ZIg==
Message-ID: <sashiko-outbox-265899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (acer-aspire14-ec) Add platform profile support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ethan Jimmy" <duhxu0@gmail.com>, linux-hwmon@vger.kernel.org
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212182654.221643-1-duhxu0@gmail.com>
References: <20261212182654.221643-1-duhxu0@gmail.com>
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
Date: Sat, 12 Dec 2026 18:36:33 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] hwmon: acer-aspire14-ec unregisters platform_profile after
  hid_hw_stop()
- [Low] hwmon: unconditional depends on ACPI narrows acer-aspire14-ec
  COMPILE_TEST
- [Low] hwmon: acer-aspire14-ec registers platform_profile directly in
  drivers/hwmon/
- [Low] hwmon: acer-aspire14-ec adds private mutex instead of using
  hwmon_lock()
--

commit e41b730b6283858f9f833b3d85722e0bf75321c6
Author: Ethan Jimmy <duhxu0@gmail.com>

hwmon: (acer-aspire14-ec) Add platform profile support

This commit adds platform profile support to the Acer Aspire 14 AI EC
driver, mapping the EC's silent, normal, and performance modes to the
quiet, balanced, and performance profiles.  It also moves the HID
SET_REPORT/GET_REPORT exchange into a shared helper serialized with a
mutex and adds ACPI and ACPI_PLATFORM_PROFILE Kconfig entries.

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
Does adding an unconditional depends on ACPI break COMPILE_TEST builds on
non-ACPI configurations?

The preceding lines allow non-x86 and non-ACPI compile testing via
COMPILE_TEST and also list I2C_HID_OF, which becomes unreachable without
CONFIG_ACPI.  Because ACPI_PLATFORM_PROFILE is defined under if ACPI and
platform_profile.h has no stubs when it is disabled, gating platform
profile registration on IS_ENABLED(CONFIG_ACPI_PLATFORM_PROFILE) with
select ACPI_PLATFORM_PROFILE if ACPI (or moving it to an auxiliary
driver) would preserve existing build coverage.

> diff --git a/drivers/hwmon/acer-aspire14-ec.c b/drivers/hwmon/acer-aspire=
14-ec.c
> index 58a60f1c6d4d9..d3ccffcb6251d 100644
> --- a/drivers/hwmon/acer-aspire14-ec.c
> +++ b/drivers/hwmon/acer-aspire14-ec.c

[ ... ]

>  struct acer_aspire14_data {
>  	struct hid_device *hdev;
>  	struct device *hwmon_dev;
> +	struct mutex lock;	/* prevents concurrent fan and profile requests */
>  	u8 *buf;
>  	u32 report_len;
>  };

[Severity: Low]
Can this use hwmon_lock() and hwmon_unlock() instead of a driver-private
mutex?

hwmon_attr_show() already holds hwdev->lock across chip->ops->read(), so
acer_aspire14_fan_rpm() currently nests data->lock inside hwdev->lock on
every fan1_input read.  Registering hwmon_dev before the platform profile
handler, guarding the profile callbacks with hwmon_lock(), and
unregistering the profile handler before hwmon_device_unregister() avoids
the extra lock and follows hwmon convention.

[ ... ]

> @@ -187,6 +294,16 @@ static int acer_aspire14_probe(struct hid_device *hd=
ev,
>  	else
>  		hid_dbg(hdev, "initial fan speed %ld RPM\n", rpm);
> =20
> +	ppdev =3D devm_platform_profile_register(&hdev->dev, "acer-aspire14-ec",
> +					       data,
> +					       &acer_aspire14_profile_ops);

[Severity: Low]
Should platform profile support be registered directly from a driver in
drivers/hwmon/?

Hwmon policy is to expose secondary non-hwmon functions via an auxiliary
device whose driver lives in the appropriate subsystem directory (here
drivers/platform/x86/), or to place a multi-function driver outside
drivers/hwmon/ with an auxiliary hwmon driver.  This would be the only
driver in drivers/hwmon/ to register a platform_profile handler or select
ACPI_PLATFORM_PROFILE.

> +	if (IS_ERR(ppdev)) {
> +		ret =3D PTR_ERR(ppdev);
> +		hid_warn(hdev, "failed to register platform profile: %pe\n",
> +			 ppdev);
> +		goto stop;
> +	}
> +
>  	hwmon_dev =3D
>  		hwmon_device_register_with_info(&hdev->dev, "aspire14_ec", data,
>  						&acer_aspire14_chip_info, NULL);

[Severity: Medium]
Can hid_hw_stop() run while the platform profile sysfs interface is still
registered?

hid_device_remove() runs devres_release_group() only after
acer_aspire14_remove() returns, and __hid_device_probe() does the same on
probe failure.  In both paths, hid_hw_stop(hdev) executes before
devm_platform_profile_release() removes the handler:

CPU0                              CPU1
hid_device_remove()
  acer_aspire14_remove()
    hwmon_device_unregister(...)
    hid_hw_stop(hdev)
                                  acer_aspire14_profile_get()
                                    acer_aspire14_exchange()
                                      hid_hw_raw_request(...)
                                        <-- HID device already stopped
  devres_release_group(...)
    platform_profile_remove(...)

The same window occurs if hwmon_device_register_with_info() fails in
acer_aspire14_probe() and jumps to stop.  During that window, concurrent
sysfs accesses invoke hid_hw_raw_request() after hid_disconnect() and
ll_driver->stop().

Using non-devm platform_profile_register() and calling
platform_profile_remove() before hid_hw_stop(), or registering
hid_hw_stop() as a devm action right after hid_hw_start(), keeps the
teardown order consistent with hwmon_dev.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212182654.2216=
43-1-duhxu0@gmail.com?part=3D1
