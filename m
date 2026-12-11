Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959403;
	b=vZAztAHAKFBUVsjMpCXtkf5NT9j0+nziolz/20L4Y+KPvhJYCrPGh2kI8fh0NVL0qHVp
	 6SDt8MbXlpuff6cKWVlWRO5wGQtIy09yl+RHMKJYRlqJ1L7tIbxxOUtkz6y/tMuhCDWeN
	 up8f9b4xJ58YxzeXivhbEvKslIqHBtw/GfDPW/hlWtl8FaCcp2e2lhKHdyrNMSq4H0Z+o
	 Xw3glJAp3H/zneisaBcsM+yu+OHSYOJBz+NaX4dCU/A1CtIsXpuqOHCa8AiEv/QOGdk2K
	 ib1vZyR0jzkQwmsm/gEB3BWOjqDwmn8oPljtFPC/V/9dscSLyxOp3Wq5NvHoiKeBLgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959403;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+NRu79JfFSIQGvcxRCEi/0uzk9qKbN1KYAZn7IlMxTI=;
	b=aB6bQGIuynjoP9DVHRGadF2wH2FTsiwS7MhIIsAVTThDmgMWmavYN1obcZb6Fn/KRztd
	 FimUz6YPFLJBdBFWTKuJTSX4f/Uhlyx2/xnnWL3aBZRtm2/2RoadBww/bSbAwTIE4do+b
	 iGshWvIPnmyKjQXzK5xGeBaIuA14FpZu0TTTnuhwYyP5Hm+OlxKjEF5VIPnUyjUJoACxc
	 5eY6cjyuaK6NLUar8/nePrykKjOFNFegD5wWFJvYfIMAG3BRSMffVzOa9MbZrwa9TjWpj
	 IU1u6UIwDiss4xYoFQjZmKg3M4/8hRcMm2+VcU1D+qTs2L4deJQnLqQutyPIZQULxgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iiEKELSZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BAF5606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iiEKELSZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3B981F0092B;
	Fri, 11 Dec 2026 03:23:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959403;
	bh=+NRu79JfFSIQGvcxRCEi/0uzk9qKbN1KYAZn7IlMxTI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iiEKELSZ4j7fXI+jZzbLP4iytCjeuYItTE7/oOL81jEiwF9qtnzkPa6lwldZoAwVo
	 fz/S0F8hwmNI1qqbzC2syv2l9MbZC1yNqQSPKF7PFF9sB+gC1Yl87mz9BMYM9CTsNp
	 FFKTBB0r3Nm90Ud8itEJjdObTMpFw4FySGs96TejFyDtuDrE0z/R350Ibef0cLtc98
	 sy6kzE9y67zuE5QFOVMyBN7JMkqezTCKgxZI6LvFQZLA/9RbagF8K399Ym616JaiH+
	 T0JcsatKLhed5nUL7GEMEzK5ZZZMkk+lLNTXTx1dFdEdY3wQynHAbMSay+q+ElG/Wi
	 IvV5k9hvxviPA==
Message-ID: <sashiko-outbox-262478@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 28/44] HID: pidff: Refactor set_condition_report
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tYXN6IFBha3XFgmE=?= <tomasz.pakula.oficjalny@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211025917.2662277-29-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
 <20261211025917.2662277-29-tomasz.pakula.oficjalny@gmail.com>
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
Date: Fri, 11 Dec 2026 03:23:22 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] HID: pidff: PID_PARAM_BLOCK_OFFSET scaled via
  pidff_set_signed()
- [High] HID: pidff: PID_DEADBAND drops scaling via raw pidff_set()
- [Low] HID: pidff: undisclosed PID_NEG_SATURATION change vs commit
  message
--

commit 769850bcbc6ee9b193ce865cb920006f7358ee1f
Author: Tomasz Paku=C5=82a <tomasz.pakula.oficjalny@gmail.com>

HID: pidff: Refactor set_condition_report

This commit refactors pidff_set_condition_report() to use the pidff_usage
and quirk helpers, and reorders the comparisons in
pidff_needs_set_condition().

> diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidf=
f.c
> index a508e26a601a4..84c1f7f53471d 100644
> --- a/drivers/hid/usbhid/hid-pidff.c
> +++ b/drivers/hid/usbhid/hid-pidff.c
> @@ -791,43 +791,30 @@ static bool pidff_needs_set_periodic(struct ff_effe=
ct *effect,
>  static void pidff_set_condition_report(struct pidff_device *pidff,
>  				       struct ff_effect *effect)
>  {
> -	int i, max_axis;
> -
>  	/* Devices missing Parameter Block Offset can only have one axis */
> -	max_axis =3D pidff->quirks & HID_PIDFF_QUIRK_MISSING_PBO ? 1 : 2;
> +	int max_axis =3D PIDFF_QUIRK(MISSING_PBO) ? 1 : 2;
> +	struct pidff_usage *sc =3D pidff->set_condition;
> =20
> -	pidff->set_condition[PID_EFFECT_BLOCK_INDEX].value[0] =3D
> -		pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0];
> +	pidff_copy_effect_block_index(pidff, sc);
> +
> +	for (int i =3D 0; i < max_axis; i++) {
> +		struct ff_condition_effect *c =3D &effect->u.condition[i];
> =20
> -	for (i =3D 0; i < max_axis; i++) {
> -		/* Omit Parameter Block Offset if missing */
> -		if (!(pidff->quirks & HID_PIDFF_QUIRK_MISSING_PBO))
> -			pidff->set_condition[PID_PARAM_BLOCK_OFFSET].value[0] =3D i;
> -
> -		pidff_set_signed(&pidff->set_condition[PID_CP_OFFSET],
> -				 effect->u.condition[i].center);
> -		pidff_set_signed(&pidff->set_condition[PID_POS_COEFFICIENT],
> -				 effect->u.condition[i].right_coeff);
> -		pidff_set_scaled(&pidff->set_condition[PID_POS_SATURATION],
> -			  effect->u.condition[i].right_saturation);
> -
> -		/* Omit Negative Coefficient if missing */
> -		if (!(pidff->quirks & HID_PIDFF_QUIRK_MISSING_NEG_COEFFICIENT))
> -			pidff_set_signed(&pidff->set_condition[PID_NEG_COEFFICIENT],
> -					effect->u.condition[i].left_coeff);
> -
> -		/* Omit Negative Saturation if missing */
> -		if (!(pidff->quirks & HID_PIDFF_QUIRK_MISSING_NEG_SATURATION))
> -			pidff_set(&pidff->set_condition[PID_NEG_SATURATION],
> -				  effect->u.condition[i].left_saturation);
> -
> -		/* Omit Deadband field if missing */
> -		if (!(pidff->quirks & HID_PIDFF_QUIRK_MISSING_DEADBAND))
> -			pidff_set_scaled(&pidff->set_condition[PID_DEADBAND],
> -				effect->u.condition[i].deadband);
> -
> -		hid_hw_request(pidff->hid, pidff->reports[PID_SET_CONDITION],
> -			       HID_REQ_SET_REPORT);
> +		PIDFF_SET_IF_EXISTS(PBO, pidff_set_signed,
> +				    &sc[PID_PARAM_BLOCK_OFFSET], i);

[Severity: High]
Should PID_PARAM_BLOCK_OFFSET use pidff_set instead of pidff_set_signed?

pidff_set_signed() rescales positive inputs against S16_MAX (32767), so
axis index i =3D 1 is truncated to 0 for any Parameter Block Offset field
with a logical span under 32767.  On multi-axis devices without
HID_PIDFF_QUIRK_MISSING_PBO, axis 1 then overwrites axis 0.

> +
> +		pidff_set_signed(&sc[PID_CP_OFFSET], c->center);
> +		pidff_set_signed(&sc[PID_POS_COEFFICIENT], c->right_coeff);
> +		pidff_set_scaled(&sc[PID_POS_SATURATION], c->right_saturation);
> +
> +		PIDFF_SET_IF_EXISTS(NEG_COEFFICIENT, pidff_set_signed,
> +				    &sc[PID_NEG_COEFFICIENT], c->left_coeff);
> +		PIDFF_SET_IF_EXISTS(NEG_SATURATION, pidff_set_scaled,
> +				    &sc[PID_NEG_SATURATION], c->left_saturation);

[Severity: Low]
This changes PID_NEG_SATURATION from pidff_set() to pidff_set_scaled(),
contradicting the "No functional changes" claim in the commit message.

Commit "HID: pidff: Add/update pidff_usage helpers" repurposed pidff_set()
for unscaled writes without updating this call site, leaving intermediate
commits broken for negative saturation scaling.  Should this conversion be
folded into that earlier commit to keep the series bisectable?

> +		PIDFF_SET_IF_EXISTS(DEADBAND, pidff_set,
> +				    &sc[PID_DEADBAND], c->deadband);

[Severity: High]
Can switching PID_DEADBAND from pidff_set_scaled() to pidff_set() send
unscaled values to the device?

c->deadband is a u16 in 0..65535, while pidff_set() writes it directly
without rescaling.  On devices with a narrower Dead Band range, this sends
out-of-range values, and for fields under 16 bits it triggers unratelimited
hid_warn() logs and truncation in implement() in drivers/hid/hid-core.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211025917.2662=
277-1-tomasz.pakula.oficjalny@gmail.com?part=3D28
