Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561720;
	b=nhOyCAqBjxrrLxbsi8BDNVB00qVd2bDr+9+Xv/zPKQDUg+iTxVX3SgISFJPHHTl4FQyW
	 lKZhRVRQKovnwzLp23MG+umVZTNwiRxjJ0Hq0cp1YKClYsDYqnHn4yHw/6MR25GU6wAgc
	 fngGqmk1FzJ4b1bXBoVtZukH33qrj+ciRRjoYygBNbz43+Kv0AaXZQcmXY86+MmFoafes
	 GGGbMDt0Ves32Ir4UyHGsJLbbuNCgyDtJ8m7LZCdU8nft36XShREzMi0KlExrxk1Vr+UL
	 G/JydSgVMxw/GmPVpQ//ECohPx1ObJk2dZvIy78GELgBDrf9Rm44qjSa+0hJom12NCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561720;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9YxdV+04DmYLs+txY+TxY9mtu08ovVfUUEN+9+36iPE=;
	b=4wymBAMIn6ks8uu2aKCPcLBpR6R6EzA6S66y+u0TCx/VqF2Lk78cGeVgDx4Oz5h3Srpj
	 0NYvp85mO4FbBhH4hlw0A3egGrR1UDiGx98HCQ1wcCX2A9+DmENHb748qBNKFXO6M5GUm
	 8zEv+OJAaNRX3SmM5eynS4ZNEJ6plWf9g/0D2iYZsYqrvx/KoOCxU9uFRSyqxAWpe85sA
	 8sMlOVo4Dbt6O4OgtWVzgVBCO7KWghULNQAxrmJdVUmpHfeP6Ya41/5Xw/oNqp/XPkF0x
	 /HNrlvOt/rQAray8CIeXbOnwAFeaFgkMgL85mQC3Wx7Yb4SAgjlaS6ymRH8nS5Dz0RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zf2cZmeh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9C1606A335;
	Tue, 29 Dec 2026 16:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zf2cZmeh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 827E11F000D9;
	Tue, 29 Dec 2026 16:28:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561720;
	bh=9YxdV+04DmYLs+txY+TxY9mtu08ovVfUUEN+9+36iPE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zf2cZmehtv2LROtS959i2dCWJ+n7Ht7onPZzIJhc5TSVJtW61DBWKBBXd81ANj8Hh
	 YYnSyblqFW1uKeAXfo4EyoRrJhp3v1t5cPwMYKoqkMbBJSpBF+Z92cbP70Q0OnQEvf
	 9JDbEIxO7fCk5tJVmfHcXorYqBDOlHFj/oiXvZ33VR/uodl3KoAdbJzBEdmtoDXRpG
	 vPPHXmRlEM19yghHEi+wTA805YYKJE26cSAtisMNP7AtBvKqcsotdzigUhuqwiS4OG
	 b+jw826nP/K89P4SVJZOso0NdMEsHV1VW44Ogtw7BxYe9WdrjMHXRKOVKrTkuNCp1H
	 xo87FbRo+KD7Q==
Message-ID: <sashiko-outbox-291775@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 02/55] pinctrl: qcom: spmi-mpp: Use the USID of
 the PMIC for the interrupts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261229-b4-spmi-pmic-flat-v2-2-93df25316059@oss.qualcomm.com>
References: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
 <20261229-b4-spmi-pmic-flat-v2-2-93df25316059@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 16:28:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pinctrl: qcom: unchecked to_spmi_device() cast in
  pmic_mpp_probe()
--

commit e8abc0baf2f037d4297b32551670f3d5bba2baca
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

pinctrl: qcom: spmi-mpp: Use the USID of the PMIC for the interrupts

This commit saves the parent SPMI device's USID during pmic_mpp_probe() and
replaces gpiochip_populate_parent_fwspec_fourcell() with a custom helper th=
at
passes it as the first cell of the parent IRQ fwspec.

> diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qc=
om/pinctrl-spmi-mpp.c
> index 1d1130d38c211..e27f107839bae 100644
> --- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> +++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c

[ ... ]

> @@ -881,6 +902,7 @@ static int pmic_mpp_probe(struct platform_device *pde=
v)
> =20
>  	state->dev =3D &pdev->dev;
>  	state->map =3D dev_get_regmap(dev->parent, NULL);
> +	state->usid =3D to_spmi_device(dev->parent)->usid;

[Severity: Medium]
Can to_spmi_device(dev->parent)->usid read out of bounds here?

pmic_mpp_driver is a platform_driver rather than an spmi_driver, and
to_spmi_device() is an unchecked container_of() cast.  If bound to a
top-level DT platform device via driver_override, dev->parent is the static
platform_bus struct device, so ->usid reads out of bounds past platform_bus.

Consider using spmi_get_parent_spmi_device(dev), which validates the parent
device type before casting, and returning -ENODEV when it returns NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-b4-spmi-pm=
ic-flat-v2-0-93df25316059@oss.qualcomm.com?part=3D2
