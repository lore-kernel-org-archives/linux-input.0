Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634660;
	b=GVlvOBsYWfTOHBq8p5TVVn1w7q4i45euvBG1mfo0GJCR5TdE9AWQf2JTr29dTSCGEcax
	 jY/O0nmPCJAd6b+8iUi033gD+tSCaSDK3ANWwfbwO4mKmNmvHcxj+Fhg9xWdkMDMiGK31
	 KA9SqNDiA5fyPdm/00jKMga0h424TjYo9vG79ppqJ+9qpE3XphYr9iTZM7sEVBwx0TO9Z
	 h29tUDT5vPc+JNNGTHkspTQF+gpUSiGf/T+SCm2GMKcgPjA63uoknQ8OfWdE3cBE7+J52
	 sr1YfBiOetX7XZr0SPXiHCqynbyrgCXT8Y+hLBeyyfZpGfFlf//aDEajKIr/d7kRkBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634660;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Qkrf0fG2Z1zeCEKFkO4q82VQETvGIDFPZLrnM5DJVyg=;
	b=cOb0/tz6h2F0U9hNMOrWm1t4ZuXXncG/KvkRkSP9HmjolEASOQf9QuUvZutYoYj+/l/x
	 BxcDmnhVujtRNS4O6KrFjukL6YzAwYc4HsL/P88Q60yEzgHqUr1t0Z08Jt2t+fZJYa1Z5
	 fWGJscAZ7vRAB66vkefyKCRA2s06II+srMPDKi+ClkBZwSi+rLOKDiHj06J+ppfOhzVKu
	 E+UOUA3kRatMkDRZwT3bvuXfLteQ0LUbHunXqDzR1CmZ4JvgGxRvh3Rls/scxv3iHGjUK
	 g1NgI8ZX4dmF6zms+tx0BJZ1wcjK5tHfzoaRBLQNjSJLMz49a84uaxc6pCXpFv/BfmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+LgGHFr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F36606A31F;
	Wed, 30 Dec 2026 12:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+LgGHFr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39C5A1F000D9;
	Wed, 30 Dec 2026 12:44:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798634659;
	bh=Qkrf0fG2Z1zeCEKFkO4q82VQETvGIDFPZLrnM5DJVyg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=F+LgGHFrH3J0RmlVQ01Ttf7Kmk2Rr4lkb8k/qf+NPPu+fvyZpnpPejiBJNNEkg5QD
	 AZR+usptw0q/0O3qUJfDLhb8blSnoD11Vr77pYQwBDXRB0pX6hxf7XjEohfDjr/l2c
	 DH2DffbzpYECF10debt6MP8KKWWATnFnbOGalVXXqVe2eRWrTZ8/1CI5dOWFJPC3lt
	 sHuVO0SZQ0YqjcUq/RD1VfeO+TmuRFZucoQT21CdHcfUwlRLitI1/SzKX9OQFXgmKq
	 e3xPtMrQNHEBk5KcMIXzRJLH+2nb3TnSVDVmp59Az8mkFAMz8cPh+cZNC+fCY+q2B4
	 SweibUWnd3nDw==
Date: Wed, 30 Dec 2026 12:44:10 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: Lee Jones <lee@kernel.org>, Jiri Kosina <jikos@kernel.org>, David
 Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=	
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Sanjay Chitroda	
 <sanjayembeddedse@gmail.com>, Archana Patni <archana.patni@intel.com>,
 linux-input@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 3/3] iio: pressure: hid-sensor-press: Validate
 raw_len before reading samples
Message-ID: <20261230124410.77634f5c@jic23-hlaptop>
In-Reply-To: <606be0afbb807ee1d8a23e7baf5a2e0d2c991f8c.camel@linux.intel.com>
References: <20261213155700.3055130-1-lee@kernel.org>
	<20261213155700.3055130-4-lee@kernel.org>
	<606be0afbb807ee1d8a23e7baf5a2e0d2c991f8c.camel@linux.intel.com>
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

On Mon, 14 Dec 2026 07:30:43 -0800
Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com> wrote:

> On Sun, 2026-12-13 at 15:56 +0000, Lee Jones wrote:
> > press_capture_sample() unconditionally dereferences raw_data as u32
> > or
> > s64 without checking raw_len, causing out-of-bounds reads on short
> > HID
> > reports.
> >=20
> > Handle 1-, 2-, and 4-byte pressure fields explicitly (returning -
> > EINVAL
> > on unsupported lengths), and require raw_len =3D=3D sizeof(s64) for
> > timestamps.
> >=20
> > Fixes: f64a799b8a49 ("iio: hid-sensors: Added Pressure Sensor
> > driver")
> > Closes:
> > https://sashiko.dev/#/bug/linux-47e5af2a-d772-46e3-a9ec-eef6a3b60420
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org> =20
>=20
> Acked-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
https://sashiko.dev/#/patchset/20261216170556.2647145-1-lee%40kernel.org
Raises that the return value of this callback is ignored, so stale
data can still be pushed. That's a different fix however.

Applied 2-3 to the fixes-togreg branch of iio.git.

Thanks,

Jonathan


>=20
> > ---
> >=20
> > v1 =3D> v2:
> > =C2=A0- Use an explicit case 4: with default: return -EINVAL and require
> > =C2=A0=C2=A0 raw_len =3D=3D sizeof(s64) for timestamps, per Jonathan Ca=
meron
> >=20
> > =C2=A0drivers/iio/pressure/hid-sensor-press.c | 20 ++++++++++++++++++--
> > =C2=A01 file changed, 18 insertions(+), 2 deletions(-)
> >=20
> > diff --git a/drivers/iio/pressure/hid-sensor-press.c
> > b/drivers/iio/pressure/hid-sensor-press.c
> > index 8b41e1461993..2df8275e0432 100644
> > --- a/drivers/iio/pressure/hid-sensor-press.c
> > +++ b/drivers/iio/pressure/hid-sensor-press.c
> > @@ -8,6 +8,7 @@
> > =C2=A0#include <linux/platform_device.h>
> > =C2=A0#include <linux/module.h>
> > =C2=A0#include <linux/slab.h>
> > +#include <linux/unaligned.h>
> > =C2=A0#include <linux/hid-sensor-hub.h>
> > =C2=A0#include <linux/iio/iio.h>
> > =C2=A0#include <linux/iio/buffer.h>
> > @@ -181,12 +182,27 @@ static int press_capture_sample(struct
> > hid_sensor_hub_device *hsdev,
> > =C2=A0
> > =C2=A0	switch (usage_id) {
> > =C2=A0	case HID_USAGE_SENSOR_ATMOSPHERIC_PRESSURE:
> > -		press_state->scan.press_data =3D *(u32 *)raw_data;
> > +		switch (raw_len) {
> > +		case 1:
> > +			press_state->scan.press_data =3D *(u8
> > *)raw_data;
> > +			break;
> > +		case 2:
> > +			press_state->scan.press_data =3D
> > get_unaligned_le16(raw_data);
> > +			break;
> > +		case 4:
> > +			press_state->scan.press_data =3D
> > get_unaligned_le32(raw_data);
> > +			break;
> > +		default:
> > +			return -EINVAL;
> > +		}
> > =C2=A0		ret =3D 0;
> > =C2=A0		break;
> > =C2=A0	case HID_USAGE_SENSOR_TIME_TIMESTAMP:
> > +		if (raw_len !=3D sizeof(s64))
> > +			return -EINVAL;
> > =C2=A0		press_state->timestamp =3D
> > hid_sensor_convert_timestamp(
> > -			&press_state->common_attributes, *(s64
> > *)raw_data);
> > +			&press_state->common_attributes,
> > +			get_unaligned_le64(raw_data));
> > =C2=A0		break;
> > =C2=A0	default:
> > =C2=A0		break; =20
>=20

