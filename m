Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527264;
	b=Pzu2cQSfX0iObvt5fayc/ozKYzOjX+KpQHdycnbE4bEs8/qfoEXbBObQFSgubX4euBnK
	 sHLxrBvqlflJdJ0CprUYD/2sQnFVeQtwBGyNaOr//oxHYYR5Vh+i5lgY+u4Xq8sd4iaNX
	 RRcQkUB7DDEjTapK6LEdUd8zBOfpPq958Cr+EhF6HW9K80cccqKqrKIIIWYqDhYcrSjaH
	 fpaQbhyQyOW9zGqeRmgo/OlsCEz9dWPRIck2j+pQtbwJ0a6uwqdtYp6qIESJ3yE00com4
	 1QxUr/k5ga2lj7zR06G90iTiafEB4rzv3zQqRn+HK0sxkTlXlyGcYAFtrFkGjBusx/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527264;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K36oy7OSyWtOLAeUl8RjbawppcEgM2qfeBgkMoIEsNA=;
	b=44+aKsHDaAAKG6POZvyqtNkwjZRGK6imSHI/XCq/Vd135i2CD5FJygPWHRDPrqu745+y
	 FFTWkXku0dlatDMISSIaDS6l3gMNC3FdxwYV+1iKj1C+4zvDDMy/J4bqV/2J6bK8jqbuc
	 2+DOLRX0tW/PBDDOsXdlV2XulaHHfqa4mbZo1x5pZU9V6V3WSpaOl514UpNM/J83lh+ih
	 uWu/6vXP5AL101g7VusSgVC0qHRTgB9DIDk/vXTuojjLZwbhw+QNPqzlztA4HOGXBSfwA
	 Licd9QA66BU4/+f4bKsvfoCvlIRVfTePkUbskOUik0rjxY6ePOK5IuLdRxfg9jd1chA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZWEdTAM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08EFE606A6AA
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 17:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZWEdTAM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7688A1F000DB;
	Thu, 17 Dec 2026 17:07:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527263;
	bh=K36oy7OSyWtOLAeUl8RjbawppcEgM2qfeBgkMoIEsNA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MZWEdTAMUOzof0ebsfJ/yGDJGk7n/jecAcOjRnFhHOyGNXxnOV+jLafqlqDUjOE/j
	 UHCS2yhMztM/SJRpVb0uQPqqau9seQ2fG1yKjNYeeS7VqGGgIlRajn7HZqYLi/+VsE
	 W184UXoFVnaoA5abbsIJfriFc2MKRqbHZoksiZBpEoOsygqAnNqvJ1d9Rg7k7kJYRo
	 ikSsG6e8usGN4XlLUcGqTiLqyacTwCmuvInEVXcYnru1pAnS8IHFGdh1HX5SuK+aRd
	 j7gIq79n3bJa3fL8EEsmI57l1460bsKKcvcddprgtUEO/2wYxOGcPvJc32+/qLsCeL
	 BQ6Dr/dOxp9AQ==
Message-ID: <sashiko-outbox-275734@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] HID: core: include product version in the uevent
Reply-To: sashiko-reviews@lists.linux.dev
To: "Matteo Bruni" <mbruni@codeweavers.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261217165320.7357-1-mbruni@codeweavers.com>
References: <20261217165320.7357-1-mbruni@codeweavers.com>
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
Date: Thu, 17 Dec 2026 17:07:43 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] HID: hid_uevent() exposes HID spec version as PRODUCT, not
  device version
- [Medium] HID: unprefixed PRODUCT uevent in hid_uevent() collides with
  USB and input
- [Low] HID: hid_uevent() adds redundant PRODUCT UAPI despite sysfs
  id/version
- [Low] HID: hid_uevent() emits unpatched hdev->version in KOBJ_ADD
  before probe
- [Low] HID: unmarked read of hdev->version in hid_uevent() races with
  probe writes
--

commit 4e996804359b97938a14d60a5ea3f125698a74ce
Author: Matteo Bruni <mbruni@codeweavers.com>

HID: core: include product version in the uevent

This commit adds a PRODUCT uevent variable in hid_uevent() containing the
bus, vendor, product, and version fields of struct hid_device.

> Currently userspace can't recover the device version for UHID devices
> via the udev API.

[Severity: Low]
Can userspace already read hdev->version via the udev API?  Commit
cdf826a94e0f ("HID: core: Expose id attributes in sysfs") exposes
id/version on all hid_bus_type devices (including UHID), readable via
udev_device_get_sysattr_value() or matched with ATTR{id/version}.

If the existing sysfs attribute is insufficient, the commit message should
explain why before adding a new permanent uevent key.

> diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
> index 32b3c11a7ce60..962af1d9a4bc8 100644
> --- a/drivers/hid/hid-core.c
> +++ b/drivers/hid/hid-core.c
> @@ -3003,6 +3003,10 @@ static int hid_uevent(const struct device *dev, st=
ruct kobj_uevent_env *env)
>  			return -ENOMEM;
>  	}
> =20
> +	if (add_uevent_var(env, "PRODUCT=3D%x/%x/%x/%x",
> +			   hdev->bus, hdev->vendor, hdev->product, hdev->version))
> +		return -ENOMEM;
> +
>  	return 0;
>  }

[Severity: Medium]
Does hdev->version actually hold the hardware product version for USB and
I2C-HID devices?  Although usbhid_probe() initially stores bcdDevice in
hid->version, hid_add_device() calls usbhid_parse() before device_add(),
and usbhid_parse() overwrites it with the HID spec version hdesc->bcdHID.

Similarly, __i2c_hid_core_probe() sets hid->version to the I2C-HID spec
version ihid->hdesc.bcdVersion (always 0x0100) rather than wVersionID.
Exporting hdev->version as PRODUCT would lock in a permanent UAPI whose
fourth field reports a protocol spec version instead of the device version.

[Severity: Medium]
Will an unprefixed PRODUCT key on SUBSYSTEM=3Dhid collide with parent USB
and child input uevents?  All existing HID uevent keys use a HID_ prefix,
and for USB HID devices hidraw_connect() places the hid device directly
between hidraw and the parent usb_interface.

Userspace walking ancestors from hidraw for USB's 3-field PRODUCT
(idVendor/idProduct/bcdDevice) will now hit the hid node's 4-field PRODUCT
first, and udev rules matching 4-field ENV{PRODUCT} without filtering on
SUBSYSTEM=3D=3D"input" will now also match SUBSYSTEM=3D=3D"hid".

If a uevent key is needed, a HID_-prefixed name such as HID_VERSION would
avoid colliding with USB and input PRODUCT keys.

[Severity: Low]
Is hdev->version finalized when hid_uevent() runs for KOBJ_ADD?
hid_add_device() calls device_add(), which emits KOBJ_ADD before
bus_probe_device() binds the HID driver.

Drivers such as joycon_probe(), dualsense_create(), dualshock4_create(),
and sony_probe() patch hdev->version |=3D 0x8000 during probe.  As a result,
ACTION=3D=3Dadd emits the unpatched version in PRODUCT while ACTION=3D=3Dbi=
nd and
subsequent sysfs reads report the patched version.

[Severity: Low]
Can this unlocked read of hdev->version race with driver probe writes?
device_add() creates the sysfs uevent attribute before bus_probe_device()
runs probe, and uevent_show() calls hid_uevent() without holding
device_lock():

CPU0                              CPU1
device_add()
  device_create_file(..., uevent)
  kobject_uevent(..., KOBJ_ADD)
                                  uevent_show()
  bus_probe_device()                dev_uevent()
    joycon_probe()                    hid_uevent()
      hdev->version |=3D 0x8000;          add_uevent_var(..., hdev->version)
                                          <-- data race

This triggers a KCSAN data-race report with probe-time hdev->version
updates in hid-nintendo, hid-playstation, and hid-sony.  Annotating the
read with READ_ONCE() and the probe-time writes with WRITE_ONCE() avoids
the data race without taking device_lock() inside hid_uevent().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217165320.7357=
-1-mbruni@codeweavers.com?part=3D1
