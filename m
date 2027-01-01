Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798788176;
	b=q5mMaihwh1/x8bEA1mkfe5IVUIr5owWi7TD+xTCosorCEBHu7MqAtYRbpqClR/uGKGDy
	 Ggq+GWsKtQyS8ENngqFqjReBdaYUrcWMv7/KD15VhXXrOju7Wvdnpd5vynUBTPTmxynwy
	 H061yaOGyWFWTpJzA+rg24dzyy0MbsIotP8aTtRGf3QK6vjYS9TyejIoYfjkuYqZh3JdU
	 yoGeSy3SmrT1BqRW+SMI4a0zFxPjhkaRM4Rtb0AwZBhlp8/ELwaGw0wVbq9cPybhrLYTk
	 ZKVpT9Mv3SwL7Fr2aAYmh5rFl1l0CqHtrMZ10C+w55DfaDY2bMiDohTwySgoTz9H1Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798788176;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nf6fXqrJ+H8OlT/Nxlzna9/yNfnRK+pjmpYFlDLtoDc=;
	b=Xx+A+1CJ4h/3PMZw1eW2ZxGfHRGImms2+lxgC4eVZFm6NKiBo9bVvo4zjamieeWT/uWD
	 Fhmmy9TeY7K8P8nnZzREseNFVgMR5S1WyWRP1RFxeogr57hat4j6fmaFk6WmwtupD6WOU
	 v0HirYub/Hp9m5Ip6pWQQrps22bYJZniRxQzlwqzh+szLSnX3hjToellG0G0puI8g7z1J
	 IHUXZiokG1mfZq0dOwj3GtnhnEjjnFLJWrj9eoZX5LaXIhpb//03MV3XLfHEAcGLgD4wV
	 kinOqJjZ/Wih8BTe6SHQV1q62UZQ0zqncqYJXZVVvg1aeh7WhqOWt0d9/EdNA2zjZcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QRod7QRe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13007606A31F;
	Fri,  1 Jan 2027 07:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QRod7QRe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E6221F000CA;
	Fri,  1 Jan 2027 07:22:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798788175;
	bh=nf6fXqrJ+H8OlT/Nxlzna9/yNfnRK+pjmpYFlDLtoDc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QRod7QRe8jXuepzlkDHm7fh0VTEnEiJFbGfwPaQghlRx7mqhCbgzrm1CWMdcZ8EMy
	 gwDFTAk/0cdbId987uf7iT3TJPV+mVC+vQaO9riFlT+WA6HvTvypeJ0nEY66CrEViY
	 SD6vgnU1cUMMkJesMEEFx+ZV7XLKgZLBhZca++Scbwwy5fPj0LXyXSlyK0sQojoK+/
	 /70LKqp6qfyPSaE+A9WvjUPVp8kg9/TdkK5t66Heq0Is8JQ6l5nsrSoGTd5aocireM
	 ZkAfkE1HaioT7Eh27N4MHFDEJEL2vgW6laW5IYF1LKqGeZrL66QoTtuhb7owvSje4M
	 uFFW2pzz2epvQ==
Message-ID: <sashiko-outbox-294544@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/2] input: misc: Add PixArt PAJ7620 gesture sensor
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Harpreet Saini" <sainiharpreet29@yahoo.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270101-paj7620-v9-2-9fa842085045@yahoo.com>
References: <20270101-paj7620-v9-0-9fa842085045@yahoo.com>
 <20270101-paj7620-v9-2-9fa842085045@yahoo.com>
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
Date: Fri, 01 Jan 2027 07:22:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] input: paj7620: edge IRQ can wedge in paj7620_irq_thread()
  without draining
- [Medium] input: paj7620: enabling sensor IRQs before enable_irq() can
  wedge edge IRQ
--

commit ee97f8b6d38a92873885c10b0b6e1792894c6e7a
Author: Harpreet Saini <sainiharpreet29@yahoo.com>

input: misc: Add PixArt PAJ7620 gesture sensor driver

This commit adds an I2C input driver for the PixArt PAJ7620 gesture sensor,
reporting nine hand gestures as input key events with power-down on close
and system sleep PM support.

> diff --git a/drivers/input/misc/paj7620.c b/drivers/input/misc/paj7620.c
> new file mode 100644
> index 0000000000000..5ae0198df52ad
> --- /dev/null
> +++ b/drivers/input/misc/paj7620.c
> @@ -0,0 +1,427 @@

[ ... ]

> +static irqreturn_t paj7620_irq_thread(int irq, void *ptr)
> +{
> +	struct paj7620_data *data =3D ptr;
> +	unsigned int g1, g2;
> +	int error;
> +
> +	error =3D regmap_write(data->regmap, PAJ7620_REG_BANK_SEL, 0x00);
> +	if (error)
> +		return IRQ_NONE;
> +
> +	error =3D regmap_read(data->regmap, PAJ7620_REG_GES_RESULT1, &g1);
> +	if (error)
> +		return IRQ_NONE;
> +
> +	error =3D regmap_read(data->regmap, PAJ7620_REG_GES_RESULT2, &g2);
> +	if (error)
> +		return IRQ_NONE;
> +
> +	if (g1 || g2)
> +		paj7620_report_keys(data, (g2 << 8) | g1);
> +
> +	return IRQ_HANDLED;
> +}

[Severity: Medium]
Can paj7620_irq_thread() leave the edge-triggered INT line wedged low?

GES_RESULT1 and GES_RESULT2 are read in separate I2C transfers without
draining until both read zero. If GES_RESULT2 is non-zero (such as a Wave
gesture), INT stays low after GES_RESULT1 is read; if a new gesture latches
in GES_RESULT1 before GES_RESULT2 is read, INT never returns high.

Once INT stays low, no further falling-edge interrupts fire until the device
is reopened or resumed. A transient I2C error returning IRQ_NONE without
clearing the other result register can similarly leave INT stuck low.

Looping until both result registers read zero would ensure INT de-asserts
before returning.

[ ... ]

> +	error =3D regmap_multi_reg_write(data->regmap, init_gesture_array,
> +				       ARRAY_SIZE(init_gesture_array));
> +	if (error) {
> +		dev_err(&data->client->dev,
> +			"Gesture register write failed (%d)\n", error);
> +		goto err_power_off;
> +	}
> +
> +	/* Clear any stale latched gesture flags so edge-triggered IRQs fire */
> +	error =3D regmap_read(data->regmap, PAJ7620_REG_GES_RESULT1, &dummy);
> +	if (error)
> +		goto err_power_off;
> +
> +	error =3D regmap_read(data->regmap, PAJ7620_REG_GES_RESULT2, &dummy);
> +	if (error)
> +		goto err_power_off;
> +
> +	return 0;
> +
> +err_power_off:
> +	paj7620_power_off(data);
> +	return error;
> +}
> +
> +static int paj7620_input_open(struct input_dev *idev)
> +{
> +	struct paj7620_data *data =3D input_get_drvdata(idev);
> +	int error;
> +
> +	error =3D paj7620_power_on(data);
> +	if (error)
> +		return error;
> +
> +	data->powered =3D true;
> +	enable_irq(data->client->irq);
> +
> +	return 0;
> +}

[Severity: Medium]
Can enabling sensor interrupts before enable_irq() wedge the edge IRQ on
open or resume?

init_gesture_array enables INT_EN1 and INT_EN2 before paj7620_power_on()
clears the result registers, while client->irq is still disabled (or
unstarted on first open due to IRQF_NO_AUTOEN). If a gesture latches before
enable_irq(), INT is already low when edge detection is armed and wedges.

paj7620_resume() has the same ordering. Clearing GES_RESULT1 and GES_RESULT2
while INT_EN1 and INT_EN2 are zero, calling enable_irq(), and then enabling
INT_EN1 and INT_EN2 would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-paj7620-v9=
-0-9fa842085045@yahoo.com?part=3D2
