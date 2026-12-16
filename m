Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441254;
	b=tcBgiCLPIwt6XYGd6tXbnhcoUDfxV+E+p1b/VOowdltNt2zT2jw/mBeP44wLPVmKjx5M
	 61ZpIYRd7Xj0fOLvv++L21CcAE12/QNFmKgsOYHo1bz4ddV2yapGlct3WelZAWxbINSxX
	 pZ4hTE3m8YQjYxZFVmBBWbrwlVEDvfNnia7cLGkYnjNqtFBvlprFkRQiuTwdD5vLVsTfq
	 Z4dkYimCgRKLP/AAiPEwT2copPvq0sArA79LGdInT5J1kUhEHQIfOVitQcA95NBEjiFn7
	 hsIN71aladmvH4nNn/LNyZAygq3XyZ2u+bkYw6KSve2fQRMwumYZPdEvjzjonnBm1KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441254;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ic9cMNGXklPatNd0C9VBdj2H7tc1a7P9AGmYGBKPqBU=;
	b=iD7cnK+tGaQzMrruMmahgIXDhV+weSgkXHz1NuvQdGJ0cv5FUgskd94tWVQmaeFRhfUr
	 paIy3ChY1Kucx2EH36xHX6pHoKy+/IQzbe+Yxu/NTJW2GxX0ora+g835v5PBx7sFq8YfY
	 YbRbqmXxLyWGkhpaEj4jCEj0uuuxXaJErMgcZOQ0RoEN/VICch+90jF7VE4lTU42lMoSd
	 DJ7Oz4PtrKmWmQyhxuyR5PVdj5gDSA4OXCBNIH8pMEm9oan/WrUHSuuf9wJOwlRthqoWt
	 gOoV6YxTiPRUNXiIBVpoybVzYEAGYQ3hBcrga89oIcwlGf2HDgR5SeHwhihhl+LzLZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ArKk9Si2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4914606A31D
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 17:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ArKk9Si2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82A581F01562;
	Wed, 16 Dec 2026 17:14:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797441254;
	bh=ic9cMNGXklPatNd0C9VBdj2H7tc1a7P9AGmYGBKPqBU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ArKk9Si2Dcn9F6BDmVoYFL55yc848gE68XH+4f7rbowfeW3uAdwK38uIgg1XkCV4W
	 31+FNeC9eKiF6LrVtsFkG5PL64Lrmpl5dpTsBxESs+e0xXygm8SzSIcIE81TgVheem
	 LyTGMgxoX/jV+WLbHkeGFWPK+M9IU0RDBmKfM+uuR4Rf32x0g8jVUswSmmLs5e0qZR
	 ec5Zmc6CYKAA8B0ao4onLxSM1+uFvAUQdCjt4TuFhTOMf6Vs2jXwMWD0O5aX6+hirH
	 kV6xSUJfgkn1qD1q/QYn58Nhkj07VDRI9jIc2/uo87xsSeMKzWzknc68crAVTxYMuk
	 5LF/tz+89a5kg==
Message-ID: <sashiko-outbox-273583@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] iio: pressure: hid-sensor-press: Validate
 raw_len before reading samples
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-input@vger.kernel.org
Cc: dmitry.torokhov@gmail.com
In-Reply-To: <20261216170556.2647145-4-lee@kernel.org>
References: <20261216170556.2647145-1-lee@kernel.org>
 <20261216170556.2647145-4-lee@kernel.org>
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
Date: Wed, 16 Dec 2026 17:14:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] iio: hid-sensor-press: rejected raw_len still pushes stale
  buffer samples
--

commit 4873da32fd7a3d5a5179afa3fb76a7b3f7f70f77
Author: Lee Jones <lee@kernel.org>

iio: pressure: hid-sensor-press: Validate raw_len before reading samples

This commit validates raw_len in press_capture_sample() before reading
pressure and timestamp samples, handling 1-, 2-, and 4-byte pressure
fields and 8-byte timestamps with unaligned little-endian helpers.

> diff --git a/drivers/iio/pressure/hid-sensor-press.c b/drivers/iio/pressu=
re/hid-sensor-press.c
> index 8b41e14619933..2df8275e04325 100644
> --- a/drivers/iio/pressure/hid-sensor-press.c
> +++ b/drivers/iio/pressure/hid-sensor-press.c

[ ... ]

> @@ -181,12 +182,27 @@ static int press_capture_sample(struct hid_sensor_h=
ub_device *hsdev,
> =20
>  	switch (usage_id) {
>  	case HID_USAGE_SENSOR_ATMOSPHERIC_PRESSURE:
> -		press_state->scan.press_data =3D *(u32 *)raw_data;
> +		switch (raw_len) {
> +		case 1:
> +			press_state->scan.press_data =3D *(u8 *)raw_data;
> +			break;
> +		case 2:
> +			press_state->scan.press_data =3D get_unaligned_le16(raw_data);
> +			break;
> +		case 4:
> +			press_state->scan.press_data =3D get_unaligned_le32(raw_data);
> +			break;
> +		default:
> +			return -EINVAL;
> +		}
>  		ret =3D 0;
>  		break;
>  	case HID_USAGE_SENSOR_TIME_TIMESTAMP:
> +		if (raw_len !=3D sizeof(s64))
> +			return -EINVAL;
>  		press_state->timestamp =3D hid_sensor_convert_timestamp(
> -			&press_state->common_attributes, *(s64 *)raw_data);
> +			&press_state->common_attributes,
> +			get_unaligned_le64(raw_data));
>  		break;

[Severity: Low]
Can press_proc_event() still push zeroed or stale samples to the IIO
buffer when press_capture_sample() returns -EINVAL?

sensor_hub_raw_event() ignores the return value of
callback->capture_sample() and still calls press_proc_event().  For an
unsupported width such as a 3-byte pressure field (accepted by
press_parse_report()), press_proc_event() still pushes zero or stale data.

Validating st->press_attr.size in press_parse_report(), or tracking
whether a valid sample was captured before pushing in press_proc_event(),
would avoid emitting stale samples.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216170556.2647=
145-1-lee@kernel.org?part=3D3
