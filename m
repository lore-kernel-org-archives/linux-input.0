Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220533;
	b=OmrvCe/eEwt1Udp2YpBzXkBOxnA9kc4r1XRggTAttV/I8WWl3ItuniERDI+57Coqjj+b
	 oT0uIZ/U8bEG/pm4o4v7gvpQe8YaI/ycV8Zjeb/10jsdxfM7hjsOEJm5yK4C55sr/6+ki
	 rIhYvFOandgcJe+54ZXkx4VoXaSxmR+HGIvnRSwcSEE4ZL5JDEwOOgAru50YnoofPmZFo
	 n+41P9X9r9UGkH1ZqSl1Ac1fYPqbgznvFKW+/OHSVBk1X+NtFYG1WxUob8YVn0MxuJ34w
	 N3+MM5M8eJws2PJhJT0BPMoGkqW/cRrWnv0jkTBy+pE0AZr2czGjvPQDzUjUeGpj2UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220533;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OozGk01xBowCEMWFWwcP++0VKsXAA4dTdoSLXiaP+iw=;
	b=ENSTt+xvZV/rfrqL6UV+e+GRZ17op4DyG2Bxe8lfxK5nmZxyrh1nz/g1TTg9jVS0cvSQ
	 /45uVO7XY0L4R+NNAwQcEq8TGRRllfJHXPg7O96YfIvJ8X2zOOF1f/nkFjdHOCMYb0eCJ
	 y7IdgvP5QItLcSdnfqfu3fXcAKlMAWvZIhvVAEussaer/4vqSJoCzNx26Gpru0YIQApYl
	 kyY9zNxy3vYTCrO092TRMArpy5q3IhAqLZpC4fz/Cdbsv1T2B5JgYz6dxadLFQ26jnU+v
	 Pm+uv8c7NHUuRFUubboVT2diV9KG209/kBqWDfs34i01cd5GyMYtcFGZqp5GWtOHBbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+dPCtQi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98C7606A31A
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 17:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+dPCtQi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9181B1F000D9;
	Fri, 25 Dec 2026 17:42:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798220533;
	bh=OozGk01xBowCEMWFWwcP++0VKsXAA4dTdoSLXiaP+iw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P+dPCtQiyK73C+8QTy6RfwbYTNY26Z3C1edzygz2bONsD7ujEMUFZwZYMJt37VL+U
	 zUWl3WOgb8g2wxqkhm5CjXDnXuIKl9S+AGXKQyWyONL67onAmT9PD24ZvjmAF3y0BD
	 k8GEzfS4nQiEVpxN15vE+q+CHc2mLNe9RsSBUVBqC16leZV9Hxdgufx9pVUPwKqQEQ
	 gzu8aTCOy7Z7l2SM/yKxWoi4piR+d8Qs4AlZc64RUQEhyzh6vQCklIQ+GbDZut2p+R
	 VhOSoqAp5yoIaW1dLOctkA6YrL+vdxHOzMGyq1hTfb0fiVxuZoIG+JhhCDZUx6YYID
	 +fGBlWn1F8Z1g==
Message-ID: <sashiko-outbox-288369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] Input: isa1200 - accept a missing "pwms" property
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luciano Nery" <luciano@lucianonery.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261225173501.3334027-1-luciano@lucianonery.dev>
References: <20261225173501.3334027-1-luciano@lucianonery.dev>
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
Date: Fri, 25 Dec 2026 17:42:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] Input: isa1200: unconditional devm_pwm_get() logs error and
  masks failures
--

commit 80b8e1b3c7387ef7d362e26a3a998be11e9a9ff7
Author: Luciano Nery <luciano@lucianonery.dev>

Input: isa1200 - accept a missing "pwms" property

This commit adds -ENOENT to the list of devm_pwm_get() errors treated as
an absent PWM in isa1200_of_probe(), along with a comment above the check.

> diff --git a/drivers/input/misc/isa1200.c b/drivers/input/misc/isa1200.c
> index 8885c13c57d52..1c029af9ec0f9 100644
> --- a/drivers/input/misc/isa1200.c
> +++ b/drivers/input/misc/isa1200.c
> @@ -314,7 +314,8 @@ static int isa1200_of_probe(struct i2c_client *client)
>  	isa->pwm =3D devm_pwm_get(dev, NULL);
>  	if (IS_ERR(isa->pwm)) {
>  		err =3D PTR_ERR(isa->pwm);
> -		if (err =3D=3D -ENODEV || err =3D=3D -EINVAL)
> +		/* All these conditions mean: PWM is not available */
> +		if (err =3D=3D -ENODEV || err =3D=3D -EINVAL || err =3D=3D -ENOENT)
>  			isa->pwm =3D NULL;
>  		else
>  			return dev_err_probe(dev, err, "getting PWM\n");

[Severity: Low]
Should devm_pwm_get() only be called when isa->clk is NULL instead of
ignoring -ENOENT here?

When CONFIG_PWM is enabled, of_pwm_get() logs 'can't parse "pwms"
property' via pr_err() before returning -ENOENT, so valid clock-mode
boards still emit a spurious error on every boot.

Swallowing -ENOENT also hides real lookup failures on PWM-only nodes,
such as an unmatched pwm-map entry in of_parse_phandle_with_args_map(),
falling through to the "clock or PWM are required" -EINVAL error.

The new comment is also inaccurate for -EINVAL, which of_pwm_get()
returns for malformed pwms properties rather than a missing PWM.

Since the binding and isa1200_start() treat clock mode and PWM mode as
mutually exclusive, calling devm_pwm_get() only when !isa->clk and
propagating any error directly via dev_err_probe() avoids the boot error
log and preserves genuine PWM errors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225173501.3334=
027-1-luciano@lucianonery.dev?part=3D1
