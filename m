Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359517;
	b=hlk5P/sneRNAM2KzToQ7hITAGX8PbvuaFEMO8baDf7g/iAKgTg5CJvcn8X9MubS8Fvol
	 9/SeY0enUDD94elDz206oV9jH1tztvSSkuB2YxptngycZcbjlYCtdtCs5Y0RLPXwUbUck
	 xHGQXuu0DY/oMdRGZeoDQcc6Ao1t/MoslJNiec69L49BhbiflSYxgRzvFYSWslN4N8Zix
	 JdLhNbXpesH7A6PQRz1XpZIfkRn/6lcxd4CWy9/x4oTTAcc9+stLhVvima3wYypBk2LVl
	 Y+2sPTI2u5+MToUC46eK3l4W2ektElXGSVT3x6cx3c+iyxxMki0kYO6r8k9aRF2GBfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359517;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3AgwqZ2JEFkXJEu7cpW+JzuV6mYFV9DjDPZOpOAWnRc=;
	b=m9MrghMD2nZZ1zZzkUk6VaWBeyNTxQe+xVgX4w5wVF2eeZRH3tDzfvyl0Vqe6+s9q3Nr
	 qv4av8eKjyRc+2zQAXZC4pv68z2BRu+FG0Xn9IHJQycWSSc7QMq+O3oD2nrJKR5C9pzlr
	 q3OcTHByDpi+OzHBkTsY3O1lY0Lw0eCek63h7GG+m2kJG5mwW3ZkOpmW8Dz3A3mPgqJnC
	 ApWKB/uA93K7EneOxLkHlliBA/4vpE5c2arkk5NGmgXoIqtxr7haT4nKa4JHLI1j6caEz
	 YEOWQx40RfFvcbBF8Xfr3+4pjkUNWHHSKBW+MLfV4dysMA54/dz31/sy9rqYYIjfSeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nYu3c/rN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33134606A697;
	Tue, 15 Dec 2026 18:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYu3c/rN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9894D1F00936;
	Tue, 15 Dec 2026 18:31:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359516;
	bh=3AgwqZ2JEFkXJEu7cpW+JzuV6mYFV9DjDPZOpOAWnRc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nYu3c/rN0PC7EAYO0Rea5LPHHHim9yrZnmR1B+/6ZQ0j/NUWYm2fdEkv3IRHBUzJj
	 pDAbSB4TB0NkLVHBzXs36dEltk0D4lJS9V5MwuvVhM++KaVc+E5cDOY4S+EXG2Pyw4
	 tIpVssamDy/DmGLg8XXhRYpiaM18pqiRHtZrz38+NzmZ043Pxev/FJHjHx/+G03/w/
	 nkbQUU5wLeSCXZSmyiJ1sqc/hkQH2Or/fHuWQwJLTTRRGidwieAOuGu7dtrJaZ//1h
	 ssBcwLXkl99E6MpZrNTRHbjTf+Clf06xxAhStQHRDxavep1tgF+x1EcQtDjdzDh/BF
	 aFyvfnjdg9yJw==
Message-ID: <sashiko-outbox-271240@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 9/9] Docs/ABI: Add sysfs entries for hid-msi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215181251.742256-10-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
 <20261215181251.742256-10-derekjohn.clark@gmail.com>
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
Date: Tue, 15 Dec 2026 18:31:56 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Low] Docs/ABI: hid-msi RGB entries fail to scope -EAGAIN to writes
- [Low] Docs/ABI: hid-msi rumble and button_m2 entries omit MCU read
  behavior
- [Low] Docs/ABI: hid-msi reset entry contradicts itself on flash
  persistence
- [Low] Docs/ABI: hid-msi commit entry misstates RGB writes and omits
  enabled
- [Low] Docs/ABI: hid-msi gamepad entries misstate -ENODEV trigger
  condition
--

commit 5b715032c8b433edf3052cf5868c092c3dce10c3
Author: Derek J. Clark <derekjohn.clark@gmail.com>

Docs/ABI: Add sysfs entries for hid-msi

This commit adds sysfs ABI documentation for the twelve HID device
attributes and six RGB LED attributes exposed by hid-msi, and adds the new
file to the MSI HID DRIVER entry in MAINTAINERS.

> diff --git a/Documentation/ABI/testing/sysfs-driver-hid-msi b/Documentati=
on/ABI/testing/sysfs-driver-hid-msi
> new file mode 100644
> index 0000000000000..2f399c2421b7a
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-driver-hid-msi
> @@ -0,0 +1,286 @@
> +What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface nu=
m>/<hid-bus>:<vendor-id>:<product-id>.<num>/gamepad_mode

[ ... ]

> +		Reads query the MCU. Reads and writes return -ENODEV before
> +		the device state is read and -EBUSY while the device is
> +		suspended. Writes return -EAGAIN while the driver re-reads
> +		the MCU state after a reset.

[Severity: Low]
Can gamepad_mode actually return -ENODEV before the device state is read?

cfg_setup_fn() reads the initial gamepad state before adding
claw_gamepad_attr_group, so the sysfs files do not exist before that.
The handlers check drvdata->gp_registered, returning -ENODEV only while
the gamepad interface is not registered (during setup or claw_remove()).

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
Should button_m2, rumble_intensity_left, and rumble_intensity_right also
note that reads query the MCU?

The commit message says these entries record which files reach the MCU on
a read, and every other readable attribute does so.
rumble_intensity_left_show(), rumble_intensity_right_show(), and
button_m2_show() -> claw_mkey_show() all query the MCU on read.

The rumble entries omit this, and button_m2 only refers to button_m1 for
the accepted format and errors returned.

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
Does reset restore factory defaults or keep settings committed to flash?

The first line says it resets the MCU to factory defaults, which would
wipe flash, while the next paragraph says only settings not committed to
flash are lost.  Both sentences should agree on whether committed settings
survive a reset.

[ ... ]

> +What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface nu=
m>/<hid-bus>:<vendor-id>:<product-id>.<num>/commit

[ ... ]

> +		The settings covered are the M button mappings, the rumble
> +		intensities, and the RGB effect, color, brightness and speed.
> +		Writes to those attributes reach the working copy at once, and
> +		only this attribute makes them survive an MCU power loss.

[Severity: Low]
Do writes to the RGB attributes reach the MCU working copy at once?

effect_store(), enabled_store(), speed_store(), and
claw_led_brightness_set() queue delayed work on drvdata->rgb_queue (and
defer across suspend) rather than writing synchronously, which also
conflicts with the -EAGAIN note below and the RGB entries.

The list of covered settings also omits enabled: disabling RGB writes an
all-off frame via claw_apply_disabled() into the working copy, which
commit then persists to flash.

[ ... ]

> +What:		/sys/class/leds/msi_claw:rgb:joystick_rings/effect

[ ... ]

> +		Returns -ENODEV while the RGB interface is not registered and
> +		-EAGAIN while the driver re-reads MCU state after a reset.
> +		Reads return the value held by the driver and do not query
> +		the MCU.

[Severity: Low]
Can reads of effect, enabled, or speed return -EAGAIN during a post-reset
resync?

Only effect_store(), enabled_store(), and speed_store() check
drvdata->resync.  The show handlers only check drvdata->rgb_registered and
return the cached value, so -EAGAIN should be scoped to writes in the
effect, enabled, and speed entries, as in gamepad_mode and mkeys_function.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215181251.7422=
56-1-derekjohn.clark@gmail.com?part=3D9
