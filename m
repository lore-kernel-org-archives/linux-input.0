Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561816;
	b=CZB+srIROy4FfUh9NfNIlrzk7/qK0RmxJBPVobNRi+XxE0DBASKQGjAD6KWnecIcmsS1
	 P7zHtpTJfQS6SeuaSDDz+cdBy8/JXDlYq52EC8nc8MZ3dfGq3W/5et/hIyzw5K/TvLl9A
	 Ksa/R1FJ/Xx+vJQD248i2LmcabGXltuADmkq+kkBJqjEtZKSwtopYbDnGlGO9na7ehHDE
	 Pd66Lb1PUU4hIWvytaXlC2vHpQEqPk/w6g4N6LE67lUMzGfqr2Hde0EGGQkmZ3NmEOGWw
	 PXJldC3FzA2AS3JtQPFmEVWP+0MLVGK3fyqqT5WDuRwk7olHa+ZK8m3BcaaD7yrkTAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561816;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rJObDaF0J2iImdgmurlFjVvUMEJF0z5GTliwTqm+Qvs=;
	b=b1RWITqh5qe9jQCSR1FO1zkSOhhIKH4745/8VPcFHL22YU0rFNfbazfc4bpL78VzrVR4
	 DEpGBOQBkxFWy5m7YcioAoAoeQRMScui/r4T2zyFSnk7i91lERfyqw1saZmZAjapVVLAv
	 UgZKJh03ph507c/CwqLer/5khCIbBjOITlSMn8IaebHsEQgOGXgey3fzOFuPX/cW7Hnzd
	 uOpgRTyKRiXx85IJOw5W25kVyBOrwJe+wilppPUaQEX9OqoNzG2F1SgkI9TmCo1nHAoRi
	 XGewOipAeiYOHVAimxRIO6qaWv3KCgTtBuJyK5VJ+/vN4KoA4rcwp+tXwe8zcBFF++Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzft6SVS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9225D606A685;
	Tue, 29 Dec 2026 16:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzft6SVS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B97E21F000D9;
	Tue, 29 Dec 2026 16:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561816;
	bh=rJObDaF0J2iImdgmurlFjVvUMEJF0z5GTliwTqm+Qvs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bzft6SVS0Bjd9zBfL24d+vtwm9me75FVTHpcAm9QgN3YEHC+3Olbk4VykvuHYsB5Z
	 4ygUyiFCqClFT97phpyvY9vSoAPVoJDF3PlWCmWy5uzBbXPQ0SPfV1/c6zy8209DTC
	 LyhqhxXY9SJijMepjaSRhTgDNb5HXXp2jQ8uKnv0xQQOXTNr+39MPcvmIrNxU8uTd+
	 sagQYCG/HXzwEvNXENxSX09OancI1+sLoZGV1pWpNudlyBjU8GV9kbWeh2siEagblV
	 GKy1Mu2RmbfgmdJF4bwOhmFUp0+PEHST4BD4VvrSrSByCk7ae/I2I2KGOuzEuL4Ik0
	 dB/B3PWWwmjwQ==
Message-ID: <sashiko-outbox-291780@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 10/55] driver core: platform: Prefer IRQ
 resources if the OF node is reused
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261229-b4-spmi-pmic-flat-v2-10-93df25316059@oss.qualcomm.com>
References: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
 <20261229-b4-spmi-pmic-flat-v2-10-93df25316059@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 16:30:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] driver core: platform_has_own_irqs() unused when
  CONFIG_SPARC=3Dy
- [Medium] driver core: __platform_get_irq_byname() ignores
  platform_has_own_irqs()
--

commit a515f33474ac565316c07a3cc11e16d43d7f07b6
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

driver core: platform: Prefer IRQ resources if the OF node is reused

This commit adds platform_has_own_irqs() so that platform devices reusing
another device's OF node skip OF interrupt and affinity lookups when they
have their own IORESOURCE_IRQ resources.

> diff --git a/drivers/base/platform.c b/drivers/base/platform.c
> index 01941af9e36e1..8096b1e6cf290 100644
> --- a/drivers/base/platform.c
> +++ b/drivers/base/platform.c
> @@ -150,6 +150,12 @@ devm_platform_ioremap_resource_byname(struct platfor=
m_device *pdev,
>  EXPORT_SYMBOL_GPL(devm_platform_ioremap_resource_byname);
>  #endif /* CONFIG_HAS_IOMEM */
> =20
> +static bool platform_has_own_irqs(struct platform_device *dev)
> +{
> +	return dev_of_node_reused(&dev->dev) &&
> +	       platform_get_resource(dev, IORESOURCE_IRQ, 0);
> +}
> +
>  static const struct cpumask *get_irq_affinity(struct platform_device *de=
v,
>  					      unsigned int num)
>  {
> @@ -157,7 +163,7 @@ static const struct cpumask *get_irq_affinity(struct =
platform_device *dev,
>  #ifndef CONFIG_SPARC
>  	struct fwnode_handle *fwnode =3D dev_fwnode(&dev->dev);
> =20
> -	if (is_of_node(fwnode))
> +	if (is_of_node(fwnode) && !platform_has_own_irqs(dev))
>  		mask =3D of_irq_get_affinity(to_of_node(fwnode), num);
>  	else if (is_acpi_device_node(fwnode))
>  		mask =3D acpi_irq_get_affinity(ACPI_HANDLE_FWNODE(fwnode), num);

[Severity: Medium]
Will platform_has_own_irqs() trigger a -Wunused-function warning (and a
build failure under CONFIG_WERROR=3Dy) when CONFIG_SPARC=3Dy?

Both of its call sites, in get_irq_affinity() and
platform_get_irq_affinity(), are compiled out under CONFIG_SPARC, leaving
this static helper with no callers.  Guarding it with #ifndef CONFIG_SPARC
(or calling it from __platform_get_irq_byname() as well) would avoid that.

[ ... ]

> @@ -193,7 +204,7 @@ int platform_get_irq_affinity(struct platform_device =
*dev, unsigned int num,
>  	struct fwnode_handle *fwnode =3D dev_fwnode(&dev->dev);
>  	struct resource *r;
> =20
> -	if (is_of_node(fwnode)) {
> +	if (is_of_node(fwnode) && !platform_has_own_irqs(dev)) {
>  		ret =3D of_irq_get(to_of_node(fwnode), num);
>  		if (ret > 0 || ret =3D=3D -EPROBE_DEFER)
>  			goto out;

[Severity: Medium]
Should __platform_get_irq_byname() also skip the OF node lookup when
platform_has_own_irqs() is true?

drivers/base/platform.c:__platform_get_irq_byname() {
    ...
	ret =3D fwnode_irq_get_byname(dev_fwnode(&dev->dev), name);
	if (ret > 0 || ret =3D=3D -EPROBE_DEFER)
		return ret;

	r =3D platform_get_resource_byname(dev, IORESOURCE_IRQ, name);
    ...
}

Right now platform_get_irq_byname() and platform_get_irq_byname_optional()
still query the reused OF node first.  For an MFD child that reuses its
parent's OF node and has named IRQ resources (for example,
max77759_charger), a matching entry in the parent node's interrupt-names
property will return the parent's interrupt instead of the child's own
resource.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-b4-spmi-pm=
ic-flat-v2-0-93df25316059@oss.qualcomm.com?part=3D10
