Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561967;
	b=KIX+W5ETVvB9G/C/RjtyMwRuiRb+MxoDiWlncrp+ZaaDTrbhftzH+2u31X3JPOHF5I8U
	 79Hg5Vm7SaZRu6mOpi+pZu4D9WLxYAGqflZbUSiINWb3xmb6mh9El+KgXkzYWtC3CKnvJ
	 DV/kRqdRCyaCmn++T5Q/LdSA6R1WpDUobrYfc8QraD13qb5uUqNDOiN/pTP80Gdvg1Rls
	 5NcWJ5n/2/1f+bKYiiLhF3Oa0/oPBIN7qzl6NaVmbXfiQfjleE1FUNukEX4SCqvQsd+oZ
	 IktCmwFQhtZwnuZbRR48WAT5XErztst7fak25UFDpu1LZdxleXrhrzoHBNISwg8G9mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561967;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X3N89qMZ3XyGS8bgnPqYQYFsHhPe3p20jYh8pSgyMFg=;
	b=TftNBMSnngKj5604zQhUDsW+FNY9jv7PMQ9ZsEa2vJR7WfMB+0WEB8ngwdLAa0GkWAwh
	 fVdIWelpfBqrqAewOctGfzAKt3sLjNuEPPFKhFK2fkJn9VxntD9v8/D60y+KxWjgM5DDz
	 EgUxe0e9PnGt4uHSOtahY6eqsgRQtRHzDtfbnJtF0HYKbfbfK1l8qRwxEkq5e3LtNDfgT
	 G98u+gwrueAJUk4UeOP9iQsv4WNWT/oWYPnMUmjJPScPVqKz9+gxT1qlXNZ4wnGS0WDkl
	 itr+cnX7Rz+dSHPKYhBwNPIBP51yYk4M42K7MC058g/TYB2CM11wc4iKXHoiIu697wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tj9kKmL3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE45606A31F;
	Tue, 29 Dec 2026 16:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tj9kKmL3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F7BC1F000DA;
	Tue, 29 Dec 2026 16:32:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561967;
	bh=X3N89qMZ3XyGS8bgnPqYQYFsHhPe3p20jYh8pSgyMFg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tj9kKmL37rRtizPY63rTtEKLzL9ug2ZgaGvwu34yz9Qts5bs7u/upwZe3BCCtqPNT
	 pMXFVHy+9W1Hwuu9TnYeDk+7L/ttVNEq8xH2hxT9l4F8rHX7xZp/GHtSIJY7+QOlod
	 ioz3ClIoK1VVnGG1D+NIFbTHEcKh/cV0Evs2bdQMJRJqMASBz0K4u6FWg2nqb9R8cz
	 NaTqtv8PnQP6kLBZ6RlYFgDGn0ASyyJUMHwzKeSpIRbz19W0oATscq+mjt4FXzAlcI
	 2OnHhMx8drXrRf5MH8LyZvEgDWhX/w0Lh0ic+Fkl80Kqb2Q3kGQOub5MluVaJOC4o4
	 3CJW8SV4dQSWg==
Message-ID: <sashiko-outbox-291794@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 11/55] driver core: platform: Do not report an OF
 modalias for configuration nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261229-b4-spmi-pmic-flat-v2-11-93df25316059@oss.qualcomm.com>
References: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
 <20261229-b4-spmi-pmic-flat-v2-11-93df25316059@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 16:32:46 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] driver core: platform: platform_match() ignores
  of_node_config
- [Low] driver core: platform: of_node_config skipped in
  platform_device_add()
- [Low] driver core: platform: of_node_config adds padding to struct
  platform_device
--

commit 3fbd576984375cb9471971a5454a68b760d5705d
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

driver core: platform: Do not report an OF modalias for configuration nodes

This commit adds an of_node_config flag to struct platform_device, sets it
in platform_device_register_full() for OF nodes without compatible or
device_type properties, and skips OF modalias reporting in modalias_show()
and platform_uevent() when the flag is set.

> diff --git a/drivers/base/platform.c b/drivers/base/platform.c
> index 8096b1e6cf290..7e78defd94f43 100644
> --- a/drivers/base/platform.c
> +++ b/drivers/base/platform.c
> @@ -961,6 +961,9 @@ struct platform_device *platform_device_register_full=
(const struct platform_devi
>  	pdev->dev.parent =3D pdevinfo->parent;
>  	device_set_node(&pdev->dev, fwnode_handle_get(pdevinfo->fwnode));
>  	dev_assign_of_node_reused(&pdev->dev, pdevinfo->of_node_reused);
> +	pdev->of_node_config =3D is_of_node(pdevinfo->fwnode) &&
> +			       !of_property_present(to_of_node(pdevinfo->fwnode), "compatible=
") &&
> +			       !of_node_get_device_type(to_of_node(pdevinfo->fwnode));

[Severity: Low]
Should of_node_config be computed in platform_device_add() instead of only
in platform_device_register_full()?

Split-registration callers using platform_device_alloc(),
platform_device_set_of_node(), and platform_device_add() (such as
imx_gpcv2_probe() in drivers/pmdomain/imx/gpcv2.c) bypass
platform_device_register_full().

Their configuration-only OF subnodes keep of_node_config false and still
emit an unmatchable of:N<name>T(null) modalias instead of platform:<name>.
Computing it in platform_device_add() would cover these callers without
affecting OF-populated devices, which register via of_device_add().

Calling platform_device_set_fwnode() or platform_device_set_of_node() after
registration also leaves of_node_config stale.

[ ... ]

> diff --git a/include/linux/platform_device.h b/include/linux/platform_dev=
ice.h
> index 426148768b385..36854c42b9ce1 100644
> --- a/include/linux/platform_device.h
> +++ b/include/linux/platform_device.h
> @@ -34,6 +34,9 @@ struct platform_device {
> =20
>  	const struct platform_device_id	*id_entry;
> =20
> +	/* The OF node only configures the device and can't be used to match it=
 */

[Severity: Medium]
Can platform_match() and platform_get_match_data() still match on an
of_node_config node?

Unlike dev_of_node_reused(), of_match_device() does not check
pdev->of_node_config, and __of_device_is_compatible() still matches a node
without compatible or device_type against a name-only of_device_id entry
(for example power_match in arch/sparc/kernel/power.c).

Because platform_match() tries of_driver_match_device() first, a colliding
node name can bind the wrong driver or bind without setting pdev->id_entry,
and platform_get_match_data() can return OF match data before falling back
to pdev->id_entry.

Guarding the OF match in platform_match() and device_get_match_data() in
platform_get_match_data() with !pdev->of_node_config would enforce this
contract.

> +	bool		of_node_config;
> +
>  	/* MFD cell pointer */
>  	struct mfd_cell *mfd_cell;

[Severity: Low]
Does placing bool of_node_config between id_entry and mfd_cell add alignment
padding and grow struct platform_device by 8 bytes on 64-bit systems (4
bytes on 32-bit)?  Moving it next to bool id_auto reuses the existing 3-byte
padding hole before struct device dev.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-b4-spmi-pm=
ic-flat-v2-0-93df25316059@oss.qualcomm.com?part=3D11
