Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961109;
	b=YU2ZCbVugrZZEfY/DhuwOpjm/Sgz0PVHbKH09KK4YPZqo82Dmba32nBbWTC5XOd567ZR
	 XnV8A8gfj1GI+aIATCILapy2obdOBDUxa++b1mN86VkfedQ3mmThPKKMKqEQ8hJbU0HlC
	 sIdyjd0sGeUup6GXOGXQ+8c8/aHqrdkRTKCvomSWNQbNKnIWTEF/mWcPY5N28qmXy7McR
	 zyVp7xST9vzuyEkNpxzHxcXROOeoJl2pKhDfqd399h6s9MoRQO/J8XbPU5lPJyPJxwmgG
	 sumYPSi+WMathNhKikAH8Hz/6GQUITpq4FX/cwhVuUzuFim9w+qigc/H+6NsYHXwMWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961109;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7KsthPoRvabzDqoCDxfb1GylA/nc15U8s+lzwv5e3cY=;
	b=2DIJ+LU8ZA0IBuE4/KfbggXgcwvXgJc7cpKSU3MAWi3rLkbT1/I2+x+53QH6UPWowTKM
	 bn87m24rCHBZJRfJ1kv4Mz68kOPibNe8tzx1CS+iC7y9MRsQ4qaCeJm3hbgOByEHMH8gR
	 a/kMxaCGH4VBHsk7Btxq+NIFTzimMQfb36lZrCkRLF1IUvHyZo4egWjgKCxrrVmCZM5O7
	 QP3sQW7g6ifDYCbx5p40dgDdzHCgFL8sfYhUzMPwRHAMM2uTnZidI4MxTglnGImoWcck2
	 CKVODKvdGa+ChNG9xBuXGwUmjnXjnh0G7HgO5+xqrvgYrynvdYiJcaKct8k2TSQAz0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J2bNa5/l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB08606A31A;
	Tue, 22 Dec 2026 17:38:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J2bNa5/l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED83A1F000DA;
	Tue, 22 Dec 2026 17:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797961109;
	bh=7KsthPoRvabzDqoCDxfb1GylA/nc15U8s+lzwv5e3cY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=J2bNa5/lGY6qHrM5+mrneiVcJOOba6lvw02pPwRmcG7/YMqtwPbdC4be5EwDfsVUO
	 EoaM9iew7BLbpSUY5R6K6UYzeEkfQTmdTaCGNalP/6bkRdFbQfn5doNumLNgvZHKyG
	 SKaIAVhEhvq/NyKAc0c62yu1jUhyiCjeHFeBlEDmrjLYBtB63lnNzTgHenMSG9MBhs
	 7/Y+Gs0y21ZdbCjA/+tDJr/L2WdTrU8Pp1HEqali+bQQKFnZqSjWt7JqL7C24k2nDj
	 AkbcOBb1yIRl9rcPqyhWw8VEyslII3yeCeEOgYouNVyBCWdSVxukMDKyqNDBX5jSFD
	 xp1YWlhGXUYKg==
Date: Tue, 22 Dec 2026 17:38:20 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Ignacio Gallegos =?UTF-8?B?U8OhbmNoZXo=?= <igallaecus@gmail.com>
Cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Jiri Kosina
 <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] iio: hid-sensors: Apply the unit exponent to the
 report interval
Message-ID: <20261222173820.31f6c0cb@jic23-hlaptop>
In-Reply-To: <20261222094123.30757-3-igallaecus@gmail.com>
References: <20261222094123.30757-1-igallaecus@gmail.com>
	<20261222094123.30757-3-igallaecus@gmail.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tue, 22 Dec 2026 10:41:22 +0100
Ignacio Gallegos S=C3=A1nchez <igallaecus@gmail.com> wrote:

> HID sensors can declare the report interval in seconds with a Unit
> Exponent. HUTRR39b describes milliseconds that way, as seconds with an
> exponent of -3. The code that handles seconds ignores the exponent, so it
> would take an interval of 200 ms as 200 seconds.
>=20
> This doesn't happen today because HID_USAGE_SENSOR_UNITS_SECOND has the
> wrong value and never matches such a descriptor. Reading the sampling
> frequency fails instead, and writing it sets the interval to 0. Handle the
> exponent before fixing the constant.
>=20
> The interval and the frequency are the inverse of each other, so use the
> same calculation to read and write the sampling frequency. This replaces
> simple_div(), which only kept one digit of the fraction. For example, an
> interval of 300 ms is now 3.333333 Hz instead of 3.3 Hz.
>=20
> When limiting the interval on power on, set it through the sampling
> frequency, so that the exponent is taken into account there too.
>=20
> An interval of 0 selects the default of the sensor. Until now it was also
> written when the unit was not supported, or when the frequency was too
> high to be expressed as an interval. Return an error in those cases. A
> frequency of 0 still selects the default.
>=20
> Link: https://usb.org/sites/default/files/hutrr39b_0.pdf#page=3D67
> Signed-off-by: Ignacio Gallegos S=C3=A1nchez <igallaecus@gmail.com>
A small thing inline.

Also sashiko failed to apply this. Probably a base issue or missing
dependencies.

https://sashiko.dev/#/patchset/20261222094123.30757-1-igallaecus%40gmail.com
> ---
>  .../hid-sensors/hid-sensor-attributes.c       | 109 ++++++++++--------
>  .../common/hid-sensors/hid-sensor-trigger.c   |  15 +--
>  2 files changed, 68 insertions(+), 56 deletions(-)
>=20
> diff --git a/drivers/iio/common/hid-sensors/hid-sensor-attributes.c b/dri=
vers/iio/common/hid-sensors/hid-sensor-attributes.c
> index cb77136..dea05ed 100644
> --- a/drivers/iio/common/hid-sensors/hid-sensor-attributes.c
> +++ b/drivers/iio/common/hid-sensors/hid-sensor-attributes.c
> @@ -5,7 +5,7 @@
>   */
>  #include <linux/module.h>
>  #include <linux/kernel.h>
> -#include <linux/time.h>
> +#include <linux/math64.h>
>  #include <linux/units.h>

>  s32 hid_sensor_read_poll_value(struct hid_sensor_common *st)
>  {
>  	s32 value =3D 0;
> +	u64 msecs;
> +	int exp;
>  	int ret;
> =20
>  	ret =3D sensor_hub_get_feature(st->hsdev,
>  				     st->poll.report_id,
>  				     st->poll.index, sizeof(value), &value);
> =20
> -	if (ret < 0 || value < 0) {
> +	if (ret < 0 || value < 0)
>  		return -EINVAL;
> -	} else {
> -		if (st->poll.units =3D=3D HID_USAGE_SENSOR_UNITS_SECOND)
> -			value =3D value * 1000;
> -	}
> =20
> -	return value;
> +	if (hid_sensor_poll_exponent(st, &exp))
> +		return value;
> +
> +	if (exp >=3D -3)
> +		msecs =3D value * int_pow(10, exp + 3);
> +	else
> +		msecs =3D DIV_ROUND_UP_ULL(value, int_pow(10, -3 - exp));
> +
> +	return min_t(u64, msecs, S32_MAX);

I think can just do

	return min(msecs, S32_MAX); as positive constant and a u64 as inputs.

Generally we try to avoid forcing types for these as they often end up wron=
g.

>  }
>  EXPORT_SYMBOL_NS(hid_sensor_read_poll_value, "IIO_HID_ATTRIBUTES");

