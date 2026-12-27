Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798344956;
	b=2ZSgBbCTfrKSvcCuQ+p8Bl0nzL4YNpf9ypsgyyYVH2scFuFCD4twmf5aJgJGy1OgyG4x
	 5aJiju3D3hJJ0edNe6gjPWgemKyzXZccYdjzALyKJoxkZdQD1hmBuNahfNvVbR106lNAg
	 1vlnIKL0Ki5apqRluYeHGQ0MpXhwamL87os5nyyECR5PPCVScoddEbaDcm1p9WeDr1BQf
	 Qs8/jp01i9hdH4CCFpgnFnhOiB+tvkmYswMN1ErVQgcJZVTwhtXafkb+KAbHvhYoV9ibu
	 uFfSV0ptuvYGVUZjaiKpfc8JnPCeMaWFz7hvEmTjl+0WNGhCz9lNH8VFWLSzye3CcsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798344956;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Dvc2RfL+XlwQikdOjtdp+DWfErLHnf82KdPJP6PRdZA=;
	b=paa1iGET77Wvoxlm6pHRmPFddNVLsrnsWkXHKrzUULiEdtX6PG26cG8mAn53imKa6q9l
	 6TcFPtj7XfRhlKCwNFXPlLglQ9g4lr4DoxwFA24BIJyRpsMRvKB7tRYDemKHLTaYNC0hC
	 lYS2DsOc/exyWaSAVbse9Fy4gncMQb2VFLGnX2oo/XjdZwlGaT0BVWcoHJ7G+yUGADN+K
	 mr8xxlQw5c09Z/4zBhrBVXCoEAd8TnqnduHwN7T8kH10rSQy4MdL3n+EezvNskwuU2Yj+
	 88rtjJ0EBYSPkxdeYgTqAyzYoU3Fui+I2q7IkngvU8HyXNaI+nKko6Tu7Kpn/GyqPHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faiztPIO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF580606A31A;
	Sun, 27 Dec 2026 04:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faiztPIO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3359D1F000D9;
	Sun, 27 Dec 2026 04:15:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798344955;
	bh=Dvc2RfL+XlwQikdOjtdp+DWfErLHnf82KdPJP6PRdZA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=faiztPIOCiUH6glylPXcir4IfgsowYEyIHzgjabcMgN99kkdvAvS93f7p61IGXlel
	 4I+OzWbrnBUdZ8L8ei14btEklHp5Dk0sRHzqp9rllG1BBPcGe8QPEA3mmNUBEmPOHG
	 HWQNgTUu/LSXk8+oqFKHU2KOI80i+Q10dQugr5NCkACWtdx6NV6/W/fspieSwFw9YH
	 oazfktehd6pnQUJ41FZ+4OSkvXp9M1tLYYkivaaJUb09LgJt6P3lV1Ihb4Sj6+OJuK
	 U+mifWGGwsul4eZVq0NFkxF3sBKLu3NB9lkLa1gyRfvemTuEK/EZcVnmIP+ssi/oJ9
	 doLnnVIoNtPrQ==
Message-ID: <sashiko-outbox-289391@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 07/48] mfd: core: Allow cells to share the OF node
 of the parent
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-7-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-7-b3488aad9392@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 04:15:54 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mfd: core: sharing parent OF fwnode corrupts secondary
  software_node lifecycle
- [Medium] mfd: core: use_parent_of_node re-applies parent PM, clock,
  DMA and IOMMU setup
- [Low] mfd: core: missing CONFIG_OF and parent->of_node guard sets
  of_node_reused
--

commit e7aa64c45b55fd03533d2a42a649819f1743796c
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

mfd: core: Allow cells to share the OF node of the parent

This commit adds a use_parent_of_node flag to struct mfd_cell and an
MFD_CELL_PARENT_OF() helper macro so MFD child platform devices can inherit
the parent device's OF node during mfd_add_device().

> diff --git a/drivers/mfd/mfd-core.c b/drivers/mfd/mfd-core.c
> index 16ad4fd263579..7f5dae6185680 100644
> --- a/drivers/mfd/mfd-core.c
> +++ b/drivers/mfd/mfd-core.c
> @@ -191,6 +191,9 @@ static int mfd_add_device(struct device *parent, int =
id,
>  	if (ret < 0)
>  		goto fail_res;
> =20
> +	if (cell->use_parent_of_node)
> +		platform_device_set_of_node_from_dev(pdev, parent);
> +
>  	if (IS_ENABLED(CONFIG_OF) && parent->of_node && cell->of_compatible) {
>  		for_each_child_of_node_scoped(parent->of_node, np) {
>  			if (of_device_is_compatible(np, cell->of_compatible)) {

[Severity: Medium]
Can sharing parent->of_node->fwnode corrupt a secondary software node
attached to the parent or a sibling cell?

platform_device_set_of_node_from_dev() aliases pdev->dev.fwnode to
of_fwnode_handle(parent->of_node).  When any child platform device is
released, platform_device_release() unconditionally calls
device_remove_software_node(), even when cell->swnode is NULL.

device_remove_software_node() follows the shared fwnode->secondary pointer,
clears it with set_secondary_fwnode(dev, NULL), and drops a reference with
swnode_put().  If the parent or a sibling attached a software node, releasi=
ng
a child drops a reference it never owned, which can cause a use-after-free =
in
lockless readers like fwnode_property_present() or a double swnode_put() on
concurrent releases.

mfd_add_device() also still allows cell->swnode alongside use_parent_of_nod=
e,
which writes the cell's software node into the shared fwnode->secondary,
leaking its properties to the parent and siblings and failing with -EBUSY if
a second cell sets cell->swnode.

[Severity: Medium]
Does setting pdev->dev.of_node and pdev->dev.fwnode before
platform_device_add() cause platform_probe() and platform_dma_configure() to
re-run parent-level setup on every child?

Unlike pinctrl_bind_pins(), neither platform_probe() nor
platform_dma_configure() checks dev_of_node_reused().  When a child probes,
platform_dma_configure() runs of_dma_configure() against parent->of_node,
which logs spurious "DMA mask not set" warnings on non-DMA parents
(I2C/SPI/SPMI), mutates *parent->dma_mask in place through the aliased
pdev->dev.dma_mask =3D parent->dma_mask on DMA-capable parents, and tries to
attach the parent's IOMMU to each child.

platform_probe() also calls dev_pm_domain_attach() on the parent's OF node;
any child that does not enable runtime PM is never pm_runtime_suspended(),
pinning the parent's genpd powered on in genpd_power_off().  It also re-runs
of_clk_set_defaults() on parent->of_node on each child probe or rebind,
which can overwrite runtime clock settings.

[Severity: Low]
Should this check IS_ENABLED(CONFIG_OF) && parent->of_node like the block
below?

device_set_of_node_from_dev() unconditionally sets DEV_FLAG_OF_NODE_REUSED
even when parent->of_node is NULL or CONFIG_OF is disabled.  On non-OF
platforms, pinctrl_bind_pins() then sees dev_of_node_reused() and returns
early, skipping non-OF pinctrl lookup mappings during probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-spmi-pm=
ic-flat-v1-0-b3488aad9392@oss.qualcomm.com?part=3D7
