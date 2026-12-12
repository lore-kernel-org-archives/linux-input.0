Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797040004;
	b=Yq4WhEuHavXQ7D+jWQs1/t9u+163fY3xY/BnAPSfl+CnLyVshWW+YR8de8bfGA/sKbKz
	 13IXzHdByEHAMO6IFoBr2okqkH0nwLaNqpVtq8WAH34nvOBu74LUbOnjx7XeuMovQF0gO
	 I9BNPtgCcPtvT4AQ9PNN1C/EQkYv2PGmua+SErgRi3HIqjkq4ktqeNdZ6tUsSKSzoRdcq
	 girOtHcDUqmgyTrB0Ct07Ix9WT5yIbYhBSM+wK9laMvuQLyI/STMk3jPbV6HT7OBcT1OU
	 m1nnUCxHrwJH3SDohJxNC9zhjGsN1B/xcWZoS1uQUWpDYQAqEoupprLi/kJgkHVCOWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797040004;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BjXywqQt94DEBY5EsOdpO0omc78tYcNG2Hn7pt8M9U0=;
	b=U9imwYBcfdqXauAKo0yA3UwE/0yg81Pen12wN2bgZg0hy6gWU0KNKL7ytN95sQOaaeUl
	 sg+WoIMYaKB+YG+QS8e/Dhbp9N9W0HSgZ4C6CtfryyIzcwoemNUQKwgbwuu7UMMkgUoQJ
	 oXolVTKZx14xF1oCsKesUDaNCEZ8IzoC6xaTVFdGbXjYNH09B03zufC4lbMxBwtQT7qTJ
	 XoJCisRvYs4nXUm8Zr8SfMaeP8T/MWrLcEBe2vIrGhlnCS+jktJtJ09nHj7vUT247O+0Z
	 oAexlmvliHiL3IbFW7ZZ8mwOsmr8J+K1Y8J3m8yDx28a6kw3XPFBclC4rV02xpQ5Vug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhAVLnQq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC130606A31D;
	Sat, 12 Dec 2026 01:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhAVLnQq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B41211F01562;
	Sat, 12 Dec 2026 01:46:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797040004;
	bh=BjXywqQt94DEBY5EsOdpO0omc78tYcNG2Hn7pt8M9U0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZhAVLnQq33H/uRKDr/gT+oYBxiG0smrqUyPQhTqguAf/wRv4vGsUkeqvq0WbqY+Oj
	 sDcTS10iK+Hvzx3dQ6CL1qy18PbF7ml34g33Cj+WkoXc+yn38euj6S+oZvKxuwUuvy
	 EeV1mu6XY4MnEYWczNwdFZOU1/t0HN7OFleCoimzZE50u4UrpK3T5iBOxw2CVdN4su
	 DyF7KtZMI64vEZQFwNf07rVYxhaRKuVJ2WIip3/N1psdtFrueucFjALvzi6zuEURbx
	 IKgKd726LlWN8e0+82TP4k0dqWcXn2VaEhfXiqQ4Me3YxZ2MQ/XZVirs6W+bnJFcIB
	 Jhwrvi8g7Eb/A==
Date: Sat, 12 Dec 2026 01:46:35 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: Lee Jones <lee@kernel.org>, Jiri Kosina <jikos@kernel.org>, Srinivas
 Pandruvada <srinivas.pandruvada@linux.intel.com>, David Lechner
 <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Sanjay Chitroda
 <sanjayembeddedse@gmail.com>, Archana Patni <archana.patni@intel.com>,
 linux-input@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 12/12] iio: pressure: hid-sensor-press: Validate raw_len
 before reading samples
Message-ID: <20261212014635.38d77341@jic23-hlaptop>
In-Reply-To: <20261211165423.563747b9f8ccea91@analog.com>
References: <20261211153035.4095032-1-lee@kernel.org>
	<20261211153035.4095032-13-lee@kernel.org>
	<20261211165423.563747b9f8ccea91@analog.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Fri, 11 Dec 2026 16:54:23 +0000
Nuno S=C3=A1 <nuno.sa@analog.com> wrote:

> On Fri, 11 Dec 2026 15:29:26 +0000, Lee Jones wrote:
> > press_capture_sample() unconditionally dereferences raw_data as u32 or
> > s64 without checking raw_len, causing out-of-bounds reads on short HID
> > reports.
> >
> > Handle 1-, 2-, and >=3D 4-byte pressure fields (returning -EINVAL on
> > unsupported lengths), and require raw_len >=3D sizeof(s64) for timestam=
ps.
> >
> > Fixes: f64a799b8a49 ("iio: hid-sensors: Added Pressure Sensor driver")
> > Closes: https://sashiko.dev/#/bug/linux-47e5af2a-d772-46e3-a9ec-eef6a3b=
60420
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> >  drivers/iio/pressure/hid-sensor-press.c | 20 ++++++++++++++++++--
> >  1 file changed, 18 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/iio/pressure/hid-sensor-press.c b/drivers/iio/pres=
sure/hid-sensor-press.c
> > index 8b41e1461993..e15dfda34cfa 100644
> > --- a/drivers/iio/pressure/hid-sensor-press.c
> > +++ b/drivers/iio/pressure/hid-sensor-press.c
> > @@ -8,6 +8,7 @@
> >  #include <linux/platform_device.h>
> >  #include <linux/module.h>
> >  #include <linux/slab.h>
> > +#include <linux/unaligned.h>
> >  #include <linux/hid-sensor-hub.h>
> >  #include <linux/iio/iio.h>
> >  #include <linux/iio/buffer.h>
> > @@ -181,12 +182,27 @@ static int press_capture_sample(struct hid_sensor=
_hub_device *hsdev,
> > =20
> >  	switch (usage_id) {
> >  	case HID_USAGE_SENSOR_ATMOSPHERIC_PRESSURE:
> > -		press_state->scan.press_data =3D *(u32 *)raw_data;
> > +		switch (raw_len) {
> > +		case 1:
> > +			press_state->scan.press_data =3D *(u8 *)raw_data;
> > +			break;
> > +		case 2:
> > +			press_state->scan.press_data =3D get_unaligned_le16(raw_data);
> > +			break;
> > +		default:
> > +			if (raw_len < sizeof(u32)) =20
>=20
> Can it actually be bigger than u32? WOndering if (raw_len !=3D  sizeof(u3=
2)) is more correct.

or just follow the approach used for the others.

		case 4:
			pre...
			break;

		default:
			return -EIVNAL;

>=20
> > +				return -EINVAL;
> > +			press_state->scan.press_data =3D get_unaligned_le32(raw_data);
> > +			break;
> > +		}
> >  		ret =3D 0;
> >  		break;
> >  	case HID_USAGE_SENSOR_TIME_TIMESTAMP:
> > +		if (raw_len < sizeof(s64))
> > +			return -EINVAL;
> >  		press_state->timestamp =3D hid_sensor_convert_timestamp(
> > -			&press_state->common_attributes, *(s64 *)raw_data);
> > +			&press_state->common_attributes,
> > +			get_unaligned_le64(raw_data));
> >  		break;
> >  	default:
> >  		break;
> > --=20
> > 2.56.1.987.g2ec0ab4260-goog =20
>=20

