Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631508;
	b=m9sqdsu7seMotZ+hdaY2rDOo8yfP2C9JtpaooSMPVmF+lB15ypQ5W7Yc3VyctxwgIhBu
	 9X/Gkqkaohw5Su7lxWoLUIS16K8fRXlx3nE4OXh3rKwikIBFuYAprg+s+HbvpSwOuRNpv
	 nQRvO+IDKV8YNWneREPqi68y+HBigTO4QVieXzGJCakgERfWBoA4Desl7KqBOsa/m1mcw
	 lv2bakTw+jGAyYQa/4CbIl6JCiMBpGUmkXCDP0zehU1BR0d6vtMLBshtNQeQEV+DeGc5k
	 X2uXt7otpDwKK19seNEz7h+mIxw7vkHhTVMnYquMJdZj1FE1sgyB0p3er6PDxrJhd7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631508;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:
	 From:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=YvdCqsFrGskuQyMkzjVS2RtngdFKE0TyKb5PfMmntDE=;
	b=kRJm8CyYd4iG2/h4FVWUAfCGWiTHwG3UftXLbHyxOlZMYzVR5AEk1lNqxwFyqMz3ktw5
	 1mxCl7wrNPgDYAXcpx1bozCKLEY5KHv6Oxu9MMuuznF2fSYQ51Z58Z18NFntSQ/dYm0Vk
	 E8MuANdL6K/7ZJkzNg7Qff1IP7qK2ruOFFgS4E7N5vK+mKqvF0M6BvC/ICnWN/u95v+Bv
	 JtPu0lpxLaABaTdhrAdclP+aJ5wZS7GcGmnEBwl91pqyJM61kiagwCVCpVifmJgswUcEw
	 N+3fe4ykHCPr/Fdp7Wq4pNYgfQRbz2w9Sj0wwYjfMLrRhNFd4lpwNBDjIKwwXUwiomw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="Si8Ev/ln";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A0F606A31D
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 08:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59A0F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Si8Ev/ln
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 5394DC01335;
	Mon,  7 Dec 2026 08:18:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3FFBF602E2;
	Mon,  7 Dec 2026 08:18:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0003111EA041C;
	Mon, 07 Dec 2026 09:18:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796631503; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=YvdCqsFrGskuQyMkzjVS2RtngdFKE0TyKb5PfMmntDE=;
	b=Si8Ev/ln+MLomJ0JCrlX4t4JsZ+3cf7zq6WdzK97nwmIjJTb/WPyZZnh2+NpNELsQvujwL
	Bn74TYsfwwvpmg9weJwBO+TLiqhTPVtSK5+DdDdOnHIRSLidVegLrMcqxXwfAX+25/BTlA
	lZHAwfcNpCe2oLrA/WA6cgf21LVo/OMoHhvUkrypbZMh8vg915UOALdsl+5IQ+NnLJyOts
	S4K8ShlaxCUUo+Al/2lbe/SRL/uFqAX0XXMk3w0JseqOpgFyuFZKlvfRN4c1UK1krjO1Qo
	gqwZrIH4NHyeMeleHv5WJKsFMFK45iUVmQJwMv/0kIcXakRbLTfdsYu2IsigQw==
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 09:18:18 +0100
Message-Id: <DNECPODF06JB.265KUUNX998V@bootlin.com>
Subject: Re: [PATCH] input: misc: max7360-rotary: reject zero steps to avoid
 divide by zero
Cc: <linux-input@vger.kernel.org>, <stable@vger.kernel.org>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: "Shirong Zhao" <shxzhaosr@163.com>, "Dmitry Torokhov"
 <dmitry.torokhov@gmail.com>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261205112916.18-1-shxzhaosr@163.com>
In-Reply-To: <20261205112916.18-1-shxzhaosr@163.com>
X-Last-TLS-Session-Version: TLSv1.3

On Sat Dec 5, 2026 at 12:29 PM CET, Shirong Zhao wrote:
> max7360_rotary->steps is only defaulted when reading the device-tree
> property "rotary-encoder,steps" fails.  An explicit DT value of 0 makes
> the read succeed while leaving steps 0, and the event handler then does
>
> 	pos +=3D steps % maxval;            // maxval =3D=3D steps =3D=3D 0
> 	pos =3D (pos + maxval) % maxval;
>
> i.e. a modulo by zero.  Treat a zero result like a failed read and fall
> back to the default.
>
> Fixes: 229c15e9a69c ("input: misc: Add support for MAX7360 rotary")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
> ---
>  drivers/input/misc/max7360-rotary.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/input/misc/max7360-rotary.c b/drivers/input/misc/max=
7360-rotary.c
> index d262931..ad7416c 100644
> --- a/drivers/input/misc/max7360-rotary.c
> +++ b/drivers/input/misc/max7360-rotary.c
> @@ -127,7 +127,7 @@ static int max7360_rotary_probe(struct platform_devic=
e *pdev)
> =20
>  	error =3D device_property_read_u32(dev->parent, "rotary-encoder,steps",
>  					 &max7360_rotary->steps);
> -	if (error)
> +	if (error || !max7360_rotary->steps)
>  		max7360_rotary->steps =3D MAX7360_ROTARY_DEFAULT_STEPS;
> =20
>  	device_property_read_u32(dev->parent, "rotary-debounce-delay-ms",

Hi Shirong,

Thanks for your patch, but honestly I'm a bit torn on how useful this
is. Yes, setting the steps value to 0 in the device tree leads to a
division by 0, but why would anybody do that?

Also, I'm not sure using the default value if somebody specifies a value
of 0 is the correct fix: this device tree node is broken and we might as
well stop the probe and return an error.

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

