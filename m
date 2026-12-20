Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797750796;
	b=uv/slBScPFk2G6xZJdLSPkVtaj0tWkT930mp9VMYEZFvy8H+AbqtEQOoY3zibVvr+26t
	 uKFnXSxcV0AxKq5T7N3bvap15nC0Fxka/OBBPwf7cXvsqdwe5ZTZE7gEW+e/GGp9TvbaA
	 B0bUfQByCyBQLQOjFcokNwecWAuKhWpRLSTu165bZXib4iSOiNPrzo/zQnGz1p2BWd979
	 nmOc+ztOLwijeQFicrEFm9dlH6qDky79SuoyzzRfci7z4JeJqBS4GMCpmePpY9wbHDvEa
	 yu9h2ELfAZG6WYO3ClyPDlCFOF2nDRVHGp8NDbZhM7urpf1LSyrV78I7Xx0hAQ54yMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797750796;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=94P+pha5ivAJJtLGUVfWqXZrZwEcYVxcMag85QThoIU=;
	b=ptD+eJMFa43CcOWZdD53V/khyX5Tq+vhkmPpuGqX3kwNtk99Om4oitsyKAB4Y7XuKgEw
	 GHPZdVZoFvtOxa0mSGHhsK2GpprY7+bLMRqjte8IpmhNJ02yngS3yp3z2pvnaNXvCAwWL
	 skjz1rqKJ7j1LKEHUZUFPx2VL3HHwEwz7zHUPdTJJCwV2420VFpXVC8eLxb//TNMQr+j0
	 uI630Gc4R8UXOPY3VUYvfmGlltlsZ6QQcv4ncafDZDJIeZ3dMjdEDU2x3joDwXcQOuj5F
	 /bBp1ElBJErs4qII8w2OnFhGLa2hDdDFXJtiCx9ZU/MfpoKkWbIZOZiqfek3Dzi0y1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uw8tN9x+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0278606A325;
	Sun, 20 Dec 2026 07:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uw8tN9x+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E0511F000D9;
	Sun, 20 Dec 2026 07:13:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797750795;
	bh=94P+pha5ivAJJtLGUVfWqXZrZwEcYVxcMag85QThoIU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Uw8tN9x+Bvea5mtJ6fWf8AxF69yEnrQBiJxYgwlzv7dTz09Ja3RKl+YRoyrGM5Y9V
	 Q20LmOmLKCx4uRPR/cZ3fcHGLFEPrl9fl4MvV6z1xM3rNjU2KQ5lhMhPGkHOkfWTTd
	 v5fxyYEouNFCw+WR/+EQnthB+hHuH2FEwkGkhlgJ1XgsWGsl+2hUmeBEtG5DuLH0dY
	 bz46KSJPv52ObCF41NaVMLh8SwgDDwj3O/bqu27EJjSV8jKdDO864z6jzjKQ4Cchhk
	 xNSkPlNfPpkIjuRk4nEmwOqJSWqJq9B98nqvTNfX1ShFnai6LYP6GEDT0j/pykqN1c
	 M1xx0Wg1GnA9g==
Message-ID: <sashiko-outbox-280148@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v4 08/13] Input: add polled SiRF AT550 resistive
 touchscreen driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuugo Yoneda" <yogo.0917.sabu@gmail.com>, devicetree@vger.kernel.org
Cc: linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261220-at550-rfc-v1-v4-8-15a6f2a10d4e@gmail.com>
References: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
 <20261220-at550-rfc-v1-v4-8-15a6f2a10d4e@gmail.com>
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
Date: Sun, 20 Dec 2026 07:13:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] Input: at550-ts: missing INPUT_PROP_DIRECT in at550_ts_probe()
- [Low] Input: at550-ts: touchscreen hardware not quiesced in
  at550_ts_probe()
--

commit fbad8b187b2d7d66111add267c155b4812ea0172
Author: Yuugo Yoneda <yogo.0917.sabu@gmail.com>

Input: add polled SiRF AT550 resistive touchscreen driver

This commit adds a polled input driver for the SiRF AT550 resistive
touchscreen controller, reporting BTN_TOUCH, ABS_X, and ABS_Y events.

> diff --git a/drivers/input/touchscreen/at550-ts.c b/drivers/input/touchsc=
reen/at550-ts.c
> new file mode 100644
> index 0000000000000..80cd28047b47f
> --- /dev/null
> +++ b/drivers/input/touchscreen/at550-ts.c

[ ... ]

> +static int at550_ts_probe(struct platform_device *pdev)
> +{

[ ... ]

> +	ts->ctrl1 =3D readl(ts->base + AT550_CTRL1);
> +	ts->ctrl2 =3D readl(ts->base + AT550_CTRL2);
> +	if ((ts->ctrl1 & ~0xffffU) || (ts->ctrl2 & ~0xc2ffU) ||
> +	    readl(ts->base + AT550_STREAM))
> +		return dev_err_probe(dev, -ENODEV, "unexpected TSC state\n");

[Severity: Low]
Should at550_ts_probe() quiesce the touchscreen controller after saving
ts->ctrl1 and ts->ctrl2?

The validation masks accept active acquisition and interrupt bits in
AT550_CTRL1 and AT550_CTRL2.  If boot firmware left the controller running
or with pending AT550_INTR status, it remains active until userspace opens
and closes the input device.

Running the stop and interrupt-clear sequence from at550_ts_close() during
probe would leave the hardware in a known idle state.

[ ... ]

> +	input_set_capability(input, EV_KEY, BTN_TOUCH);
> +	input_set_abs_params(input, ABS_X, 0, 4095, 2, 0);
> +	input_set_abs_params(input, ABS_Y, 0, 4095, 2, 0);
> +	touchscreen_parse_properties(input, false, &ts->prop);

[Severity: Low]
Should at550_ts_probe() set INPUT_PROP_DIRECT in input->propbit?

Neither touchscreen_parse_properties() nor input_register_device() sets it
for single-touch devices, and Documentation/input/event-codes.rst says new
touchscreen hardware should advertise it.  Without it, userspace stacks
that rely on that property may not classify the device as a touchscreen.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-at550-rfc-=
v1-v4-0-15a6f2a10d4e@gmail.com?part=3D8
