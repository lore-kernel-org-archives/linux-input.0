Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851391;
	b=kZRiUGYgUb/57ELdmZPkqzmNUrxnzSrTndFNieOYIlhQogEFUEV+7c74QFcYAAYp1rCX
	 ExwQcvdrpvmzo731VZ7eiHmFsJYt8hRMspePiCUwNc5Y28oBWjUNlXAgENQIm0g3w+8QA
	 NyUdMJUtvCKmC/an6tR+M8sndCEFQnpEndqjz9zys/GJ4f/4DggXMig3qGut6QpwZkLci
	 6wfe1bOQQrIYOGUBZqLDSDyUD/5sXZRPtW01nCCkjQFhX4lwwDEM0u8tG2OZaWhq/1QYn
	 wdyXmnwwr96mNUcRHkwiMpgESNDljaecrTtI8GLF7Q4howI3uN2hL/XeF934tl17k8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851391;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zbD7gO1hu/wqQcdP5x8z9tVX+WhLh1ic9q9XEyNdheg=;
	b=sHM+nIDwkOV1FTIE7QaD3QFsVPVst/8QeEO9u4CIPtrP9tGyQ/LMO0vdJTMr0JoCNG6y
	 pNuPiL0Hy/6lz+RPG0jSrR/GWn2wnv3e7rZzIODOb9oT2ZSrH0K/7wvrqlTXQyYoC+8Qn
	 dU+i6xJum2eQDW74/aChCeP9VePTdeNIu1vWzhzSuFMSPsvi3GGrqHSSlQA31HuYQTdUy
	 awQehU+vHHwPL1j5K987FEieKsZ22hfb2qgW83ZitWILzCSdZE1xHcdViwsltms3ITOs0
	 0/BXa4ZuS8eG/LFrYs+Y7ytbZH5OBizJ+b7zf22Zal9wZSBSTq/myUhqqDSlnFXHJWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdlOEZnH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB720606A31D
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 21:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdlOEZnH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CDDB1F0092B;
	Wed,  9 Dec 2026 21:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851391;
	bh=zbD7gO1hu/wqQcdP5x8z9tVX+WhLh1ic9q9XEyNdheg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OdlOEZnHgSY830ytY4ye5IEvaRcWoQ2n9t3w4HnYV7o4TfCPs7xiUjWXe7DQEVwDy
	 /iI3xFCiAwqy3y8R0tgI0QWfeXSuTuUcvhSzZNIoEF99lAjmrue2VoyviKOgtrtvvP
	 bi9am0WGQKhnCa6EaL7gz59QcMpZV7ZU4sebdSscnISFpdHBiw8xeY0csywzqwcD24
	 9UKCRSTB3gaQVyc7jUFvBlxWuBtaYbajwfOB++BlfwVkFkPXPLOLFGlQ6yv95KEB+/
	 /LFD435QmobqkAFMU9L4ErFpFn7sHPrLkSmpGjho/HPjOt5/rmzytcfwD6MbQawDql
	 Au6xG85AAowgw==
Message-ID: <sashiko-outbox-259746@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Input: cyttsp5 - enable regulators before registering
 cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hossein Naghdbishi" <hossein@naghdbishi.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261209211251.22607-1-hossein@naghdbishi.com>
References: <20261209211251.22607-1-hossein@naghdbishi.com>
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
Date: Wed, 09 Dec 2026 21:23:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] input: cyttsp5_probe() open-codes
  devm_regulator_bulk_get_enable()
--

commit fb7a6645db666e4578aa22b5bd015caf4f6fdcd3
Author: Hossein Naghdbishi <hossein@naghdbishi.com>

Input: cyttsp5 - enable regulators before registering cleanup

This commit moves regulator_bulk_enable() ahead of
devm_add_action_or_reset() in cyttsp5_probe() so that cyttsp5_cleanup()
is only registered after the supplies are enabled.

> diff --git a/drivers/input/touchscreen/cyttsp5.c b/drivers/input/touchscr=
een/cyttsp5.c
> index 82209bfdf828d..4fd94a3a8d732 100644
> --- a/drivers/input/touchscreen/cyttsp5.c
> +++ b/drivers/input/touchscreen/cyttsp5.c
> @@ -847,14 +847,14 @@ static int cyttsp5_probe(struct device *dev, struct=
 regmap *regmap, int irq,
>  	if (error)
>  		return dev_err_probe(ts->dev, error, "Failed to get regulators\n");
> =20
> -	error =3D devm_add_action_or_reset(dev, cyttsp5_cleanup, ts);
> -	if (error)
> -		return error;
> -
>  	error =3D regulator_bulk_enable(ARRAY_SIZE(ts->supplies), ts->supplies);
>  	if (error)
>  		return dev_err_probe(ts->dev, error, "Failed to enable regulators\n");
> =20
> +	error =3D devm_add_action_or_reset(dev, cyttsp5_cleanup, ts);
> +	if (error)
> +		return error;

[Severity: Low]
Could this use devm_regulator_bulk_get_enable() instead of open-coding
devm_regulator_bulk_get(), regulator_bulk_enable(), and
devm_add_action_or_reset()?

ts->supplies is only used in cyttsp5_probe() and cyttsp5_cleanup().
Switching to devm_regulator_bulk_get_enable() fixes the unbalanced
disable while removing cyttsp5_cleanup() and ts->supplies, as in
ae25dbac2ecc ("Input: cyttsp - use devm_regulator_bulk_get_enable()").

The helper has been available since v6.1, predating cyttsp5.c, so it
still works for stable backports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209211251.2260=
7-1-hossein@naghdbishi.com?part=3D1
