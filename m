Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806767;
	b=nhOBUSPjqlfSwTVfE8UiUVHlWNlXtJgqrzKeV6Zn/FVOWJdwmSBGHik1sunDeRoeZYeM
	 aUcZXN/7Fqogz3QKjtR3W9JdX5GjEFcFjT2++3fl43lJX4ik50Z754J1yl2+O6/oDGtKS
	 k52OR2x9JwptiKCAkWUgmdnQgE2WnbHKSd/XREVVwo5LAei07tLiLbUYmJvTSI9BKGbPf
	 +g32YObx1MhOgV5o+KTRpK94NPasInXVEqvA7X45mfh4YaSD5nyIFE5I0iymekXwGxAMQ
	 8FdtRAfeq2sWa06THKvz8S9+KWCGLzweeg25IPwcENA+Wx/5oVzQunBa0T+HOOo3eRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806767;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VRwu7V71o1sMYXWrqBKa6Oo3y0u2Veq37E3LLSoiF8Y=;
	b=oUIcaGsr7mek4qHL1f4+9UHG5CZ5fj2oolHPXh3qbxGrTkLKuvEuOIt/OyCi0AeVc2Ar
	 1mVJYPOTbP0QNo3xeeYnMHjF3/t3dT3SNWOWmijzBRctogSm7rTuZYhKpaY8Bk4knHQmz
	 4WKUi0wN9gtbp6p7waupuAx4EUhIh0z/CXhbktxMUu74hMLe7JO+IUDKJ/dvqEuHXXdPm
	 7EqJhjzPsuD6p8pZuU0yOimw7yAubMBqo04rSA3Oe6jWxTy5/wGLUmpZlitpDfRnQ/xkX
	 HyQor508tuf7a4hmGryZhcyLpYcbNCx1rv/P2HmZIFisczQcW/A2T58oJ2D5hwk4UAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=feLFCWhz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF895606A31D;
	Wed,  9 Dec 2026 08:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=feLFCWhz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD9B21F00936;
	Wed,  9 Dec 2026 08:59:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796806767;
	bh=VRwu7V71o1sMYXWrqBKa6Oo3y0u2Veq37E3LLSoiF8Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=feLFCWhzz9n+3YEmHOe6DOLIiB27KriZMZ7FASaHajL4roj0VUeia4Re2CHNIAFWo
	 Hjo5YTTE1XRiEFhtbbP5MAn6bbIUY6iqshz4faHkoBsAnPEbjdTw4Zf8imWMLYtamq
	 314pqmPMxhv+Fyny3khXQQGN6Mssrj5pstwXJtK3Oz82i+fywFq7rq6xhcPq+9H44Q
	 pRypdjlvRBGDCfTkXEKyXLQzHivwbtTikzGQutSPtvKIA29uhS7XlxIml7kPCc9YXN
	 ftyElfVmvRWbQi80eEo86R73MMaUHDy0vcXG/p0yeUONTBStvuRb8kozU/7dGsi5zV
	 C//EnkkJl8dXA==
Message-ID: <sashiko-outbox-258314@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Input: imx_sc_key - add wakeup support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Ghetu" <stefan.ghetu@nxp.com>, linux-input@vger.kernel.org
Cc: imx@lists.linux.dev, Frank.Li@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261209081241.206089-1-stefan.ghetu@nxp.com>
References: <20261209081241.206089-1-stefan.ghetu@nxp.com>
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
Date: Wed, 09 Dec 2026 08:59:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] Input: imx_sc_key: unmanaged device_init_wakeup() leaks
  wakeup state
- [Medium] Input: imx_sc_key: missing PM ops to gate SC_IRQ_BUTTON on
  wakeup
--

commit c54607b2e22db75fe87127dd83724c560498cac1
Author: Abel Vesa <abelvesa@kernel.org>

Input: imx_sc_key - add wakeup support

This commit calls device_init_wakeup() in imx_sc_key_probe() based on
the "wakeup-source" device property so the SCU key device is marked as
wakeup capable.

> diff --git a/drivers/input/keyboard/imx_sc_key.c b/drivers/input/keyboard=
/imx_sc_key.c
> index a575e4d787b07..d96215bfa9ce0 100644
> --- a/drivers/input/keyboard/imx_sc_key.c
> +++ b/drivers/input/keyboard/imx_sc_key.c
> @@ -151,6 +151,9 @@ static int imx_sc_key_probe(struct platform_device *p=
dev)
>  	priv->input =3D input;
>  	platform_set_drvdata(pdev, priv);
> =20
> +	device_init_wakeup(&pdev->dev,
> +			   device_property_read_bool(&pdev->dev, "wakeup-source"));

[Severity: Medium]
Does this unmanaged device_init_wakeup() leak the wakeup_source on probe
failure or driver unbind?

imx_scu_irq_group_enable() right below can return -EPROBE_DEFER, and
imx_sc_key_action() never disables wakeup on unbind.  That leaves the
wakeup_source attached to the unbound device, and a later re-probe hits
an ignored -EEXIST in device_wakeup_attach().

Calling devm_device_init_wakeup(&pdev->dev) when "wakeup-source" is set
and checking its return value would handle cleanup on both paths.

> +
>  	error =3D imx_scu_irq_group_enable(SC_IRQ_GROUP_WAKE, SC_IRQ_BUTTON,
>  					 true);
>  	if (error) {

[Severity: Medium]
Should imx_sc_key_driver add PM suspend/resume callbacks to gate
SC_IRQ_BUTTON on device_may_wakeup()?

imx_scu_irq_group_enable() arms SC_IRQ_BUTTON unconditionally, and
imx_mu_isr() and imx_scu_irq_work_handler() call pm_system_wakeup() for
any enabled SCU IRQ.  Pressing the button therefore still wakes the SoC
even when "wakeup-source" is omitted or power/wakeup is disabled.

Without suspend/resume callbacks to latch a wakeup press, a brief button
tap released before DEBOUNCE_TIME expires is also dropped without
reporting an EV_KEY event.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209081241.2060=
89-1-stefan.ghetu@nxp.com?part=3D1
