Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959223;
	b=q7Y1ShUIeZbPnqEWAaR+83C4BBrjoWNS2lFwv/4TkSaBXqVlr8uTVSQVNlzAmKmLbiZf
	 w/xU+Y/LZneGXDo2fCD/vUdg2OKSF1DhwuLx+UmGNa+xm94lpd4vv2jodDLFbG03xOnMT
	 m/0gyG9QD14MQPzcuu8xDL2hgzFDEYozAeo+sSX/Z6/nVrKlLFI+DPPfoi5T4YrVdA1Id
	 PboSW08HqkjbRt8aF7SL1ufEpEJru4n0rSZpm55bV5ou8Wcxh0TXZ5795sPdziPDmW7aW
	 K93qkViXVrIW4EkTrLdGG9mC/vay++CHTM7CjJUMxori1ypyH9h8cWXxZMHiGOdHwBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qYU38LaZkQSRdKPJdcl4fXp8X0XeOex9+V6KG173FQo=;
	b=f34+NjqqKXDZRYBdq9rftRdZzZRmU/hbL6AHIC1F/BlX1Qs69NgyUD54gt+jZDCXoZ1D
	 kD952Kt1RMvCLs6RxAvSL+W9Z6ZkxBg4e0wTKoKkIR+vCj5adtFq1oHWBsnYCUMU9aMVG
	 Y1hNrlfrM/x1n7SKoc8GNR89pWFXHbeSgdW5rYaf6Z9CFretf2zfLccXBtyPou6sraSfU
	 ZIwx7d4y+oSrJGcIi/hhrZ919f4LIvbcH0BJ/fiK0wzP+T+lVSh50qLfmuBkHQC4EQQ8B
	 heW0uBn/qhJt1NKVCQF7kok8iSXvL62QuaeYRjzYi5nwXFnaFqTG+OD6JC1UMXDDgvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gh4x6x26;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56569606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gh4x6x26
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18C1E1F0092B;
	Fri, 11 Dec 2026 03:20:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959223;
	bh=qYU38LaZkQSRdKPJdcl4fXp8X0XeOex9+V6KG173FQo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gh4x6x26n2ijWg2/XhVTN0cS4wBrBRJWjihHnCDuT2E91hBqZvQYg5UckDvzMu+lp
	 7POtmfhGohhsU7EBd7Ii/bLN1yeJeqVuh9ueBQtRVlQXhvDi7J2G8GebQ5zOK8qNpS
	 nUlkgXV34mS+9HmlXyl7U+q8G5+hCEmOhzd3JZaToPWhesUVR60xvI76Zt+QR4bohv
	 yWRMDEnNXkKJ7h6YIsC7zGMVAdrjMZBNqNzw187bnaMKk5+j3OfnIik459WEyngWpF
	 U5SCRvB9TUU0ya7eBT55j/pyjRJghjTXrUlaqShys//f7+2Wuh8D3NSXXETtdrgk4e
	 l0L3XJmFq/krg==
Message-ID: <sashiko-outbox-262467@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 15/44] HID: pidff: Add/update pidff_usage helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tYXN6IFBha3XFgmE=?= <tomasz.pakula.oficjalny@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211025917.2662277-16-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
 <20261211025917.2662277-16-tomasz.pakula.oficjalny@gmail.com>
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
Date: Fri, 11 Dec 2026 03:20:22 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] HID: pidff: incompatible pointer type in
  pidff_set_effect_type()
- [Medium] HID: pidff: missed pidff_set_scaled() conversion for
  PID_NEG_SATURATION
- [Medium] HID: pidff: unused static helpers break CONFIG_WERROR=3Dy build
  and bisect
- [Low] HID: pidff: usage helpers dereference field/value outside
  pidff_check_err()
--

commit 14a5118aaa65d7a754800aea987a3ccbb480ef5a
Author: Tomasz Paku=C5=82a <tomasz.pakula.oficjalny@gmail.com>

HID: pidff: Add/update pidff_usage helpers

This commit adds helper functions for checking, reading, copying, and writi=
ng
pidff_usage values, repurposes pidff_set() for raw assignments while moving
scaled writes to pidff_set_scaled(), and updates existing callers.

> diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidf=
f.c
> index a642744cc3e62..f5a83d492a2d5 100644
> --- a/drivers/hid/usbhid/hid-pidff.c
> +++ b/drivers/hid/usbhid/hid-pidff.c

[ ... ]

> @@ -372,46 +374,169 @@ static u32 pidff_rescale_time(u16 time, struct hid=
_field *field)

[ ... ]

> +static void pidff_set_arr(struct pidff_usage *usage, uint index, s32 val=
ue)
> +{
> +	if (pidff_check_err(usage))
> +		usage->value[index] =3D value;
> +}
> +
> +static void pidff_set(struct pidff_usage *usage, s32 value)
> +{
> +	pidff_set_arr(usage, 0, value);
> +}
> +
> +static void pidff_copy(struct pidff_usage *source, struct pidff_usage *t=
arget)
> +{
> +	pidff_set(target, pidff_get(source));
> +}
> +
> +static void pidff_set_clamped(struct pidff_usage *usage, s32 value)
> +{
> +	pidff_set(usage, pidff_clamp(value, usage->field));
> +}

[ ... ]

> +static void pidff_set_scaled_to(struct pidff_usage *usage, u16 value, u1=
6 max)
> +{
> +	pidff_set(usage, pidff_rescale(value, max, usage->field));
> +	pr_debug("scaled from %d to %d\n", value, pidff_get(usage));
> +}

[Severity: Low]
Do these helpers dereference usage->field and usage->value before
pidff_check_err() can validate them?

pidff_set_clamped(), pidff_set_valid(), pidff_set_max(),
pidff_set_scaled_to(), pidff_set_signed(), pidff_set_time(), and
pidff_set_duration() all dereference usage->field before calling pidff_set(=
).
In addition, pidff_set_scaled_to() calls pidff_get(usage) in pr_debug() even
if pidff_set() rejected a NULL usage->value, and pidff_copy() calls
pidff_get(source) without checking source.

Although no current caller passes a NULL field or value, dereferencing
usage->field before pidff_check_err() defeats the NULL-safety goal described
in the commit message and lets the compiler optimize away the field check
when inlined.  Checking pidff_check_err() at the start of each helper would
avoid this.

[ ... ]

> +static void pidff_set_effect_type(struct pidff_device *pidff,
> +				  struct ff_effect *effect, u8 fallback)
> +{
> +	int type =3D pidff->type_id[fallback];
> +
> +	if (effect)
> +		type =3D pidff_get_effect_type_id(pidff, effect);
> +
> +	pidff_set(&pidff->set_effect_type, type);
> +}

[Severity: High]
Does this fail to compile with -Werror=3Dincompatible-pointer-types?

In struct pidff_device, set_effect_type is still a struct hid_field *, so
&pidff->set_effect_type has type struct hid_field ** while pidff_set()
expects struct pidff_usage *.  This breaks compilation and git bisect until
commit "HID: pidff: Move special fields to pidff_usage" converts
set_effect_type to struct pidff_usage.

> +/* Copies EFFECT_BLOCK_INDEX from pidfff->block_load to target */
> +static void pidff_copy_effect_block_index(struct pidff_device *pidff,
> +					  struct pidff_usage *target)
> +{
> +	pidff_copy(&pidff->block_load[PID_EFFECT_BLOCK_INDEX],
> +		   &target[PID_EFFECT_BLOCK_INDEX]);
> +}

[Severity: Medium]
Will adding these static helpers without callers break CONFIG_WERROR=3Dy bu=
ilds
and git bisect?

pidff_get_safe(), pidff_set_clamped(), pidff_set_valid(), pidff_set_max(),
pidff_set_effect_type(), and pidff_copy_effect_block_index() (leaving
pidff_copy() transitively unused) have no callers in this commit.

This triggers -Wunused-function errors under CONFIG_WERROR=3Dy or W=3De unt=
il
later commits in the series add their callers.  Introducing each helper in
the commit that first uses it would keep intermediate commits building
cleanly.

[ ... ]

> @@ -633,7 +758,7 @@ static void pidff_set_condition_report(struct pidff_d=
evice *pidff,
>  				 effect->u.condition[i].center);
>  		pidff_set_signed(&pidff->set_condition[PID_POS_COEFFICIENT],
>  				 effect->u.condition[i].right_coeff);
> -		pidff_set(&pidff->set_condition[PID_POS_SATURATION],
> +		pidff_set_scaled(&pidff->set_condition[PID_POS_SATURATION],
>  			  effect->u.condition[i].right_saturation);
> =20
>  		/* Omit Negative Coefficient if missing */

[Severity: Medium]
Was PID_NEG_SATURATION just below this hunk missed during the conversion fr=
om
pidff_set() to pidff_set_scaled()?

drivers/hid/usbhid/hid-pidff.c:pidff_set_condition_report() {
    ...
		/* Omit Negative Saturation if missing */
		if (!(pidff->quirks & HID_PIDFF_QUIRK_MISSING_NEG_SATURATION))
			pidff_set(&pidff->set_condition[PID_NEG_SATURATION],
				  effect->u.condition[i].left_saturation);
    ...
}

Because pidff_set() now writes raw values without rescaling, condition
effects send unscaled left_saturation values (0..65535) instead of scaling
them to the HID field logical range.  This regression is fixed later in the
series by commit "HID: pidff: Refactor set_condition_report".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211025917.2662=
277-1-tomasz.pakula.oficjalny@gmail.com?part=3D15
