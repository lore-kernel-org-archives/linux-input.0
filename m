Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222615;
	b=j7ZWPiPfwu1tCcM6mI9VcZ/ZfRy3LUL6kBcCTbi27xfzBs3n46Qbxnq+7m8TMH5fts8b
	 3xK5ErOGmxI1jDfI2E4DdO50mzTBTmjdBiue9asvKilKps179WCguOF6JoiGisxIM4Sep
	 h6wZ/p+A89oO5xqBPfM3bLoOBnSqvas/0ZklCz3ircGkLde2j6UyITHOT96x3AHZGKJHf
	 62YxvghLD/mCVeomwIDBB5HNvnF2Re+bq1CVjS86XOk/zSEOW6AUeMp+rwwWpylzciBWU
	 gNQJme48Hftqa/fHEbM6rFVSKfhw1EMUCjNCb+2r43bmS4gg/UZH537pIIkVtf3LaGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222615;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=199bIUQAP7q/yxVgmU7DIE0xj8yPpJoShi1+6Mo1Qmo=;
	b=F1HRpGm1u21YNNvRJhpKsb0sbAGAKI5tQie3hF0RZfMwdCVWGGmRxYqNS1gDe9AHqtXL
	 EhbSS7JnIqXnXWytFyjF36n0mpZe2vD+CR91PtC4pkXVJvr6JSrlr4mG1eCuhMOqwue+j
	 12KxpGbsNjZ1LOYAPpjIgGvejyDHVQ7E2vjMG6UZXnpoNNU0h0iizC2DGBv8k4teefsd9
	 njEriJluELQfnCL1XdBB5lF8kzrfBKQjK6rsD/+iDd/Sn9UW3jjqCLufQUedCyhXzeCrH
	 cs6jprYIG4LR2pcZSz21fXx0zuM9kNRLMjewEfqdJ1kb0xRfS3ZXZuWdicoUv21Mdug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bVBGxlNs;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51974606A31A;
	Fri, 25 Dec 2026 18:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51974606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bVBGxlNs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798222614; x=1829758614;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=199bIUQAP7q/yxVgmU7DIE0xj8yPpJoShi1+6Mo1Qmo=;
  b=bVBGxlNsMY2cQZgvzSaH6Ri8MzCQhdTI4Wv0QvRcxjumEODdhHzkZzxO
   t/Fg7p7i4kYwufowJfPm5mYA+dECuIha4UNoksUIrdGbju90MCubWYXvA
   oOa4BrdLJ8/3RQR3l7TPv8A9Apzh0CTtHsHGdCODowXSJazvDVv9HTHMy
   K6/rLPWPeCygrHTtrm8cpKeJk62+P4s46aA2Upxlc98yjqZ3XvyXI0jzx
   npdncbyODuJgMMJJVwtF21vzhPTRmenZloyONh431jF0iGyEc6u3L6U9Q
   Nyu5FcuoYbl3ogXixOBLAM7v0EbhzmUhPmNB/C9aJlgsZ/khaMBO1ZG7b
   g==;
X-CSE-ConnectionGUID: BQyDUMGRSqu2DRW6PDwuxQ==
X-CSE-MsgGUID: K6Qw0PSWSdyy9miHaz6nvA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7177029"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7177029"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 10:16:53 -0800
X-CSE-ConnectionGUID: gDYf3LxBRnqgGCaxTV5nlw==
X-CSE-MsgGUID: EWjtiq0VTCukeEXY11kNxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="16589587"
Received: from spandruv-mobl5.amr.corp.intel.com (HELO [10.124.223.236]) ([10.124.223.236])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 10:16:51 -0800
Message-ID: <97995242e82b7b3d2843bd4d8ded19426816b765.camel@linux.intel.com>
Subject: Re: [PATCH 2/3] iio: hid-sensors: Apply the unit exponent to the
 report interval
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: Ignacio Gallegos =?ISO-8859-1?Q?S=E1nchez?= <igallaecus@gmail.com>, 
 Jonathan Cameron
	 <jic23@kernel.org>, Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>, David Lechner	
 <dlechner@baylibre.com>, Nuno =?ISO-8859-1?Q?S=E1?= <nuno.sa@analog.com>, 
 Andy Shevchenko	 <andy@kernel.org>, linux-iio@vger.kernel.org,
 linux-input@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Fri, 25 Dec 2026 10:16:49 -0800
In-Reply-To: <20261222094123.30757-3-igallaecus@gmail.com>
References: <20261222094123.30757-1-igallaecus@gmail.com>
	 <20261222094123.30757-3-igallaecus@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-22 at 10:41 +0100, Ignacio Gallegos S=C3=A1nchez wrote:
> HID sensors can declare the report interval in seconds with a Unit
> Exponent. HUTRR39b describes milliseconds that way, as seconds with
> an
> exponent of -3. The code that handles seconds ignores the exponent,
> so it
> would take an interval of 200 ms as 200 seconds.
>=20
> This doesn't happen today because HID_USAGE_SENSOR_UNITS_SECOND has
> the
> wrong value and never matches such a descriptor. Reading the sampling
> frequency fails instead, and writing it sets the interval to 0.
> Handle the
> exponent before fixing the constant.
>=20
> The interval and the frequency are the inverse of each other, so use
> the
> same calculation to read and write the sampling frequency. This
> replaces
> simple_div(), which only kept one digit of the fraction. For example,
> an
> interval of 300 ms is now 3.333333 Hz instead of 3.3 Hz.
>=20
> When limiting the interval on power on, set it through the sampling
> frequency, so that the exponent is taken into account there too.
>=20
> An interval of 0 selects the default of the sensor. Until now it was
> also
> written when the unit was not supported, or when the frequency was
> too
> high to be expressed as an interval. Return an error in those cases.
> A
> frequency of 0 still selects the default.
>=20
> Link: https://usb.org/sites/default/files/hutrr39b_0.pdf#page=3D67
> Signed-off-by: Ignacio Gallegos S=C3=A1nchez <igallaecus@gmail.com>
> ---
> =C2=A0.../hid-sensors/hid-sensor-attributes.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 | 109 ++++++++++------
> --
> =C2=A0.../common/hid-sensors/hid-sensor-trigger.c=C2=A0=C2=A0 |=C2=A0 15 =
+--
> =C2=A02 files changed, 68 insertions(+), 56 deletions(-)
>=20
> diff --git a/drivers/iio/common/hid-sensors/hid-sensor-attributes.c
> b/drivers/iio/common/hid-sensors/hid-sensor-attributes.c
> index cb77136..dea05ed 100644
> --- a/drivers/iio/common/hid-sensors/hid-sensor-attributes.c
> +++ b/drivers/iio/common/hid-sensors/hid-sensor-attributes.c
> @@ -5,7 +5,7 @@
> =C2=A0 */
> =C2=A0#include <linux/module.h>
> =C2=A0#include <linux/kernel.h>
> -#include <linux/time.h>
> +#include <linux/math64.h>
> =C2=A0#include <linux/units.h>
> =C2=A0
> =C2=A0#include <linux/hid-sensor-hub.h>
> @@ -74,27 +74,6 @@ static const struct {
> =C2=A0	{HID_USAGE_SENSOR_HUMAN_ATTENTION, 0, 1, 0},
> =C2=A0};
> =C2=A0
> -static void simple_div(int dividend, int divisor, int *whole, int
> *micro_frac)
> -{
> -	int rem;
> -	int exp =3D 0;
> -
> -	*micro_frac =3D 0;
> -	if (divisor =3D=3D 0) {
> -		*whole =3D 0;
> -		return;
> -	}
> -	*whole =3D dividend/divisor;
> -	rem =3D dividend % divisor;
> -	if (rem) {
> -		while (rem <=3D divisor) {
> -			rem *=3D 10;
> -			exp++;
> -		}
> -		*micro_frac =3D (rem / divisor) * int_pow(10, 6 -
> exp);
> -	}
> -}
> -
> =C2=A0static void split_micro_fraction(unsigned int no, int exp, int
> *val1, int *val2)
> =C2=A0{
> =C2=A0	int divisor =3D int_pow(10, exp);
> @@ -164,23 +143,58 @@ static u32 convert_to_vtf_format(int size, int
> exp, int val1, int val2)
> =C2=A0	return value;
> =C2=A0}
> =C2=A0
> +/* Get the power of ten that converts the report interval to
> seconds. */
> +static int hid_sensor_poll_exponent(struct hid_sensor_common *st,
> int *exp)
> +{
> +	if (st->poll.units =3D=3D HID_USAGE_SENSOR_UNITS_MILLISECOND)
> +		*exp =3D -3;
> +	else if (st->poll.units =3D=3D HID_USAGE_SENSOR_UNITS_SECOND)
> +		*exp =3D st->poll.unit_expo;
> +	else
> +		return -EINVAL;
> +
> +	/* Range of the 4-bit Unit Exponent */
> +	if (*exp < -8 || *exp > 7)
> +		return -EINVAL;
> +
> +	return 0;
> +}
> +
> +/*
> + * Convert a report interval to a frequency in uHz. As one is the
> inverse of
> + * the other, this also converts a frequency in uHz to a report
> interval.
> + */
> +static u64 hid_sensor_invert_interval(u64 value, int exp)
> +{
> +	if (!value || exp > 6)
> +		return 0;
> +
> +	return div64_u64(int_pow(10, 6 - exp), value);
> +}
> +
> =C2=A0s32 hid_sensor_read_poll_value(struct hid_sensor_common *st)
> =C2=A0{
> =C2=A0	s32 value =3D 0;
> +	u64 msecs;
> +	int exp;
> =C2=A0	int ret;
> =C2=A0
> =C2=A0	ret =3D sensor_hub_get_feature(st->hsdev,
> =C2=A0				=C2=A0=C2=A0=C2=A0=C2=A0 st->poll.report_id,
> =C2=A0				=C2=A0=C2=A0=C2=A0=C2=A0 st->poll.index, sizeof(value),
> &value);
> =C2=A0
> -	if (ret < 0 || value < 0) {
> +	if (ret < 0 || value < 0)
> =C2=A0		return -EINVAL;
> -	} else {
> -		if (st->poll.units =3D=3D HID_USAGE_SENSOR_UNITS_SECOND)
> -			value =3D value * 1000;
> -	}
> =C2=A0
> -	return value;
> +	if (hid_sensor_poll_exponent(st, &exp))
> +		return value;
> +
> +	if (exp >=3D -3)
> +		msecs =3D value * int_pow(10, exp + 3);
> +	else
> +		msecs =3D DIV_ROUND_UP_ULL(value, int_pow(10, -3 -
> exp));
> +
> +	return min_t(u64, msecs, S32_MAX);


Potential u64 Overflow in hid_sensor_read_poll_value() (exp =3D=3D 7)

 if (exp >=3D -3)
	msecs =3D value * int_pow(10, exp + 3);

 If a descriptor declares exp =3D=3D 7 (the max 4-bit Unit Exponent) and
value is near S32_MAX (> 1,844,674,407), value * 10^10 exceeds U64_MAX
(~1.84 * 10^19). msecs will wrap around before min_t(u64, msecs,
S32_MAX) is evaluated, returning a bogus small value instead of
S32_MAX.

Suggestion: Use check_mul_overflow() (from <linux/overflow.h>) and
return S32_MAX on overflow.

> =C2=A0}
> =C2=A0EXPORT_SYMBOL_NS(hid_sensor_read_poll_value, "IIO_HID_ATTRIBUTES");
> =C2=A0
> @@ -188,25 +202,22 @@ int hid_sensor_read_samp_freq_value(struct
> hid_sensor_common *st,
> =C2=A0				=C2=A0=C2=A0=C2=A0 int *val1, int *val2)
> =C2=A0{
> =C2=A0	s32 value;
> +	u32 rem;
> +	int exp;
> =C2=A0	int ret;
> =C2=A0
> =C2=A0	ret =3D sensor_hub_get_feature(st->hsdev,
> =C2=A0				=C2=A0=C2=A0=C2=A0=C2=A0 st->poll.report_id,
> =C2=A0				=C2=A0=C2=A0=C2=A0=C2=A0 st->poll.index, sizeof(value),
> &value);
> -	if (ret < 0 || value < 0) {
> +	if (ret < 0 || value < 0 || hid_sensor_poll_exponent(st,
> &exp)) {
> =C2=A0		*val1 =3D *val2 =3D 0;
> =C2=A0		return -EINVAL;
> -	} else {
> -		if (st->poll.units =3D=3D
> HID_USAGE_SENSOR_UNITS_MILLISECOND)
> -			simple_div(1000, value, val1, val2);
> -		else if (st->poll.units =3D=3D
> HID_USAGE_SENSOR_UNITS_SECOND)
> -			simple_div(1, value, val1, val2);
> -		else {
> -			*val1 =3D *val2 =3D 0;
> -			return -EINVAL;
> -		}
> =C2=A0	}
> =C2=A0
> +	*val1 =3D div_u64_rem(hid_sensor_invert_interval(value, exp),
> +			=C2=A0=C2=A0=C2=A0 HZ_PER_MHZ, &rem);
> +	*val2 =3D rem;
> +
> =C2=A0	return IIO_VAL_INT_PLUS_MICRO;
> =C2=A0}
> =C2=A0EXPORT_SYMBOL_NS(hid_sensor_read_samp_freq_value, "IIO_HID");
> @@ -214,21 +225,25 @@
> EXPORT_SYMBOL_NS(hid_sensor_read_samp_freq_value, "IIO_HID");
> =C2=A0int hid_sensor_write_samp_freq_value(struct hid_sensor_common *st,
> =C2=A0				=C2=A0=C2=A0=C2=A0=C2=A0 int val1, int val2)
> =C2=A0{
> +	u64 freq, interval;
> =C2=A0	s32 value;
> +	int exp;
> =C2=A0	int ret;
> =C2=A0
> =C2=A0	if (val1 < 0 || val2 < 0)
> =C2=A0		return -EINVAL;
> =C2=A0
> -	value =3D val1 * HZ_PER_MHZ + val2;
> -	if (value) {
> -		if (st->poll.units =3D=3D
> HID_USAGE_SENSOR_UNITS_MILLISECOND)
> -			value =3D NSEC_PER_SEC / value;
> -		else if (st->poll.units =3D=3D
> HID_USAGE_SENSOR_UNITS_SECOND)
> -			value =3D USEC_PER_SEC / value;
> -		else
> -			value =3D 0;
> -	}
> +	ret =3D hid_sensor_poll_exponent(st, &exp);
> +	if (ret)
> +		return ret;
> +
> +	freq =3D (u64)val1 * HZ_PER_MHZ + val2;
> +	interval =3D hid_sensor_invert_interval(freq, exp);
> +	/* An interval of 0 selects the default of the sensor */
> +	if ((freq && !interval) || interval > S32_MAX)
> +		return -EINVAL;
> +
> +	value =3D interval;
> =C2=A0	ret =3D sensor_hub_set_feature(st->hsdev, st->poll.report_id,
> =C2=A0				=C2=A0=C2=A0=C2=A0=C2=A0 st->poll.index, sizeof(value),
> &value);
> =C2=A0	if (ret < 0 || value < 0)
> diff --git a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
> b/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
> index 33d38ea..75cdafe 100644
> --- a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
> +++ b/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
> @@ -7,6 +7,7 @@
> =C2=A0#include <linux/platform_device.h>
> =C2=A0#include <linux/module.h>
> =C2=A0#include <linux/delay.h>
> +#include <linux/units.h>
> =C2=A0#include <linux/hid-sensor-hub.h>
> =C2=A0#include <linux/workqueue.h>
> =C2=A0#include <linux/iio/iio.h>
> @@ -91,7 +92,7 @@ static const struct iio_dev_attr
> *hid_sensor_fifo_attributes[] =3D {
> =C2=A0
> =C2=A0static s32 hid_sensor_limit_poll_value(struct hid_sensor_common *st=
)
> =C2=A0{
> -	s32 poll_value, value;
> +	s32 poll_value;
> =C2=A0
> =C2=A0	poll_value =3D hid_sensor_read_poll_value(st);
> =C2=A0	if (poll_value < 0)
> @@ -100,14 +101,9 @@ static s32 hid_sensor_limit_poll_value(struct
> hid_sensor_common *st)
> =C2=A0	if (poll_value <=3D HID_SENSOR_MAX_POLL_INTERVAL_MS)
> =C2=A0		return poll_value;
> =C2=A0
> -	if (st->poll.units =3D=3D HID_USAGE_SENSOR_UNITS_SECOND)
> -		value =3D HID_SENSOR_MAX_POLL_INTERVAL_MS /
> MSEC_PER_SEC;
> -	else
> -		value =3D HID_SENSOR_MAX_POLL_INTERVAL_MS;
> -
> -	if (!sensor_hub_set_feature(st->hsdev, st->poll.report_id,
> -				=C2=A0=C2=A0=C2=A0 st->poll.index, sizeof(value),
> &value))
> -		st->poll_interval =3D value;
> +	/* The maximum is over a second, so the frequency is below 1
> Hz */
> +	hid_sensor_write_samp_freq_value(st, 0, MSEC_PER_SEC *
> HZ_PER_MHZ /
> +				=09
> HID_SENSOR_MAX_POLL_INTERVAL_MS);
> =C2=A0
> =C2=A0	return HID_SENSOR_MAX_POLL_INTERVAL_MS;
> =C2=A0}

Previously, hid_sensor_limit_poll_value() updated st->poll_interval =3D
value; when sensor_hub_set_feature() succeeded. Replacing that with
hid_sensor_write_samp_freq_value() drops the update to st-
>poll_interval (since hid_sensor_write_samp_freq_value() doesn't touch
st->poll_interval).

Please check this path if there is any side effect.

Thanks,
Srinivas


> @@ -368,4 +364,5 @@ EXPORT_SYMBOL_NS(hid_sensor_pm_ops, "IIO_HID");
> =C2=A0MODULE_AUTHOR("Srinivas Pandruvada
> <srinivas.pandruvada@intel.com>");
> =C2=A0MODULE_DESCRIPTION("HID Sensor trigger processing");
> =C2=A0MODULE_LICENSE("GPL");
> +MODULE_IMPORT_NS("IIO_HID");
> =C2=A0MODULE_IMPORT_NS("IIO_HID_ATTRIBUTES");
