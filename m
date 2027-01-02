Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798892460;
	b=5LL/9MXuxAxhHqLHf54YUK/9LwgvsqH1qoQ8Q1uF3l2+LcKECV5cOQ/StMRdmZarBy9M
	 B61pFWWsuXNFPYS2s0xVJwiXXwd3HixqdAImPbhEg+Jk2cI3v/Xc1bxsV5Acauy1SIFAP
	 IA0WxpIeYp88x35IO9BokZdpWGTWGACXsrJsCCCnK6z0d3gnBG4RusNGkqMLGMhH0w7cf
	 uk6ylrBY7awRns+5rZAeMp4bcq8CReDmFs4DZmPJmLEKDKxQW6PRTQTlopvbntwyfOkL1
	 ZE4kqtiEVNo5YpIz88jca4SoRORpt0B0Hxu0isEQX1EriOp3X7rArd3TXDHQhUaMI/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892460;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JIGXAui1cdGhmDlMIjRGfAyU63wTwTh4KpE5D96s8Xs=;
	b=2ISR6n2r7+0/dxMWBGHtasgjnEz+8CBXKSvq6s2UZwtsCZGiqs17jU+CTJNAT6+2haIO
	 k/WdZNjMRSu/pOwUvFF5V9NsqzCy56G0R5Xmu888FhMpH39FUbIJ6bPFTlO6iHI9ZA2WX
	 idRXXRYZs9kpgj9Bgx8KFSn3YGx0m22GqKP3/HZXKvAE7PO8Zoe/w8WJnaiolY9kJGw1G
	 m/VsPX7nolWYiGnC7aiT9FV33fdHg9AYZHcv517qxGXlein8NPtuy8QTDynVXVvWfLL7q
	 tUMfOeCew9RzaKdnXofLNtENrLXmUg0X7BlLpHUrK3Mjbm1G88o04gmgI0hDojx9ddg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iNhEuivC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1FF606A31F
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 12:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iNhEuivC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D742C1F000C4;
	Sat,  2 Jan 2027 12:20:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798892460;
	bh=JIGXAui1cdGhmDlMIjRGfAyU63wTwTh4KpE5D96s8Xs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iNhEuivChF7b0MO9kRE1ys5O5vdBG3rh3RK8QZQLeu5vOx8AZmFKF1CLLxb4QAPVH
	 dRJVdm1n2ryZZS/EY7V3GRdYH9d15/DF7zO9KkeSEy1QzJL8SlkBEM+bxd6GnjVDYq
	 vyH0jhqxzB2aQCet316mvJj3PT9fk0I3kWj5ERbmJ9RtShIhgNtfFJ+htNwfoXq1k7
	 Qbm9JyEpaskeD03ttF3c7EMYw38ikcFamR3pzsv4nQ3YV2rqpO46sWzc/I6Smt0WgN
	 FMWKI39OUmnNKWe0Ys8UQIxHZD+Td+9yqvVd3hZnZmSOoGx19H42kZDKCLQMr+Zclu
	 XE45BPim67rDQ==
Message-ID: <sashiko-outbox-295403@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] input: adc-joystick: support
 IIO_CHAN_INFO_PROCESSED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anton Bambura" <jenneron@nura.eco>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270102121205.101216-3-jenneron@nura.eco>
References: <20270102121205.101216-1-jenneron@nura.eco>
 <20270102121205.101216-3-jenneron@nura.eco>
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
Date: Sat, 02 Jan 2027 12:20:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] input: unverified IIO_CHAN_INFO_PROCESSED support in
  adc_joystick_probe()
- [Low] input: adc_joystick_probe() overloads error variable with
  positive bool value
--

commit a7c25e5ff7b12f99070e3e32cff8b0b6458e1d43
Author: Anton Bambura <jenneron@nura.eco>

input: adc-joystick: support IIO_CHAN_INFO_PROCESSED

This commit adds support for reading IIO_CHAN_INFO_PROCESSED channels in
polled mode by checking each channel for IIO_CHAN_INFO_RAW during probe and
falling back to iio_read_channel_processed() when it is absent.

> diff --git a/drivers/input/joystick/adc-joystick.c b/drivers/input/joysti=
ck/adc-joystick.c
> index 71aa1f07bc443..f168d4621e52a 100644
> --- a/drivers/input/joystick/adc-joystick.c
> +++ b/drivers/input/joystick/adc-joystick.c

[ ... ]

> @@ -279,6 +284,14 @@ static int adc_joystick_probe(struct platform_device=
 *pdev)
>  		return error;
> =20
>  	if (poll_interval !=3D 0) {
> +		for (i =3D 0; i < num_chans; i++) {
> +			error =3D iio_channel_has_attribute(&chans[i], IIO_CHAN_INFO_RAW);
> +			if (error < 0)
> +				return dev_err_probe(dev, error,
> +						     "Unable to query IIO channel %u\n", i);
> +			joy->axes[i].read_raw =3D error;
> +		}

[Severity: Low]
Should adc_joystick_probe() also verify that IIO_CHAN_INFO_PROCESSED is
advertised when IIO_CHAN_INFO_RAW is absent?

If a channel advertises neither attribute (such as PAC1934_VBUS_AVG_CHANNEL
in drivers/iio/adc/pac1934.c), probe succeeds and adc_joystick_poll() fails
with -EINVAL on every tick, returning before reporting remaining axes or
calling input_sync().

Checking IIO_CHAN_INFO_PROCESSED when IIO_CHAN_INFO_RAW is absent would let
probe fail cleanly via dev_err_probe().

[Severity: Low]
In the input subsystem, variables named error are conventionally reserved
for 0 or negative error codes, whereas iio_channel_has_attribute() returns
1 when the attribute is present.  Using a separate int ret variable here
would avoid assigning error to the boolean joy->axes[i].read_raw field.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102121205.1012=
16-1-jenneron@nura.eco?part=3D2
