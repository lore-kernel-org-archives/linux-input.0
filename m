Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561853;
	b=ZJcidytXz6skyBvyfja8F9f1fEC/hynrY0sswkIMsE4AFFwTQHI/mRUpeYjKqKfCjxdO
	 IzRnqlWJ2GmaAsH5RpZAG9hhTk4yzCcnmxU8D2S3KueqytjaY+kJNFJcRt2IOJ3SU2P7L
	 qjIKnzd8Y4vV8VvQVH8YGDHk9Q2qIUeV1xYL/SEPGTU5TZG9nuZt+MMHHNy06kOspP0Wh
	 a97lDm2Xkm2oO4ONGnL4xO+78t3wKew4mSgPlc/onXqogQyK3lrUXdo7muwksFy1YT/Kg
	 d5Gi+TgXRmRL272pb1nPK03GIpGpxRP5HpXyBmqlLGr6p5DSP9E71FkuiwAUEuqWcDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561853;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7YIagyhy29rbDHat29Rcsp8REy7bWVi3xWnF0OrRE4o=;
	b=KG99Ul0zQczMqrwYuDRnnY9LvW8kKeKO7K6UVuZn+LVFipn/LFZlwjLCWGDk10cmN8u7
	 RA8VgbdoHlmY0LAsbqhIXNLPiTIFWi66tlV8c8biFMnZjH2ZRaxfDNvoD2oCr1MyA8T03
	 brnB3jwE7hIxm2uD3/72XOyVQ1+76jb2/psKUS2lll+/xWFLIdN7nxv5aKXyH/hdpoAcz
	 BePkLo3CUPzsRTW60ywh++55MfiLaY/MYEfpnllrVj0lRebsrMvYlV6SV8adb8Gu66duM
	 dYys915n+FmhX3OMOzPRdjmTNALt2rN5eVR2i03d9Oo0/eFy+GftMFPCEfsVfz1GdIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQ38l24t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E5C606A31F;
	Tue, 29 Dec 2026 16:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQ38l24t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E77311F000D9;
	Tue, 29 Dec 2026 16:30:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561852;
	bh=7YIagyhy29rbDHat29Rcsp8REy7bWVi3xWnF0OrRE4o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MQ38l24t7BdYODfbN/UklPzlEUT8dCXIRKhtNkXp6u1L0K+YCVFUWaSqdlcKpgc3K
	 qivAWLTJ9od6LN8jtKjvZittHjoK8Ta4+2bPbd9Kc4qH63df/musTi/qWTxN4oTU6X
	 3IkepBUUrYt6MWAi0ZkMkesT7/wiCkuVX8IMc2UrbWM+PcqZ834cWadsK/kdWFzljl
	 EBx4YITL4GZMt6xMgE0168ZgfwOxIpydYVLFtXkfDP/gzpGaaNkvdjFEjo8GWzGDua
	 4+KKBVb01S9BCIMHdkwzn33Z4+qqeRhedHvFjKf4EO8rjtfO4ErhNLT6VPs+zW+RoT
	 VWqY6eiYGEYAw==
Message-ID: <sashiko-outbox-291783@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 16/55] nvmem: qcom-spmi-sdam: Add a function to
 control the PBS trigger
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261229-b4-spmi-pmic-flat-v2-16-93df25316059@oss.qualcomm.com>
References: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
 <20261229-b4-spmi-pmic-flat-v2-16-93df25316059@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 16:30:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvmem: qcom-spmi-sdam: qcom_sdam_set_pbs_trigger() accesses
  nvmem internals
--

commit a5939ab5a6b0671bdca6ebeb48ea995961349b4a
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

nvmem: qcom-spmi-sdam: Add a function to control the PBS trigger

This commit adds qcom_sdam_set_pbs_trigger() to let consumers set or clear
the PBS trigger register of an SDAM module given an NVMEM cell in that
module.

> diff --git a/drivers/nvmem/qcom-spmi-sdam.c b/drivers/nvmem/qcom-spmi-sda=
m.c
> index 43ae17a7ce971..2465344faf540 100644
> --- a/drivers/nvmem/qcom-spmi-sdam.c
> +++ b/drivers/nvmem/qcom-spmi-sdam.c

[ ... ]

> @@ -11,16 +12,21 @@
>  #include <linux/nvmem-provider.h>
>  #include <linux/platform_device.h>
>  #include <linux/regmap.h>
> +#include <linux/soc/qcom/qcom-spmi-sdam.h>
>  #include <linux/spmi.h>
> +#include <linux/srcu.h>
> =20
>  #include <soc/qcom/qcom-spmi-pmic.h>
> =20
> +#include "internals.h"

[ ... ]

> +int qcom_sdam_set_pbs_trigger(struct nvmem_cell *cell, bool enable)
> +{
> +	const struct nvmem_operations *ops;
> +	struct nvmem_device *nvmem;
> +	unsigned int offset, reg;
> +	struct sdam_chip *sdam;
> +	size_t bytes;
> +
> +	nvmem =3D nvmem_cell_device(cell, &offset, &bytes);
> +	if (IS_ERR(nvmem))
> +		return PTR_ERR(nvmem);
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

[Severity: Low]
Should qcom_sdam_set_pbs_trigger() reach into private nvmem_core fields
from internals.h?

qcom-spmi-sdam is the only standalone provider driver in drivers/nvmem/
including internals.h.  Accessing nvmem->srcu, nvmem->ops, and nvmem->priv
directly duplicates the core's SRCU disconnect check and couples this
driver to private struct layouts outside the provider API.

Consider exposing a helper from nvmem_core in
include/linux/nvmem-provider.h instead of including internals.h here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-b4-spmi-pm=
ic-flat-v2-0-93df25316059@oss.qualcomm.com?part=3D16
