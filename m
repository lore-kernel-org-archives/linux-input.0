Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959894;
	b=1DHnONf3M7wucqzqbNoC4S0IpHcAAtO3hT/iJRJ+vGC/lyllLjyEWRsb+4fQ4L+UHnOs
	 x2xFKHdbWatNGde/stHxLtNJlMMyBcW6rrxsfBzsblI9zKP/b8svu9dg+0y3RrEA8gQeQ
	 cKZ4GdvLg/6FcH5fqb4zhROxJIVLJA/HT25nAKcfSkMVswCvNREIYVkysZaYnzlxi47/N
	 +6gisYSzeOkJncO2BSLL8mwCTrOYdcSY3/C36XzGVtTbLJCEtDVKj8j0u7ZNqxXuna7ZE
	 4RBJ98W7ZIKUS1anaxGNwRXV4kcUdmLgsPdoB7HyoH5CALSJK9evcr9vH7hNB9bSGJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959894;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Onz8ySeAOV9nTGOyukQbTRwvKletZu0gOsyThIdgxDM=;
	b=UAnEC79DKicdGdXpgH8bT8KAGx9JpIL84L8PTNPzGPhpDU14f/zcyNp/QI3Si2oIxyux
	 yB3CJHnVEG2Wid0aX7lnA+1vVzxNHR6B6UG6PpN354vmQ/15J7QMNcttdRUslI+tD4C1P
	 gCd+6aICcEHzdH0g21Afe8wU5jeq3DhVFcjgH9qWz75/lJFSEBtmTjNtyC/5bJJWVZ22h
	 s8fNPSTKyE7SVy9GZJz55x1siUwfjoBln/GyzIm9JeCrIgPLoWOpJgkxq58RdOnFXpCRY
	 QyyvRrUcBo3jU/CqL7Np26asXacuMb6A8yPCmrBDEB9+MZDRAY3F5FH9myXNqb9vHow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ctx6lJjh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 477A4606A336
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ctx6lJjh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBEB31F0093B;
	Fri, 11 Dec 2026 03:31:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959894;
	bh=Onz8ySeAOV9nTGOyukQbTRwvKletZu0gOsyThIdgxDM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ctx6lJjhho0N7HUoqd5MWKOyolWc7F8AxYLP5b/LNY3B08SNv8vP+dMFvSyuClCWY
	 x/A9oC2QY7KzHIo6i9MF55lAKjVNdvYp+fhZRq/l+YW+UVSLXrRBgK65zc+AvDYNGj
	 M/gaFLfE1H+BpFV1n9eWlrk2IZjw0dlo7df8BcPq5gqVY/K4kWPLiCfJdRgutuqOJJ
	 HJhgoxwLgSFOt/orarrk1ajqU/7+JPn17mMygFu6qRIKBI+YRZ6uGQTZ/lmLiQQmJL
	 0LIr/PeNV0GP9hOIvo0pHHsQe/nar0ENUFyVaVJ3+agUgUaNCpzngdIVPxGhxr4h7I
	 y5oWBlGbUsstA==
Message-ID: <sashiko-outbox-262518@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 37/44] HID: pidff: Refactor upload_effect
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tYXN6IFBha3XFgmE=?= <tomasz.pakula.oficjalny@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211025917.2662277-38-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
 <20261211025917.2662277-38-tomasz.pakula.oficjalny@gmail.com>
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
Date: Fri, 11 Dec 2026 03:31:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] HID: pidff: u8 pidff->max_effects truncates range before
  clamp
- [Low] HID: pidff: pidff_change_effect_cnt() decrements on overflow
--

commit 7390d351267f9fd9c86815ce877f0640e193e5cc
Author: Tomasz Paku=C5=82a <tomasz.pakula.oficjalny@gmail.com>

HID: pidff: Refactor upload_effect

This commit refactors pidff_upload_effect() to use the effect count and
usage helpers and adds local pointers for the effect and block_load index.

> diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidf=
f.c
> index b611e1be23ddd..980b124c8f4bd 100644
> --- a/drivers/hid/usbhid/hid-pidff.c
> +++ b/drivers/hid/usbhid/hid-pidff.c

[ ... ]

> @@ -1131,18 +1133,13 @@ static int pidff_upload_effect(struct input_dev *=
dev, struct ff_effect *new,
>  		if (error)
>  			return error;
> =20
> -		pidff->effect_count++;
> -		hid_dbg(pidff->hid, "current effect count: %d", pidff->effect_count);
> -		pidff->effect[new->id].loop_count =3D 0;
> -		pidff->effect[new->id].pid_id =3D
> -			pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0];
> +		pidff_inc_effect_cnt(pidff);

[Severity: Low]
Can pidff_inc_effect_cnt() decrement pidff->effect_count instead of failing
when the count has already reached pidff->max_effects?

In pidff_change_effect_cnt(), introduced by commit "HID: pidff: Add effect
count helpers", the else-if branch omits a !increase check:

drivers/hid/usbhid/hid-pidff.c:pidff_change_effect_cnt() {
	if (increase && pidff_get_effect_cnt(pidff) < pidff->max_effects)
		pidff->effect_count++;

	else if (pidff_get_effect_cnt(pidff))
		pidff->effect_count--;

	else {
		hid_dbg(pidff->hid, "can't adjust effect_count!\n");
		return false;
	}
	...
}

Because input_ff_create() rejects max_effects =3D=3D 0, any increment attem=
pt at
effect_count >=3D max_effects has a non-zero count and falls into the
decrement branch, returning true while corrupting effect_count downward.

pidff_upload_effect() also ignores the boolean return value of
pidff_inc_effect_cnt().  Checking !increase in the else-if branch would
prevent the inverted behavior.

[Severity: Medium]
Does u8 pidff->max_effects truncate the HID descriptor's effect block index
range before clamping it to PID_EFFECTS_MAX?

In hid_pidff_init_with_quirks(), introduced by commit "HID: pidff: Keep
track of device's max effects", the signed range is stored directly into u8
pidff->max_effects before calling umin():

drivers/hid/usbhid/hid-pidff.c:hid_pidff_init_with_quirks() {
	...
	pidff->max_effects =3D
	    pidff->block_load[PID_EFFECT_BLOCK_INDEX].field->logical_maximum -
	    pidff->block_load[PID_EFFECT_BLOCK_INDEX].field->logical_minimum +
	    1;

	pidff->max_effects =3D umin(pidff->max_effects, PID_EFFECTS_MAX);
	...
}

For a device whose PID_EFFECT_BLOCK_INDEX field is a standard 8-bit 0..255
range (256 effects), the assignment truncates 256 to 0, causing
input_ff_create() to fail with -EINVAL and breaking probe; a range like 257
wraps to 1 instead of clamping to PID_EFFECTS_MAX (64).

Conversely, a malformed descriptor with logical_maximum < logical_minimum
wraps to a positive u8 instead of being rejected.  Computing the range in a
wider signed type and clamping it before storing into pidff->max_effects
would avoid the truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211025917.2662=
277-1-tomasz.pakula.oficjalny@gmail.com?part=3D37
