Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798344570;
	b=izDmLQPDkBz18EkdXA26FAnJD9RZEdg5++cwDxeksakiCBA0dOO8KPOZGHz7WIKTRSlq
	 7DPQo6heY+H9iQfkIRE8E8/6Xsne91tch3aK5dUJZcSrHYq2h49LJb7aKQjADTqtQmVN0
	 2ifFi56WWA2o/zK3daeIchU4G9pEXPTt25mqVU15kg9PDXw9Al25B2bhZJGWcIr+FecNP
	 q99r1hLj90Cg0WxGMGrPoFrsUtcGphsjTlnE9cPvH4QYDNpw1X4Vsp28viX9orq0rFmzl
	 J8MFyxJX5yMWMGjlUMUDpDtElsDfCbiNSwJylSJYQxc7kaqm6PLdbnrpauXwS7z5r8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798344570;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bYRdoXoDG61ZhOabE74OIcZAkjjJ/9o+1y6aa7GdcvM=;
	b=lPSzTe1iFbTiznr4tx+BSWZBtlwdCrhEYjud2Tftl8HCH8Uk1iSN2phtoo7zPUnBJYUH
	 YCok/qXo4Fip3VZfJzT07USPfKJB3CYUDbKvDmAUi+JMS+RHI1P2UthfViNUybPHR4vCX
	 iWH8FsOG7c0aofYSR0xGU8FryFrBN6e7UeC1PPCz1p3TEWrJ0BTeSXqGBdQybwHgajmxo
	 eYmtrCwsvNjrPw2e/7MohoenLiiMUgz/zK/BPc6+FxzsFlG1dupH5XHxIxcao3Vk8o+Dl
	 AKsXXNpCsxp3O9t7qgJ0ZnCukqHOpLISXsZK1Xxn6JbhAfLOUJQailVG3JH73sNQ3Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MyEeatYv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD83606A31F;
	Sun, 27 Dec 2026 04:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MyEeatYv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE4E11F000DA;
	Sun, 27 Dec 2026 04:09:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798344569;
	bh=bYRdoXoDG61ZhOabE74OIcZAkjjJ/9o+1y6aa7GdcvM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MyEeatYvFfSeyEfK5ZeNWltVKyilen+I0C1kXgnMs4sPi5bGBSxkzbukJ7HEd8ZId
	 J4nULHgk51DySzKADgoEiGdLJS4q8HX/UeoPUZsyNX0dV56N8vriJyq+50GMn5AEUF
	 H9vm9BgvHZG7hW/u5lueBKxCvL2rPtaxXhFdz2jDpBjtjUw/MZVOkY6vykPSbxahfQ
	 XCXTutV0kurD4P5emhkdywIKW0dop/5vWj7y86J20x4BIn4kJY1ZQwWE+3WsI17tye
	 E4vDPptb7Cc3vWsEUX/ZQxWTXp86eZL+Gt9sABM0UU8XWGEQ0vxazLEHiNsi0rClRX
	 VOavALzlzCfZA==
Message-ID: <sashiko-outbox-289365@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 04/48] driver core: platform: Prefer IRQ resources
 if the OF node is reused
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-4-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-4-b3488aad9392@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 04:09:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] driver core: platform_get_irq_affinity() leaks parent OF IRQs
  past child count
- [Low] driver core: get_irq_affinity() queries parent OF node for child
  IRQ resource
--

commit 9303f396f0a689e145e3b94666af6fe5d97c679c
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

driver core: platform: Prefer IRQ resources if the OF node is reused

This commit updates platform_get_irq_affinity() to skip of_irq_get() when
a platform device reuses another device's OF node and has an IORESOURCE_IRQ
resource at the requested index.

> diff --git a/drivers/base/platform.c b/drivers/base/platform.c
> index 9317bb2ece2a4..7e3d874c9208d 100644
> --- a/drivers/base/platform.c
> +++ b/drivers/base/platform.c
> @@ -193,7 +193,9 @@ int platform_get_irq_affinity(struct platform_device =
*dev, unsigned int num,
>  	struct fwnode_handle *fwnode =3D dev_fwnode(&dev->dev);
>  	struct resource *r;
> =20
> -	if (is_of_node(fwnode)) {
> +	if (is_of_node(fwnode) &&
> +	    !(dev_of_node_reused(&dev->dev) &&
> +	      platform_get_resource(dev, IORESOURCE_IRQ, num))) {
>  		ret =3D of_irq_get(to_of_node(fwnode), num);
>  		if (ret > 0 || ret =3D=3D -EPROBE_DEFER)
>  			goto out;

[Severity: Medium]
Can checking index num here leak the parent's OF interrupts once num reaches
the end of the child's IRQ resources?

If a device with a reused OF node has K IORESOURCE_IRQ resources and the
parent OF node declares M > K interrupts, platform_get_resource() returns
NULL for num >=3D K.  Execution then falls through to of_irq_get() on the
parent node instead of returning -ENXIO.

Callers that iterate until -ENXIO, such as platform_irq_count(), then mix
child and parent IRQs and return M instead of K, causing
devm_platform_get_irqs_affinity() to configure and later dispose of
mappings for the parent's interrupts.

Checking platform_get_resource(dev, IORESOURCE_IRQ, 0) instead would keep
devices with their own IRQ resources from falling back to the parent node.

[Severity: Low]
Does get_irq_affinity() still query the reused parent OF node when the IRQ
came from the child's IORESOURCE_IRQ resource?

When of_irq_get() is skipped and ret comes from r->start, the out: path
still calls get_irq_affinity(), which unconditionally runs
of_irq_get_affinity() on the reused OF node.  Callers passing a non-NULL
affinity pointer get the parent interrupt's mask instead of cpu_possible_ma=
sk.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-spmi-pm=
ic-flat-v1-0-b3488aad9392@oss.qualcomm.com?part=3D4
