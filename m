Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024414;
	b=yOE9l7gqkivsMWP13fT80ljeyGxkpoEAPTiDwKm5dcd5uKW849ZgD7NQunDqz/tSN3c2
	 wyXrvfC0hl2PfMOHSeaxI+VXG3FrgSEVVPshUMecQKohuegzYHLFpR981dqa2Pkey7mwW
	 VLdTd+/hHaEvjQASjSAJJIine62SXMDGmfGD+oVrBa10AobTCuFxjkolx0AveXM3L66z/
	 5wf2HAOsvs2L64HcrfF4HUGrr9ltki8KfxmleJtlptbcjvQYetYgQbbA1IdNb6LIxWyk8
	 BTYufXvZS2hN6GYEfAzoKArd0vpNjNPRJkrQjgROdPoHQ0F/TRV1xs3g753hc2oPOdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024414;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8yhRB1LiB+hD3/pZ3Z+w4cFy6O5TJHysbEvboiHW8rs=;
	b=ITWdRMibq30x5SdiLRET959BaWtPQxO1EGR68ixjv12eZJHIBz5tQXpg77rSiEDTjpKL
	 ww1hVnxBxYvZ218BcC3KdbZJmpLksRMl0rVHqbhRWmtqurmDuiz0DtlZD9kw20ktDEAFI
	 oG5WkdxUIJCkN3OlATMgG4iMGcNjye/aiWMU9dAWgq6fQrnN7rkQE6owVWBdkcgyfntuN
	 +xhKTVMaI7xJ3Im1VRuZBt7BhEGYbIyH3f/pY/s7nZFOKOhZ6c1w/Fc3LLz8EtDtXJ7cl
	 Z368gDD2PyPHCKUxMFoQ+kQsGgRzsWIJCoi0CxaJn4kJQRJmZS3pYM0eKaGWUm9n1CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pk4arX+x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8813606A334;
	Fri, 11 Dec 2026 21:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pk4arX+x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55A9E1F01572;
	Fri, 11 Dec 2026 21:26:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797024414;
	bh=8yhRB1LiB+hD3/pZ3Z+w4cFy6O5TJHysbEvboiHW8rs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pk4arX+xNhNrbipy+WZH0YWCnRFthWcxvn2lkA+YEow1dnRyxDiRScjyodf+G9HzX
	 FjM0Tb5kqX9LnryBOhRsJL6EPYAPFhdSnJLc8+4MMI2X48UxWTLkjEEisCaaIFgjKt
	 Dri45NbR0GvidBbzHn883iESkTBA7OA4EsYzIbEwfb/WRxUQQn67XgmynkBFJBdlYH
	 V52VfXLQGJY/jRwvNpX1ngkvC5KAGk9NqPqg2R0DRMOJw7/tUHECDqtrzKhbJ3pOmR
	 f71mqIGnE/v5zvpnybD4JJ4I61BIgYD1IEC31gNSJhPUr0sBB78KzcjhLlMsBg3Ddd
	 MDVDC5sgahmMg==
Message-ID: <sashiko-outbox-264638@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] ALSA: usb-audio: Handle the EPOS GSX 1000 v2
 volume ring in the driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrei Aleksandrov" <aladex@gmail.com>
Cc: linux-input@vger.kernel.org, linux-sound@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211-gsx1000-v5-2-761e5f981bfc@gmail.com>
References: <20261211-gsx1000-v5-0-761e5f981bfc@gmail.com>
 <20261211-gsx1000-v5-2-761e5f981bfc@gmail.com>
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
Date: Fri, 11 Dec 2026 21:26:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: usb-audio: snd_gsx1000_ih_connect() duplicates DualSense
  helpers
--

commit a4955462d9be66c3fe1bf66421668e18f0dc8665
Author: Andrei Aleksandrov <aladex@gmail.com>

ALSA: usb-audio: Handle the EPOS GSX 1000 v2 volume ring in the driver

This commit registers an input handler to intercept KEY_VOLUMEUP and
KEY_VOLUMEDOWN events from the EPOS GSX 1000 v2 volume ring and step the
mixer volume control in a work item.

Link: https://github.com/Aladex/epos-gsx

> diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
> index 1fe3ef8ee2a25..acfeca5861876 100644
> --- a/sound/usb/mixer_quirks.c
> +++ b/sound/usb/mixer_quirks.c

[ ... ]

> @@ -4828,10 +4835,189 @@ static const struct snd_kcontrol_new snd_gsx1000=
_vol_control =3D {

[ ... ]

> +static int snd_gsx1000_ih_connect(struct input_handler *handler,
> +				  struct input_dev *dev,
> +				  const struct input_device_id *id)
> +{
> +	struct input_handle *handle;
> +	int err;
> +
> +	handle =3D kzalloc_obj(*handle);
> +	if (!handle)
> +		return -ENOMEM;
> +
> +	handle->dev =3D dev;
> +	handle->handler =3D handler;
> +	handle->name =3D handler->name;
> +
> +	err =3D input_register_handle(handle);
> +	if (err)
> +		goto err_free;
> +
> +	err =3D input_open_device(handle);
> +	if (err)
> +		goto err_unregister;
> +
> +	return 0;
> +
> +err_unregister:
> +	input_unregister_handle(handle);
> +err_free:
> +	kfree(handle);
> +	return err;
> +}
> +
> +static void snd_gsx1000_ih_disconnect(struct input_handle *handle)
> +{
> +	input_close_device(handle);
> +	input_unregister_handle(handle);
> +	kfree(handle);
> +}

[Severity: Low]
Can snd_gsx1000_ih_connect() and snd_gsx1000_ih_disconnect() share a common
helper pair with snd_dualsense_ih_connect() and
snd_dualsense_ih_disconnect()?  Both pairs in sound/usb/mixer_quirks.c are
identical and use no device-specific fields.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-gsx1000-v5=
-0-761e5f981bfc@gmail.com?part=3D2
