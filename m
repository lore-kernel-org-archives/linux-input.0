Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459704;
	b=l7t94Cj6A+5/WqBXK2P6AG0lULW19vENg0Pn8E38swfA7M6HUjl6Hxdl0naIez6P87MP
	 aeRQFoQVDB25he6CVpwDlyl5NZuWexvEtE/hkmzi24ZEuxL3aGi2eq0AWbyi+N3Edk3Tx
	 Cr/cjV5O3DO1veGXBRy/WBMci/oe7etwCtxvHJVzPMKWtW8z2XdBwLN8aK38k1AEjrOme
	 laTHuwHO3aYfM8HZxCPoY3oLm29ZS6+llYpe6kJT9LY3uH9QykpEhb4Wfgke7bcWYZNpu
	 HUrb1adYVRuzu8SvzASiF+BjWF7Q6CQS7vMsN+E8PcxaG0NhCt7eVpVotE9RW34rOGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
	b=QZPcCn4JiHqfjwLPk7UCzf6GfEAZfaf4hsKU6KdMriW2pY5tlg+q+FKACfMez/bZvJp/
	 Uz+XS4jPsH9D6xtTVRZQxegOJCmSQejzw6DHerOCk63uNpnHdRS3n6wBOQRZzTk3Y1mkt
	 5eWwXlHgM4522cjsBy7QdvUseSS/ZWE4tagpx9vVSl/3yjlrvfX8WHjo974r4uwwf9YXq
	 lihG53gv2al6pdsgxk10jneQIvtZVc5MKP0BL13ytkF32LovQxPJBCJ8r3t9NCqlNJXaE
	 fjV7uVq8xtaLI3pULwp9Gxkau4kGnw/mWzbK5L5pFiVfG64xgXxyoDLHKhXh+ZNQ2OQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E70606A68D
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 12:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7E70606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-681fc99628bso3548129d50.1
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 04:08:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459703; cv=none;
        d=google.com; s=arc-20260327;
        b=sDOn6SHevLoy8/zJ67hDuSWnzTw/tS0cCBhVdUHMrKZ1EcB7/CEfbX3hgabFXd21YF
         kMBxLT0u85oNi08zlkc1F7mn81pfGzTbSx5drNDsRAQVZkcUd4ouTaQSZ3RlxBDEAMHM
         UunS/MdIORTnbs9CjrnZ/aRMGBuB1o8nfOU2ZQZe07g23lV/AGRhHf1bbH5Gl6vMCvs8
         pxIt6UiPyiXKiLEiEBR25PJLWWFTxQyh0Xf99UtbtpwIcsu21FG9WfepO5agJDxVSknC
         6tiyqXrnSAACab6I5zLrJPXmiurN6jTbDSFjCwQ4NrILUoLx8VVKOIdhJ257YCuSrbx7
         uFSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        fh=KAnD3MT3BDq/GqAmWnK1rJkXT+TgY31ZWVPsECl/oHU=;
        b=fGiRW4HZo6o0nw3PDmHANLwp1+C5fykn4lIpJFKvAhydwyfIbaKhPQqN7dk8RCsLrH
         wwV7t4HPksK3LcXmrXkzjfUfB47ig1IRWqaHz/2P9PUjfz/MV5CLGJXWU7si/PVD152T
         JHMNLbbFlQScUsNOM8N/lA6kNbC3r9MRhajDb5zj5c7XHMErP4BMmN6s8Dtq8dkeySw+
         5TmWe3RsWNnQki7eJSft+iik6w/vebyI+Lidn5Uxu/ID47U0Yp7u2/WvUXo9/m1GVpvO
         to/V2giEmw9nSeFKoQ5Tzf0DA2Nikr5PW6cPv4FFI2f/l63Wf4MlRQDzJ2sliSK/gYg7
         Bs5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459703; x=1799064503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=RLppBd3++Kk6S/uoWFMNw0WnSWqNVGdebhN12IyTQ2ElSCH12Zom+/DFJ0e7+SVfJb
         ZIZImFVWX3WpXqEEe3YZzark0rZGy+ykrVbsXs9ZQt0fjeP/kQz4SeSvyG9PXl7kxqAT
         agZKtUBfPcn4AeC8gdIff1Vv0ig9R9OmGYQF2wRI7MlLE978uHI+DA+iHLLOhlYTUqh8
         oJtZvipV/Na/lZkGiqiAPQCztbbuBdRJHkrEYLA4WbVD9qkXDvXFUQizOtLSfa/AY31W
         khUzJ29ZQz9Nxrtx+1UcNig07EvG2Ql3KV2qFuXkoKKV8UQX4/Xn17yhqbl/S84C/wfN
         RezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459703; x=1799064503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=vJE+laq0UtrVwLTDVY3NMjjhK82eoy2bvFTyQiAJTYx3zlZcX/dRVxbNO/g4dHwr4m
         4bN2W2GO31/002KLwlX4U1DsbgI1RVK63U7TjdR7G9+Abi524qSOfGFIqmahuWLRXUpn
         3+N2MDMiMyvkDxeivtU1udvtNQ8UrRQNUXpQJFm3IZlJxxkgkw6wbNJKW/ZA1Fpe7T/O
         DgkQtaotbf8H218aIIqb3HXLokhtWas0beoEIxIKqbwzKnobkIlEvMXKOzRz473W/XS1
         8CwpBUNB6tnvLYJ7Y8f3G0vhJO0aZg5/fv+ZOhUAttovmdI8XvFKGdXqlpwPRPUmLUMh
         yMWw==
X-Forwarded-Encrypted: i=1; AL+hErHk0IY3De8NRVuecz/tHdII/mJ+lRzT+5U9uBcCnig//ISO5i6VyKLnm6ZWGx1boTEU6/D1fZDYpPp3XA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEFwMSVl4ysI4SlRJxWSJtbnAkxWCjtGN8EI1xEZXetE+I1V1MH
	Hj3xd+yOG4fJJvq0uTwtXfgJ58u0kMz36NtB3c9GH+VjqEOi8ZifZbs9WHUI+9lUuWFl3b7WqpW
	0ntkB8NIWHEE/00OA6xeADNHw+pqwB54=
X-Gm-Gg: AZFdTZcZ2hNnKDrYosawFBiFLikkywOailh6t6QZZzs6WPsd301Le7qtUsx0JmUsZJS
	6OusUiQ8Pp+F9qDsvboQyoHQVlxkz42SZyNhmY11Awc/dIK7UrZgZSQNoxDYCa2ybx6zjaDszCi
	iJk2at+pbf2GHKcMqV0fn/lTtOFqE96NdmAF8+14i7JZZUXQAxoJn9hR9tNaqtMBgE6eErYWIgN
	txgAsiV4r9e3FxmgbOjAQc4JjdIP3Vr4ILnL1k2LOlYE9bWKrnB8Q4fMFhcSHC8CBbTAkzPlVmS
	iXix2K/BMmo7gtOBZslZ4KLkkiTBjA73g+5AbnS4ifAmI8fSLqrGF1qSs3/xAIDWPD0ACjH/818
	ePs+IZl34ZWVrj4fLJwUM652sDcnI/rwxd6rT8oZhB1NALXDDCSkzRU0dFs2niaRHE5ldaQmI+e
	8ahI0e7Vu8tPtoY2i2bJcJCsszjRdrkzxi0haUnlAuyCxbObg/xABmaHngDHD1LRcYik3U18PKD
	YIOI2XQMQbDKuMHWNcFC/18dQF8Eoaa7AehEF9PNNfEFCC4x9DUfc/uFJO4gYGeLDROF5Of7T3M
	GdXXjRwSQm2AugP9kzBiJuI23uDasDsLyy9T524=
X-Received: by 2002:a05:690e:4006:b0:681:f5f5:3ea3 with SMTP id
 956f58d0204a3-6820eb723bbmr6153248d50.37.1798459702649; Mon, 28 Dec 2026
 04:08:22 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-5-b3488aad9392@oss.qualcomm.com> <20261228113320.30109780@jic23-hlaptop>
In-Reply-To: <20261228113320.30109780@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:07:46 +0200
X-Gm-Features: Aa3M54pkHcfDxmNy-8sOirGOKkkxZTpWqf2ldsrdy3S4no96dvfQP_tazPZ7-cg
Message-ID: <CAHp75Vdtm6hwy_DwNoeb0vxKgBEQRX61Ey2N_DTh9qqRsJtLgg@mail.gmail.com>
Subject: Re: [PATCH RFC 05/48] driver core: platform: Add platform_get_match_data()
To: Jonathan Cameron <jic23@kernel.org>
Cc: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>, 
	dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Sebastian Reichel <sre@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Nam Tran <trannamatk@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Jaroslav Kysela <perex@perex.cz>, 
	Takashi Iwai <tiwai@suse.com>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
	linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:33=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
>
> On Sun, 27 Dec 2026 05:55:09 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:
>
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >
> > A platform device can be matched either by the firmware node or by the
> > platform device ID table. device_get_match_data() handles only the form=
er
> > case, so the drivers which support both have to look at the ID table en=
try
> > on their own.
> >
> > Add a helper which checks both, similar to i2c_get_match_data() and
> > spi_get_device_match_data().
> >
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Good.  I've asked a few folk to do this as part of various driver submiss=
ions
> over the years, but it never quite happened and I never got to it myself.
>
> There are some sashiko comments on possible use after free, but I think
> they apply to paths that don't matter for the ways this will typically
> be used.  Maybe it could be hardened though so take a look and
> make your own choice.
>
> For me this is good enough!

The very similar code was already submitted as a part of some other
series (and I believe Jonathan in the Cc list there as well). Since
that one is not an RFC, I believe it has more chances to land first.

--=20
With Best Regards,
Andy Shevchenko
