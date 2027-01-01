Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823866;
	b=AKimxUQgyP+0sLZJLa2ofq0u0ImdeDwS5rpPtm/Unw1xHjOP7oMWHt2raoaKs4s0Ja+Q
	 TDt/EkZJpihIKnyrFYulLiLpUprsGL8hpDifNoBpelZTk1enkE183WshA0H6Du0bG6AE9
	 B0O3ubCtdATG+qbmvuBzCZxRo6MK2maHssuJEmvAxi3imIhVr36tuR/VCgpTzzEF49D8R
	 Tyh/yhlKp5zhefG6MWFPYbiM0Xpw+yEadxrQy4ma78OaWCE3t1geslLUx50HO5db29oMP
	 zCeFa2iAV1zOM6iW4+sLU/f89MPpAl8U6v35BRvGReD5TOSumk5/0YWskkSPe9A1Z0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823866;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FjtyyV7rx3tPKcX3AZYmve1q9rfGoJNGu7cHNLagl70=;
	b=2dR5OfuNb+gj2cSioxiuN/Hb0SJBkYjvYIpCBwr6A2Ee4Bk3zKar2LtXno/O7o4z5yNy
	 LEQEEq2H2EZUw1ykCkpetrf1FztkfzfSmNP/jYjE+YZgdZLdNRNGlIxNfqeyIPoyaLA/x
	 KfweBL5EyuWpwMEJIRXigwn7W0/AcP6vDGRpUjIS+Dwe+oEHU9yRWrw/W4MUJdgHnpFk+
	 EFurrXcqSUnPRPv+4uXT1vkBgI4UcJpx/EexFbafd4lcUuUbF5AFkknD+BDPYj92c7azZ
	 +7SBgX2V1G6+i1n1Lanqnm7LBbv/c5+e0ICs8nbFZ99oXIBn8qE9B98eqMhkLK87gWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKKmu4gf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEE28606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 17:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKKmu4gf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E3761F000C4;
	Fri,  1 Jan 2027 17:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798823866;
	bh=FjtyyV7rx3tPKcX3AZYmve1q9rfGoJNGu7cHNLagl70=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GKKmu4gfsoaEBglhL/5BLCUHFdPLYYdr9GqWpwht4GRkZnDH0mTgxOac4YITPwoBr
	 Fm9C4IBWrbiiCpJOdnDr7ZcrxXupCTV0DZlpgbG1oyj8F1b9kijJ5MIbE8CGy5ZZAG
	 L5ZzO9750NIIvkuo6UxLYkiWALlaXQ6WT4JigTnVhC4YBAXeeyZu6r2+1Y9mDsbEZn
	 TKFYnYSjo1MSdoBdiw7HmLqUF9nbwwJdAC7rYvKpUQm00gSUGlsCSgjbyz+3ZEufcd
	 eC59YDC4nf4H+qPFeRVr4hbpMgfe7LwOVKnSjHF70tjcmMXjmh3h/vvH0VL6ORtvht
	 gSQ4U0XvS29Iw==
Message-ID: <sashiko-outbox-294882@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 5/5] HID: logitech-hidpp: add native touchpad support
 for K400 Plus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitriy Geels" <dmitriy.geels@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270101170158.143198-6-dmitriy.geels@gmail.com>
References: <20270101170158.143198-1-dmitriy.geels@gmail.com>
 <20270101170158.143198-6-dmitriy.geels@gmail.com>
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
Date: Fri, 01 Jan 2027 17:17:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: logitech-hidpp: k400_plus_connect() registers input
  before raw mode
--

commit b48466bd19bde156dbe58d44dd39decd1d444f5a
Author: Dmitriy Geels <dmitriy.geels@gmail.com>

HID: logitech-hidpp: add native touchpad support for K400 Plus

This commit adds native multitouch touchpad support for the Logitech K400
Plus by registering a separate input device and enabling HID++
TouchpadRawXY reporting, while keeping the keyboard and physical buttons on
the original HID input.

> diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-=
hidpp.c
> index 0fc8ca4618fe8..7570a0b6a1577 100644
> --- a/drivers/hid/hid-logitech-hidpp.c
> +++ b/drivers/hid/hid-logitech-hidpp.c

[ ... ]

> @@ -4499,6 +4554,51 @@ static struct input_dev *hidpp_allocate_input(stru=
ct hid_device *hdev)
>  	return input_dev;
>  }
> =20
> +static int k400_plus_connect(struct hidpp_device *hidpp)
> +{
> +	struct wtp_data *wd =3D hidpp->private_data;
> +	struct input_dev *input;
> +	int ret;
> +
> +	if (wd->input)
> +		return wtp_enable_raw_mode(hidpp);
> +
> +	ret =3D wtp_get_config(hidpp);
> +	if (ret)
> +		return ret;
> +
> +	input =3D hidpp_allocate_input(hidpp->hid_dev);
> +	if (!input)
> +		return -ENOMEM;
> +
> +	input->name =3D "Logitech K400 Plus Touchpad";
> +	ret =3D wtp_populate_input(hidpp, input);
> +	if (!ret)
> +		ret =3D input_register_device(input);
> +	if (ret) {
> +		input_free_device(input);
> +		return ret;
> +	}
> +
> +	/* Publish the configuration together with the input device. */
> +	smp_store_release(&wd->input, input);
> +
> +	return wtp_enable_raw_mode(hidpp);
> +}

[Severity: Medium]
Can this leave an inert touchpad input device registered if
wtp_enable_raw_mode() fails on initial connection?

k400_plus_connect() registers input and publishes wd->input before enabling
raw mode, and hidpp_connect_event() only warns and continues setup on error.
If wtp_enable_raw_mode() fails due to a wireless timeout or protocol error,
the Logitech K400 Plus Touchpad evdev node stays exposed to userspace while
the hardware remains in mouse mode on the original HID input.

Enabling raw mode before registering input (or rolling back registration and
clearing wd->input on failure) would avoid exposing a non-functional device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101170158.1431=
98-1-dmitriy.geels@gmail.com?part=3D5
