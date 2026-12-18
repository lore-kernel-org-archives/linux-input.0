Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572743;
	b=vZFlM9C1DvH9vDh92UbyXfB3HcqJTmrTOOJt0rd8PL8pWZFi9o2n8gfTgcFuACTzFFzT
	 juXQxliu6BRYyCi8s9pdP/Yk5mWkevLSjxZr3H3HBg3g/Aet6Vzn5Z3d4COklxbWw2Ees
	 Nmd6/enWGVjFPRkatffcaFJJ0aaTnrMREVOuYlcDAac1dDLnrB1//hAt5iRLNOrj1wWko
	 3Ixzs98u2I0QiBDuy6JWMd8wAKTsVGYAAM7lqJA7VfQOcLgEyrmTY8N1c2dJYb/u8Lu9i
	 ZwE/9DmRXz4hYbPIOiFnTLjaH98t/nmK2aO0Psz9t3hzp+FrK1U6mHhG/ZqO+8OmGzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572743;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZtlYDmg1squ58oFyaZiZtpKShKLkIOVz7xV+bWyJKjc=;
	b=VoB62UpFw94sPQsFEzIFpYXQd6X1Lqj0Edhrwc2RMiYRj5YkpZUq3cKqRP3O/cHi+bO+
	 V0o10hh0SRIhynIxtAVQHHKTShBIs5pMzZDgQvPUkbPAxxIHIXwGXezWmZy0R8REZeovB
	 CFaPXJMc+iOAhMrugVCIsiRysulltyhDfVAlR1hqf21QXW6E6twlUmNGnTaodfb8CVvi1
	 nflWUssctsY+5jtJV5REf9rGSYo2XKDhjnLwEu6oYHmaL638+Fy3mMJPmchVyCH4KDkOW
	 goW4jWjdsKD3JfUZ9T971WkPJ4n/FrazqHADVxfuctSt+WfWlOoC474YSz7RISo+7sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBKyS7WH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045FD606A688;
	Fri, 18 Dec 2026 05:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBKyS7WH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73AC91F000E4;
	Fri, 18 Dec 2026 05:45:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797572742;
	bh=ZtlYDmg1squ58oFyaZiZtpKShKLkIOVz7xV+bWyJKjc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JBKyS7WHU5jFSCmjageCGvriUHUpQDwLfAPsXqIRJQt2ckmZX56g7f0BqneRQqi6b
	 vpafYcoOcQUN2LdLIQ7wPT14OisTAiMTLRs7QiO/qElbS2rj4GbH/XCFD0wGGRka12
	 JYi+G2NIyCq1FhhItNLEVEtNSKPeuXnNiJCsTrKXnm51i/jWX3MgT1fS5ZH2sXWPzW
	 O1CUg4iuDdRC0WS97VyvS8dTL8vPTVDCNtV2Ymldu2i9a1lXZLpHdNWvXuUCxkdM1S
	 ur0uI9m2HRdW11X4S5sIpRfwjo8bHCj5GJb2Vq026wYbybITbUoBjyIUQncemPYuXu
	 8EJpEoh0ptLAg==
Message-ID: <sashiko-outbox-276783@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 9/9] Docs/ABI: Add sysfs entries for hid-msi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261218052854.3224704-9-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
 <cover.1797555152.git.derekjohn.clark@gmail.com>
 <20261218052854.3224704-9-derekjohn.clark@gmail.com>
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
Date: Fri, 18 Dec 2026 05:45:42 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] Docs/ABI: hid-msi gamepad_mode/mkeys_function return -EINVAL,
  not unsupported
- [Low] Docs/ABI: hid-msi reset entry contradicts itself on factory
  reset vs flash
- [Low] Docs/ABI: hid-msi commit entry falsely states RGB writes reach
  MCU at once
--

commit dcf2ff63a147b451f3873982baf810c9daf8af3b
Author: Derek J. Clark <derekjohn.clark@gmail.com>

Docs/ABI: Add sysfs entries for hid-msi

This commit adds sysfs ABI documentation for the hid-msi driver's HID
and RGB LED attributes and registers the new file in MAINTAINERS.

> diff --git a/Documentation/ABI/testing/sysfs-driver-hid-msi b/Documentati=
on/ABI/testing/sysfs-driver-hid-msi
> new file mode 100644
> index 0000000000000..b045699c5551d
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-driver-hid-msi
> @@ -0,0 +1,293 @@
> +What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface nu=
m>/<hid-bus>:<vendor-id>:<product-id>.<num>/gamepad_mode
> +Date:		December 2026
> +KernelVersion:	7.3
> +Contact:	linux-input@vger.kernel.org
> +Description:	This controls the operating mode of the gamepad interface.
> +
> +		Values are xinput, dinput or desktop. A value the driver has no
> +		name for reads back as "unsupported".

[Severity: Low]
Can gamepad_mode (and mkeys_function below) actually read back as
"unsupported"?

gamepad_mode_show() and mkeys_function_show() query the MCU via
claw_hw_output_report() and return any error immediately.  When the MCU
reports an unrecognized value, claw_gamepad_mode_event() rejects it with
-EINVAL before updating drvdata:

drivers/hid/hid-msi.c:claw_gamepad_mode_event() {
	...
	if (cmd_rep->data[0] >=3D ARRAY_SIZE(claw_gamepad_mode_text) ||
	    !claw_gamepad_mode_text[cmd_rep->data[0]] ||
	    cmd_rep->data[1] >=3D ARRAY_SIZE(claw_mkeys_function_text))
		return -EINVAL;
	...
}

Reads therefore fail with -EINVAL instead of reaching the "unsupported"
branch.  Should both entries document -EINVAL rather than "unsupported"?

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
> +		-EBUSY while the device is suspended. The MCU reloads the
> +		profile stored in flash, so settings that were never written
> +		with commit are lost.

[Severity: Low]
Does reset restore factory defaults or reload the profile saved in flash?

These two sentences contradict each other: resetting to factory defaults
wipes committed flash settings, while reloading the flash profile keeps
them and only drops uncommitted changes.  Userspace callers cannot tell
from this description whether committed settings survive a reset.

[ ... ]

> +What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface nu=
m>/<hid-bus>:<vendor-id>:<product-id>.<num>/commit
> +Date:		December 2026
> +KernelVersion:	7.5
> +Contact:	linux-input@vger.kernel.org
> +Description:	Copies the working copy of the MCU settings into flash.

[ ... ]

> +		The settings covered are the M button mappings, the rumble
> +		intensities, and the RGB effect, color, brightness and speed.
> +		Writes to those attributes reach the working copy at once, and
> +		only this attribute makes them survive an MCU power loss. The
> +		enabled attribute is driver state with no matching field in the
> +		MCU, so it is not covered on its own, and disabling RGB reaches
> +		the MCU as an all-off frame that a commit does store.

[Severity: Low]
Do writes to the RGB attributes reach the MCU working copy at once?

effect_store(), enabled_store(), speed_store(), and
claw_led_brightness_set() queue delayed work on drvdata->rgb_queue
instead of writing immediately.  This contradicts both the RGB entries
below and the -EAGAIN note in this entry for pending RGB updates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797555152.gi=
t.derekjohn.clark@gmail.com?part=3D9
