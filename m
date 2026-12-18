Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603693;
	b=cfy1wyDkYkE/mWz7CzgTjLtVbfFzWhjejN5FAFAZSAMNmEvFNK9FF2GMAhrSVdZSptkM
	 NDmemJXoySNV8tphtQlgeh5sHBVq9Itd3qPc0sL0cWTTLwG6Ty+unDkMAqSGEwnhEiJiw
	 j8Fhh9RzkHre81WIhPR9btMBqrCjwwQuW1SiS1aqk35uEeGnuq+4q49+qqxY44Rw9PeWi
	 WztKTc8f1hmQ0ve8AgOeqOji9Qw8wZiBdppMUB9xGa5IsEKYuguSI5d+GNaY/ZOBn9Gtm
	 qWG/Dv2lkjDEF8bqIkUL871IvS1fq9M9cU9D9xhjt6eN/luD3HC7P0INUHxHJtf8GmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603693;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AngvRqgR6Somoobd/QJB1+Ni8yL1XSIXUBjR3oh48P0=;
	b=fmB+dTuIRcf7E/lPrunEqD8v62WLhRgK40Dx/d/7M/qmRuYLw3ANnfHMGgrjuraSyzK3
	 T/JyDBCALnc+DtWE4K70yVGCwSz+9ejiCnNuQ0YUDGoJbbJ+by/IonqIPSck3EJ3Ro3w6
	 OoQxnLSZf1Xffs+ATCR+mC3L9DlJCs1ZNDy9myhHirAI9oYxONrG9C1rXwf46S1l7ual3
	 GRHDUq393Sq1CjD1/5oYAdpCLtMwa5eUpijHMQPBJH12/ULIGtJguAfEHXz3IK8/kcZx0
	 +dAD6dUrVLjnT0iXPS3GIRKkF0UYCwFKhGQPljNx/6mN2b2nWzgl/x40QHCkOAGyaQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVaYIpux;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCC8606A336
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 14:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVaYIpux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36AA21F000DD;
	Fri, 18 Dec 2026 14:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797603693;
	bh=AngvRqgR6Somoobd/QJB1+Ni8yL1XSIXUBjR3oh48P0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IVaYIpux3Uve0Z/11yGxFSMGMUwAmtvb9j/bHHmEzdVWQ1XGcJvOPAZyvd5XaM6MU
	 Trge2Vh9M66Gsfm0mvK5R9xvgyRiFqG93rZv026y8tF2zLNnTZKbok8H7igMUp5HLn
	 DJTa+KHnoCfJh+Va4GEEg8x3CA6NZyWm1UxpIo1ynrK3VWsgFfVgARHKyPRXWzR8UN
	 hPmJNmyA0nvvYIAug11YXdzPZOx75+fiAypHdDCeE01LKvhh9Ot6CCjd9PrnYOFTLV
	 4sAyAJviBoL2mBcbm+ZeBePRjqil9TfF3lctDvvauQMo6yfryCZZMsf9jHm0ADrgu/
	 LP8DDcGNAbeHg==
Message-ID: <sashiko-outbox-277899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 03/20] HID: asus: map vendor hotkeys through a macro
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261218141159.123734-4-denis.benato@linux.dev>
References: <20261218141159.123734-1-denis.benato@linux.dev>
 <20261218141159.123734-4-denis.benato@linux.dev>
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
Date: Fri, 18 Dec 2026 14:21:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: asus: ASUS_MAP_KEY() hides switch control flow and implicit
  locals
--

commit d476d6ec68a6bf7127ca51ea11b425f35c158814
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: map vendor hotkeys through a macro

This commit introduces the ASUS_MAP_KEY() macro and converts the
HID_UP_ASUSVENDOR and HID_UP_MSVENDOR switch statements in
asus_input_mapping() to use it.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index ebe67ad4c185a..9d47b2aca5d65 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c
> @@ -1433,6 +1433,16 @@ static int asus_input_configured(struct hid_device=
 *hdev, struct hid_input *hi)
> =20
>  #define asus_map_key_clear(c)	hid_map_usage_clear(hi, usage, bit, \
>  						    max, EV_KEY, (c))
> +
> +/*
> + * Generate one switch arm per key. This keeps every case on its own lin=
e,
> + * which is what checkpatch.pl requires (no trailing statements) and what
> + * modern kernel style expects; a new key is a single ASUS_MAP_KEY() ent=
ry.
> + */
> +#define ASUS_MAP_KEY(usage_id, key) \
> +	case usage_id: \
> +		asus_map_key_clear(key); \
> +		break

[Severity: Low]
Does ASUS_MAP_KEY() go against kernel coding style rather than conforming
to it?

Documentation/process/coding-style.rst advises against macros that affect
control flow or depend on magic local variable names.  ASUS_MAP_KEY() hides
case/break control flow and, via asus_map_key_clear(), implicitly captures
hi, usage, bit, and max from asus_input_mapping().

A small lookup helper returning the keycode with single-line "case ...:
return ...;" arms (which checkpatch.pl permits) followed by a direct
hid_map_usage_clear() call would keep control flow explicit and eliminate
both macros.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218141159.1237=
34-1-denis.benato@linux.dev?part=3D3
