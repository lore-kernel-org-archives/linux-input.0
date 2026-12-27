Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798344471;
	b=Hrq+de8DrgjDAWOsvELjnYXTDDlsg9lwqNNQRHvHvcfF5eN9XB/PViEhQBNQ12OcMMNZ
	 T2VNizCn4Vv27YqD8Z0y7102uwPV0OZnTIxx4ACEWsxWPQP1nDCMwvwIBmwsXaGMmfoSy
	 0BYXPK75f010rrV8XjPoDAPG0L4SStfiTRXvz/Tr9L4Ej8vBxx7US48deK1ykYHdrXFH8
	 0b/OaHDXWFGRUzJmqqvdSbPJEVXGVEqUBFm7b/NmQ4VebIvtFvLD35w8HjDod+bAQH0wU
	 eTFBgUl+HeTz7DUbtqwFHTnn5GDkJI83mV0wwZDWHx9Ygmu53rpzFhAjD6WqsAugU3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798344471;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qcQW4t27U+UKk2QQjHuziEdKOxERncRUA6a4qpr1dwE=;
	b=tlbvsgp+DBE4okyR3G+AHIhfAlrucoyBTPzCin0TrAlWuZISvDkDQrBg3jBy0VyY+3JF
	 caGTFK6fobALlnL21U5ulr2ZEy9XLWlaLcluwM/oU0Yd8734xSC92c6hqpLADAkYHeJ1W
	 ZLd97hQ9muY1FzRb5mFZh5m6CXpHWV2Wft/4JHY7FtC/xOM8Fe5IpW9eZkzr9jpY9S3XP
	 6d/cVzeK/PeNZw75rRRXcngL4Ao6Ezgyh4VgoGQNlipfF17GklbWXrp1lcYy/l6fwGGuI
	 TBhFp48OH/EoppcBpyClXRNJE+9rAhOESlcd+K/0oefQXOlWRhfmtMv5n5PtsoJCbiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqMMVG3b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC169606A31A;
	Sun, 27 Dec 2026 04:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqMMVG3b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1F901F000D9;
	Sun, 27 Dec 2026 04:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798344471;
	bh=qcQW4t27U+UKk2QQjHuziEdKOxERncRUA6a4qpr1dwE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PqMMVG3bMhp7eVzkMN3soS0dNJMNtrEzPolrEZQAuSUU+xjbGalvW6+QYixGM1qfF
	 5+gMYp5y7FRzjmkrLiBDRxh9WSR6k1UMtiEcFmb0kZD1MENljEFML1U8qV9FkM8O99
	 6PAi+InAbO+KTV0F8DJtboe4pE20bLZ1z/rJqzsY6p9/GzCWeFXwIQc/ARLiZqmqyg
	 DJmjpFKa+aydZTI8CRcLXwD/mM0TzplYjAX06dDWqQd7+RtKm2QklDjrG4Cfu8I59+
	 daD8u73zzhqMZhqURxW2jKhWFfGC3+JZMfj6iOdofwCO+P6HRsBd3bsOrVI0VKmlG0
	 txIBbLIiAonqQ==
Message-ID: <sashiko-outbox-289357@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 11/48] nvmem: qcom-spmi-sdam: Add a function to
 control the PBS trigger
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-11-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-11-b3488aad9392@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 04:07:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvmem: qcom-spmi-sdam: qcom_sdam_set_pbs_trigger() accesses
  nvmem internals
--

commit 28ba4629c7b1ceaa6be89dde93d63b9db2ae384a
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

nvmem: qcom-spmi-sdam: Add a function to control the PBS trigger

This commit adds qcom_sdam_set_pbs_trigger() to let consumers set or clear
an SDAM module's PBS trigger register via an NVMEM cell instead of writing
to raw offsets on the NVMEM device.

> diff --git a/drivers/nvmem/qcom-spmi-sdam.c b/drivers/nvmem/qcom-spmi-sda=
m.c
> index 21e7f49df2295..2113eb5c647c3 100644
> --- a/drivers/nvmem/qcom-spmi-sdam.c
> +++ b/drivers/nvmem/qcom-spmi-sdam.c

[ ... ]

> +#include "internals.h"

[ ... ]

> +int qcom_sdam_set_pbs_trigger(struct nvmem_cell *cell, bool enable)
> +{
> +	const struct nvmem_operations *ops;
> +	struct nvmem_device *nvmem;
> +	unsigned int offset, reg;
> +	struct sdam_chip *sdam;
> +
> +	nvmem =3D nvmem_cell_device(cell, &offset);
> +
> +	guard(srcu)(&nvmem->srcu);
> +	ops =3D srcu_dereference(nvmem->ops, &nvmem->srcu);
> +	if (!ops)
> +		return -ENODEV;
> +
> +	if (ops->reg_write =3D=3D sdam_paged_write)
> +		reg =3D offset / SDAM_PAGE_SIZE * SDAM_PERIPH_SIZE;
> +	else if (ops->reg_write =3D=3D sdam_write)
> +		reg =3D 0;
> +	else
> +		return -EINVAL;
> +
> +	reg +=3D enable ? SDAM_PBS_TRIG_SET : SDAM_PBS_TRIG_CLR;
> +	sdam =3D nvmem->priv;
> +
> +	return regmap_write(sdam->regmap, reg, SDAM_PBS_TRIG_SW);
> +}

[Severity: Low]
Should a standalone NVMEM provider driver include drivers/nvmem/internals.h
and reach directly into nvmem->srcu, nvmem->ops, and nvmem->priv?

All other users of internals.h are nvmem core and layout files.  Duplicating
the core's SRCU disconnect check and inspecting ops->reg_write here couples
this module to private struct nvmem_device and struct nvmem_operations
details, so future core locking or layout changes will break it.

A provider helper in include/linux/nvmem-provider.h that mediates access to
provider private data under core synchronization would avoid exposing
internals.h to drivers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-spmi-pm=
ic-flat-v1-0-b3488aad9392@oss.qualcomm.com?part=3D11
