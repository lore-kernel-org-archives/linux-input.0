Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798271926;
	b=3jRyPIlpRC3L7rew0PegsUOX4d4W66smwPWf1PJsCEq9wkAwGUFHl09YDuDb7Vsg9vPV
	 sj0tg60DHWCwCryrbAY0l0u5a1kbPLoG+NX71VWX0aTpF1NqVMrfM7H71nU5wsN1P0BqQ
	 cP2hq93OmgUmzjB3Ou+DyHwzG4rqml21TocMWKDFSAq1y339ViJrmY0KSRz9er/LLPApD
	 laYHkqOUlGNgvC0fJzCjjSBQUcHnGnnp7dOdzFWQq7l7RS25PGrpFnsveI7b/u3rm/zoY
	 zgHfCvxEA6KpMkNlJdWmdBaPIxbpOEV/xBBAjf1dSyVvuPDUcHzDHMWaChGhq1kznbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798271926;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lQrOYcSQEvjXPH065sLAThcgGJJA8RG5IQbfqJWdKGg=;
	b=VNi6moQZn2EaQ3IyExp8EmpcNK4H387ZAloUNvJcjkTPndO0O6zx+swLXttMDSdbpVC+
	 0QRcy+CBykgMAw7UJE0DuepPoIEpIPsMIFg7/mElM2rgxXvoN2OmMV+KCUzvdZCUiwAV2
	 Iwj9HFY9s9J3kNGWlHIJZ8Qa3PoXX83bl8hxiul7NWzwwSyWCdxp8Lgbvl3T/zvL1CXtg
	 dUvW6JaZWxVdPNVSrObmiBkii35tAe4TaUA50J3W/4BjsvSPUFBsIlYSE1dYNyTYzJgqO
	 hJVb7bD8ondD4T2ZKRPydWdVYEPreXe4ca7wZb832Syz5iGJzjdnLuzW1frMI/Feg+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFHwHTbo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5EAC606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 07:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFHwHTbo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 740A11F000D9;
	Sat, 26 Dec 2026 07:58:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798271926;
	bh=lQrOYcSQEvjXPH065sLAThcgGJJA8RG5IQbfqJWdKGg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OFHwHTboogSRCuYsNVzdphqt0eJhptAecnxGeealsIxHTWkoiAZHggaZxEFGFFv1o
	 02j4K3opNkcLypy2axBc/nEGhrMBqP9WwJEIfvHIXWiboR2CF/VXAENEF1jwKZR+5h
	 NO0a0qztAniTdKZCEdAgaup3IDpuHfoC3EQ2LrmGCBjIduvPl8LjfktNlHy15lZJs8
	 NTRcIKr9bGXU/yNx5vatxCoapfC99/ODI1WNT+5iKHI3/74T2tzz1DCuvwoyw8ruWN
	 POU1DVa45Js6EL72O3m43hHoPaGkxCAHpV4F1oxhA5c6tjeryUn4nt8HPFiwu3Jx64
	 XmZ4XoDz1RvRA==
Message-ID: <sashiko-outbox-288714@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] Input: xpad - add GameSir Tegenaria Lite support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Murilo Scolari" <murilo.v.scolari@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261226074602.10511-1-murilo.v.scolari@gmail.com>
References: <20261226074602.10511-1-murilo.v.scolari@gmail.com>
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
Date: Sat, 26 Dec 2026 07:58:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] Input: xpad: NULL deref of absinfo in xpad_init_input()
  before registration
- [Low] Input: xpad: unlocked dev->evbit data race during
  xpad_init_input()
--

commit 5d597838511260e0e8fbb6e6ec69e04d29202648
Author: Murilo Scolari <murilo.v.scolari@gmail.com>

Input: xpad - add GameSir Tegenaria Lite support

This commit adds support for the GameSir Tegenaria Lite controller and
introduces FLAG_ALWAYS_POLL to keep the interrupt IN URB continuously
submitted for controllers that reset their USB stack when polling stops.

> diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
> index 4c17486d07dcc..ee1c5ba4b98cb 100644
> --- a/drivers/input/joystick/xpad.c
> +++ b/drivers/input/joystick/xpad.c

[ ... ]

> @@ -2044,13 +2050,28 @@ static int xpad_init_input(struct usb_xpad *xpad)
>  	if (error)
>  		goto err_destroy_ff;
> =20
> +	if (xpad->xtype !=3D XTYPE_XBOX360W &&
> +	    (xpad->flags & FLAG_ALWAYS_POLL)) {
> +		/*
> +		 * Some controllers reset their USB stack if the host
> +		 * stops polling the interrupt IN endpoint.
> +		 */
> +		error =3D xpad_start_input(xpad);
> +		if (error)
> +			goto err_disconnect_led;
> +	}
> +
>  	error =3D input_register_device(xpad->dev);

[Severity: Medium]
Can xpad_irq_in() hit a NULL pointer dereference on dev->absinfo if
input_alloc_absinfo() fails?

xpad_set_up_abs() calls input_set_abs_params(), which sets EV_ABS and the
axis bits before calling input_alloc_absinfo().  If that allocation fails,
dev->absinfo stays NULL and the input core defers the check until
input_register_device().

Because xpad_start_input() submits xpad->irq_in and sleeps in
usb_control_msg_recv() before input_register_device() runs, an arriving
interrupt IN report can reach input_handle_abs_event() and dereference
dev->absinfo[code] in interrupt context.

Calling xpad_start_input() after input_register_device() succeeds (and
unregistering the device on error) would avoid this.

[Severity: Low]
Does starting xpad->irq_in before input_register_device() also create a
data race on dev->evbit and dev->keybit?

CPU0                                CPU1
input_register_device()
                                    xpad_irq_in()
                                      xpad360_process_packet()
  __set_bit(EV_SYN, dev->evbit)         input_event()
                                          is_event_supported(...,
                                            dev->evbit, ...)  <-- data race

input_register_device() modifies dev->evbit and dev->keybit non-atomically
without dev->event_lock, while input_event() reads dev->evbit unlocked.
Starting polling after input_register_device() succeeds would prevent
concurrent IRQ delivery during registration.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226074602.1051=
1-1-murilo.v.scolari@gmail.com?part=3D1
