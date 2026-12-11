Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959857;
	b=fdlIXgRu3J7SpkV3isEAwmavbAouDtKgDKxK7Wip70Fk+d7B/BrZ4yjnNSRn3vC/nu3W
	 tjGhKBj9MzkT8TER7EGeTWUp3vpM6WRirmgLu6iyVzMtBVnPq5SfhXmymdtsP96Chiv6t
	 k0g+ZqQEXgPNisvjsFwDwg1oWfa2qAC3RzKgXDgJIgjavcz2+5wP4zT7uki6tIYhF2zrE
	 t2Y8UvLO136uso2NU+7wq3ZshzohyVeCxRQVFckGE30mpsL0HYfG1uf9QnUSsdlVTgUf9
	 W52xtRrB4FcKHxbCfkX5pGn4YhEQOkCFNqRcWSICsIEo8pbgLYTIt9ETjHFD+GA/q/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959857;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WurMWB72A0mq40kknEvyeXmChzInMVe4ncoRUzSsNPY=;
	b=iDfU+CWKl4f5fyV/mO47b8qnS0lZoF4NSIj1j2DxKn5RZ3uLmspQQkzp/OL7iCz5ApCo
	 g2gcMQiLJ2O7Z6tCJqImIZLNB2SkFMmQaGCumhjOiPvg42LB8ULoassZ82MBdFDBL3JSR
	 aofO+PWHzdfbWn5PdJoe0xPF+3HwOOCSKRNRFy4I3ibhYdfH/G6Wn1Yb8eH2dJxfv66lF
	 xFwafuFoN9Vz5k7CsSPIZIDESwqJ+1y3gQv1HQTdEtIs2h7fjjWLT7ST6Ut+zbhpGPP3h
	 kQScCtnwwma0GPG+UQh0gtNeW9T09TiYNO88wlsPtTKJddhBdRXwdXgJhZfTeNLAFEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGJDQVcd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A04D6606A325;
	Fri, 11 Dec 2026 03:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGJDQVcd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 110C91F0092B;
	Fri, 11 Dec 2026 03:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959857;
	bh=WurMWB72A0mq40kknEvyeXmChzInMVe4ncoRUzSsNPY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YGJDQVcd7gezZPpcltv4mLdKTR2mrOd6/F5qgwwPwHqNIdsER3y/4cuawEgNHAIq7
	 T/MZBh9xESlrXWRUDfNMrCvRnNt0YRfB6rNrOJkKNK1BV/vpGyyIse+OFG0MCdkxXE
	 n7euHt8bhq6skjSwuHI3qRP6c78yBOS/8tM67gq9ramWUCe9SWzGiqVWTBpYGJRkPf
	 0lNYEgmFL6oFfl8E51OrwUD1WaHQsiPIeyr/fdLqAzVnUq/kejEcJ3adWV1xkY8YZM
	 L9G/u7SJeb5Zw2WCzXGNQgopL17O1nakpLNMxAiqbPfM26lF4L4kcDA/EoRihGTMTv
	 T4qwgCeipCpLg==
Message-ID: <sashiko-outbox-262516@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 9/9] Docs/ABI: Add sysfs entries for hid-msi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211030844.1379480-10-derekjohn.clark@gmail.com>
References: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
 <20261211030844.1379480-10-derekjohn.clark@gmail.com>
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
Date: Fri, 11 Dec 2026 03:30:56 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] Docs/ABI: hid-msi rumble_intensity entries omit MCU-querying
  read behavior
- [Low] Docs/ABI: hid-msi RGB entries fail to scope -EAGAIN to writes
- [Low] Docs/ABI: hid-msi gamepad entries misstate -ENODEV trigger
  condition
- [Low] Docs/ABI: hid-msi reset entry contradicts itself on flash
  persistence
--

commit 62856aaf769bdfcac34f8abba38f1d7135cd7215
Author: Derek J. Clark <derekjohn.clark@gmail.com>

Docs/ABI: Add sysfs entries for hid-msi

This commit documents the twelve HID device sysfs attributes and six RGB
LED sysfs attributes exposed by hid-msi, and adds the new ABI file to the
MSI HID DRIVER entry in MAINTAINERS.

> diff --git a/Documentation/ABI/testing/sysfs-driver-hid-msi b/Documentati=
on/ABI/testing/sysfs-driver-hid-msi
> new file mode 100644
> index 0000000000000..4a6f67aaf8500
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-driver-hid-msi
> @@ -0,0 +1,270 @@
> +What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface nu=
m>/<hid-bus>:<vendor-id>:<product-id>.<num>/gamepad_mode

[ ... ]

> +		Reads query the MCU. Reads and writes return -ENODEV before
> +		the device state is read and -EBUSY while the device is
> +		suspended. Writes return -EAGAIN while the driver re-reads
> +		the MCU state after a reset.

[Severity: Low]
Is "before the device state is read" accurate for when -ENODEV is
returned?

In cfg_setup_fn(), the driver reads the initial gamepad state before
calling device_add_group(), so these files do not exist before state is
read.  The -ENODEV check tests drvdata->gp_registered, which is false
only during registration and teardown in claw_remove().

The same phrasing appears in mkeys_function, button_m1,
rumble_intensity_left, and rumble_intensity_right.

[ ... ]

> +What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface nu=
m>/<hid-bus>:<vendor-id>:<product-id>.<num>/button_m2

[ ... ]

> +		See button_m1 for the accepted format and the errors returned.

[ ... ]

> +What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface nu=
m>/<hid-bus>:<vendor-id>:<product-id>.<num>/rumble_intensity_left
> +Date:		December 2026
> +KernelVersion:	7.3
> +Contact:	linux-input@vger.kernel.org
> +Description:	This controls setting the intensity of the left rumble moto=
r.
> +
> +		Values are 0-100.
> +
> +		This attribute is only present on firmware that supports rumble.
> +		Returns -ENODEV before the device state is read and -EBUSY while
> +		the device is suspended.
> +
> +		Applies to MSI Claw line of handheld devices.
> +
> +What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface nu=
m>/<hid-bus>:<vendor-id>:<product-id>.<num>/rumble_intensity_right
> +Date:		December 2026
> +KernelVersion:	7.3
> +Contact:	linux-input@vger.kernel.org
> +Description:	This controls setting the intensity of the right rumble mot=
or.
> +
> +		Values are 0-100.
> +
> +		This attribute is only present on firmware that supports rumble.
> +		Returns -ENODEV before the device state is read and -EBUSY while
> +		the device is suspended.

[Severity: Low]
Should rumble_intensity_left and rumble_intensity_right note that reads
query the MCU?

Both rumble_intensity_left_show() and rumble_intensity_right_show() send
CLAW_COMMAND_TYPE_READ_PROFILE via claw_hw_output_report() on every read,
whereas the commit message states that these entries record which files
reach the MCU on a read.

Similarly, the button_m2 cross-reference only mentions the accepted format
and errors returned from button_m1, omitting that reads also query the
MCU.

[ ... ]

> +What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface nu=
m>/<hid-bus>:<vendor-id>:<product-id>.<num>/reset
> +Date:		December 2026
> +KernelVersion:	7.3
> +Contact:	linux-input@vger.kernel.org
> +Description:	Resets the internal MCU to factory defaults.
> +
> +		Writing a true value initiates, a false value returns -EINVAL.
> +		Returns -ENODEV before the gamepad interface is registered and
> +		-EBUSY while the device is suspended. Settings that have not
> +		been committed to flash are lost.

[Severity: Low]
Do "Resets the internal MCU to factory defaults" and "Settings that have
not been committed to flash are lost" contradict each other?

If CLAW_COMMAND_TYPE_RESET_DEVICE wipes flash, committed settings are lost
too.  If it instead reboots the MCU and reloads settings saved via commit,
it does not reset to factory defaults.  Clarifying whether flash-committed
settings survive a reset would remove the ambiguity.

[ ... ]

> +What:		/sys/class/leds/msi_claw:rgb:joystick_rings/effect

[ ... ]

> +		Returns -ENODEV while the RGB interface is not registered and
> +		-EAGAIN while the driver re-reads MCU state after a reset.
> +		Reads return the value held by the driver and do not query
> +		the MCU.

[Severity: Low]
Should the -EAGAIN error here be scoped to writes only?

In drivers/hid/hid-msi.c, drvdata->resync is only checked in
effect_store(), enabled_store(), and speed_store().  The corresponding
show handlers return the cached driver value and never return -EAGAIN.

The same unqualified wording appears in enabled and speed, unlike
gamepad_mode and mkeys_function which explicitly limit -EAGAIN to writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211030844.1379=
480-1-derekjohn.clark@gmail.com?part=3D9
