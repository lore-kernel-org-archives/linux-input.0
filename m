Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178004;
	b=k+/FlPeOAHF3f/W9uFKYcO47rMXNufhjzzL8zAorSSCZXlvfu2vMT+tx3rl1LsZ9MnGj
	 NEFs8nTUHzsvtdGC8c6fZ56xYkMaxVREqDPs4civ0LLY0MqQxo1NIvBBtWZ6/9WDxeKUA
	 788xw0Un6C69rhQMHRPAiplhVb3XMF+nsXFFXaf4AJ6ETy3L5Znwsdh5z87KKH1F6ECQ/
	 q1Slp797wsd3riAp95jt2u5E1lBk6H5Rg1v6nnSp/APgDD1CHwxmKrJ/TVDvGdlJCJ8G5
	 EB5qkbDrjruZBJkFoPRNAiyaw4SpWWJCPKY/MhjS5YeV80FTLrRnwqwIRf2rJLGEFvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178004;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L8Z+VKhL0olXVKHtXBUAmRPK56UZqOscYRQPMdMfOww=;
	b=q/kghyUopBE3tZlSJT+gXdjnOmXtjPZ3mGPC7dz1xoPqmt/ce2xh4YiHz/eIbuYULCdy
	 5EJjMR9/6lQ2vBX9F+48tWmuc9tsxiJBmCfCBx9TI+3OY7E4t62uvtmQPEQu4aWZcmrXD
	 2Jg8z5ntriKn6cFVnRS95wPLjEssvCvNXuH/DYr0+DOA1skpsE08ZsuI8ButDu6LQ3ob2
	 sgx+1b3sNLLO9MGDG+D5b9IbyoBNwpHUk1TaiBrycYy97jt/fRAcrKVecLZ4Xt3flroZv
	 DnUajkAmOt9c+2XrVLTju2VtAQNc0mYSSdY8EY8jaBtetN0W+LdHg+RCxSiKpn+kcRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g5q0wO+t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54AF5606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 16:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g5q0wO+t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E04D21F00936;
	Sun, 13 Dec 2026 16:06:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178004;
	bh=L8Z+VKhL0olXVKHtXBUAmRPK56UZqOscYRQPMdMfOww=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g5q0wO+tSCk2/dVmUlPhaHEUtBUmirugQPVAz64OYwyvSie+4KkTZzi8Q3zPe/sBb
	 JO8pVZU5ylxrOvB54jMFpX+Hf2sUN5okIHJGVbzmxdBHfeepLO8eMRQN+99gGFxSbf
	 FjVv6LFcP7WTv373+bmGO0tZAJi5dM59U2+4cx9mwlvtscNLzVXGW52LpMyj1ok7Cm
	 y3RqvRCfT8sWoaaG+utmseeVZP0UEaCG2tVoKCfNThFs78oBYt09UORCDLXWGu0VcQ
	 5QXhxsxFLHW4D+6VJYEZL0kZdBC4sM4Ib1YYC8PZEp0LOmpAsmA9jO6wJJJ0VJLX6/
	 niO3lat7icA4w==
Message-ID: <sashiko-outbox-266927@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] iio: pressure: hid-sensor-press: Validate
 raw_len before reading samples
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-input@vger.kernel.org
Cc: dmitry.torokhov@gmail.com
In-Reply-To: <20261213155700.3055130-4-lee@kernel.org>
References: <20261213155700.3055130-1-lee@kernel.org>
 <20261213155700.3055130-4-lee@kernel.org>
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
Date: Sun, 13 Dec 2026 16:06:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] iio: hid-sensor-press: rejected raw_len still pushes zero/stale
  buffer samples
- [Low] iio: hid-sensor-press: missing Fixes tag for timestamp channel
  commit
--

commit c6fb527216626838c680ffc045a876575e60cd4c
Author: Lee Jones <lee@kernel.org>

> iio: pressure: hid-sensor-press: Validate raw_len before reading samples
>
> press_capture_sample() unconditionally dereferences raw_data as u32 or
> s64 without checking raw_len, causing out-of-bounds reads on short HID
> reports.
>
> Handle 1-, 2-, and 4-byte pressure fields explicitly (returning -EINVAL
> on unsupported lengths), and require raw_len =3D=3D sizeof(s64) for
> timestamps.
>
> Fixes: f64a799b8a49 ("iio: hid-sensors: Added Pressure Sensor driver")
> Closes: https://sashiko.dev/#/bug/linux-47e5af2a-d772-46e3-a9ec-eef6a3b60=
420
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

[Severity: Low]
This patch also fixes the unchecked timestamp read in the
HID_USAGE_SENSOR_TIME_TIMESTAMP branch.  Should it also include:

  Fixes: 3304d2b69a36 ("iio: hid-sensor-press: Add timestamp channel")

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
>  	default:
>  		break;

[Severity: Low]
When press_capture_sample() returns -EINVAL for an unsupported raw_len,
does press_proc_event() still push zeroed or stale press_state->scan data
to the IIO buffer?

sensor_hub_raw_event() ignores the return value of capture_sample() and
unconditionally invokes send_event().  Because press_proc_event() only
checks data_ready, a rejected sample still reaches
iio_push_to_buffers_with_ts() with whatever was left in press_state->scan.

press_parse_report() also does not check that st->press_attr.size is 1, 2,
or 4 at probe time, so a descriptor with an unsupported width (such as 3
bytes) registers and emits zeroed readings.  Validating st->press_attr.size
at probe or tracking whether a valid sample was captured would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213155700.3055=
130-1-lee@kernel.org?part=3D3
