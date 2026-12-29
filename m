Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561946;
	b=LdyIl/3N/Fmv+ih6bYFqE2G4wB09oyhDinP4zHYBcWKgqyt3gLleVtbD/hNtv+mK92Ce
	 W47XwyN7MFS3auv8LeGTNBB3fcyidJ813r9hhA9Lqr6CXhgqNKHKPqqgjfxcp3HxBdkvm
	 Q4Li+Qt13uN90UFdJ/4TlmB/OOmn8OXHWGjnhKDEAGftRFtGnmE2sJz9EDHVt0k0Rbaxi
	 AeAjXfz3Tx9IjTJzBdaG5SJtIfJwT5QQX+KbNeVJ6/khjexHXBsPlelyMTatnLCTg0RKc
	 b1oOwOLtrCMqERUj4uDOt154W+WOUQFOyUfFQRzRzJsxfRBdJGK9ZDuhZ8ySq6qX22Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561946;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fbFOhKwgtt9QlmzTdZr/7yizoMXKJFEWnHEKX46fWuQ=;
	b=RpoYmepB+cILd9uZuYK4GYl7h0GQh68an9jX/OeswodhM0bMuM9rF7SXKvtlYVExLL+I
	 YaxeMOiM2RN0ynd66tZoW/3LG5OW8Qq9JQlUGvJq9xqZWBkzEV4MH+xDgDNGWGb5ktM6H
	 hGQ6htDZza0x2Qh113NOnQl87gjMu4soZPg4hVrX2wK4ttrBVACCaPCX3PWQepikrRAVo
	 00Bge2kN0QWxOBHr80Ja1a71B7z+FLXBgQoDbbP3Jj5yBccxXssDWq6lgYqJtbv4MP6ni
	 mgh+4Meh7jLQTdTcpwH0N4AZ201adwuZJYOvlKsKtgCJ4n0/wBtmBDhA/G4PwcLY4qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfJIMYqD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725FC606A31F;
	Tue, 29 Dec 2026 16:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfJIMYqD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 613261F000DA;
	Tue, 29 Dec 2026 16:32:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561946;
	bh=fbFOhKwgtt9QlmzTdZr/7yizoMXKJFEWnHEKX46fWuQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mfJIMYqDz0G6V8POj3g3eE6Wmlzh1AgcAhXcyOEfEiWz5cdFuQXbzRzaSh9kxkv8z
	 FvfxZDXj5AI96CoUmv6cg3wh2dtPEhIRoA1BO/S/vI/h638vfJI81wMeRfWex4lfuc
	 wh+tfsmBfRdj6FzQCls1q77SnKhSeiOHmpo9/n8yb3+ziDSVWsH56hFKSiTLuwHh1S
	 gTnh+mpA7fEPcAW/+dMIlqRr4WBVVGEEKEannjKflOlm6IYQS0wh8zK1IWGfr2tmwB
	 aLAu6QQju4ENPjOw8Cbxn7qduEDl3HoB9E21qY86aSeHkDh6yGuH5IdL0wB0CppnzQ
	 xSE1h31XWDsfQ==
Message-ID: <sashiko-outbox-291791@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 12/55] mfd: core: Allow cells to share the OF
 node of the parent
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261229-b4-spmi-pmic-flat-v2-12-93df25316059@oss.qualcomm.com>
References: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
 <20261229-b4-spmi-pmic-flat-v2-12-93df25316059@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 16:32:24 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mfd: core: sharing parent OF fwnode corrupts secondary
  software_node lifecycle
- [Medium] mfd: core: parent OF node refcount leaked when
  mfd_acpi_add_device() runs
- [Medium] mfd: core: use_parent_of_node re-applies parent PM, clock,
  DMA and IOMMU setup
--

commit 5319f1b3fea46731b9d5bb97644dc033089864e3
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

mfd: core: Allow cells to share the OF node of the parent

This commit adds a use_parent_of_node flag to struct mfd_cell and an
MFD_CELL_WITH_PARENT_OF_NODE() macro so MFD child devices can share
their parent's OF node when they have no node of their own.

> diff --git a/drivers/mfd/mfd-core.c b/drivers/mfd/mfd-core.c
> index 16ad4fd263579..3c9afd62a1ab8 100644
> --- a/drivers/mfd/mfd-core.c
> +++ b/drivers/mfd/mfd-core.c
> @@ -161,6 +161,9 @@ static int mfd_add_device(struct device *parent, int =
id,
>  	int platform_id;
>  	int r;
> =20
> +	if (cell->use_parent_of_node && cell->swnode)
> +		return -EINVAL;
> +

[Severity: Medium]
Can this still corrupt a secondary software_node owned by the parent or a
sibling?

Rejecting cell->swnode only covers software nodes on the cell itself.
Because platform_device_set_of_node_from_dev() aliases pdev->dev.fwnode to
of_fwnode_handle(parent->of_node), any secondary software_node already on
parent->of_node (or attached later by a child driver) is shared across them.

Releasing pdev on an error path or teardown runs platform_device_release() =
->
device_remove_software_node(), which clears parent->of_node->fwnode.seconda=
ry
to NULL and calls swnode_put() on a reference pdev never owned.

This unpaired put can cause a use-after-free of the secondary software_node
(including against lockless readers like fwnode_property_present()) and
causes the real owner's teardown to skip software_node_notify_remove(),
leaking its sysfs links.

[ ... ]

> @@ -191,6 +194,9 @@ static int mfd_add_device(struct device *parent, int =
id,
>  	if (ret < 0)
>  		goto fail_res;
> =20
> +	if (cell->use_parent_of_node && parent->of_node)
> +		platform_device_set_of_node_from_dev(pdev, parent);
> +

[Severity: Medium]
Does this leak a reference to parent->of_node when mfd_acpi_add_device()
finds an ACPI companion on the parent?

platform_device_set_of_node_from_dev() takes a reference on parent->of_node
and relies on platform_device_release() -> fwnode_handle_put() to drop it.
When ACPI_COMPANION(pdev->dev.parent) is set, mfd_acpi_add_device() calls
set_primary_fwnode() without putting the displaced OF fwnode.

On error unwind or removal, fwnode_handle_put() runs on the ACPI fwnode
(which defines no .put callback), permanently leaking the parent->of_node
reference.

[Severity: Medium]
Will assigning parent->of_node before platform_device_add() cause
platform_probe() and platform_dma_configure() to re-run parent-level setup
on every child cell?

Neither platform_probe() nor platform_dma_configure() checks
dev_of_node_reused().  When platform_dma_configure() runs of_dma_configure()
on parent->of_node, non-DMA parents with parent->dma_mask =3D=3D NULL trigg=
er
spurious "DMA mask not set" warnings.

On DMA-capable parents, of_dma_configure() mutates *parent->dma_mask in
place without synchronization through the aliased pdev->dev.dma_mask pointer
and re-runs IOMMU attachment against the parent's IOMMU.

platform_probe() also calls dev_pm_domain_attach(), attaching each child to
the parent's power domain; child drivers without runtime PM are never
pm_runtime_suspended(), which pins the parent's genpd powered on.

Finally, platform_probe() calls of_clk_set_defaults() on parent->of_node,
which can clobber runtime clock rates or parents whenever a child probes or
rebinds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-b4-spmi-pm=
ic-flat-v2-0-93df25316059@oss.qualcomm.com?part=3D12
