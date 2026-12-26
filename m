Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798327355;
	b=acyLsrD2WMYpbJ9j91XHWpd/YoKHNAabPBdP5maP8ceZLCknA6eOV6gvV1/2pRh1A1Km
	 pv4b8+cXbvqCSbsEMSXLr82QgQQCwovp2TiWkOMGtKbLe+BiUrkgemzyk4FnjlWHQ9xmz
	 POvhXgmvrC2lUCFYoCOPTIjUmWXwe8m5o7wKux7re0WjyDeOgiYn++Vz6UCSzyq7EVTeC
	 Bh57Lm5/JZ2ryEMZK9/McLDH4L3PwAsbMHhpt9CCxlwOt7U3q04s3XMk8fbMO+BycaMct
	 hhpPm1m4JNGkIsZXI5/NuJTMljp2tbUqcxFgrDvFcKQu6W3HLSjvsgfXJyTp2EwJG0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798327355;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zjTdp3x1YnIRJEY1RSrLCCkkAy5dPk4f9iX0y8fRV3A=;
	b=yezV5ldQgm9zmjjIZ8BYOvo/Vnls5GjYrAbQ5GuLUEAfcfmB66A58HJT5yoeG1/X95nm
	 TU/KctUj7g3DbfIVbKvpW61oWFGPmraoXreKDBAtST88hCMF4u2PGA25aeu3GnMCUVKvi
	 8LgWwMDO0wLL4Mf4/+glLXGr4do155ciliYAwl7ffNTj1Am3esGKhOgAJN++WciDEYYN5
	 U/OWxRMVXymqAY2paB9hSz61SXu04gtwBGa7+NgUFfu4+xVwV5YAYfYf48Ji4aoo9U8mu
	 a2u/TtUa/8KHSN8axaRdvONPRU7Z4/gGaFdlvLVgVTu4QCnUn1zW6YMJd6IIE3FffKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ivNMxDCj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1899606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 23:22:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ivNMxDCj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CC791F000D9;
	Sat, 26 Dec 2026 23:22:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798327354;
	bh=zjTdp3x1YnIRJEY1RSrLCCkkAy5dPk4f9iX0y8fRV3A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ivNMxDCjlwfYj9jEZnqtCBDLDPHnD81AP4cSvryQDEHtCDulRJPDmhpRSWnJP0MkZ
	 v/u0duk0oupHilkKBBdXfWWdUflLR/cACKHReE+X5IS+zkdmI04Cqz/lVHGHUpRWGo
	 4Q8yTAp4VN1lmwl7g6jPbMJiKvzZl/BNbZ/oBA3+1tqFqFzkn6LUFlIsv9wi+dVzi0
	 wJRtY8yFHxluSpsMH/dJfLPzyqx8RmYLcqMdLpX42S0uW68MBx9N8ssBV74aYFGbGX
	 mH0GZEvT5zE9VXu2oJFMrCzOYM7+TFUfCQ9THiwBg4wnsk/xYT0e4cDl+kOYyQZrgf
	 Yxath/dLXgEIg==
Message-ID: <sashiko-outbox-289293@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Input: xpad - support the trigger motors of Xbox One
 controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gabriel Aguiar" <gabrielaguiar96@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261226-ff-trigger-rumble-xpad-1@gmail.com>
References: <20260731054159.1982164-1-guillaume.casal.42@gmail.com>
 <20261226-ff-trigger-rumble-xpad-0@gmail.com>
 <20261226-ff-trigger-rumble-xpad-1@gmail.com>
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
Date: Sat, 26 Dec 2026 23:22:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] input: xpad: build fails with undefined FF_TRIGGER_RUMBLE in
  xpad.c
- [Low] input: xpad: trigger rumble scales to 0..127 instead of 0..100
--

commit 534ceffae37a40b03c290679f0c6be11fd17074f
Author: Gabriel Aguiar <gabrielaguiar96@gmail.com>

Input: xpad - support the trigger motors of Xbox One controllers

This commit adds FF_TRIGGER_RUMBLE support for Xbox One controllers in
xpad_play_effect() and advertises the capability in xpad_init_ff().

Link: https://lore.kernel.org/linux-input/20260731054159.1982164-1-guillaum=
e.casal.42@gmail.com/

> diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
> index 4c17486d07dcc..8eaf519e79f97 100644
> --- a/drivers/input/joystick/xpad.c
> +++ b/drivers/input/joystick/xpad.c
> @@ -1549,14 +1549,23 @@ static int xpad_play_effect(struct input_dev *dev=
, void *data, struct ff_effect
>  {
>  	struct usb_xpad *xpad =3D input_get_drvdata(dev);
>  	struct xpad_output_packet *packet =3D &xpad->out_packets[XPAD_OUT_FF_ID=
X];
> -	__u16 strong;
> -	__u16 weak;
> +	__u16 strong =3D 0;
> +	__u16 weak =3D 0;
> =20
> -	if (effect->type !=3D FF_RUMBLE)
> -		return 0;
> +	switch (effect->type) {
> +	case FF_RUMBLE:
> +		strong =3D effect->u.rumble.strong_magnitude;
> +		weak =3D effect->u.rumble.weak_magnitude;
> +		break;
> =20
> -	strong =3D effect->u.rumble.strong_magnitude;
> -	weak =3D effect->u.rumble.weak_magnitude;
> +	case FF_TRIGGER_RUMBLE:
> +		if (xpad->xtype !=3D XTYPE_XBOXONE)
> +			return 0;
> +		break;
> +
> +	default:
> +		return 0;
> +	}

[Severity: High]
Does this break compilation when CONFIG_JOYSTICK_XPAD_FF is enabled?

FF_TRIGGER_RUMBLE and struct ff_effect::u.trigger_rumble are absent from
include/uapi/linux/input.h, and ml_combine_effects() in
drivers/input/ff-memless.c does not handle FF_TRIGGER_RUMBLE.  Without the
prerequisite trigger rumble series in this tree, xpad.c fails to build.

[ ... ]

> @@ -1609,10 +1618,17 @@ static int xpad_play_effect(struct input_dev *dev=
, void *data, struct ff_effect
>  		packet->data[3] =3D GIP_PL_LEN(9);
>  		packet->data[4] =3D 0x00;
>  		packet->data[5] =3D GIP_MOTOR_ALL;
> -		packet->data[6] =3D 0x00; /* left trigger */
> -		packet->data[7] =3D 0x00; /* right trigger */
> -		packet->data[8] =3D strong / 512;	/* left actuator */
> -		packet->data[9] =3D weak / 512;	/* right actuator */
> +		/*
> +		 * The packet sets all motors, but an effect only has the main
> +		 * ones or the triggers: keep the last values of the others.
> +		 */
> +		if (effect->type =3D=3D FF_TRIGGER_RUMBLE) {
> +			packet->data[6] =3D effect->u.trigger_rumble.left_magnitude / 512;
> +			packet->data[7] =3D effect->u.trigger_rumble.right_magnitude / 512;
> +		} else {
> +			packet->data[8] =3D strong / 512;	/* left actuator */
> +			packet->data[9] =3D weak / 512;	/* right actuator */
> +		}

[Severity: Low]
Should the trigger motor magnitudes be scaled to 0..100 rather than 0..127?

Dividing a 16-bit magnitude by 512 produces 0..127, whereas the Xbox One
actuator payload expects 0..100 (as in ms_play_effect() in
drivers/hid/hid-microsoft.c via ((u32)magnitude * 100) / U16_MAX).  Inputs
above ~78% send out-of-range values (101..127) and clip the upper ~21%.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ff-trigger=
-rumble-xpad-1@gmail.com?part=3D1
