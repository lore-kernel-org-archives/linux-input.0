Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153811;
	b=ecUqa1ff0svqtAeNAHhsJqCGwpiLcu4MDTdv32h1DUVg6o6NFV3E2M+S/zA5RxISqjHk
	 ehx2yBT7vWf1Oioj2vl2o6UAcV460bMO4sMTcyck5ttl/cw8aWVMjPJakWOuUKv4BlIGM
	 Lj/NTS8/UhgwPbSh+IXjAIhUT7a7B2J75OZFxW6yLcOJ8WbCR9SrQs2E45X3Udp3eVw1k
	 BxwPmuXXbzFPgrXdp62bjql+WYGLko6+zANQwm+u1CJ8AoAv4WJS5TB8zVep8N4lDuFJB
	 eorTotPmHEb0IMjmqhDCVZKMFcgdUspGNLcjmUqLMP+LZ2aisLxTV8NBZLjBu6ddBcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153811;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eBekhl3hjaPQTZzeYspPS65ZGLToPwdmCn34tHvCz1I=;
	b=al1CRuRXWhzj6UdKy4cEK5FSSMWH+7vp8bTOy3Nn2UjOtbsM0HaRN662qihDrcInLHQ3
	 uSKKk+LFq+uSVh4qOZgggxIFwEDzekkhLHse4bJA0fMSVLCzzPFo23D2HooiPSAtX2U56
	 a72pg9chaBVT66/uQ8S2gqS8wb+aQxEPF1ppol5cmmjmfXLeJsFFmv5XMI7k7nRscojrn
	 qpYERA8ULe0e/YEfxchAI1X0kP2ATYQ5b4aVfC8j8D7JN9fkNlPMObhETH6HQkFj2gQOJ
	 RsFEVMh+nMMF/pr95wVVv+iOQYx+V4xPQBVKY7A0Mm8NUkrR2R0g1EMF+7U92JTr66Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUvRHfbr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E766606A31D;
	Sun, 13 Dec 2026 09:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUvRHfbr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A6A81F00936;
	Sun, 13 Dec 2026 09:23:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153811;
	bh=eBekhl3hjaPQTZzeYspPS65ZGLToPwdmCn34tHvCz1I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RUvRHfbrpvd2niDvDYSUK3l73vVCl5mjx4L6+F6N7CUEc2fR3doU7KWCwG2pCi4/q
	 cDVTpd9AUvWEoe1LFd9M8/Mn8Q6OP5zW4BEcr+KmaTiMPKLdwwoNZQMrxhvyLOF+EP
	 OzdL6B9LNwsEy+alIRlCqEPf5BFbjLa2UcAGJnDWT2+c2yRKwPF6ZjmevhlFLuYV99
	 gG73iOtAUxEiWMQ6TsdiabhgfnFyOMBTAJ8j1/1/QpSMe5LzJN4chhplO490oX/+NC
	 e6pc5gUPHPRNWyqkUpL3k1TLItPXsY7mv/RYuSv2lMB2Dokin+kXrq/5kmfDhsSPnj
	 k1MsJIqw3Sj3A==
Message-ID: <sashiko-outbox-266548@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] Input: mtk-pmic-keys - Add MT6363
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213-aries-keys-v1-3-1ba26a95e838@yahoo.com>
References: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com>
 <20261213-aries-keys-v1-3-1ba26a95e838@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:23:30 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] input: mtk-pmic-keys: unguarded regmap_update_bits() on zero
  intsel_reg
- [Medium] input: mtk-pmic-keys: Kconfig depends on MFD_MT6397, blocking
  MT6363 SPMI
- [Low] input: mtk-pmic-keys: IRQF_TRIGGER_HIGH overrides DT IRQ flags
  on MT6363
--

commit 7d2af280980da30d6e985a1bb067769ac8dad5c2
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Input: mtk-pmic-keys - Add MT6363

This commit adds support for the MT6363 SPMI PMIC power and home keys,
fetching the regmap from the parent device and skipping long-press reset
configuration when pmic_rst_reg is unset.

> diff --git a/drivers/input/keyboard/mtk-pmic-keys.c b/drivers/input/keybo=
ard/mtk-pmic-keys.c
> index 401e7143185ea..a2541851cb19e 100644
> --- a/drivers/input/keyboard/mtk-pmic-keys.c
> +++ b/drivers/input/keyboard/mtk-pmic-keys.c

[ ... ]

> @@ -134,6 +135,23 @@ static const struct mtk_pmic_regs mt6359_regs =3D {
>  	.key_release_irq =3D true,
>  };
> =20
> +/*
> + * MT6363 (SPMI): long-press reset is configured by the bootloader in
> + * STRUP_CON11/12 and left alone (pmic_rst_reg =3D 0).
> + */
> +#define MT6363_TOPSTATUS		0x1e
> +
> +static const struct mtk_pmic_regs mt6363_regs =3D {
> +	.keys_regs[MTK_PMIC_PWRKEY_INDEX] =3D
> +		MTK_PMIC_KEYS_REGS(MT6363_TOPSTATUS,
> +				   0x2, 0, 0, 0),
> +	.keys_regs[MTK_PMIC_HOMEKEY_INDEX] =3D
> +		MTK_PMIC_KEYS_REGS(MT6363_TOPSTATUS,
> +				   0x8, 0, 0, 0),
> +	.key_release_irq =3D true,
> +	.parent_regmap =3D true,
> +};
> +

[Severity: Medium]
Can leaving intsel_reg and intsel_mask as 0 here cause an unintended
register 0x0 access during MT6363 probe?

mtk_pmic_key_setup() unconditionally calls regmap_update_bits() with
info->regs->intsel_reg and info->regs->intsel_mask and aborts probe on
error.  _regmap_update_bits() does not short-circuit when mask is 0, so it
reads register 0x0 and fails probe with -EIO if register 0x0 is not
readable in the parent regmap (or attempts a write if force_write_field is
set).

Guarding the regmap_update_bits() call in mtk_pmic_key_setup() with
info->regs->intsel_mask would avoid this, matching the pmic_rst_reg check
added to mtk_pmic_keys_lp_reset_setup().

[ ... ]

> @@ -306,6 +327,9 @@ static DEFINE_SIMPLE_DEV_PM_OPS(mtk_pmic_keys_pm_ops,=
 mtk_pmic_keys_suspend,
> =20
>  static const struct of_device_id of_mtk_pmic_keys_match_tbl[] =3D {
>  	{
> +		.compatible =3D "mediatek,mt6363-keys",
> +		.data =3D &mt6363_regs,
> +	}, {
>  		.compatible =3D "mediatek,mt6397-keys",
>  		.data =3D &mt6397_regs,
>  	}, {

[Severity: Low]
Does hardcoding IRQF_TRIGGER_HIGH in mtk_pmic_key_setup() override the
Device Tree interrupt trigger flags for mediatek,mt6363-keys?

Both devm_request_threaded_irq() calls in mtk_pmic_key_setup() pass
IRQF_ONESHOT | IRQF_TRIGGER_HIGH.  __setup_irq() only preserves the
trigger type from Device Tree when no IRQF_TRIGGER_* flag is specified, so
if the MT6363 SPMI irqchip implements irq_set_type and DT uses another
trigger type, this programs the wrong trigger or fails probe.

Passing only IRQF_ONESHOT (as drivers/regulator/mt6363-regulator.c does)
would let the firmware-provided trigger type take effect.

[ ... ]

> @@ -348,8 +372,13 @@ static int mtk_pmic_keys_probe(struct platform_devic=
e *pdev)
>  		return -ENOMEM;
> =20
>  	keys->dev =3D &pdev->dev;
> -	keys->regmap =3D pmic_chip->regmap;
>  	mtk_pmic_regs =3D of_id->data;
> +	if (mtk_pmic_regs->parent_regmap)
> +		keys->regmap =3D dev_get_regmap(pdev->dev.parent, NULL);
> +	else
> +		keys->regmap =3D pmic_chip->regmap;
> +	if (!keys->regmap)
> +		return -ENODEV;

[Severity: Medium]
Should KEYBOARD_MTK_PMIC in drivers/input/keyboard/Kconfig also allow
selection on SPMI systems without MFD_MT6397?

KEYBOARD_MTK_PMIC currently depends on MFD_MT6397 || COMPILE_TEST, which
prevents enabling MT6363 keys on SPMI-only platforms unless the unrelated
MFD_MT6397 driver is enabled.  Widening the dependency (for example to
MFD_MT6397 || SPMI || COMPILE_TEST) and ensuring REGMAP is selected would
allow MT6363 SPMI configurations to build and use dev_get_regmap().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-keys=
-v1-0-1ba26a95e838@yahoo.com?part=3D3
