Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798344793;
	b=Wj7MijSe/G/IkoCfOfr6i2aSIDDDEJiXCW+Iifvaj6lvP4nW5YpHhhf/LGHerRy74Zn+
	 AtX+MBb9AT6MrY2jwKgT45Yk3GUrBal+wNLvkl2fuaCayW6mfD9zr74sK568c+vkmjujX
	 vRooi8YB61ypX21QEbg7j4KfWl/lE9plDdrBoDur4wSOLCStchnpUdvBhUwtAMv9cnWJS
	 XvUULHhCX8JI9x/R0JTQ3uTk6HAHYKK7SSrKoxTAEyqD+L7xmI7bGDH91yaNwuYwrADbn
	 nJt1w3DTxRHOMZ7klkPnavalG3L8da35xHr74UxsOWjP7VmKinGB44WXkIxxjDRNE5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798344793;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/1/7xovDw0N66TTJf3aK6FdTotnmxwhL2z6XJro7kNo=;
	b=QclGsVTgDNDE2m8jqctku6oEJEBuHz4T0cuMoijhY5qaNnuMmik7vVXNbKs5D4smjpab
	 0qrEAgcHR7v3+ts4LSSkkm9mZBQED79EuGIm0CDicy1EIthcLTASUR9ZLSzrzRpnz4eqs
	 ij+Bxsw26c6hcQEgzzzuYL03zOHzsQ61tIc0R9yHt/OXfppQk5jCYhWScq+eIxmvAbNhN
	 O7aHXpGI+hAdrz3cW9oI6hltY/6RUdlw10rNMKkCdO/WlZVvR6OGay47sXh9Wf42KwL7X
	 TcFxhsf9Vw4QmGqBwQ60AfHwvGxNNuVtTcJ+4C5TyBrcbuHbMsEa6S62LWzfupfvzZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxXFlNV8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3065606A338;
	Sun, 27 Dec 2026 04:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxXFlNV8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C8D51F000DD;
	Sun, 27 Dec 2026 04:13:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798344792;
	bh=/1/7xovDw0N66TTJf3aK6FdTotnmxwhL2z6XJro7kNo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QxXFlNV8okJIeQspnxoM8saja1d41niBFGJIdjhwcHHWHjmJ03P6rr1zksxfyosmf
	 nvkjFCYmTOhOrNuDn/7vnn20pMJlQXvyMkPC9tbnwY82xrPWYZUzTvCKxmcR3Rf2rg
	 oelwvLoRbittPnFNTpZpOXb0U79Bq7OJS+mnPHUdlzGSx+tcUheByHL17q3N8z8I6b
	 edcj86YUUsIgSjcl8/W0Zt/FspFGFKWug493x5W3hAqj9++5cipy9kA6gO733b/hnV
	 6Wad90nTNpnF0FGqc55m5tlXbppnBfUUaLovd5SuMV7bEBPB2CZec+SSGQ/t/uzDSa
	 RZssuRaUSR+gw==
Message-ID: <sashiko-outbox-289379@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 16/48] pinctrl: qcom: spmi-gpio: Support devices
 created by the PMIC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-16-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-16-b3488aad9392@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 04:13:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pinctrl: qcom: spmi-gpio: pm8916-gpio misclaims child MPP
  pinctrl states
--

commit 0235c1e26e1d07b9eb897eb705ddad49d5ff8cd4
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

pinctrl: qcom: spmi-gpio: Support devices created by the PMIC driver

This commit switches pinctrl-spmi-gpio to use qcom_pmic_get_base() and
platform_get_match_data(), and adds a platform_device_id table so the
driver can bind to devices instantiated by the parent PMIC driver.

> diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c b/drivers/pinctrl/q=
com/pinctrl-spmi-gpio.c
> index 7c4266efaa276..0d845255ae673 100644
> --- a/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c
> +++ b/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c

[ ... ]

> @@ -1321,7 +1323,24 @@ static const struct of_device_id pmic_gpio_of_matc=
h[] =3D {
> =20
>  MODULE_DEVICE_TABLE(of, pmic_gpio_of_match);
> =20
> +static const struct platform_device_id pmic_gpio_id_table[] =3D {
> +	{ .name =3D "pm6125-gpio", .driver_data =3D 9 },
> +	{ .name =3D "pm7250b-gpio", .driver_data =3D 12 },
> +	{ .name =3D "pm7325-gpio", .driver_data =3D 10 },
> +	{ .name =3D "pm8150-gpio", .driver_data =3D 10 },
> +	{ .name =3D "pm8150b-gpio", .driver_data =3D 12 },
> +	{ .name =3D "pm8150c-gpio", .driver_data =3D 12 },
> +	{ .name =3D "pm8150l-gpio", .driver_data =3D 12 },
> +	{ .name =3D "pm8350c-gpio", .driver_data =3D 9 },
> +	{ .name =3D "pm8916-gpio", .driver_data =3D 4 },

[Severity: Medium]
Can binding pm8916-gpio on the parent PMIC node cause it to claim pinctrl
states meant for the child pm8916/mpps controller?

When pm8916-gpio is instantiated by the PMIC driver, it reuses the parent
pm8916 OF node, so devm_pinctrl_register() registers the GPIO controller on
that parent fwnode.  On PM8916, MPP pin states live under the child
pm8916/mpps node, which is handled by the separate pinctrl-spmi-mpp driver.

If a consumer of an MPP state (such as gpio-leds on apq8016-sbc) probes
while pm8916-gpio is bound and pinctrl-spmi-mpp has not bound yet (e.g.
with fw_devlink=3Doff), dt_find_controller() walks up past the unregistered
pm8916/mpps node and returns pm8916-gpio instead of -EPROBE_DEFER.

pinconf_generic_dt_node_to_map_group() then maps the MPP state against
pm8916-gpio, and pinmux_map_to_setting() rejects the MPP function (such as
digital) with -EINVAL, failing the consumer permanently instead of
deferring its probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-spmi-pm=
ic-flat-v1-0-b3488aad9392@oss.qualcomm.com?part=3D16
