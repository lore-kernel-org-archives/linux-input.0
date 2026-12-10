Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926444;
	b=UJmzLXLnXQyceqBZzwBNfQJrz66nyf0R+AIjfZd78GyPQa4Lok1QXebO2PWAe26NLOMn
	 1l3GUTnTaSUQH7E1jTv4zY/vYHRiz6lfVhAj52QffPNgTQ8wes2OpWv+PQu7Moxdl/3EJ
	 Zz94XYErnL8B3WfGO8PLS0mXQXFaqEXlq9T33zBAQsNTGuhnUKemlQBeitH9/gXDY/HFx
	 TtQUZaiy3I2AyCTxlCHteXvcdRQpoH+q6hKyTmoSKYlSASBngGHj40Gt7uprdB4HcHDm9
	 wtoWcq5uqToZoKuu36lScEQltxdCyMYBfwz9JK/DEzPIX9YEaghzSVOX2AVo4paCaQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926444;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bu9KufCPNKjS3alGePEWvrxCuc8VFiGSi91QOue/Jls=;
	b=sQDIe+4gLWa0nuKtBLqTyVCdY/7kOW8sPKE8cXFGirtAfNDpnMnDKKY5B9gz2DNO+1c1
	 xFz4wG4YrEA/UGpE+3d3wIr0MXezm73H26xx/Gd7Tk5s7p6+dqf1x8AmWpIByTkyCEzOp
	 oQrPVqa+yB2NySJ0dt41MLHH/UMK6ehFdnkT72Bu070ih+gOzWKmrekO5UAhPbFTIdNHh
	 FIDfM46GbL6TzBWSp4JqNifkxNMrHc3X0o6aBgfeGTHBO57g1nCMU44y0uqgY/N8Gu2BH
	 l+j2VNCNVH7mzJyAEmfzcY41YPUFZzUH3aWmmvrjemyLd9L6I+bOGUzAJVnyioW5CSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0Yd+XBZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0810606A696
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0Yd+XBZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 551031F0092B;
	Thu, 10 Dec 2026 18:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926444;
	bh=Bu9KufCPNKjS3alGePEWvrxCuc8VFiGSi91QOue/Jls=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P0Yd+XBZ+iaO5HrAR3wy70N+sRbtRuAj++XrT+YqLVgcHd8JnwFdc92ttp/IQSzUU
	 CzRu1ce3qGx5omWA3cuDS19COtbXI5K0r9vrqt3VHZuQzP8KDznC5uR4RMHXrcv+UA
	 YwHpSdyqiBQ+aGCAYonbzdeVsv7GzUbmlZQBKUoN3JBqko4mr+b0VE2/bV3JFF4a2f
	 WDulAVyXyRnHEq1UWKRgLZu36UvuYaXhMB3h6+nn88Fe9MwqZWpp4gledsh32qTaD6
	 EDyk5Qo1doR3ZLelrYWZNSSKvCZctYkLohtC99QRBOsAFPzFD3BDlN6J9AGkSL3FZV
	 uHxkCEVMOoZhA==
Message-ID: <sashiko-outbox-261813@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 10/19] HID: asus: add support to force feedback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261210175858.68422-11-denis.benato@linux.dev>
References: <20261210175858.68422-1-denis.benato@linux.dev>
 <20261210175858.68422-11-denis.benato@linux.dev>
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
Date: Thu, 10 Dec 2026 18:14:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] HID: asus: missing hid_hw_power() around ally_ff_output()
  transfers
- [Medium] HID: asus: missing suspend quiesce and resume sync for Ally
  force feedback
- [Low] HID: asus: hid_asus_ally_probe() calls ally_ff_off() after
  registering input
--

commit 5f424201decd2ebfa3c92fa77fe41401bfb89b0d
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add support to force feedback

This commit adds FF_RUMBLE force-feedback support for the ASUS ROG Ally X
gamepad interface using a workqueue to send vendor-specific output reports.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 07b3fb6f7bc47..e55aaf96ba76c 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -2252,6 +2284,84 @@ static struct input_dev *ally_x_alloc_input_dev(st=
ruct hid_device *hdev,
>  	return input_dev;
>  }
> =20
> +static int ally_ff_output(struct hid_device *hdev, const void *buf, size=
_t len)
> +{
> +	u8 *dmabuf __free(kfree) =3D kmemdup(buf, len, GFP_KERNEL);
> +
> +	if (!dmabuf)
> +		return -ENOMEM;
> +
> +	return hid_hw_output_report(hdev, dmabuf, len);
> +}

[Severity: Medium]
Can ally_ff_output() fail with -EHOSTUNREACH when the USB HID interface is
runtime-suspended?

usbhid_output_report() submits usb_interrupt_msg() directly without taking a
USB autopm reference or setting HID_OUT_RUNNING, and usbhid_open() releases
its autopm reference before returning.  With USB autosuspend enabled,
ally_ff_work_fn() after an idle interval (or ally_ff_quiesce() on unbind)
can submit a report after usb_suspend_both() clears udev->can_submit,
causing rumble effects to be dropped or vibration to stay stuck on.

Wrapping non-resume callers such as ally_ff_work_fn() and ally_ff_quiesce()
in hid_hw_power(hdev, PM_HINT_FULLON) and PM_HINT_NORMAL, like
asus_kbd_set_report() does, would prevent transfers against a suspended
interface.

[ ... ]

> @@ -2480,6 +2606,14 @@ static struct ally_intf *hid_asus_ally_probe(struc=
t hid_device *hdev)
>  			hid_err(hdev, "Failed to create Ally X gamepad device.\n");
>  			return ERR_PTR(ret);
>  		}
> +
> +		/*
> +		 * This is the interface that owns the rumble output report.
> +		 * Failure to silence it is not fatal.
> +		 */
> +		ret =3D ally_ff_off(hdev);
> +		if (ret < 0)
> +			hid_warn(hdev, "Failed to disable force-feedback: %d\n", ret);
>  		break;

[Severity: Low]
Should ally_ff_off() be called before ally_x_setup_input() registers the
gamepad?

ally_x_setup_input() sets intf->ff.live to true and exposes the evdev node
to userspace before probe sends the initial silence report, so an early
userspace rumble request can race with ally_ff_off() and be silently
cancelled.  Since hid_hw_start() has already run, silencing the hardware
before calling ally_x_setup_input() avoids this race.

[ ... ]

> @@ -2502,6 +2636,13 @@ static int hid_asus_ally_reset_resume(struct hid_d=
evice *hdev, struct ally_intf
>  		return 0;
> =20
>  	ep =3D ally_get_endpoint_address(hdev);
> +	if (ep =3D=3D HID_ALLY_X_INTF_IN) {
> +		ret =3D ally_ff_off(hdev);
> +		if (ret < 0)
> +			hid_warn(hdev, "Failed to disable force-feedback: %d\n", ret);
> +		return 0;
> +	}
> +
>  	if (ep !=3D HID_ALLY_INTF_CFG_IN)
>  		return 0;

[Severity: Medium]
Does force feedback need to be quiesced on system suspend and synchronized
on resume?

asus_driver has no .suspend callback, and input_dev_suspend() does not stop
EV_FF effects or ff-memless timers.  Because ally_force_feedback_off uses a
long sustain (0xFF) and loop count (0xEB), active motors keep vibrating
across suspend and non-reset asus_resume(), and an unquiesced
ally_ff_work_fn() can still submit a blocking usb_interrupt_msg() after
hid_suspend() has ceased I/O.

In hid_asus_ally_reset_resume(), ally_ff_off() also runs without stopping
ally_ff_work_fn() or clearing pending magnitudes in intf->ff.packet:

reset_resume                      kworker
hid_asus_ally_reset_resume()
  ally_ff_off(hdev)
                                  ally_ff_work_fn()
                                    report =3D intf->ff.packet
                                    ally_ff_output(...)  <-- restarts rumble

Adding a .suspend callback that clears intf->ff.live, cancels intf->ff.work,
resets pending packet state, and calls ally_ff_off() (with resume
re-enabling intf->ff.live) would handle both suspend and reset_resume
cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175858.6842=
2-1-denis.benato@linux.dev?part=3D10
