Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308883;
	b=XZxfsOAnJmIxFA5frWbPV55NFCwpanP6WBc1woHukLDGvzZ0ZDon4f/wqvJRammDx+H3
	 b4JHyfy12luPdqjr1xV3QEQPrO4zHpQ6TuJE3rYyv3vnnhTd7ifLA/cSJbpNYcyJYR9Mv
	 ihN13OLr+Xite/XeUUMqnRTQ1W751Y2m9+1Q+asje6Fv+1e8gGRU8RF5svtgtPHve67TT
	 cmOfEcuNkHDIPCzUMNMlCjOxV7jYC/DcVIusSwZ5iMeROR49chswEc8QpSjhOlwCamc8x
	 B38p2NuFqSyq4/4iFNJxc1tBu6SNDpY0IggO2YvW6TqJWXAJu3cux+LU3vLS2SU6AbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308883;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sdRdctH28RE0PbaQEzRtG5AHXy2UXI+9MvXfGxMFO5s=;
	b=N6kMHW70Ya5/QqWjh/j8B3KOeLqLgxDFK/eoyYyY60a/jB1ntgkL9x8JYZzZmCLazufe
	 KRU3dfWSPIhpvEX86MkMlEpmbldjbtopSjQ+cVC4bvFkr+PSbHEeuaCD1FYtGWyrtvGBP
	 mcSEOjWHMzrvIcn3C65GSV9D4Z7nI8ScfNyRKZ4KDj/Ld/3dQ3XZkZpsJSWSfAXA0MYK3
	 9D1ABFdWxE2X25w5V2TwKgwQWHAVJNi9Y+aUTOCj178P/rYSWZXXC/1YG85gPPlL5gtge
	 rRVpTl3yhe4uPlb7RGm0B/VOyQ/6GXPiZ8p8Co5gXlzJrDyX++udAUTC9GmUS3qoq4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVo7iipg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60DB0606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 18:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVo7iipg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 217791F000D9;
	Sat, 26 Dec 2026 18:14:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798308883;
	bh=sdRdctH28RE0PbaQEzRtG5AHXy2UXI+9MvXfGxMFO5s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fVo7iipgJ4CEiqMLHnMhE8+qZUMVN4EFP+bXlEiWyos72QVx7RTGs10BKYZNwHqhw
	 Fw7rVHWUKnVJwdwPvyLfFm237anObMGGoVvsHgqhH+SnirHAiLmeuUOYPBj37XFZfR
	 0yrjrad0baCESqqnUZtxIQxLghQUORTBYcc2gj0pxB/QVdXoa3KpJ//6gymte4eEAM
	 Eft1/0ELKsVPERYKqq8YJ3lNlthlBLfnd5eSE2KUOhUTzUTbbBGIz4JOQvy+vpoKrD
	 TU77fY112P2y1QsJvvxrMGBowRY/P5UHuNzcNLOV6XaNBjmCRBGGqeSYMkbiPyLDDy
	 i/DFS3HyZLgsA==
Message-ID: <sashiko-outbox-289149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] Input: xpad - add GameSir Tegenaria Lite support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Murilo Scolari" <murilo.v.scolari@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261226180540.67453-1-murilo.v.scolari@gmail.com>
References: <20261226180540.67453-1-murilo.v.scolari@gmail.com>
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
Date: Sat, 26 Dec 2026 18:14:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] input: xpad: missing xpad_stop_output() on probe error causes
  irq_out UAF
--

commit 24e62fdee203486d30d2c54ded34cb378ae5c882
Author: Murilo Scolari <murilo.v.scolari@gmail.com>

Input: xpad - add GameSir Tegenaria Lite support

This patch adds support for the GameSir Tegenaria Lite controller and
introduces FLAG_ALWAYS_POLL to keep the interrupt IN URB continuously
submitted for devices that reset when polling stops.

> diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
> index 4c17486d07dcc..1e634284d79bb 100644
> --- a/drivers/input/joystick/xpad.c
> +++ b/drivers/input/joystick/xpad.c

[ ... ]

> @@ -2048,9 +2054,25 @@ static int xpad_init_input(struct usb_xpad *xpad)
>  	if (error)
>  		goto err_disconnect_led;
> =20
> +	if (xpad->xtype !=3D XTYPE_XBOX360W &&
> +	    (xpad->flags & FLAG_ALWAYS_POLL)) {
> +		/*
> +		 * Some controllers reset their USB stack if the host
> +		 * stops polling the interrupt IN endpoint.
> +		 */
> +		error =3D xpad_start_input(xpad);
> +		if (error)
> +			goto err_unregister_input;
> +	}
> +
>  	xpad->input_created =3D true;
>  	return 0;
> =20
> +err_unregister_input:
> +	xpad_led_disconnect(xpad);
> +	input_unregister_device(input_dev);
> +	return error;
> +
>  err_disconnect_led:
>  	xpad_led_disconnect(xpad);
>  err_destroy_ff:

[Severity: Medium]
Can this leave xpad->irq_out in flight and cause a use-after-free of xpad
and xpad->odata when xpad_start_input() fails?

On the err_unregister_input path, xpad_led_disconnect() calls
led_classdev_unregister(), which sets LED_OFF via xpad_led_set() ->
xpad_send_led_command() and submits xpad->irq_out (since xpad_led_probe()
does not set LED_RETAIN_AT_SHUTDOWN).

When xpad_init_input() returns the error, xpad_probe() jumps straight to
err_deinit_output without calling xpad_stop_output(xpad).  That frees
xpad->irq_out, xpad->odata, and xpad while the URB is still active,
leaving xpad_irq_out() and DMA accessing freed memory.

Calling xpad_stop_output(xpad) before xpad_deinit_output() on the
xpad_init_input() error path in xpad_probe(), matching the XTYPE_XBOX360W
error branch, would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226180540.6745=
3-1-murilo.v.scolari@gmail.com?part=3D1
