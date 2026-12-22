Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975311;
	b=ZFI2pajj86DpDgS33UZ5EK3b2q+KSYu5J/d0xZYH+MvixsObJEsn/gPaRBYxYdBz0rYj
	 bj/M493MIHWw8YEnjeLcnqoBYsxaQ4Q0h0gZ+y8ZGxe5vFGexDkqVHHM+n4ZZGCMkeeUV
	 phXyMkLGUVJBj2pNkxTIxjFLorWvQN3inukVe9CM9A6v27XugUVeORHVWhSqcJsbiDjZx
	 9YRRTx6QsPvFdSryJ3L+qCQ3IyG0xivK9jqZ5ikaUX3SP3qdLvuBcIrBsxvB+F67COO+f
	 VaRBjkyvtO9Dyw61pSLp1yvo+mZQJaHo9/N9Gxet2en7tgf9VDaxpDBiWshZ+re3dAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975311;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=57KVlYUe4dGwPfDk6pu0QTue/p3LwrdmAS65P8Rifrc=;
	b=Xkshy3/nA9YXefdM2biotC8zfNbzCBsUUgeILDxNM+ZGOszrteFX65Q2+PKb0wd0lpx0
	 f6ybVed74Bl+cn9DnE6Lj0Hqs81t/2ZiQukaGFRF+zPYV8pLL21JgoR1dvl8BALo3dO2v
	 Q/TyJ92EYZATXl7RsKUSdDNM1qSz74PMY6sRqfS7ftgAbWtoe1UL7Hu3leIh95sg7FZ/C
	 3JGlghGwakZ8q46yzDFFbvINzYFxznODEoJUwccSGtFlDuFRk/L3tN86Jd3vbKb2ifG1x
	 zRSvvm41TO6du1c0qamw2s8Wg+8yHem+IGTfQfwWARrw1+Kxuj18EzKCSYtvWigDdEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUiRpPjZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75383606A31A
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 21:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUiRpPjZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32CA31F000DA;
	Tue, 22 Dec 2026 21:35:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797975311;
	bh=57KVlYUe4dGwPfDk6pu0QTue/p3LwrdmAS65P8Rifrc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aUiRpPjZnFiEPhyJP/68iMB1Z9XV87b5sfsaTezY9dmosWrxmtnUab4vAyBiI1Fdh
	 djSSZwrOkXX7yaRp3OS/lCEAGNQntiHjdxXgA45t5IQMUg7NfXhsRmWQMYwcpzrzmx
	 HmGiD7yivoNJthdJaUhcWOp7nDAemY2N/8fhNmoJe3A1CsfBUjfzHbYihATeYQn8Eb
	 txfgPPh1aVaf1yHISdFTaUDgW1Ly+0NvIwJf7U8u3Sv+F9Q1z1kkhD+DpjiXvEMV3v
	 9PS/0zOwOvYksi7u0DDXOJXIjVo0xvFhu3WdDJZHURWYFfFzPT/zw5xIvGAFWJTjUN
	 u5mMoEhMBjxRQ==
Message-ID: <sashiko-outbox-285054@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/1] input: adc-joystick: support
 IIO_CHAN_INFO_PROCESSED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anton Bambura" <jenneron@nura.eco>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261222212539.695504-2-jenneron@nura.eco>
References: <20261222212539.695504-1-jenneron@nura.eco>
 <20261222212539.695504-2-jenneron@nura.eco>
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
Date: Tue, 22 Dec 2026 21:35:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] input: adc-joystick: UAF dereferencing channel in
  adc_joystick_poll()
--

commit 5ed8726f0213f2aebcab8e3b9141dbb57fec42dd
Author: Anton Bambura <jenneron@nura.eco>

input: adc-joystick: support IIO_CHAN_INFO_PROCESSED

This commit updates adc_joystick_poll() to fall back to
iio_read_channel_processed() when an IIO channel does not expose
IIO_CHAN_INFO_RAW.

> diff --git a/drivers/input/joystick/adc-joystick.c b/drivers/input/joysti=
ck/adc-joystick.c
> index 71aa1f07bc443..fb10ff4a75546 100644
> --- a/drivers/input/joystick/adc-joystick.c
> +++ b/drivers/input/joystick/adc-joystick.c
> @@ -41,7 +41,11 @@ static void adc_joystick_poll(struct input_dev *input)
>  	int i, val, ret;
> =20
>  	for (i =3D 0; i < joy->num_chans; i++) {
> -		ret =3D iio_read_channel_raw(&joy->chans[i], &val);
> +		if (iio_channel_has_info(joy->chans[i].channel, IIO_CHAN_INFO_RAW))
> +			ret =3D iio_read_channel_raw(&joy->chans[i], &val);
> +		else
> +			ret =3D iio_read_channel_processed(&joy->chans[i], &val);

[Severity: Medium]
Can iio_channel_has_info() dereference a freed struct iio_chan_spec if the
IIO provider unbinds while polling is active?

iio_channel_has_info() is an inline helper that reads joy->chans[i].channel
directly without holding iio_dev_opaque->info_exist_lock or checking
chan->indio_dev->info.  Providers such as qcom-spmi-adc5 allocate
indio_dev->channels with devm_kzalloc_objs() on the provider device, which
is not pinned by the indio_dev reference from devm_iio_channel_get_all().

When no managed device link unbinds adc-joystick first (for instance with
fw_devlink=3Doff), unbinding the provider frees the channel array while
polled mode keeps running:

CPU0                              CPU1
provider unbind
  iio_device_unregister()
    lock(&info_exist_lock)
    indio_dev->info =3D NULL
    unlock(&info_exist_lock)
  devres_release_all()
    kfree(adc->iio_chans)
                                  input_dev_poller_work()
                                    adc_joystick_poll()
                                      iio_channel_has_info(
                                        joy->chans[i].channel, ...)
                                        <-- use-after-free

This triggers a slab use-after-free read on every poll tick until
adc-joystick is unbound.  Calling iio_read_channel_raw() and falling back
to iio_read_channel_processed() on -EINVAL would keep channel accesses
inside info_exist_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222212539.6955=
04-1-jenneron@nura.eco?part=3D1
