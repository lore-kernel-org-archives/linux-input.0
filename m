Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108290;
	b=S6Sc1KL0Y2hsTDJ4PMLOOtmZnUMUj4nl/pIjY7RcHtnFECkSZGKThKemzgoZ6jy18Xcy
	 48craEzvIvXC1aHUT0o9jo4rzHufHnNg0tTKwzOrG4attq2/gCH+ZEfEH5iY0zLshx0uV
	 ISIc5/lBTDoz8C5lYL4WJ45PJbCssRezdI3Ea9Kw8o4oMs+UdKqfGOsRDKmRohjhCrM/h
	 BhsUXBZmjxQkCk98ruXctGFLhY0VCb+Qqq5uLrDf3gS+jtyyQ0vXMnBaBh93QZVwfR9eH
	 qgxfqYWFqsVD4J91Co4x25Yd1fOm3yic781/289oLfw3C5Us1sMpIJAFINaglx23eJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108290;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=b7DUK6X6UzKcStlxN2nGGsdppZTh+aQqf2I6hMxlZ4A=;
	b=FCP6s+Zw7t/5heTNe16oOP6491VXpjyEG2KNB1hgdejyWyinTc283TRL67Jfpx8SK0g/
	 rVf5CnBO8U4JILc4Sz36TH7JzC/8cLC50uoYFzBZjTfqJbGjygkXo+x4524S2OHeAPVnK
	 p3RBxdeWo1jAqcYG04v1b+BEnjGipcE1FnXI8Jbg5qgN6jX7bluGvVJ0S2TJ+vpGTDboQ
	 vhzzXIekKBR89LJujlfH2xa9Vqh3MW6tTG0tXbOhDyllG/I+xWm0y18TXAS4wJOpKutYw
	 kdKc8wEsTy+WzKk/sHz5TQ6416OBvM0qNxHAHUJYYTfU7Tuk2Gmi0E44yplWSRdQiPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBduZGbR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB1A606A31A
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 10:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBduZGbR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACD461F000D9;
	Thu, 24 Dec 2026 10:31:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798108289;
	bh=b7DUK6X6UzKcStlxN2nGGsdppZTh+aQqf2I6hMxlZ4A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HBduZGbRsAapEWNPy+dnNDNSxmO7PXT1eFlzBfWMypP79w8U0W65MeQaZbTUTwTYN
	 wdq0kbqxthJPrACo4W/EkNHWNf09nifRJp3NkRk/Lbv2h/o/kAkfpuzeqQ5enXdxMn
	 fGRwLekHVIR0ofw6eHQjnBuoXbSqwW/rIDUBijVT8AWOuNFaGekQ5E8JQZYjOhaOhz
	 zmJLUVcWRskdY7+Eb+pNpATQ8B9BSFppENMy1rf8VkmXQB73cIESjgWivX++izywHh
	 coPbTNzL2cz3QiF2pAXgQdDwejd1MyQvt2oZs17jQh9gHa7U9w11XnREC7F47T1Njn
	 r4UwbfvVhLuYg==
Message-ID: <sashiko-outbox-287195@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Input: isa1200 - accept a missing "pwms" property
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luciano Nery" <luciano@lucianonery.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261224102310.1983759-1-luciano@lucianonery.dev>
References: <20261224102310.1983759-1-luciano@lucianonery.dev>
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
Date: Thu, 24 Dec 2026 10:31:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] Input: isa1200: unconditional devm_pwm_get() logs error and
  masks -ENOENT
--

commit bc5c08c1a31d10c4e4da01c2ba2d9507157aeece
Author: Luciano Nery <luciano@lucianonery.dev>

Input: isa1200 - accept a missing "pwms" property

This patch adds -ENOENT to the list of devm_pwm_get() errors that
isa1200_of_probe() treats as an absent PWM, so clock-only boards can probe
when CONFIG_PWM is enabled.

> diff --git a/drivers/input/misc/isa1200.c b/drivers/input/misc/isa1200.c
> index 8885c13c57d52..5d1477acdc60c 100644
> --- a/drivers/input/misc/isa1200.c
> +++ b/drivers/input/misc/isa1200.c
> @@ -314,7 +314,7 @@ static int isa1200_of_probe(struct i2c_client *client)
>  	isa->pwm =3D devm_pwm_get(dev, NULL);
>  	if (IS_ERR(isa->pwm)) {
>  		err =3D PTR_ERR(isa->pwm);
> -		if (err =3D=3D -ENODEV || err =3D=3D -EINVAL)
> +		if (err =3D=3D -ENODEV || err =3D=3D -EINVAL || err =3D=3D -ENOENT)
>  			isa->pwm =3D NULL;
>  		else
>  			return dev_err_probe(dev, err, "getting PWM\n");

[Severity: Low]
Does calling devm_pwm_get() unconditionally here still log a spurious
error on clock-driven boards and hide real -ENOENT failures on PWM-driven
ones?

When CONFIG_PWM is enabled and a devicetree node has no "pwms" property,
devm_pwm_get() -> pwm_get() -> of_pwm_get() calls pr_err() before
returning -ENOENT, so valid clock-only boards still emit an error message
on every boot.

Swallowing -ENOENT also masks real lookup failures such as an unmatched
pwm-map entry in of_parse_phandle_with_args_map(), turning them into
-EINVAL with the "clock or PWM are required, none were provided" message
on PWM-only nodes.

Since both the binding and isa1200_start() treat clock mode and PWM mode
as mutually exclusive, only calling devm_pwm_get() when !isa->clk and
propagating errors via dev_err_probe() would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224102310.1983=
759-1-luciano@lucianonery.dev?part=3D1
