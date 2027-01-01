Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798815317;
	b=E2GaOGha6ihMiH02TS3DQrWOkzz7VXo7OZGuqd2bqmNaR9XujmWkb9ZjzMnD1XCYVpAj
	 2qa5e8jZbrugxceAUbBvF220/m2w9lhH2mChcJFQOsVva8IUu4VR1TYjdmiKyfNZ94TGq
	 UEnL7jz1C1nF2wnQXFZQbJAwVlTf2LOOuoj8yXf47qLY1CIZrSSMIp3vJ8QXgRm4oXnGo
	 u1goes+PobnfpSQj+8ZNKGf9ypslYIoWjpDaspp7YthzTox/sQyN3q8vw6Vtm8RlqKGwk
	 C0VqC4GK/BXyvCMmp5vuFEontWBvkade9td4etNmYBuHNUm9YU2z2mJjGrhWuQP1VIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815317;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B26xK1HG6PMsO0XvZz5sLZ8o5ZeobiBdcNK1AkENFAE=;
	b=3jUC0Wh03buWmyhrjDm1L+h4wiD8SHyIBtIKLCKyV9dUZPKgKxLU2fZ7r0joOWdTRuyi
	 lQCd5l6cGGFwE6aZaakw15tWxxIuyN/nWBWJwD+KuCKzD1xYOYUk9yEPucL0zmRU1W5fU
	 SU6jg9enjLabfNa+e8dgPgIoFCVw585+Mo7w+yTbD1Zii9bBE1vvEB9PFINlsqe5LqOIT
	 rWrFrC+tDI0QR8zfeM8lkU5uhho0TtPlCv4BU2PqP0kOeeM0OiIhy3Y98xnY+5AFT4k/4
	 NGcAHFbJrgxa8dKQXFjFF3avpfx1ZZjP568YYgKUKeyTjjK73Ocphx4LpYVJ18rKIUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0Dt77Oq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B60606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0Dt77Oq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86AE81F000C4;
	Fri,  1 Jan 2027 14:55:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798815316;
	bh=B26xK1HG6PMsO0XvZz5sLZ8o5ZeobiBdcNK1AkENFAE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z0Dt77Oq7DESD8qEw00E5tNML8mjtsg6aOPcTFe7jvWxBAlWfDXDF55wEyKEuXGhp
	 kxheqqScGLgUzscdYHiz7YkeEzUH1+zPgNPi9kCU2mTishoICN+J2HyaLeuZ6zUt0l
	 iAfUU06VOm/AO5KnokoYHsz1+ssCUBzU8StbLv1k5ByjTo5xfgaWoGro3Y76a1CgVx
	 f0oGoxzVFebOOwUxbw5Ox7Tkd3DckPX1NgqAzadXkuK0qTpypmIh7jcdDSlNF6AzLg
	 LapokctMUTiUQU00XKu3LPx3GMUxx8PpSVu9VwdOtZT10ywZFVZ2/w3W840Ibikw0Y
	 YFsP6IXoWKKvA==
Message-ID: <sashiko-outbox-294802@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/5] iio: light: hid-sensor-prox: Handle signedness,
 alignment, and expose NullState nodataval
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adrian Arjoca" <ardox@axos-project.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270101141939.61434-5-ardox@axos-project.com>
References: <20270101141939.61434-1-ardox@axos-project.com>
 <20270101141939.61434-5-ardox@axos-project.com>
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
Date: Fri, 01 Jan 2027 14:55:16 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] iio: hid-sensor-prox: missing bounds and NullState guards in
  prox_nodataval()
- [High] iio: hid-sensor-prox: 32-bit unsigned nodataval prints -1 in
  prox_read_raw()
- [Medium] iio: hid-sensor-prox: undisclosed nodata substitution on
  IIO_ATTENTION
- [Medium] iio: hid-sensor-prox: prox_nodataval() misses opposite-bound
  narrow ranges
- [Medium] iio: hid-sensor-prox: Ordinal 1 samples checked against
  top-level prox_attr
- [Low] iio: nodataval ABI docs contradict prox_nodataval() and kernel
  version
- [Low] Documentation: ABI: sysfs-bus-iio nodataval mismatches code and
  version
- [Low] iio: hid-sensor-prox: prox_nodataval() accepts unsupported
  3-byte HID fields
- [Low] iio: hid-sensor-prox: signed overflow multiplying 4-byte
  attention by 100
--

commit 0f4f48c4edb56a0b0b99bf7f6daf16006f6a6d7d
Author: Adrian Arjoca <ardox@axos-project.com>

iio: light: hid-sensor-prox: Handle signedness, alignment, and expose NullS=
tate nodataval

This commit normalizes out-of-range HID NullState readings in hid-sensor-pr=
ox
to a deterministic per-channel sentinel value and exposes it via a new
nodataval sysfs attribute.  It also uses get_unaligned_le*() and attribute
signedness when decoding samples, updates scan_type.format, adds
HID_USAGE_SENSOR_HUMAN_PROXIMITY to prox_sensitivity_addresses, and documen=
ts
the nodataval ABI.

> diff --git a/Documentation/ABI/testing/sysfs-bus-iio b/Documentation/ABI/=
testing/sysfs-bus-iio
> index 2b6f57041763d..585cd2914f738 100644
> --- a/Documentation/ABI/testing/sysfs-bus-iio
> +++ b/Documentation/ABI/testing/sysfs-bus-iio
> @@ -1687,6 +1687,19 @@ Description:
>  		indicate closer objects, and vice versa. Units after
>  		application of scale and offset are meters.
> =20
> +What:		/sys/bus/iio/devices/iio:deviceX/in_proximity_nodataval
> +What:		/sys/bus/iio/devices/iio:deviceX/in_proximityY_nodataval
> +What:		/sys/bus/iio/devices/iio:deviceX/in_distance_nodataval
> +What:		/sys/bus/iio/devices/iio:deviceX/in_distanceY_nodataval
> +KernelVersion:	7.6

[Severity: Low]
Should in_distance_nodataval and in_distanceY_nodataval be dropped from this
ABI entry, and should KernelVersion be updated?  No driver in the tree
implements nodataval for IIO_DISTANCE channels, and Makefile is currently at
7.4-rc1 rather than 7.6.

> +Contact:	linux-iio@vger.kernel.org
> +Description:
> +		Sentinel raw value reported by the channel (via read_raw or
> +		buffered samples) when no valid measurement is available, such
> +		as HID NullState out-of-range sentinels when no target is
> +		detected. Only present on channels whose valid logical range is
> +		narrower than the sample storage width.

[Severity: Low]
Does this description match what prox_nodataval() checks?  The text says
nodataval is exposed when the valid logical range is narrower than the samp=
le
storage width (32-bit storagebits in prox_parse_report()), whereas
prox_nodataval() compares a single bound against the HID field width
BYTES_TO_BITS(attr->size).

> diff --git a/drivers/iio/light/hid-sensor-prox.c b/drivers/iio/light/hid-=
sensor-prox.c
> index 63fd3eff171c1..713045c060548 100644
> --- a/drivers/iio/light/hid-sensor-prox.c
> +++ b/drivers/iio/light/hid-sensor-prox.c

[ ... ]

> @@ -67,6 +70,75 @@ static const struct iio_chan_spec prox_channels[] =3D {
>  	PROX_CHANNEL(false, 0),
>  };
> =20
> +static bool prox_value_in_range(const struct hid_sensor_hub_attribute_in=
fo *attr,
> +				s32 raw_val)
> +{
> +	if (attr->logical_minimum < 0)
> +		return raw_val >=3D attr->logical_minimum &&
> +		       raw_val <=3D attr->logical_maximum;
> +
> +	return (u32)raw_val >=3D (u32)attr->logical_minimum &&
> +	       (u32)raw_val <=3D (u32)attr->logical_maximum;
> +}
> +
> +static bool prox_nodataval(const struct hid_sensor_hub_attribute_info *a=
ttr,
> +			   s32 *nodata)
> +{
> +	u64 max_unsigned;
> +	s64 min_signed;
> +
> +	if (attr->size <=3D 0 || attr->size > 4)
> +		return false;

[Severity: Low]
Should prox_nodataval() reject attr->size =3D=3D 3 as well?  With 3-byte fi=
elds
permitted here, prox_parse_report() exposes a 24-bit nodataval sentinel, wh=
ile
prox_capture_sample() returns -EINVAL for raw_len =3D=3D 3 and
sensor_hub_input_attr_get_raw_value() silently returns 0.

> +	if (attr->logical_minimum < 0) {
> +		min_signed =3D -(1LL << (BYTES_TO_BITS(attr->size) - 1));
> +		if (attr->logical_minimum > min_signed) {
> +			*nodata =3D (s32)min_signed;
> +			return true;
> +		}
> +		return false;
> +	}
> +
> +	max_unsigned =3D GENMASK_ULL(BYTES_TO_BITS(attr->size) - 1, 0);
> +	if ((u32)attr->logical_maximum < max_unsigned) {
> +		*nodata =3D (s32)(u32)max_unsigned;
> +		return true;
> +	}

[Severity: Medium]
Can prox_nodataval() miss channels whose logical range is narrowed at the
opposite end of the field width?  Signed fields only check logical_minimum >
min_signed (missing ranges like [-128..126]), and unsigned fields only check
logical_maximum < max_unsigned (missing 1-based ranges like [1..255]), leav=
ing
out-of-range NullState values unhandled on those channels.

> +	return false;
> +}

[Severity: High]
Will prox_nodataval() break sensors whose HID report descriptor omits Logic=
al
Minimum and Logical Maximum?

hid_add_field() allows logical_minimum =3D=3D logical_maximum (defaulting to
0..0).  When both are 0, prox_nodataval() returns true and
prox_value_in_range() rejects every non-zero reading, so prox_read_raw() and
prox_capture_sample() overwrite all valid non-zero measurements with nodata.

Separately, sensor_hub_fill_attr_info() does not save field->flags, so
non-NullState fields with narrow bounds are also treated as NullState
channels.  Compare hidinput_hid_event(), which requires both
logical_minimum < logical_maximum and HID_MAIN_ITEM_NULL_STATE.

[ ... ]

> @@ -89,17 +164,23 @@ static int prox_read_raw(struct iio_dev *indio_dev,
>  		address =3D prox_state->channel2usage[chan->scan_index];
>  		report_id =3D prox_state->prox_attr[chan->scan_index].report_id;
>  		hsdev =3D prox_state->common_attributes.hsdev;
> -		min =3D prox_state->prox_attr[chan->scan_index].logical_minimum;
> +		attr =3D &prox_state->prox_attr[chan->scan_index];
> +		min =3D attr->logical_minimum;
>  		hid_sensor_power_state(&prox_state->common_attributes, true);
> -		*val =3D sensor_hub_input_attr_get_raw_value(hsdev,
> -							   hsdev->usage,
> -							   address,
> -							   report_id,
> -							   SENSOR_HUB_SYNC,
> -							   min < 0);
> -		if (prox_state->channel2usage[chan->scan_index] =3D=3D
> -		    HID_USAGE_SENSOR_HUMAN_ATTENTION)
> -			*val *=3D 100;
> +		raw_val =3D sensor_hub_input_attr_get_raw_value(hsdev,
> +							      hsdev->usage,
> +							      address,
> +							      report_id,
> +							      SENSOR_HUB_SYNC,
> +							      min < 0);
> +		if (!prox_value_in_range(attr, raw_val) &&
> +		    prox_nodataval(attr, &nodata)) {
> +			*val =3D nodata;
> +		} else {
> +			*val =3D raw_val;
> +			if (address =3D=3D HID_USAGE_SENSOR_HUMAN_ATTENTION)
> +				*val *=3D 100;
> +		}
>  		hid_sensor_power_state(&prox_state->common_attributes, false);
>  		ret_type =3D IIO_VAL_INT;

[Severity: High]
Does IIO_VAL_INT misformat 32-bit unsigned nodataval readings as -1?

For a 4-byte unsigned channel, prox_nodataval() stores 0xFFFFFFFF (-1 as s3=
2)
in nodata.  prox_read_nodataval() prints 4294967295 with "%u" and buffered
samples decode 4294967295, but __iio_format_value() formats IIO_VAL_INT with
"%d", so in_proximityY_raw prints -1 and never matches in_proximityY_nodata=
val
(valid 32-bit unsigned readings with bit 31 set wrap negative the same way).
Returning IIO_VAL_INT_64 with *val =3D (s32)u32_val and *val2 =3D 0 avoids =
the
sign wrap.

[ ... ]

> @@ -196,19 +280,32 @@ static int prox_capture_sample(struct hid_sensor_hu=
b_device *hsdev,
>  	if (usage_id =3D=3D HID_USAGE_SENSOR_HUMAN_ATTENTION)
>  		multiplier =3D 100;
> =20
> +	attr =3D &prox_state->prox_attr[chan];
>  	switch (raw_len) {
>  	case 1:
> -		prox_state->human_presence[chan] =3D *(u8 *)raw_data * multiplier;
> -		return 0;
> +		raw_val =3D attr->logical_minimum < 0 ?
> +			  *(s8 *)raw_data : *(u8 *)raw_data;
> +		break;
>  	case 2:
> -		prox_state->human_presence[chan] =3D *(u16 *)raw_data * multiplier;
> -		return 0;
> +		raw_val =3D attr->logical_minimum < 0 ?
> +			  (s16)get_unaligned_le16(raw_data) :
> +			  (u16)get_unaligned_le16(raw_data);
> +		break;
>  	case 4:
> -		prox_state->human_presence[chan] =3D *(u32 *)raw_data * multiplier;
> +		raw_val =3D (s32)get_unaligned_le32(raw_data);
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	if (!prox_value_in_range(attr, raw_val) &&
> +	    prox_nodataval(attr, &nodata)) {
> +		prox_state->human_presence[chan] =3D nodata;
>  		return 0;
>  	}

[Severity: Medium]
Can Ordinal 1 fallback samples be decoded with the wrong signedness or
overwritten with nodata when their field attributes differ from the top-lev=
el
field?

sensor_hub_input_get_attribute_info() skips HID_UP_ORDINAL fields, so
prox_attr[chan] always holds the top-level field's bounds.  When
sensor_hub_raw_event() or sensor_hub_process_pending_field() forwards an
Ordinal 1 fallback sample (added in commit "HID: hid-sensor-hub: Support
Ordinal 1 fallback and filter NullState values"), prox_capture_sample() and
prox_read_raw() still decode signedness and range-check against the top-lev=
el
prox_attr[chan].

> -	return -EINVAL;
> +	prox_state->human_presence[chan] =3D raw_val * multiplier;
> +	return 0;

[Severity: Low]
Can raw_val * multiplier overflow signed 32-bit arithmetic for a 4-byte
HID_USAGE_SENSOR_HUMAN_ATTENTION field?

Before this patch, the 4-byte case multiplied *(u32 *)raw_data * multiplier=
 as
unsigned u32.  With raw_val as signed s32 and multiplier =3D=3D 100, a desc=
riptor
allowing |raw_val| > INT_MAX / 100 triggers signed overflow UB (and UBSAN
splats) here, as well as in the unchecked *val *=3D 100 in prox_read_raw().

[ ... ]

> @@ -235,8 +332,16 @@ static int prox_parse_report(struct platform_device =
*pdev,
>  		st->scan_mask[0] |=3D BIT(index);
>  		channels[index] =3D prox_channels[i];
>  		channels[index].scan_index =3D index;
> +		if (channels[index].type =3D=3D IIO_PROXIMITY) {
> +			s32 nodata;
> +
> +			if (prox_nodataval(&st->prox_attr[index], &nodata))
> +				channels[index].ext_info =3D prox_ext_info;
> +		}

[Severity: Medium]
Why is nodataval only exposed on IIO_PROXIMITY channels when prox_read_raw()
and prox_capture_sample() also substitute nodata on IIO_ATTENTION?

For an out-of-range reading on HID_USAGE_SENSOR_HUMAN_ATTENTION, both paths
skip the * 100 percentage scaling and emit an unscaled raw sentinel (such as
255 or 65535) on in_attention_input and in buffered samples, while userspace
has no nodataval attribute to recognize it.  Gating the substitution on
IIO_PROXIMITY (or exposing and documenting nodataval for IIO_ATTENTION) wou=
ld
keep the behavior consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101141939.6143=
4-1-ardox@axos-project.com?part=3D4
