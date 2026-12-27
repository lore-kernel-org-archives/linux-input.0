Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414641;
	b=dpNwHJZGLmC5vBwiOagd4vk2bukDHtM0NnaHBTgqe359QQKv1jnUM2B6Z33ToqS8oNUO
	 HfNsq457b61X47VCkT17T1KwiC566Q0hfHB81ogiPVdeTt+RWiGv5LjlS0f1tsMIQiM+i
	 d7cyjeDufb3mOwdG/v/mOpqju6zncjxe8HHpxvnHbTXy5NOOOuCoF2xCT3nCZ+E9dsL6e
	 TZqvhsS+jzftGmwHf/n+o1Q5VxyqclaiyW/aSjIknU3qYGRaN9K2vY/Fn55PH6XdqKJT4
	 WkLOr+iLEzbjo231D5voQnHS4a42GRI7BnEBFr5cH7RWxJ4MyhtSOtJHS9tddW1zwSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414641;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8O/8dfjfArJ+dkdpCMdGSMbkXYnLnu+J4ggsgeZ3HK4=;
	b=o9TlVSGsJJiPsZ7xJMcDmePPi8jTxVOsTPXSpH+OSDsoJMUixcRdBvtfaCkMfbVchbqX
	 rRBTP5MrS21DiVvAJUeeRrqy4jvKvaKKs2bR0Nz1AR5uzhKgRvlPX/I9W0CZ688LOivcN
	 hrmZ5z0teRMPtdogn2EI/hlFPOAL5r/fcX1cppnfWN2FUmVHi/aFeW5AF3Q7uSHTvqRAl
	 bVTuxN69y1JpYkvqTYGfcHAQu7T47GO2uexU4i72WCEs15BkQsGkg/xnocK3pmjnCuPXC
	 BQFghLNbrwMlMuc2xf+wydLhlqpb9z9yA+YP+3J3CoCRJ3IFIP3F6NdrhWykXhj0igg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUS1uY+k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE7F606A31F;
	Sun, 27 Dec 2026 23:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUS1uY+k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7572F1F000DA;
	Sun, 27 Dec 2026 23:37:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798414640;
	bh=8O/8dfjfArJ+dkdpCMdGSMbkXYnLnu+J4ggsgeZ3HK4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hUS1uY+kTjXU6an3XmQT4622nJkZ4EqlQ74IXt2ggCWlMTmcaAHVHhkeAT0KnLHTW
	 KiWi4DEOimPGmti4PYr+J2b7quUC0ZYLUvgeyfg1D5Kyshd+SL/cw/BO5lVDX5oId1
	 3OMqIQm6Gds8BtNvfwPPVN7Agg2y/r2/nq3abuJvVdkSoAmHiHJsI2LmHycqDcInKf
	 Es1gtcOPRIoLB5wNbCLN5RMbWN5BNo3AEimUrFrFfkbt1zBeEa+79G/HAWVe0d8Glr
	 WwwPbTYI9V/2pZ+SnDznrrulkxmZ73cNAH75HjcoYEjcwdljHDlIlnfgwC0rq3zYX/
	 kG3sxj6wP6P+w==
Message-ID: <sashiko-outbox-289877@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] dt-bindings: input: Add PixArt PAJ7620 gesture
 sensor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Harpreet Saini" <sainiharpreet29@yahoo.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261227-paj7620-v6-1-52ecb46c36b4@yahoo.com>
References: <20261227-paj7620-v6-0-52ecb46c36b4@yahoo.com>
 <20261227-paj7620-v6-1-52ecb46c36b4@yahoo.com>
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
Date: Sun, 27 Dec 2026 23:37:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: input: pixart,paj7620 omits per-gesture items in
  linux,keycodes
--

commit 54a566778bfaff3df817df7cfbb97ab283b7d00c
Author: Harpreet Saini <sainiharpreet29@yahoo.com>

dt-bindings: input: Add PixArt PAJ7620 gesture sensor

This commit adds the Device Tree binding schema for the PixArt PAJ7620
I2C gesture sensor and registers the pixart vendor prefix.

> diff --git a/Documentation/devicetree/bindings/input/pixart,paj7620.yaml =
b/Documentation/devicetree/bindings/input/pixart,paj7620.yaml
> new file mode 100644
> index 0000000000000..089e864e82ea0
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/input/pixart,paj7620.yaml

[ ... ]

> +  linux,keycodes:
> +    minItems: 9
> +    maxItems: 9
> +    description:
> +      List of keycodes mapping to the 9 supported gestures.

[Severity: Low]
Should linux,keycodes enumerate each of the 9 gestures in an items list
instead of using minItems/maxItems with a generic description?

As written, the binding leaves the positional order of the 9 hardware
gestures unspecified for DTS authors and restates the entry count in
prose.  Listing each slot under items with a per-entry description (as
in Documentation/devicetree/bindings/input/touchscreen/hynitron,cst816x.yam=
l)
would document the ABI order and enforce the fixed length directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-paj7620-v6=
-0-52ecb46c36b4@yahoo.com?part=3D1
