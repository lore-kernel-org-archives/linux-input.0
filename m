Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100271;
	b=eq/8RtiGFcR1fLiJ8ufWMt3pNI7rvHkm5prqXBKF36Q0/tdHpTF5RRgKGg1AfiAfkZSp
	 eOXwXAhs5/h1tEpHxhGpC1ycIYVYp7t+JYCWuhO8oEntTlaE9JJmjxbDwHF7VlfDeuAi0
	 IKir9ARibRxuCBjdDRleTIBxUsx+8JCngNqr2aXxIp15iSlbmEm4ibdltzfe+24+73eu6
	 pGKoHbJP5SmTxlD3dBxKtNjT5JG/ZxfOglyTd1cWMDcTGSev+DKNNrGz3RBi4wrU0DypJ
	 l0onIaEgPcKqM//N12o/ld9xtYhBTf3b0uf1lCyZqPGNzv62lzoZzo0ABu7kJBeB2SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100271;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V7sV7OnknbFamiuvgMPGVLwV3+mAQuMhSX8p5QmfRkA=;
	b=IxyrtuxW47K2Xc09PQqNmn0fR8eFg+G8xvGKHYrfk3o2bdwI6GMzQdDpFogiZtgTVG3X
	 xo6rLdh7LDTkSSH/oOvPbdQQz9yrMoSCFdcEYa8jngBbLq0EdsG2TpLx2BwsLIIJfOEpe
	 j1oGz/Wc5MQNiVQJ2eRbkmx3knESWN5pToESCT0QtxGcieUoLf+LuAfgGrF5gKa+B/pbn
	 SCQMoEuQ85lduzhYd5i0jsAVkieSS+uLBzM9gCx2ClH56dO0gU3O71Sy3l+OvxtDtXQ0t
	 lhciaP8X9jFkRGR/U2sncqDiRVu6fo9b97PAxKL3Ze/oXsNAjL5jCvDAAoYWOK51wpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X/bpSNc6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99AC1606A31A;
	Sat, 12 Dec 2026 18:31:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X/bpSNc6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 236631F00936;
	Sat, 12 Dec 2026 18:31:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797100271;
	bh=V7sV7OnknbFamiuvgMPGVLwV3+mAQuMhSX8p5QmfRkA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X/bpSNc6uHMeOKyOW0hgtQNwEh0EZ7Y2S9ZWGD+AzqIVMDXZH1/uU9piQQDkLGSw5
	 BBeY4LJRRKpjAseB5zbFG9J7fSvIZxZRIM6pIX8FhBO1Y+uE83NLnKCK8N6r7m0A39
	 0FHB+NT4f9psRS82cHwB+4kC+WH0RbJxfUxxgkZfXD1lBJfE+iEqVceFPDbf9hK9D3
	 b1Oeznha95Vgo2qIblgNuPN848Nwnm0gKYrQUxNRenvd966qcKO7mOwBQfry9vSPAr
	 Aa3l5hdb6DWseja4eHcKbU2WcuXgE7ojJVt1LMlRXUwRzOugW7SpwLzigUYGMnVOpd
	 lnVHnkjp5XeaA==
Message-ID: <sashiko-outbox-265890@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/5] Input: s6sy761 - Add mode-switch support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marco Mattiolo" <marco.mattiolo@runbox.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212-crosshatch_touchscreen-v2-3-fddfb2c4ab62@runbox.com>
References: <20261212-crosshatch_touchscreen-v2-0-fddfb2c4ab62@runbox.com>
 <20261212-crosshatch_touchscreen-v2-3-fddfb2c4ab62@runbox.com>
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
Date: Sat, 12 Dec 2026 18:31:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] Input: s6sy761: s6sy761_power_on() leaves reset_gpio
  deasserted on error
--

commit 14443a65e971aac185e91748400927d0c7d4353b
Author: Marco Mattiolo <marco.mattiolo@runbox.com>

Input: s6sy761 - Add mode-switch support

This commit adds optional "mode-switch-gpios" handling in s6sy761_probe()
and asserts the GPIO before the first I2C access so the AP owns the shared
touch I2C bus.

> diff --git a/drivers/input/touchscreen/s6sy761.c b/drivers/input/touchscr=
een/s6sy761.c
> index 5972a3194a7dc..7f2730e306999 100644
> --- a/drivers/input/touchscreen/s6sy761.c
> +++ b/drivers/input/touchscreen/s6sy761.c

[ ... ]

> @@ -436,6 +437,16 @@ static int s6sy761_probe(struct i2c_client *client)
>  		return dev_err_probe(&client->dev, PTR_ERR(sdata->reset_gpio),
>  				     "Failed to get reset GPIO\n");
> =20
> +	/*
> +	 * Some boards share the touch I2C bus between the AP and the SLPI
> +	 * sensor DSP; make the AP the bus master before talking to the chip.
> +	 */
> +	gpiod =3D devm_gpiod_get_optional(&client->dev, "mode-switch",
> +					GPIOD_OUT_HIGH);
> +	if (IS_ERR(gpiod))
> +		return dev_err_probe(&client->dev, PTR_ERR(gpiod),
> +				     "Failed to get mode-switch GPIO\n");
> +
>  	err =3D devm_add_action_or_reset(&client->dev, s6sy761_power_off, sdata=
);
>  	if (err)
>  		return err;

[Severity: Medium]
Can s6sy761_power_on() leave sdata->reset_gpio deasserted when an I2C
transfer or boot-status check fails?

In commit "Input: s6sy761 - Add optional reset GPIO support",
s6sy761_power_on() releases reset after enabling the regulators, then jumps
to err_disable_regulators on error without asserting reset again:

drivers/input/touchscreen/s6sy761.c:s6sy761_power_on() {
    ...
	gpiod_set_value_cansleep(sdata->reset_gpio, 0);
	msleep(140);
    ...
err_disable_regulators:
	regulator_bulk_disable(ARRAY_SIZE(sdata->regulators),
			       sdata->regulators);
	return ret;
}

Because sdata->powered_up stays false on that path, s6sy761_power_off()
returns early without asserting reset.  Disabling vdd and avdd while the
active-low reset line stays high risks back-powering the controller and
leaves reset deasserted on a later s6sy761_resume().

Calling gpiod_set_value_cansleep(sdata->reset_gpio, 1) before
regulator_bulk_disable() under err_disable_regulators would match
s6sy761_power_off().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-crosshatch=
_touchscreen-v2-0-fddfb2c4ab62@runbox.com?part=3D3
