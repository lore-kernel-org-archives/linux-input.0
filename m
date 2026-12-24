Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138676;
	b=LuQ3GjR7uCG+ogdeWL+ep0YkRhdpAATY0gb1fGJNm0ysXseYgw4+Wgx5iM4rGOH7wxwx
	 KSoZB6NteNH3Tdta879Xl+36Y8Upgu4bt8yhCK3jRz/gv2Zf39115snIFyIlDkhUml0RC
	 D0dq8BsVBIKmeKEYwVNHdkGWPuNyI9XGavhnaa3AuM7ejrhBU9jisHPSc67H4sEThziVB
	 uyKejomyIPdQP8P/ahqH/Hkhh53L6U80Na5Vc3XFbPhCWi9rY8wrPHeFo8oiGxSDoH2FA
	 SJMS2OOKm0Op2HolQj/8wnbuSIHw783OuKz7h8CBTo0WClIgG5Ar5vxBCqKqEehFUkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138676;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qzhi4TU/r7Ws80aY5zOGEev/bxnvaaGvy+w/U/YFeLU=;
	b=XpJXh+1/E6NJJfr5dKiHqj4vANUoQA4oGKe1PW2wlCczgnSW1E343n4kRmhch9XOZJ27
	 1gwL48FKvxJgKGGFIkGfLYil7JhOGZBokqwyK/JHOJTtKNywJxBHRp6c2aYdopjvPHZGb
	 NmY49oWVgNhTuKa1Vspwxt9Y86iodyfHJSz67sMwqhLwyhkFxavPQQdwnALiUsYKGCfAi
	 qsXE7pEmd8h3+zr138ontNHIsvkWvcZoD21hKUC9NtaJ8vrOZKJExKgSnftszunvxQFTr
	 ocmiFMqaqZoCZ5zsJZ2SiRIyc3Zim96mtkpedFcbroONSXhqCRoNP6Ey3q1fdGXmxCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPIEWY+f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE7F606A31A
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 18:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPIEWY+f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A177C1F000D9;
	Thu, 24 Dec 2026 18:57:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798138675;
	bh=qzhi4TU/r7Ws80aY5zOGEev/bxnvaaGvy+w/U/YFeLU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OPIEWY+ftXpsAhrtcsz1aeyh5BMrzQ6cVwSnDmEQtItASILkN9JduIFg4k+3QjNTy
	 NUTpXy1aLsHMskMNmsTqpyJhPKwqg8gCi5+0t60vLIS3gfDM0/hf/1rTs17uWufTMQ
	 YmJDwpL1W9OPrF5WVxSELeS2d0Zteot4L0lNk6ITxoc5vSLUTC+T0HVRWxd9Q1Eo/i
	 2cZJqAS+Tk7FwSH/f49pMAwMaHFWgh3f8prnwyCwOXBaSzITB+uhJyQyEmY5Vvw402
	 VApM1Uqh/0WnkJpJApzQkePwKOnul3FwPIvqUvRSc+GW75LhwLppt3dT+lYvpF0p/a
	 Ic594cHj2ZB4w==
Message-ID: <sashiko-outbox-287609@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Input: xpad - add GameSir Tegenaria Lite support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Murilo Scolari" <murilo.v.scolari@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261224183810.124646-1-murilo.v.scolari@gmail.com>
References: <20261224183810.124646-1-murilo.v.scolari@gmail.com>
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
Date: Thu, 24 Dec 2026 18:57:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] Input: xpad: set USB_QUIRK_RESET_RESUME in usb core quirks,
  not xpad_probe()
--

commit 9ec1e9f4d41e68356287fa04feb61d3fbdbf3bb2
Author: Murilo Scolari <murilo.v.scolari@gmail.com>

Input: xpad - add GameSir Tegenaria Lite support

This commit adds the GameSir Tegenaria Lite controller (0x3537:0x1093) to
xpad_device[] and introduces FLAG_ALWAYS_POLL to keep the interrupt IN URB
submitted while bound and FLAG_RESET_RESUME to set USB_QUIRK_RESET_RESUME.

> diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
> index 4c17486d07dcc..857cdf6d3da3b 100644
> --- a/drivers/input/joystick/xpad.c
> +++ b/drivers/input/joystick/xpad.c

[ ... ]

> @@ -2228,9 +2237,26 @@ static int xpad_probe(struct usb_interface *intf, =
const struct usb_device_id *id
>  		error =3D xpad_init_input(xpad);
>  		if (error)
>  			goto err_deinit_output;
> +
> +		if (xpad->always_poll) {
> +			/*
> +			 * Some controllers reset their USB stack if the host
> +			 * stops polling the interrupt IN endpoint.
> +			 */
> +			error =3D xpad_start_input(xpad);
> +			if (error)
> +				goto err_deinit_input;
> +		}
>  	}
> +
> +	if (reset_resume)
> +		udev->quirks |=3D USB_QUIRK_RESET_RESUME;

[Severity: Medium]
Should USB_QUIRK_RESET_RESUME for 0x3537:0x1093 be added to
usb_quirk_list[] in drivers/usb/core/quirks.c instead of mutating
udev->quirks in xpad_probe()?

Setting udev->quirks here runs after usb_detect_quirks() has XORed
usbcore.quirks overrides during enumeration, so forcing the bit back on
defeats user overrides via the usbcore.quirks module parameter.

Because the quirk is only applied when xpad binds, the composite device's
other interface also remains broken after S3 suspend/resume whenever xpad
is not loaded or fails to probe.

The existing udev->quirks assignment in xpad_probe() only exists because
XTYPE_XBOX360W receivers span many vendors matched by protocol.  For a
single VID:PID, adding USB_QUIRK_RESET_RESUME to usb_quirk_list[] covers
the whole device and avoids FLAG_RESET_RESUME in xpad.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224183810.1246=
46-1-murilo.v.scolari@gmail.com?part=3D1
