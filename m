Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821080;
	b=qBRS0uSx7eSWD7eD/ZaItIva0WkQbKfTq1z/W9YRLSP1x54EtYGV1Nm49FLqlR4qOr/8
	 YomisF4kLjpe05QQO7Ucod0doTyUpvdL3aLR9R/UbW0d8ac5qHxVz9C5VYPC4DV4p8LOi
	 3nBsVQyg164ctLsMgYnoElFoaXNomt98JN8pjQYnca7PSMKOssBPhu9V6mNl2KmkrULdE
	 PdR3hFFjnYZUQptf1OtNBE4/yWOGgn3ZHPfRW3iTFLQidDTTyxWfqOM6mzkTZI59IKaRj
	 df+FqOOut2lHqtts/XaitpEgH+9sI2Ofle3BWCOP69JMk/XnQRi6wxAE3YQL/Hzq9MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821080;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VKveknQBEZnMGkndEa3RjizVRQ0ZwwL0hYoGmxllKAs=;
	b=tllHKTdrv0PkDPxaJrT9aXu9EM5+pqTtKvbHn4vnBB7DwCWjnFtXAqPZwZhZKxxY4tJp
	 iX35kTCpB4BZHVRiPRrLSSU9V1AbSsCrwQo8eauVzYCbECmJ0D1B4vuNk/8hn/XA14GYq
	 QggeBRCpsblspSwdyyiISCwrjwM8oHMG0UDdfzW0UEfias6QGMg+Rb3qqDodFa8c7b2KL
	 cRDzCv1BQ/cksaC8bAURHuL+Gbv7NHz/3wgGr52CGsPz/PhuLBDQW2REBGQY0uc8epVS+
	 Hw+E8UvJYiZ6eUcpAAJVngXWSr3m2AX1OKsDbVoAscirN9Qzd3ytiRNMC6mFru7rZGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5ub8EGC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A10606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 16:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5ub8EGC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1BBF1F000CA;
	Fri,  1 Jan 2027 16:31:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798821080;
	bh=VKveknQBEZnMGkndEa3RjizVRQ0ZwwL0hYoGmxllKAs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U5ub8EGCAEkdAE8F5JR3axQhvvI1MgTB722N3ssC1+DMcM/avpcNN3gJKebcuxUyl
	 7muAvuPNsTswg0iF1uuWdwuHFKNSdQUQVGD5yGwwbAHK3tJmerR+AObRfLGJysqqb4
	 WNVufN7bD33OtUtmbZ5PcK962E5UL4301puJKKoR0oJaMpH/ely5s0qQejhuvuac/4
	 LrzieL8tG+L+vSZ8SORYIkLH2BHUvb8qnf6OQ6h8gqPjO3h2sPnNwWZMAEvl17+y/x
	 2+6RG5LRhh0zGRX/tPweOgVGtIQdbxQK3OKrscCFuMsAXnL1D+G7kPMqtBJyS13djl
	 Bv8Js8ot4rROg==
Message-ID: <sashiko-outbox-294855@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/3] HID: logitech-hidpp: add native touchpad support
 for K400 Plus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitriy Geels" <dmitriy.geels@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270101161956.110928-4-dmitriy.geels@gmail.com>
References: <20270101161956.110928-1-dmitriy.geels@gmail.com>
 <20270101161956.110928-4-dmitriy.geels@gmail.com>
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
Date: Fri, 01 Jan 2027 16:31:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: logitech-hidpp: UAF on hidpp->input in
  hidpp_connect_event() error path
--

commit fa59bd9692e555f4780c77ffcbbe1a931e34b7ec
Author: Dmitriy Geels <dmitriy.geels@gmail.com>

HID: logitech-hidpp: add native touchpad support for K400 Plus

This commit adds native multitouch touchpad support for the Logitech K400
Plus via HID++ TouchpadRawXY on a separate input device, while keeping the
keyboard and physical buttons on the original HID input.

> diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-=
hidpp.c
> index d911f431b514b..d56852cfd11eb 100644
> --- a/drivers/hid/hid-logitech-hidpp.c
> +++ b/drivers/hid/hid-logitech-hidpp.c

[ ... ]

> @@ -4601,7 +4721,12 @@ static void hidpp_connect_event(struct work_struct=
 *work)
>  		return;
>  	}
> =20
> -	hidpp_populate_input(hidpp, input);
> +	ret =3D hidpp_populate_input(hidpp, input);
> +	if (ret) {
> +		hidpp->input =3D NULL;
> +		input_free_device(input);
> +		return;
> +	}
> =20
>  	ret =3D input_register_device(input);
>  	if (ret) {

[Severity: Medium]
Can this error path cause a use-after-free of input when wtp_raw_event()
runs concurrently?

For HIDPP_QUIRK_CLASS_WTP devices, wtp_connect() enables raw reporting
before hidpp_populate_input() assigns hidpp->input =3D input and calls
wtp_populate_input().  If input_mt_init_slots() fails, an incoming report
can load hidpp->input in wtp_raw_event() right before input is freed:

CPU0                              CPU1
hidpp_connect_event()
  wtp_connect()
  hidpp_populate_input()
    hidpp->input =3D input
    wtp_populate_input() -> err
                                  wtp_raw_event()
                                    input =3D hidpp->input
  hidpp->input =3D NULL
  input_free_device(input)
                                    wtp_send_raw_xy_event(hidpp, input, ...)
                                      input_event(input, ...)
                                        <-- use-after-free

The adjacent input_register_device() failure path has the same issue.
Publishing hidpp->input only after input_register_device() succeeds, with
release/acquire ordering like HIDPP_QUIRK_CLASS_KBD_WTP does for wd->input,
would avoid exposing an unregistered or freed input_dev.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101161956.1109=
28-1-dmitriy.geels@gmail.com?part=3D3
