Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798347392;
	b=sPdSEtLTiZGUkFBViXMbl9kM5ujjEWp+ED75KND+Kt2tdrVrKbKRKRvU5mO7qtOX8wRW
	 O3zZUH/XiL1oRTXphIQm10fRaBccvPXSM7ESRNMJPZIpbnhcSMALZYEHoeJMmBAXTSay1
	 6DNOtElMQteIOxpf+hCTyYCqlwzGOkNhzGGQVjbSDlC16a6Vrt6kghpS0zY57InWINkRO
	 vSDczpFOfdoJcvMl+sS8KPPV6vPLxoBAZ3WOUAYsLDZwPqvubcEWpoT6ApFmKehkPnA1f
	 w82iiCN/fNxOLqmHW7xP6KNfA0q9P55Yv8yZ0zKKaowv8HoSv8aFJKyTNKaolD8Cinw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798347392;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G4Y7Xozo6cfp/pHZpo6gJkvXa+OmsC71Sm1h+0I+uTU=;
	b=SyBq29lgB3KCS9wFSQ+dJZTTxQc6VnEelxSrRnr7Y8CFNV/LwwrjCNwuAPZa15w4YNuB
	 eS8KdmHkO7ncoOYa5tN/+d5s2S17MEeVbkXk4CU6CCCQiGsfS79/haF0aKZNU0TH+ct4i
	 LFNZXwd+xBUsROWImWr+w0WVkP6swsztRP5JwDiMbiPaeSICcRIZUsmd2VwhZGiiSc9Hp
	 05XgGwe2WPUJA2ULRAOdd9EUVQs/e1Jj6KGapzD2a5Y4u7tDpw9ltim9uulY8All4e7G6
	 ZfRxYj9J8i/zJveaN1QEaYdrbzODOP6p6knLvHXMzVHjrs7EN6js1VZj8z7lHbPURFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osfdaIqU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE241606A31A;
	Sun, 27 Dec 2026 04:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osfdaIqU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A60011F000DA;
	Sun, 27 Dec 2026 04:56:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798347391;
	bh=G4Y7Xozo6cfp/pHZpo6gJkvXa+OmsC71Sm1h+0I+uTU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=osfdaIqU/QcFc4Ju17G88gXKhtW13kRYdv8btqJPKIsDrttrPJNjcibo70Lyp3LAc
	 qPX8I2Gl8j2DcEVPGp2MWIkK3wX4xlFhG3s0XyGarjJrqQeJhZ+ZksLCOGWafQ0giE
	 7DpzqjRqlQ2GTVPA16abXE2wUsfdu3ulcbQN9kLhIcLR/JiUceMUouXfHNUqW05g3j
	 gBa8389Wq94xcR27/O5Q39RdknKtWSmUZyeLRbc9Le6yRW6uzk5bjRgjmmSabh4FbR
	 Fc6OXve1A08OnnmtGrvmd7JlzgIQIHMy6m//QLPI18/6YlIleLBB0l3IMJTtnB9Yv1
	 6BLJNSU6JSZ+Q==
Message-ID: <sashiko-outbox-289411@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 5/7] Input: touchscreen: add LG SW42902 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abdur Rofik" <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261227044623.20952-6-rofikcoga@gmail.com>
References: <20261227044623.20952-1-rofikcoga@gmail.com>
 <20261227044623.20952-6-rofikcoga@gmail.com>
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
Date: Sun, 27 Dec 2026 04:56:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] Input: sw42902 - return IRQ_NONE on read error in
  sw42902_irq()
- [Low] Input: sw42902 - allow COMPILE_TEST for TOUCHSCREEN_SW42902
--

commit d777209ff741606b7989300a3f531f1b8441e63c
Author: Abdur Rofik <rofikcoga@gmail.com>

Input: touchscreen: add LG SW42902 support

This commit adds an I2C touchscreen driver for the LG SW42902 controller
using the controller's existing flash firmware.

> diff --git a/drivers/input/touchscreen/Kconfig b/drivers/input/touchscree=
n/Kconfig
> index 9b9ae8ac3f7fd..6a70a20383ffa 100644
> --- a/drivers/input/touchscreen/Kconfig
> +++ b/drivers/input/touchscreen/Kconfig
> @@ -1299,6 +1299,19 @@ config TOUCHSCREEN_SURFACE3_SPI
>  	  To compile this driver as a module, choose M here: the
>  	  module will be called surface3_spi.
> =20
> +config TOUCHSCREEN_SW42902
> +	tristate "LG SW42902 touchscreen"
> +	depends on I2C
> +	depends on GPIOLIB

[Severity: Low]
Can this be "depends on GPIOLIB || COMPILE_TEST" to allow compile-testing
without CONFIG_GPIOLIB?

sw42902.c only uses devm_gpiod_get() and gpiod_set_value_cansleep(), both
of which have stubs in include/linux/gpio/consumer.h when CONFIG_GPIOLIB
is disabled.  The other GPIOLIB-dependent touchscreen entries in this file
allow COMPILE_TEST as well.

[ ... ]

> diff --git a/drivers/input/touchscreen/sw42902.c b/drivers/input/touchscr=
een/sw42902.c
> new file mode 100644
> index 0000000000000..6a136315100a5
> --- /dev/null
> +++ b/drivers/input/touchscreen/sw42902.c

[ ... ]

> +static irqreturn_t sw42902_irq(int irq, void *data)
> +{
> +	struct sw42902 *ts =3D data;
> +	struct input_dev *input =3D ts->input;
> +	u32 status, header;
> +	unsigned int count, i;
> +	int error;
> +
> +	error =3D sw42902_read(ts, SW42902_IC_STATUS, ts->report,
> +			     sizeof(ts->report));
> +	if (error) {
> +		dev_err_ratelimited(&ts->client->dev, "report read failed: %d\n", erro=
r);
> +		sw42902_release_contacts(ts);
> +		return IRQ_HANDLED;
> +	}

[Severity: Medium]
Should sw42902_irq() return IRQ_NONE here instead of IRQ_HANDLED?

When sw42902_read() fails, the controller interrupt is not cleared, so on
a persistent I2C fault the active-low level-triggered interrupt re-fires
as soon as the oneshot IRQ is unmasked.

Returning IRQ_HANDLED increments desc->threads_handled in irq_thread_fn(),
which prevents note_interrupt() from counting unhandled interrupts and
disabling a runaway interrupt storm.  Returning IRQ_NONE still tolerates
transient errors while letting the IRQ core shut down a stuck line.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227044623.2095=
2-1-rofikcoga@gmail.com?part=3D5
