Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647033;
	b=yzA9hcP3zat1YFpmBMdVhaprZrCAABc+HqgJZpAojQ2DxWn4iD8eCn75CUiG+OWR/Xa2
	 KySgmi7Lj4AFx60ZwoxVekDVw8AAKpnZMh8NNb/L+RTJ7iWhtuIDHOjLmVqp0JZMRINQW
	 GRwFfSEBPvKexx0w+ogP66kAWpiRUWF+nYeEd0jkyomw6yx0O8F3H5xee+LNGmle4Jc2s
	 U9o/DmH2ynoY/cEltpFErAKRJZnZ92y8Ow7hjx3bBM+rxOrzYycLT7oFSLHJcwsfmBCQv
	 hxkKlckLz9Kl33IHMWK2LB0wLILR7LPDZKFXmTjNEPby2AzLcFP+4h6xYKnAvSr7gJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647033;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Er78R4Apr5NxF/s/NEFMAJamc5rm0xfDXql3pdY44WA=;
	b=WTmdowgEDC8bETg/MksVwnATlylupSWLVY9GwRKg4zMiT6xBteWDcO/IOAOKEPf6nZpq
	 Qg0r6WIE0P8DgGpR0zmWBMRaOi5D0nUhOQ6IYnQR4IdF3vOILvJIy1nGKDqV3vLzbD+gG
	 Xzz5Dt77mdvR6kL6cNW5/hsZpYO1PDnANPo6Lyhx0hV4Xz/IY/Bs/8O2wA4zV5SqrOnln
	 M7Bzz+9WwwNkoHytEOImEFni2jRNDt66AlzK1hDiu3iZsc1aXprR7RZX6cDcV27mbE0kZ
	 gew5Hv+IyZW9czZC7CsHa+xodTaWLxhCytz7RmGCeoa/ZaKQE7pjd3OFisdyjhdK6yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnnmNxcb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF8A606A31D
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 12:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnnmNxcb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DE2C1F00A07;
	Mon,  7 Dec 2026 12:37:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647033;
	bh=Er78R4Apr5NxF/s/NEFMAJamc5rm0xfDXql3pdY44WA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gnnmNxcbkydh1pTL9cD7R03Cg9A/W9etoyBVhU/y3g+wiwyht3AW0K8/s5DJM8JF9
	 e/+CaNRG5DfXg1EwVr0hGhJI4i6bsao5gosOloZkZsu5oOF/dlzLeryMYx6fEw+vRN
	 uP5WQzqs6r+vqH3EkgqPGP6A9ZsLDcu/yqQkwWlYsj0EsLtBwcgW0jyeNl1kuL9jZy
	 hRpC2hR7DYCfwFwN38oYfWlhJVXABTmoNgqcDKNBvTlccpdVU5uGR8QCyz4LuG34JW
	 JNKlCs/h/FSmrN4eytBA0X2a0qKV3L6JtL2K8oShDVF/IKRFTJYmIdtMRgUWBQfmjY
	 27kj+M0zYkaDA==
Message-ID: <sashiko-outbox-254032@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Input: sx8654 - quiesce SX8650 conversions on shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261207-sx8650-quiesce-v1-1-0a9771b20670@gmail.com>
References: <20261207-sx8650-quiesce-v1-1-0a9771b20670@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:37:13 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] Input: sx8654_shutdown() early return skips IRQ disable on
  SX8654/55/56
- [Low] Input: sx8650_enter_manual_mode() reuses error for count without
  return 0
--

commit 09ed20750609ce6ecead26ab930c732d2c104b06
Author: Fil Dunsky <filipp.dunsky@gmail.com>

Input: sx8654 - quiesce SX8650 conversions on shutdown

This commit adds a manual-mode stop sequence for SX8650 that drains any
pending conversion and wires it into both device close and a new I2C shutdo=
wn
callback, serialized against input open and close via input->mutex.

> diff --git a/drivers/input/touchscreen/sx8654.c b/drivers/input/touchscre=
en/sx8654.c
> index 23fb0c6835929..dd8694dc9ca82 100644
> --- a/drivers/input/touchscreen/sx8654.c
> +++ b/drivers/input/touchscreen/sx8654.c

[ ... ]

> +static int sx8650_enter_manual_mode(struct sx8654 *ts)
> +{

[ ... ]

> +	error =3D i2c_master_recv(client, data, len);
> +	if (error < 0)
> +		return error;
> +
> +	return error =3D=3D len ? 0 : -EIO;
> +}

[Severity: Low]
This isn't a bug, but Input subsystem style reserves error for 0 or negative
error codes with an explicit return 0 on success. Storing the byte count fr=
om
i2c_master_recv() in a separate ret variable, checking ret < 0 and ret !=3D=
 len,
and ending with return 0 would match that convention.

[ ... ]

> +static void sx8654_shutdown(struct i2c_client *client)
> +{
> +	struct sx8654 *ts =3D i2c_get_clientdata(client);
> +
> +	if (ts->data->has_irq_penrelease)
> +		return;
> +
> +	guard(mutex)(&ts->input->mutex);
> +	if (input_device_enabled(ts->input))
> +		sx8654_close(ts->input);
> +	else
> +		sx8650_stop(ts);
> +
> +	ts->shutting_down =3D true;
> +}
> +
>  static struct i2c_driver sx8654_driver =3D {
>  	.driver =3D {
>  		.name =3D "sx8654",
> @@ -464,6 +536,7 @@ static struct i2c_driver sx8654_driver =3D {
>  	},
>  	.id_table =3D sx8654_id_table,
>  	.probe =3D sx8654_probe,
> +	.shutdown =3D sx8654_shutdown,
>  };

[Severity: High]
Does returning early when ts->data->has_irq_penrelease is set leave
client->irq enabled on shutdown for SX8654, SX8655, and SX8656?

Because sx8654_driver now defines .shutdown, i2c_device_shutdown() no longer
runs its fallback disable_irq(client->irq). All three variants use sx8654_d=
ata
with has_irq_penrelease =3D true, so sx8654_shutdown() returns without clos=
ing
an open input device, disabling client->irq, or setting ts->shutting_down.

If a touch interrupt arrives while or after the parent I2C controller shuts
down, sx8654_irq() will issue I2C transfers against a shut-down bus, which =
can
hang or crash shutdown.

Keeping the mutex-guarded sx8654_close() and ts->shutting_down =3D true for=
 all
variants, while gating only the else branch sx8650_stop(ts) on
!ts->data->has_irq_penrelease, would quiesce SX8654/55/56 as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-sx8650-qui=
esce-v1-1-0a9771b20670@gmail.com?part=3D1
