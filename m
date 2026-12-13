Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198109;
	b=e5tXhNHQjD6qy+LjMgI97VaSa1nCUrUeJDwZPzVCNWD5nmGVaEP7zea68BN4lhtzzNYh
	 jxoEsvY6UGJE8hTK4rSArG0JEJ5FS26adqXTWbK8zwsH3ptQliJkvb8lcTLfZZzcLd774
	 htxspyM8lRHOwuP5jZkfqkA4EMSZAyjhOJgU0d73l+gKFRFmtlLQYEbndbrBmGn/CV8IX
	 enXA/mkH4CEt0TX9JxDVvBHGysCnaetxT5WDxTWBz8U/vFJsp1yoS5GW2oYy8KdijzZTL
	 dLv+GQzzIkrkME+fR3+Vo3dADwd++L97p3Y6O68V/lPhHEoEO2xZfjs+/2dYi8IeaXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198109;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=49k6OHhYZe6Y9jEzq72e3XZDdffgVm2aOL6RFWbHvPw=;
	b=QYpDv5xJbIhSsUkqWpFB82MFxfnnHBd5EDy9ylewyJV15JwRIkwJS9uGOQHydiJqL67l
	 lea9Pidgsjx1RP30PJd4JeX82+Cw1TWf20XE3OSy+husaljZCLknq/rczkETXzZRiDPK3
	 Kjbb9H6HcGgdfh8IIdfD7PuN61uQMIfg+fnzbbCAlRqs56J0h9nBDctEvFs8fp9Ewm8bE
	 KqoFkfN7zmYywJylEEXKr8zrNtJrhjyrHeeCdN158axrevYtLFThSxiBsOgm+Pob6QChv
	 ZS04yDP02vq1447jdbHU3ehbaLOee/MCx7hRhw71kgQNVH7DFI8YFq5KAjbuIY1vFZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aLGI/XUM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864FD606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 21:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLGI/XUM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 024F11F00936;
	Sun, 13 Dec 2026 21:41:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198109;
	bh=49k6OHhYZe6Y9jEzq72e3XZDdffgVm2aOL6RFWbHvPw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aLGI/XUMBZpWC+pQOtL/b00f8fquojXGK28Z5DJM42QU5j6ABgDwbmosVbiKuYmWB
	 qsusY7XIPaP3zacX1DTVu/ls9eDD4oQMGu2P4utyOT6CAaikUDT3l5Lje6mZsBkF/P
	 RkTII6HH6QO4cZZhZDcsJngkmJ1Oj4fCFTgqCU/zM8o+MZrud9ypNOXBUpX4ahThX8
	 buK+PM35MsqPujVp2hzaGpuBkNVUWC19vSWuDRxvD6vkJ/tqHDL6WUyOgYwEeEcWHq
	 u8/yViGRw9ge003bV2u+7TS9uAEJ116JWNgAXRs9ytdSFJMzL+OUEHXyxN4UaTPUYY
	 8B6UwL46sDhVw==
Message-ID: <sashiko-outbox-267308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 11/20] HID: asus: add support to force feedback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213212922.68817-12-denis.benato@linux.dev>
References: <20261213212922.68817-1-denis.benato@linux.dev>
 <20261213212922.68817-12-denis.benato@linux.dev>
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
Date: Sun, 13 Dec 2026 21:41:48 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] HID: asus: leftover FF silence feature report in
  hid_asus_ally_init()
- [Medium] HID: asus: missing hid_hw_power() around ally_ff_output()
  transfers
- [Medium] HID: asus: missing suspend quiesce and resume sync for Ally
  force feedback
--

commit 457ce89236bcd0604655f7a61d7b3db31d2ca64a
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add support to force feedback

This commit adds FF_RUMBLE force-feedback support for the ROG Ally X
gamepad interface using input_ff_create_memless() and a workqueue that
sends vendor output report 0x0D.  It also silences force feedback during
probe, reset-resume, and teardown.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 338ec85eb9a11..1d26878d5f548 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -2294,6 +2326,84 @@ static struct input_dev *ally_x_alloc_input_dev(st=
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
Does ally_ff_output() need hid_hw_power() around hid_hw_output_report() for
callers outside PM resume?

usbhid_output_report() submits usb_interrupt_msg() without calling
usb_autopm_get_interface(), and usbhid_open() drops its autopm reference
before returning, so keeping the gamepad evdev node open does not prevent
runtime autosuspend.  When the interface autosuspends, a deferred transfer
from ally_ff_work_fn() or a stop report from ally_ff_quiesce() on unbind
fails with -EHOSTUNREACH, dropping rumble updates or leaving vibration
stuck on.

Wrapping non-resume callers such as ally_ff_work_fn() and ally_ff_quiesce()
in hid_hw_power(hdev, PM_HINT_FULLON) / hid_hw_power(hdev, PM_HINT_NORMAL),
like asus_kbd_set_report() does, would avoid this without interfering with
hid_asus_ally_reset_resume().

[ ... ]

> @@ -2534,6 +2660,17 @@ static struct ally_intf *hid_asus_ally_probe(struc=
t hid_device *hdev)
>  		hid_asus_ally_init(hdev);
>  		break;
>  	case HID_ALLY_X_INTF_IN:
> +		/*
> +		 * This is the interface that owns the rumble output report.
> +		 * Silence it before the gamepad is registered: once the evdev
> +		 * node is live an early userspace rumble request could race
> +		 * with the initial silence report and be silently cancelled.
> +		 * Failure to silence it is not fatal.
> +		 */
> +		ret =3D ally_ff_off(hdev);
> +		if (ret < 0)
> +			hid_warn(hdev, "Failed to disable force-feedback: %d\n", ret);
> +
>  		ret =3D ally_x_setup_input(hdev, intf);

[Severity: Medium]
Should the leftover ally_force_feedback_off transfer in hid_asus_ally_init()
be removed now that HID_ALLY_X_INTF_IN silences rumble via ally_ff_off()?

hid_asus_ally_init() still runs on HID_ALLY_INTF_CFG_IN during both probe
and reset-resume and sends the same payload as a HID_FEATURE_REPORT:

drivers/hid/hid-asus.c:hid_asus_ally_init() {
	...
		if (hdev->product =3D=3D USB_DEVICE_ID_ASUSTEK_ROG_NKEY_ALLY_X) {
			ret =3D ally_gamepad_send_packet(hdev, ally_force_feedback_off,
						       sizeof(ally_force_feedback_off));
			if (ret < 0)
				hid_err(hdev, "Ally failed to init force-feedback off: %d\n", ret);
		}
	...
}

If the config interface rejects report 0x0D as a feature report, this logs a
spurious error on every probe and reset-resume.  If the MCU acts on it,
HID_ALLY_INTF_CFG_IN and HID_ALLY_X_INTF_IN probe and resume independently,
so hid_asus_ally_init() can run after the gamepad is registered and cancel
active userspace rumble, reintroducing the race the comment above avoids.

[ ... ]

> @@ -2561,6 +2698,13 @@ static int hid_asus_ally_reset_resume(struct hid_d=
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
Can active force feedback keep vibrating across suspend and race with
hid_asus_ally_reset_resume()?

asus_driver has no .suspend callback, and input_dev_suspend() does not stop
EV_FF effects or ff-memless timers.  Because ally_force_feedback_off sets a
long sustain and loop count, active motors keep vibrating across suspend
and non-reset asus_resume().  Meanwhile intf->ff.live stays true and
intf->ff.work is never cancelled before hid_suspend() ceases I/O, so a
pending work item can submit a blocking usb_interrupt_msg() to a suspending
or suspended USB device.

On reset-resume, hid_asus_ally_reset_resume() also calls ally_ff_off()
without locking intf->ff.lock, cancelling intf->ff.work, or clearing
intf->ff.update and the stored magnitudes:

CPU0 (resume)                       CPU1 (kworker)
hid_asus_ally_reset_resume()
  ally_ff_off(hdev)
    hid_hw_output_report(...)
                                    ally_ff_work_fn()
                                      report =3D intf->ff.packet
                                      ally_ff_output(...)
                                        <-- stale rumble re-enables motors

Quiescing force feedback in a .suspend callback (marking intf->ff.live
false, cancelling intf->ff.work, clearing pending magnitudes, and calling
ally_ff_off()) and re-enabling intf->ff.live on resume would handle both
paths cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213212922.6881=
7-1-denis.benato@linux.dev?part=3D11
