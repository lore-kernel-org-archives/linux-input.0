Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003200;
	b=ephtOPAhWrvJltIRwpnaudIydJ+obR0JI+v0V4BdVCfBhZDHdZPE0AhpY6K5LPg7B4WH
	 Qe/Q8t2vUbpglSIgwSMBilpTYRfzRdV+ZQpBnfNNSJAc6vpEonIovyUtmAtcrOewcQLij
	 SSv2dr5XLUnrYjU3TbCpHWSYvsgxKKPe2e1dbT/Dab8cTGhOJwh4VI/gDXpK8TUmMBs6e
	 QzKv3sUqrAyv+2ytbNTqqR06kEwdHEnX6HNe0UTh9BOdSJl3c4b4MXGZJLSfEOkt4knnT
	 ujpWzXuP0dxZ0MFzSgCDYHIdAjRDcixRy0Bd37RA/clXFjX/DeoQhilVQGPJXNSZxOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003200;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sFrbkypmF+/1dzetqRgFuRQSH2+D7N3R6zhBkcGtlnM=;
	b=ZKt9CRtYxQDQl2MOx9GacxLF/4H1ivbO2fzO4y+m86OWk/7bSSheBC0uq2BbcZJGbwbj
	 8oEfGHs3Kg0uxPd3ViwE/pTn04umct5UPwnpHte7KNTmIfYNbhlIExF1u/8DtCnOldhnI
	 hxVa5TslUa28ttB4eJId1BpDZJBdY5ewrJHwTeMDJw7h1GMDP/Fk672iXLhunQsuIUcpz
	 5MrfIx2Ns67jD/QMawgb3htkjPF3m7X9o0cWNIJS1N5gD/H5YacSkJCtVgFFsDDubFArz
	 gx6vTsCT5AEM8olffdiSlVoPdJO/7ED647i3mHBm4dZlnlpS4SA6kviygeelcFdrb7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cigPGJGh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F87606A31D
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 15:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cigPGJGh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CE291F01563;
	Fri, 11 Dec 2026 15:33:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003199;
	bh=sFrbkypmF+/1dzetqRgFuRQSH2+D7N3R6zhBkcGtlnM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cigPGJGhIJSiLF9fWDY5JfgbsYGnYmTn/mDs2lLc3D6GQ1aMpoQag1W4YzGW6l1fM
	 PyraB8TFrJB/hDQ0V+MVhKf7QpfY/tuluNSfKSvrlPzEbpBGRuYFRfFyXoDWWuxHI8
	 wKOoaSL73G1Ka+Jxpwr72U6aa1gDbr2bWlXooSeGKftatyqv1CG6iguH8j0Idx5kbn
	 AtfXhKH1V/PE4phXR1LpQQGUrqWDPG3CuShQqBfcts+qV6ke9tniZ2jNpV2lfNbRsr
	 51XObhRfNaezoD4L8S2taqwPF0h1D4INPiFfAmK8kd4uxJw05dgCup1YsIx7VOk+H2
	 7dEwv2NuRun8w==
Message-ID: <sashiko-outbox-263828@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Input: arc_ps2 - create both ports before requesting
 the interrupt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211152311.1715663-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211152311.1715663-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Fri, 11 Dec 2026 15:33:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] Input: arc_ps2: arc_ps2_probe() registers ports before
  requesting IRQ
--

commit f5c4de2a4bca52bc0edeac8d3afb7ea66460f412
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Input: arc_ps2 - create both ports before requesting the interrupt

This commit moves devm_request_irq() in arc_ps2_probe() after the loop
that creates and registers both serio ports, unregistering them if the
IRQ request fails.

> diff --git a/drivers/input/serio/arc_ps2.c b/drivers/input/serio/arc_ps2.c
> index a19a4ab723bd4..2c723d34c3a6e 100644
> --- a/drivers/input/serio/arc_ps2.c
> +++ b/drivers/input/serio/arc_ps2.c
> @@ -210,13 +210,6 @@ static int arc_ps2_probe(struct platform_device *pde=
v)
> =20
>  	arc_ps2_inhibit_ports(arc_ps2);
> =20
> -	error =3D devm_request_irq(&pdev->dev, irq, arc_ps2_interrupt,
> -				 0, "arc_ps2", arc_ps2);
> -	if (error) {
> -		dev_err(&pdev->dev, "Could not allocate IRQ\n");
> -		return error;
> -	}
> -
>  	for (i =3D 0; i < ARC_PS2_PORTS; i++) {
>  		error =3D arc_ps2_create_port(pdev, arc_ps2, i);
>  		if (error) {
> @@ -226,6 +219,15 @@ static int arc_ps2_probe(struct platform_device *pde=
v)
>  		}
>  	}
> =20
> +	error =3D devm_request_irq(&pdev->dev, irq, arc_ps2_interrupt,
> +				 0, "arc_ps2", arc_ps2);
> +	if (error) {
> +		dev_err(&pdev->dev, "Could not allocate IRQ\n");
> +		for (i =3D 0; i < ARC_PS2_PORTS; i++)
> +			serio_unregister_port(arc_ps2->port[i].io);
> +		return error;
> +	}

[Severity: Medium]
Can registering the serio ports before requesting the IRQ race with
serio driver probing?

arc_ps2_create_port() calls serio_register_port(), so serio_event_work
can bind a driver like atkbd and start interrupt-driven PS/2 probing
before devm_request_irq() installs arc_ps2_interrupt():

CPU0                              kworker (serio_event_work)
arc_ps2_probe()
  arc_ps2_create_port(0)
    serio_register_port()
                                  serio_handle_event()
                                    lock(&serio_mutex)
                                    atkbd_connect()
                                      arc_ps2_open()
                                        /* unmasks RX IRQ */
                                      atkbd_probe()
                                        __ps2_command()  <-- no IRQ handler
  devm_request_irq()

Without an IRQ handler installed, device responses go unserviced, which
can lose edge-triggered interrupts or time out PS/2 device probing.

In addition, if devm_request_irq() fails (or creating port 1 fails after
port 0 is registered), serio_unregister_port() blocks on serio_mutex
until the bound driver's PS/2 command timeouts expire, stalling probe
rollback and other serio bus events.

Splitting port allocation and register setup from serio_register_port(),
requesting the IRQ while ports are inhibited, and registering the ports
only after devm_request_irq() succeeds would avoid both the NULL pointer
dereference and this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211152311.1715=
663-1-yuanfuxie@stu.pku.edu.cn?part=3D1
