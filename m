Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812828;
	b=wt3CjH/z5n/yj3R3ITTLIUg6CPiodI1oj3qsReFXRO2fUA/bQQFxcWYnw6JXe9YILQt1
	 /L5d8CW4MSkf0hZpjfOicJmXLWtwFHPdHG5v/+DKHhfQTbzfFBv5f8i9+0wp/jAhVESsa
	 4bSIoF5EosztUzT9mMgEdPpdbVTK3jKb+tHP5t2hC3+Z72FKYu1/XDzeEgWi8kDMR/cpe
	 5Lhtce+2V2+DSVJEt5IzCImMRDpvt2VwTp0eEka074VA5gMSNogvS9Rtu0TIa8WE0wRUU
	 c4PkGi+LdtrEFdAdo8XCAHxtBLcreqX24lL6AqQHFeXoEp70/kl6/uDss+soXlpZF9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812828;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MDg+QtSsVzoDVMgQtEZpBIJa/VB/ET7o/waLJuSVvgo=;
	b=VsmYyUpP0wghuEqRgFFPRjiSapALp5iODX/rwMs5dHWM/vMJpre6eDrqTYT8e6zNYLXh
	 xWhfecfuxYEyH7N2JukHDUYpRbj7JdDmR1y2fvEr41eZJximcKaKWlYkS3uSwxnoiWsLt
	 rOHhXFvgTXX9Uo593HOvBwbiiRHwDycpOtBAp0O+Lm1j/5ghPvGuA41A/ITRyODvMrZP2
	 DpKuqV3uM3Xa375PZcWwmR5XNnidi3YQNd/+uFsBRVwk093ayiWVH/4A68HAw7udLCV37
	 2JohPAz7o4JCmjAswHRSxAp+6DfpCdyJSXHxRN7qMELIFGevDIeJ89CJX3CMYSIh+/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B+/orCW1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 470F9606A336;
	Wed,  9 Dec 2026 10:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+/orCW1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F3D01F00A15;
	Wed,  9 Dec 2026 10:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812827;
	bh=MDg+QtSsVzoDVMgQtEZpBIJa/VB/ET7o/waLJuSVvgo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B+/orCW1hWA0xYir/gQBKE8CIXfYH3Zsqn0G0j1XFivDrb5TbRBax11RTZ+v+WuOt
	 B4XYXTdC7Z9W4CsrRuTeaeu2aHQLfVy1wKxa/OzUzb22Ccn9rToc9LhmOhcgPbEh3h
	 ipv1iluYarSE9zWN5edO3nGLuPsdt/+yAQCfQUUdjD+l+yjEcv3aKlt0Gv7c5UJIjk
	 I2/gEwoZxA86PAkir2ZohHvZPx1mHvjioGO7NII21QRWZrCa26UR41dXky7aWypyrD
	 VqKLvRZLuqkaYKMBdTW805xIwZTx+5uS5A0HBj+aMJ92/xUbOzmNKCkrtPOLRWJVaL
	 BCwWXKgB23lfg==
Message-ID: <sashiko-outbox-258532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] Input: imx_sc_key - add wakeup support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Ghetu" <stefan.ghetu@nxp.com>, linux-input@vger.kernel.org
Cc: imx@lists.linux.dev, Frank.Li@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261209102508.253777-1-stefan.ghetu@nxp.com>
References: <20261209102508.253777-1-stefan.ghetu@nxp.com>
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
Date: Wed, 09 Dec 2026 10:40:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] Input: imx_sc_key: missing PM ops to gate SC_IRQ_BUTTON on
  wakeup
- [Medium] input: imx_sc_key - pm_wakeup_event() uses 0ms timeout before
  debounce work
--

commit a6fc4c63032dfdcfd4291a6f4167a54a57ed4779
Author: Abel Vesa <abelvesa@kernel.org>

Input: imx_sc_key - add wakeup support

This commit calls devm_device_init_wakeup() in imx_sc_key_probe() when the
"wakeup-source" device property is present, enabling the wakeup source for
the i.MX SCU key device.

> diff --git a/drivers/input/keyboard/imx_sc_key.c b/drivers/input/keyboard=
/imx_sc_key.c
> index a575e4d787b07..e22c330114056 100644
> --- a/drivers/input/keyboard/imx_sc_key.c
> +++ b/drivers/input/keyboard/imx_sc_key.c
> @@ -151,6 +151,12 @@ static int imx_sc_key_probe(struct platform_device *=
pdev)
>  	priv->input =3D input;
>  	platform_set_drvdata(pdev, priv);
> =20
> +	if (device_property_read_bool(&pdev->dev, "wakeup-source")) {
> +		error =3D devm_device_init_wakeup(&pdev->dev);
> +		if (error)
> +			return error;
> +	}

[Severity: Medium]
Does activating this wakeup source expose a 0 ms timeout bug in
imx_sc_key_notify()?

When the SCU reports a button event, imx_sc_key_notify() schedules
priv->check_work after DEBOUNCE_TIME (30 ms) and calls
pm_wakeup_event(priv->input->dev.parent, 0).  Passing 0 makes
pm_wakeup_ws_event() deactivate the wakeup source right away.

As a result, the pm_relax() call on key release in imx_sc_check_for_events()
is always a no-op, and CONFIG_PM_AUTOSLEEP can re-enter suspend in
try_to_suspend() during the 30 ms debounce window before EV_KEY is reported.

Passing a non-zero timeout to pm_wakeup_event(), or using pm_stay_awake()
with pm_relax() on all non-rescheduling exits of imx_sc_check_for_events(),
would keep the system awake until debounce completes.

> +
>  	error =3D imx_scu_irq_group_enable(SC_IRQ_GROUP_WAKE, SC_IRQ_BUTTON,
>  					 true);

[Severity: Medium]
Should SC_IRQ_BUTTON be disabled during suspend when wakeup is not enabled?

imx_sc_key_probe() arms SC_IRQ_BUTTON in SC_IRQ_GROUP_WAKE unconditionally,
and imx_sc_key_driver defines no PM suspend or resume callbacks.

Because the SCU mailbox IRQ uses IRQF_NO_SUSPEND and imx_mu_isr() and
imx_scu_irq_work_handler() call pm_system_wakeup() unconditionally, pressing
the button still wakes the system even when wakeup-source is absent from DT
or userspace writes disabled to power/wakeup.

Adding PM suspend and resume callbacks to disable SC_IRQ_BUTTON on suspend
when !device_may_wakeup(dev) and re-enable it on resume would make
wakeup-source and power/wakeup actually control hardware wakeup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209102508.2537=
77-1-stefan.ghetu@nxp.com?part=3D1
