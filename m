Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135844;
	b=5sbNNCDGqpjXVhPcsQ16Idbmkhy4i5B9s7euGfSOm6do4IIR2N0MO/AJQJEPJk0X0/t5
	 PZaWGVIcZPLXkJmUyLHkkD4LJHcnWIGiSE2PN+YVkfJme6XabfLm/sOZywoX86gTLEfTK
	 W6THY81i5qu1fS9VMFEjhbt+nzYFackwBewR82PBiAT8Q06jH3l96HAbMiZIj+bUVg/ji
	 k0fI4at2c069n+Oym5j3KaRAizOkR5zvHPOccVeEpqaVW9mgkUgiqmD7ToaaUa8//E2Fc
	 It15sz/qqEfEROn6FJFnqA05qL/gfkRZlbkNM+9lrQsp26oxTqCK+x9iPHllheLSCYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135844;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VQ77g1RGunMyOrIIg0A4iDOg71Q6boVvjj/HOzhGrhg=;
	b=dclRnqk9UUvevVj5clGVmGpEG5tTp+T52oHbmONitI/lnxWT6+fn+ueEYNooa4b44hJc
	 V2fQ3wH/hBXiqvCEtNM+sv1P+ynSTZtHLNpNaLzCxqR+JG8HXSLYWR2GE/MOIp6Jq6dm0
	 fs/S4gNSNpdnhM+is1IgNM1cA4R5vLqnXRKRpet6vDjWXvO4l87a+cE1jKnsj2XNcxiyi
	 o2TnurWlv+zjxtWd8/PIKu+wkuG3vo5mCTNI9E2QFMYgY7+z8dZ6BrOJCNV/OClmkMf1I
	 sV3mH6u/Orhi5bT048jUGLE8IQbzoVM5xeKPAhcJVrAurv4ZF3ZLpH+3nLNLS/lA8lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtSQeg1g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0996606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 04:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtSQeg1g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DACF1F00936;
	Sun, 13 Dec 2026 04:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797135844;
	bh=VQ77g1RGunMyOrIIg0A4iDOg71Q6boVvjj/HOzhGrhg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AtSQeg1gjDmXAa3i9IDjC+b4UtSlUByubNjkf/s6DGjld19mA5ryfY+4rVi5YAzq/
	 qUPnyxWPVvUBxZIPukCpx3CaOEb9OwSZd20lJ/zlcbiXcugeivvC8pYxfjntksO0YI
	 6a1OrnxyV/krrqvTptm1Hh4gsW5VTagqZ1BP/KdnPv0D10+JRpAzqzn4mCcsBVt/Lk
	 33CUcUPJ7zL95MMDhsweDASqL/o+XJKk9AxetIbqohz3qmZNmmjgJUCXYhO9mCl2Q+
	 HcJkZFehcvQhuo6Aq3J6UpSmYRMEB6sZcKCd52f7pdIQQhPkX3Yc6DRli0A+WnBRb2
	 CuL80IyJPI2Mw==
Message-ID: <sashiko-outbox-266276@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] HID: flydigi: add driver for Apex 5
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mirian Shilakadze" <mirian@msh.ge>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213040946.80995-2-mirian@msh.ge>
References: <20261213040946.80995-1-mirian@msh.ge>
 <20261213040946.80995-2-mirian@msh.ge>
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
Date: Sun, 13 Dec 2026 04:24:03 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] HID: flydigi: battery_present never cleared after wireless
  disconnect
- [Medium] HID: flydigi: missing PM callbacks leave polling work active
  across suspend
- [Medium] HID: flydigi: missing hid_hw_power() around
  hid_hw_output_report()
- [Low] HID: flydigi: missing reset_resume breaks hid-generic input
  renegotiation
--

commit c28e23818ce7317aa67227a0b723a8b63dc2fb30
Author: Mirian Shilakadze <mirian@msh.ge>

HID: flydigi: add driver for Apex 5

This commit adds a HID driver for the Flydigi Apex 5 gaming controller over
its USB dongle and cable, polling the vendor HID interface to expose battery
status as a power supply while passing through the keyboard/mouse interface.

> diff --git a/drivers/hid/hid-flydigi.c b/drivers/hid/hid-flydigi.c
> new file mode 100644
> index 0000000000000..687170ff4c286
> --- /dev/null
> +++ b/drivers/hid/hid-flydigi.c

[ ... ]

> +	buf[0] =3D report_out->id;
> +	memcpy(&buf[1], frame, frame_len);
> +
> +	ret =3D hid_hw_output_report(drvdata->hdev, buf, report_len);
> +	kfree(buf);

[Severity: Medium]
Does this need hid_hw_power() around hid_hw_output_report() for USB runtime
autosuspend?

usbhid supports autosuspend and usbhid_open() drops its runtime-PM reference
immediately after starting interrupt-IN polling, so the USB device can
autosuspend between polling intervals when no other interface keeps it awak=
e.
Because usbhid_output_report() calls usb_interrupt_msg() without acquiring a
runtime-PM reference, polling fails with -EHOSTUNREACH once suspended and an
in-flight transfer can race with hid_suspend().

Wrapping hid_hw_output_report() with hid_hw_power(drvdata->hdev,
PM_HINT_FULLON) and PM_HINT_NORMAL (coordinated carefully with any .suspend
callback to avoid runtime-PM deadlocks) would prevent this.

[ ... ]

> +	spin_lock_irqsave(&drvdata->lock, flags);
> +	changed =3D !drvdata->battery_present ||
> +		  drvdata->battery_capacity !=3D battery_capacity ||
> +		  drvdata->battery_status !=3D battery_status;
> +	drvdata->battery_capacity =3D battery_capacity;
> +	drvdata->battery_status =3D battery_status;
> +	drvdata->battery_present =3D true;
> +	spin_unlock_irqrestore(&drvdata->lock, flags);

[Severity: Medium]
Should battery_present be cleared when the wireless controller disconnects
from the 2.4 GHz USB dongle?

This is the only write to drvdata->battery_present, and flydigi_request_wor=
k()
does not track unanswered info polls or send failures.  When the controller
powers off or leaves wireless range while the dongle remains attached, the
power supply permanently reports PRESENT=3D1 with stale capacity and status
and never notifies userspace with power_supply_changed().

[ ... ]

> +	ret =3D flydigi_send_cmd(drvdata, cmd, NULL, 0);
> +	if (ret)
> +		hid_dbg(drvdata->hdev, "failed to send cmd 0x%02x: %d\n",
> +			cmd, ret);
> +
> +	queue_delayed_work(system_dfl_wq, &drvdata->work,
> +			   msecs_to_jiffies(delay_ms));
> +}

[Severity: Medium]
Can this work item keep firing and submitting URBs across suspend?

drvdata->work runs on system_dfl_wq, which is not freezable, and
flydigi_driver omits .suspend, .resume, and .reset_resume callbacks.  During
hid_suspend(), hid_cease_io() only kills usbhid's own URBs and does not stop
drvdata->work or the transient URB from usb_interrupt_msg(), so a poll can
remain in flight during suspend and keep waking up to fail with -EHOSTUNREA=
CH
while suspended.

Without resume callbacks, battery state can also remain stale for up to 30
seconds after resume.

[ ... ]

> +static struct hid_driver flydigi_driver =3D {
> +	.name =3D "flydigi",
> +	.id_table =3D flydigi_devices,
> +	.probe =3D flydigi_probe,
> +	.remove =3D flydigi_remove,
> +	.raw_event =3D flydigi_raw_event,
> +};

[Severity: Low]
Is a .reset_resume callback needed here to match hid-generic on the
keyboard/mouse interface?

flydigi_driver binds to all HID interfaces of the device and passes the
non-vendor interface through in place of hid-generic.  Unlike
hid_generic_reset_resume(), which calls hidinput_reset_resume() when
hdev->claimed & HID_CLAIMED_INPUT, leaving .reset_resume unset skips input
state renegotiation (such as scroll resolution multipliers) after a USB
reset-resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213040946.8099=
5-1-mirian@msh.ge?part=3D1
