Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792062;
	b=SIMfMBgCEk7FaxC9VfVxiXleUyhOBcL/VUqu9wHF3f/cPtn2QCzk3fmldlUogNJ8KyO4
	 A7DGdZ3ILKdO5gsg/4J9ve7ARmXJXONtgr4YWTYjrwxNQWig6oyOJW2//lqkeZ/Ik1TKy
	 3+c2IibCDfoQhDE1QNVSV9rpo7YeKTzaAbiERWUfJytAYwoxfYUvaSDM0+L8OAS0MnzTq
	 qQn68mWwuaOMVASOtehgO6TY152W4YoGR0ZotTfkJypWaVCf2vVfRl/1Mx4qDuTrTcbdG
	 wdKLPAcMe4sQ2Qm8Df9U5CzjBTfweTe8M/wXazT8acCcFlo8kymAb+tQ1aH3pC9vOFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792062;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZyUvUBSzq5UfYJEa3qOt+FGTqpADx7Ym5w1tgFAfkgs=;
	b=sRYZcElV4jWAHVtVx1x2ROBjK7PD9r/YVVtIrFUf8dBtacZ9l3sjGh0rWVRoJ5CQq8cF
	 DC2zBB3ZOenIAxh8P7+594isZUMgoTAf/N5nNJO8PIdHQ70KaJtinUKW6Aly48N3mxJDB
	 XYVuXjn7OYTXudi6xztqUCA1qrpPBXieEshRy9R+MeZfnO5HjnI7RErkecEwHhWkScnml
	 G3EIDo+QdPYvffBSmgq4bKPl2XQq7jwi6S3RtDzB8epH5Z0q06isgv6OdNRZz6ZxZ0RnY
	 cvCsu15xGh3FR7zMl8zqWRC4CKqUY5moSRjwHkKKJYf8o5l3InjfzxOd4sF6rGO+few==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pb9nQQi6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38949606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 08:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pb9nQQi6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B1221F000CA;
	Fri,  1 Jan 2027 08:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798792061;
	bh=ZyUvUBSzq5UfYJEa3qOt+FGTqpADx7Ym5w1tgFAfkgs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pb9nQQi6n+VFafmYM7j/39ZCocgnPFi+K2YoInZG6tTokhyOVQEmKRx/fIHE7+KU4
	 E6yGQcdSgW9Iix2G32Xv3J7NN7CqT7G+ApZdMnHZxzMTCXzY6d+Ns9WcnYFWkGIY2c
	 iuEd4S9WN0glff2a+oCA8RiacUBCrDZOsJSANCfg5u91AlyE+feXbuFwKK3zDxm3KS
	 6gJhDrgYDjqDCVrYKlUvRmNTh57DYDrvvE4LZ8eql97WcUYFXC/u8JbxJd35Nkl0Ar
	 tznoIAmTAa9a1JiVkmvfAF02fxZywnWlgPQp6UhOsAPHuoz9iuK/fTRjF8WHqt2gBN
	 w4OBN/B3Iu+VQ==
Message-ID: <sashiko-outbox-294577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Input: tps65219-pwrbutton: fail probe on config errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270101074557.436-1-liu1298662399@gmail.com>
References: <20270101074557.436-1-liu1298662399@gmail.com>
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
Date: Fri, 01 Jan 2027 08:27:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] input: tps65219_pb_probe() registers input and IRQs before
  pin config
- [Low] input: use error/err naming instead of ret in
  tps65219_pb_probe()
--

commit f16d3db304e3be0bcbe31e1a5dfa8b56105d9023
Author: Jiawen Liu <liu1298662399@gmail.com>

Input: tps65219-pwrbutton: fail probe on config errors

This patch propagates errors from configuring the pushbutton pin and
unmasking its interrupt in tps65219_pb_probe(), switches to managed wakeup,
and moves input_register_device() ahead of the IRQ requests.

> diff --git a/drivers/input/misc/tps65219-pwrbutton.c b/drivers/input/misc=
/tps65219-pwrbutton.c
> index 3d89be97aec6d..5cf221569c011 100644
> --- a/drivers/input/misc/tps65219-pwrbutton.c
> +++ b/drivers/input/misc/tps65219-pwrbutton.c

[ ... ]

> @@ -80,6 +84,12 @@ static int tps65219_pb_probe(struct platform_device *p=
dev)
>  	if (release_irq < 0)
>  		return -EINVAL;
> =20
> +	error =3D input_register_device(idev);
> +	if (error) {
> +		dev_err(dev, "Can't register power button: %d\n", error);
> +		return error;
> +	}
> +
>  	error =3D devm_request_threaded_irq(dev, push_irq, NULL,
>  					  tps65219_pb_push_irq,
>  					  IRQF_ONESHOT,
> @@ -100,21 +110,31 @@ static int tps65219_pb_probe(struct platform_device=
 *pdev)
>  		return error;
>  	}
> =20
> -	error =3D input_register_device(idev);
> -	if (error) {
> -		dev_err(dev, "Can't register power button: %d\n", error);
> -		return error;
> -	}
> -
> -	/* Enable interrupts for the pushbutton */
> -	regmap_clear_bits(tps->regmap, TPS65219_REG_MASK_CONFIG,
> -			  TPS65219_REG_MASK_INT_FOR_PB_MASK);
> -
>  	/* Set PB/EN/VSENSE pin to be a pushbutton */
> -	regmap_update_bits(tps->regmap, TPS65219_REG_MFP_2_CONFIG,
> -			   TPS65219_MFP_2_EN_PB_VSENSE_MASK, TPS65219_MFP_2_PB);
> +	failed_op =3D "configure power button";
> +	error =3D regmap_update_bits(tps->regmap, TPS65219_REG_MFP_2_CONFIG,
> +				   TPS65219_MFP_2_EN_PB_VSENSE_MASK,
> +				   TPS65219_MFP_2_PB);
> +	if (error)
> +		goto err_mask_irq;
> +
> +	/* Enable interrupts for the pushbutton only after configuring the pin =
*/
> +	failed_op =3D "enable power button IRQ";
> +	error =3D regmap_clear_bits(tps->regmap, TPS65219_REG_MASK_CONFIG,
> +				  TPS65219_REG_MASK_INT_FOR_PB_MASK);
> +	if (error)
> +		goto err_mask_irq;
> =20
>  	return 0;

[Severity: Medium]
Can registering idev before requesting the IRQs and configuring the pin
deliver a spurious KEY_POWER press to userspace?

TPS65219_REG_MASK_INT_FOR_PB_MASK may be unmasked by NVM default, and
tps65219_irq_chip has no mask_base, so regmap-irq only masks in software.
Once push_irq is requested, a pending interrupt can report KEY_POWER before
release_irq is requested and before the pin is set to pushbutton mode.

A later IRQ request or register failure also transiently exposes an
unconfigured input device to userspace.

Managed input teardown is already two-step: devm_input_device_unregister()
keeps idev safe for input_report_key() until the IRQs are freed.  Configuri=
ng
the pin before requesting the IRQs and registering idev last avoids both.

> +
> +err_mask_irq:
> +	/* The IRQ mask is NVM-programmed and a failed write may have taken eff=
ect. */
> +	ret =3D regmap_set_bits(tps->regmap, TPS65219_REG_MASK_CONFIG,
> +			      TPS65219_REG_MASK_INT_FOR_PB_MASK);
> +	if (ret)
> +		dev_warn(dev, "Failed to mask power button IRQ: %pe\n", ERR_PTR(ret));

[Severity: Low]
This isn't a bug, but Input drivers use error or err rather than ret for
variables that only hold 0 or a negative error code.  Renaming ret to err
(or mask_err) would match the subsystem convention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074557.436-=
1-liu1298662399@gmail.com?part=3D1
