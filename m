Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547067;
	b=thgdFo1vJWbKanPS6Slr94f+/dfCxwRggHPVLdmTsf+AYc0vtVGC5o+1pGIes5Ov3t2J
	 tD+O/m8h8CyGMcdcohdFhrRq5RxMbOisqN1jrl6YRGOPrXC3SWOxgF8D5qvYx/PEa+tXv
	 pYOW0hzPFOIEkQUq03jT7oWlmIMcSFcHMbMXyVEntjrBYGnhmlGQLXKfC5nZroQYfzeGk
	 p3jl0qL0TDaSHhmDEhCRKmvUk2AwPY/d60y5w1sxodfFmonEltK/9oo3fiy/f7OoNkdyo
	 O1KxbmJD6VkX3Cou+DGf8W5F4bdaw3JxSRIHwxzCJ6F3fck8RG/DTezoSa41kCAh30w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547067;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1LGQsPxAi/O6qxeJ4gDRSbnJxs5n7+eocHtshkkOI8c=;
	b=e7cZ8B4tZKV1G5AisSMT14MNbtgh6pgkD9mCpBTZAvsZlNWxq3VbtCPBCAci1bSoPS0M
	 qBhduZqJjWOVZbkES4D92aLMQcTuVu0F28/ATN7IbYR2c1cUAmGixZMrwwhAlH1jasFtj
	 1jag/bXS9WoIgUxzmheDkHPpWHDXIVYSYA86qloZNFt8t+TyT7vdMTTtH4CpdKHsferbE
	 WZq3d53QvaGsDcF1b/sTNu1IGJ9lrOVGBug48cpFKyFMyY8ltuFOJS0wOijJxLgH59cZi
	 kjKWbDTVE3F3MOfGCbj070tldCWrellmiEwh+4XAvpicrTMQV5iD27LoFgiC+qoytmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APiF+qX6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D2A7606A31D
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 22:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APiF+qX6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0C591F000D9;
	Thu, 17 Dec 2026 22:37:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797547066;
	bh=1LGQsPxAi/O6qxeJ4gDRSbnJxs5n7+eocHtshkkOI8c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=APiF+qX6RN9N8vCgYfD69V7ni1glSN7NP1FvfG6ZT3t+L5/Q+MurcTKjrpLoBcYgt
	 boHS0aSc7jEcEvNDxVCYjSxCIPSmyjVFwiSzDmx9wdTthoeSCApOEIKsCK4EXWE3j8
	 Vym+mb52amVEkznKdVWfngSbxPuDm3jh3xteZkB5LpYfg5FNXBdC28sVIYlyU7GVh1
	 UmguJJB9m55PYOBnuwypQklIdKWCCah38Bur+dl6W29xIPWLPhUg+CDYC/NI1BfiX0
	 uvjjcyQc4sTZAjqPyywxC1QOxDzSMZ1TXCAoOGigX/LcLn1ORXZSj9MxIRWORJJf07
	 eU9cblhZPgMzQ==
Message-ID: <sashiko-outbox-276328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: core: fix divide error in
 hid_calculate_multiplier()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiri Kosina" <jikos@kernel.org>, linux-input@vger.kernel.org
Cc: dmitry.torokhov@gmail.com
In-Reply-To: <153s6850-0r15-7oo8-1r6n-nppsnsr25592@xreary.bet>
References: <153s6850-0r15-7oo8-1r6n-nppsnsr25592@xreary.bet>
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
Date: Thu, 17 Dec 2026 22:37:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hid: signed 64-bit integer overflow remains in
  hid_calculate_multiplier()
--

commit 4d367690a0ea7fcd6b49a9b92b9afac803c6e11f
Author: Jiri Kosina <jikos@kernel.org>

HID: core: fix divide error in hid_calculate_multiplier()

This commit widens the variables in hid_calculate_multiplier() from __s32 to
s64 and switches the division to div64_s64() to avoid a 32-bit signed
division overflow on malformed report descriptors.

> diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
> index 32b3c11a7ce60..50953973207b4 100644
> --- a/drivers/hid/hid-core.c
> +++ b/drivers/hid/hid-core.c

[ ... ]

> @@ -1090,12 +1091,12 @@ EXPORT_SYMBOL_GPL(hid_validate_values);
>  static int hid_calculate_multiplier(struct hid_device *hid,
>  				     struct hid_field *multiplier)
>  {
> -	int m;
> -	__s32 v =3D *multiplier->value;
> -	__s32 lmin =3D multiplier->logical_minimum;
> -	__s32 lmax =3D multiplier->logical_maximum;
> -	__s32 pmin =3D multiplier->physical_minimum;
> -	__s32 pmax =3D multiplier->physical_maximum;
> +	s64 m;
> +	s64 v =3D *multiplier->value;
> +	s64 lmin =3D multiplier->logical_minimum;
> +	s64 lmax =3D multiplier->logical_maximum;
> +	s64 pmin =3D multiplier->physical_minimum;
> +	s64 pmax =3D multiplier->physical_maximum;

[ ... ]

> -	m =3D ((v - lmin)/(lmax - lmin) * (pmax - pmin) + pmin);
> +	m =3D div64_s64(v - lmin, lmax - lmin) * (pmax - pmin) + pmin;

[Severity: Low]
Can this expression still overflow s64 in both the multiplication and the
final addition?

hid_add_field() accepts lmin =3D S32_MIN with lmax =3D S32_MIN + 1 and does=
 not
bound physical_minimum or physical_maximum, while hid_input_var_field()
stores device-reported values into field->value without clamping them to
[logical_minimum, logical_maximum].

With lmin =3D S32_MIN, lmax =3D S32_MIN + 1, pmin =3D S32_MIN, pmax =3D S32=
_MAX, and
a device-reported v =3D S32_MAX, both div64_s64(v - lmin, lmax - lmin) and
(pmax - pmin) equal 2^32 - 1, so their product exceeds S64_MAX.  The + pmin
addition can also overflow s64 when the product is near S64_MAX.

Under CONFIG_UBSAN_SIGNED_WRAP this triggers a signed-integer-overflow splat
(or panic with CONFIG_UBSAN_TRAP), and otherwise hid_warn() logs a wrapped
value before clamping m to 1.  Using check_mul_overflow() and
check_add_overflow() to fall back to m =3D 1 would avoid signed overflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/153s6850-0r15-7oo8-=
1r6n-nppsnsr25592@xreary.bet?part=3D1
