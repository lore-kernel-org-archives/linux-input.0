Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796602832;
	b=IIUewRYJZpBIshX6uKOmpzuNS91DNWQX/GVyQ3fBzwQ9KJWl/ZjD7R69Rj7fTPpTlO5s
	 q6dSor3et05UX7igw+AbrMvIRAplKS1rpNZW2YJBarifwWT5xUtcFmrKKJ/IxwmEld44j
	 yrzU8mujZwOpaZwMwtjMcto3qCNA/D6yw62pHBnelObWGGtS74FdUpi7mtMoGpjxnSfhJ
	 JpqH3HDtVmJAm5763bQqdQ7Jh3zhLvp7HuIek7LmsQdaUabVQpLaciLPf0p0tRyGa73b3
	 i2/klFubS2gKjG+bE9Js+W2VbhBgWxU5jVzDMi/F8/i4lCH3zC4AIYUuzoA9a0AI+wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796602832;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qxjlZkGAa/cfDI4M2wTVNtpVsxk8+OP4yXaS589QAuo=;
	b=nOnYnOOrCrmmO977iCCeeD9frCZr8id2WhYpWhVYL7Vdbo92i3B7AN7NWnlw/gTAkDmz
	 rssrirUin7ZJfbrGJVptrXkcqNyQmXoDtrH/h3kMri+mSmlJiKQcEVuifvCA5xCRY/0gf
	 17ysj2DqwkaKHY7466NcvMJQ2t2lulOghvoquQ0PlZlKc7qE5qJhoccuvUbC1FzRBrFK5
	 wlrTcQiLmuIWoJx6c7/70uXXdrh2+CCR0o3h56ro19eMItdVha2kbPrp8GtXqP6fJdR3l
	 3FRvvE9qiqDCwpHXPGTL4eRYCSSt/gVCpWtspqubzNXK5th1QER9BDbRdOrpTB+b4nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gou5xnVv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BDC606A31F;
	Mon,  7 Dec 2026 00:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gou5xnVv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 055D91F00936;
	Mon,  7 Dec 2026 00:20:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796602832;
	bh=qxjlZkGAa/cfDI4M2wTVNtpVsxk8+OP4yXaS589QAuo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Gou5xnVvZm/jqybD5+WaFpD2bREh52sOPRInfevgXJIHfc7G545BjM+5fFzcZSkDp
	 5v5roGT8EggM95w5fR0yHsRKR0WQyzhbk8GRlQZMtbyyjy1W3mb8CQNo1eDYbGz04q
	 k1NQvXvAb7rLxLlXt6sqxDtzmomJdIm9Z9mWECfNivmqFvDRQiehPRHw+3sG85cIPs
	 99NtFkfutgWpHYF5tewsFoJJv948uIIVlITE52OHEQ0THCXekEUb1bRGt5XWrUAMM0
	 0suHmkfd8QGOdpIzNWICGkeSb8Z3muld2nD1tolw+PVrnH1V91RhbGlfBnCsCfpBmV
	 XgFzu5kMVPCvw==
Date: Mon, 7 Dec 2026 00:20:24 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: =?UTF-8?B?TW9sbsOhciBNw6F0w6k=?= via B4 Relay
 <devnull+matemolnar88.gmail.com@kernel.org>
Cc: matemolnar88@gmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Mark Brown <broonie@kernel.org>, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>, Lee Jones <lee@kernel.org>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-input@vger.kernel.org, mfd@lists.linux.dev, Aidan MacDonald
 <aidanmacdonald.0x0@gmail.com>, Alex Bee <knaerzche@gmail.com>
Subject: Re: [PATCH v7 1/9] dt-bindings: iio: adc: axp209: Add AXP192
 compatible
Message-ID: <20261207002024.7ddab4d4@jic23-hlaptop>
In-Reply-To: <20261206-axp192-v7-1-0200fc77da53@gmail.com>
References: <20261206-axp192-v7-0-0200fc77da53@gmail.com>
	<20261206-axp192-v7-1-0200fc77da53@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sun, 06 Dec 2026 04:08:53 +0100
Moln=C3=A1r M=C3=A1t=C3=A9 via B4 Relay <devnull+matemolnar88.gmail.com@ker=
nel.org> wrote:

> From: Aidan MacDonald <aidanmacdonald.0x0@gmail.com>
>=20
> The AXP192 is identical to the AXP20x, except for two additional
> GPIO ADC channels.
>=20
> Acked-by: Rob Herring <robh@kernel.org>
> Reviewed-by: Chen-Yu Tsai <wens@csie.org>
> Signed-off-by: Aidan MacDonald <aidanmacdonald.0x0@gmail.com>
> Signed-off-by: Moln=C3=A1r M=C3=A1t=C3=A9 <matemolnar88@gmail.com>
Applied this one as independent of the rest.

Thanks,

Jonathan
