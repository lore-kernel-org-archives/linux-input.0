Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862682;
	b=J9y1Ivgn5E2JbqqgLpm5JZr5rFEjWbBQlF+jDa7XRBOzJzUQA91GD0QwHmugwsBXyZta
	 qMmFW2+uNUasfnqX1xcK5PfOoNXX4B3xSGY9C8m1xMuxMC9JDzR39p12wwLhqNrjC/kp/
	 EDSGakpo17DRrk5jEtLacMthHG2xwqr+FWWglMnkQphkc+zIKikLzUzxM71h1vzl0WyYP
	 KKFfxEzVUG/JJ2BGDFH7q6gnhBRIkJiDaQ620lPJ98msSSb13FbwVAuYmMwIo4naOxZez
	 5EzQDhHcSLZZnmZsyNWmzmOdb7JV8TND0hDOt0E3eEr/oVZzLutu5N4mu6TKTXsZc6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862682;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6BYAZrN/YlXSTdCiZ12HVPSfx77rHgDcisNLOXBCW4s=;
	b=ai49SgvhTr0e7fdr5Mjb2IylVczsi6gzfG2a3jfgyDqMUtHsIpPSReBTVwiWUGwXAKGu
	 7d5BSPowiNHc0jWiH6XQeVjx54RmDQR9ApV9qWrDlcElKtsKG24BRT09NV3QfLfF2sDmJ
	 zGdo9gWPm5VYPK/y17eAw9I0iD3uBYl67C6Rfy7xwe8r5BoLnNCpHwLQysm5omp1JzTMu
	 uoHAymrtBPTQyHOBPEZC/IM9W/uZgnkj7nT1ATNojFENzTkV+FGyCzVJF30v6/I26ClXM
	 d8aNVFpFtU66F3654ZREz5GpTcIDa9JmMdfy7mqMXTc8iKgbHCOgSpYGIIvHu47ss6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRXqHPIc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B3D8606A31A;
	Thu, 10 Dec 2026 00:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRXqHPIc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 025171F0092B;
	Thu, 10 Dec 2026 00:31:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862682;
	bh=6BYAZrN/YlXSTdCiZ12HVPSfx77rHgDcisNLOXBCW4s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FRXqHPIckozSkrdRZ/enATYbVVmk9SJl+0yMVQue4DsG2FK44a7o5XpDJJX73tn3q
	 z6wkRLjw3ZLGsB0RHesomWWXn5agEg9z+p65oFoBa6TLbqJ7Y0U8gNIX29V6ZXaYLZ
	 0cYW0erwlFIP/mcrJgqNJ6OqmOCXQhyOu0toBS4/HPd1bbzvpKfnWnPWlJJ1weplZ9
	 ZEb2LQAGilUWcT9OIP9G8U2IVfCNscvyfIKIzjkbfls+/kOot1nGYI0neQAcOyXQov
	 EndoHVYU3+1woAHmzazv/UJC8x49QOxC5UGWtM4H/m0V6WmUu1/cBxSGbCkNO7uizP
	 hhVdq9WBCfo0A==
Message-ID: <sashiko-outbox-259921@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 9/9] Docs/ABI: Add ABI documentation for hid-msi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <8dba759c82124f4e872915d0bc9f9a8d202cda7d.1796595081.git.derekjohn.clark@gmail.com>
References: <cover.1796595081.git.derekjohn.clark@gmail.com>
 <8dba759c82124f4e872915d0bc9f9a8d202cda7d.1796595081.git.derekjohn.clark@gmail.com>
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
Date: Thu, 10 Dec 2026 00:31:21 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Low] Docs/ABI: hid-msi gamepad_mode/mkeys_function reads do not
  return -EAGAIN
- [Low] Docs/ABI: hid-msi gamepad_mode/mkeys_function reads return
  -EINVAL on unknown
- [Low] Docs/ABI: hid-msi button_m1/button_m2 omits (not set) read
  sentinel output
- [Low] Docs/ABI: hid-msi button mapping docs omit media, mouse, and
  DISABLED values
- [Low] Docs/ABI: hid-msi reset/commit docs misstate kstrtobool() and
  omit errors
- [Low] Docs/ABI: hid-msi commit message contradicts diff on MCU reads
  and errors
- [Low] Docs/ABI: hid-msi commit message claims entries document MCU
  reads
- [Low] Docs/ABI: hid-msi reset and commit entries contradict driver
  behavior
--

commit 47a834dc510ad67532bc94e6d1dcb8e5621fa1da
Author: Derek J. Clark <derekjohn.clark@gmail.com>

Docs/ABI: Add ABI documentation for hid-msi

This patch adds sysfs ABI documentation for the twelve HID device attributes
and six RGB LED attributes exposed by hid-msi, and registers the file in
MAINTAINERS.

> The entries record which files depend on firmware support, which ones rea=
ch
> the MCU on a read, and the errors the driver returns.

[Severity: Low]
Does the added file actually record which attributes query the MCU on a rea=
d?

Reads of gamepad_mode, mkeys_function, button_m1, button_m2,
rumble_intensity_left, and rumble_intensity_right issue HID reports to the
MCU, while effect, enabled, speed, and the index/range/options attributes
return cached driver state or static tables.  None of the entries note that
distinction, so either the entries or the commit message should be updated.

> diff --git a/Documentation/ABI/testing/sysfs-driver-hid-msi b/Documentati=
on/ABI/testing/sysfs-driver-hid-msi
> new file mode 100644
> index 0000000000000..462f73d4503f3
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-driver-hid-msi
> @@ -0,0 +1,249 @@
> +What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface nu=
m>/<hid-bus>:<vendor-id>:<product-id>.<num>/gamepad_mode
> +Date:		December 2026
> +KernelVersion:	7.3
> +Contact:	linux-input@vger.kernel.org
> +Description:	This controls the operating mode of the gamepad interface.
> +
> +		Values are xinput, dinput or desktop. Read returns unsupported
> +		when the MCU reports a value the driver has no name for.

[Severity: Low]
Can a read of gamepad_mode or mkeys_function actually return "unsupported"?

When the MCU replies with an unrecognized value, claw_gamepad_mode_event()
returns -EINVAL before updating drvdata, and claw_raw_event() propagates th=
at
error through drvdata->cmd_status to gamepad_mode_show() and
mkeys_function_show().  Both fields are initialized to valid values and only
updated after validation, so reads return -EINVAL rather than "unsupported".

> +
> +		A write also carries the current value of mkeys_function, because
> +		the MCU takes both fields in one report.
> +
> +		Reads and writes return -ENODEV before the device state is read,
> +		-EBUSY while the device is suspended, and -EAGAIN while the driver
> +		re-reads the MCU state after a reset.

[Severity: Low]
Do reads of gamepad_mode and mkeys_function return -EAGAIN during a
post-reset resync?

drvdata->resync is only checked in claw_switch_mode(), which is called from
gamepad_mode_store() and mkeys_function_store().  gamepad_mode_show() and
mkeys_function_show() query the MCU directly without checking resync, so
-EAGAIN only applies to writes.

[ ... ]

> +What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface nu=
m>/<hid-bus>:<vendor-id>:<product-id>.<num>/button_mapping_options
> +Date:		December 2026
> +KernelVersion:	7.3
> +Contact:	linux-input@vger.kernel.org
> +Description:	This displays the available options for the button_m1 and
> +		button_m2 attributes.
> +
> +		Values are gamepad event names and keyboard key names, separated
> +		by spaces.
> +
> +		This attribute is only present on firmware that supports M button
> +		mapping.
> +
> +		Applies to MSI Claw line of handheld devices.
> +
> +What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface nu=
m>/<hid-bus>:<vendor-id>:<product-id>.<num>/button_m1
> +Date:		December 2026
> +KernelVersion:	7.3
> +Contact:	linux-input@vger.kernel.org
> +Description:	This controls the keyboard keys sent when the M1 button is
> +		pressed.

[Severity: Low]
Should button_mapping_options, button_m1, and button_m2 also mention media
keys, mouse events, and DISABLED?

claw_button_mapping_key_map exposes media keys (MD_PLAY through MD_VOL_MUTE=
),
mouse buttons and wheel events (BTN_LEFT through REL_WHEEL_DOWN), and
DISABLED in addition to gamepad and keyboard names.  Describing button_m1 a=
nd
button_m2 as controlling only keyboard keys also conflicts with
button_mapping_options right above them.

> +
> +		Writing takes up to five names from button_mapping_options,
> +		separated by spaces. Slots the write does not fill are cleared, and
> +		writing no names clears the mapping.
> +
> +		Read returns the names that are set, separated by spaces. A
> +		cleared slot is not named.

[Severity: Low]
Should this document the "(not set)" output when all five slots are cleared?

When no mapping slots are populated, claw_mkey_show() emits "(not set)\n"
instead of empty output.  Because "(not set)" is not in
claw_button_mapping_key_map, userspace parsers that write it back to
button_m1 or button_m2 will get -EINVAL.

[ ... ]

> +What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface nu=
m>/<hid-bus>:<vendor-id>:<product-id>.<num>/reset
> +Date:		December 2026
> +KernelVersion:	7.3
> +Contact:	linux-input@vger.kernel.org
> +Description:	Resets the internal MCU to factory defaults.
> +
> +		Writing 1 to this path initiates. Writing any other value returns
> +		-EINVAL. Settings that have not been committed to flash are lost.

[Severity: Low]
Does reset really reject every value other than 1 with -EINVAL?

reset_store() parses input with kstrtobool(), so any truthy string accepted
by kstrtobool() (such as "y", "true", "on", or "enable") triggers a factory
reset instead of returning -EINVAL.  reset_store() also returns -ENODEV
before gp_registered is set and -EBUSY while suspended via
__claw_hw_output_report(), which are omitted here.

[ ... ]

> +What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface nu=
m>/<hid-bus>:<vendor-id>:<product-id>.<num>/commit
> +Date:		December 2026
> +KernelVersion:	7.5
> +Contact:	linux-input@vger.kernel.org
> +Description:	Copies the working copy of the MCU settings into flash.
> +
> +		Writing 1 to this path initiates. Writing any other value returns
> +		-EINVAL.
> +
> +		The settings covered are the M button mappings, the rumble
> +		intensities, and the RGB effect, color, brightness and speed.
> +		Writes to those attributes reach the working copy at once, and
> +		only this attribute makes them survive an MCU power loss.
> +
> +		Every write is a flash write against a limited device lifetime.
> +		Write it once when a configuration should survive, and not after
> +		every change.
> +
> +		Returns -EAGAIN while an RGB update has not reached the MCU, and
> +		-EBUSY while the device is suspended.

[Severity: Low]
Similarly, does commit_store() accept truthy kstrtobool() strings and return
-ENODEV before registration completes?

Like reset_store(), commit_store() uses kstrtobool(), so truthy values other
than 1 initiate a flash write instead of failing with -EINVAL.  It also
returns -ENODEV while gp_registered is false, which is missing from the
documented errors.

[ ... ]

> +What:		/sys/class/leds/msi_claw:rgb:joystick_rings/effect
> +Date:		December 2026
> +KernelVersion:	7.3
> +Contact:	linux-input@vger.kernel.org
> +Description:	This controls the display effect of the RGB interface.
> +
> +		Values are monocolor, breathe, chroma, rainbow or frostfire.

[Severity: Low]
Should the RGB entries (effect, enabled, and speed) document their -ENODEV
error and cached-read behavior?

All three attributes return -ENODEV on reads and writes while
drvdata->rgb_registered is false, and their reads return cached driver state
rather than querying the MCU, which is omitted here despite the commit
message stating that the entries record MCU-reading behavior and driver
errors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796595081.gi=
t.derekjohn.clark@gmail.com?part=3D9
