Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459318;
	b=gyss+dY5bKx/Ykmg1c5oZOG8BUOXz67ooHiMG93Jfm7VjqWhWGody+Z0JH1/5b2CiLtQ
	 c7eUw3i02px5lF+QYhTq4ZSF8+al0utXM+0kutXStEbAcMrQ07iopRz8apzebKafGS7e+
	 7CUx5iAaEiizyrRE6QUFCrF7snTDnKZIBEqIVy+sUPunmeIHH3pmXPCzpFQwLY5Wj1rdP
	 0fUNwuZO10sIezw+4BmTCrnrbAR2DlNo4Z243j9pVzYnQ5tH+fdIq6HFoZm9Q2Tesd2G5
	 dNhXaGjWjYqrqRP/5d2AWxrylTZilxE0v4MUR0mx4Lj2ZXhOpTzYT21iHOmYMi9oaRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
	b=aav2vvFzBwN0n60im0upzKR43QGnuaF/FObr9UB3Whyn+aitCVa4bCze/onUi7qDzYzx
	 S5g7ycKVdolTgzu3GR80ek+lKYFm4saISyxM3qWADsQkomOFdC/BCide7rcSxeHL/DM4l
	 93SGp6AkX7+UbL+GF+7IUoAwrcfiJEjMy5QJz1qNk6DDTrl1p0m5RFJ9xlElzjDWB0BuC
	 nMMvzC8SHtN6EzSi0M1gxpocaznrKeb0/Fmt99s7j9CmnDZGlJsba/gvKyRML7ANZeYYy
	 ir5+aUj+Z3PcEHfQ4WZfTQABiQn6Hgcj35B2MELoLl1kfuPzUn2Neh/s5WB161JCbvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKARfW4+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0151606A685
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 12:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0151606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKARfW4+
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-681fc996204so4163278d50.0
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 04:01:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459317; cv=none;
        d=google.com; s=arc-20260327;
        b=Brr13BBy4NPCjh+1kqIx1ekyCAAnzapm2wd/FuTVxaSw24Giekxg4GJ/YT4XaWHKo5
         DoqTMZ+hjX5y8eGTLVH4ZRJTM6PT3Zz5rG80kpJeWA9fqF1VwJpMjoK+zoehM7cT6rIk
         hU4y8yYSOuFncl5t7ZeD0YHp5PD66xTE4oApn3x6ruL6pCK2ukloeEwvK0Hdo/OVU6h4
         uklz4QddOlHNnbrNIknco51ij1aWVoYxo6VyYS0WbtV0RXj587sMH55HH8DychXQdOhI
         H9K2eIzT1dI6ktO9xuJMucwyT8gt65nugyspAwn1uzxEAcarLi7R1vNne134yjulOSCg
         W2pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        fh=hUOuy30kBa8mOhN/dggmHcXQBqwUXHpgOzlfw0Wnlq8=;
        b=HMdpYBuAehpFGKIpdO2RLSmaCHZhG/ShzPP2F/1b5qbNv2JKQ/8pWPjzKS7RABWg+C
         WrQDiXJPiHpyaadWNhAIdC9Nuly6hIji2I0ROoZB+8P5bBG2eY7efcXGQoIANIsyTFT9
         b5mGUKf/1btw/PdmC/Km4px7rOEwu3bV/HjQCE+7AjZ58fptKqTnKCG6hXGtjMlJo4DA
         DvU4+8jeIDHJZ3gpr9JZXj9mn1LYMNLw7hosEQAdlno+FASSDrNRI1ut2AE3GTDm3fAy
         tyTRx/y811OCBFKtp/SXGzCnsBVgJBekQ1yuIFuGT9fgA9KQeFvtvpdtrxCqJNg+7gep
         c3tA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459317; x=1799064117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=TKARfW4+iXvh2pR/38q7SFDrwNykuoTU4P7XAlrhT+GfaPuvjEQJqtm40D3KERZ6de
         sClwEe8CE3E/b1xZXjHtXhXzRaB5VgBKUM2xu7Sz7GbpA2S5/P+pdwRRme4AGejBvn+1
         6gfLEA3CMfBXY31sVigg5K0WliPJcIqxhD7DLttR1oFpnhEU4VJ7DpyuMPhXcM4gaxnC
         pjcupk8O7/xmjSYmfkBEvfCChN0o6aR8elP0E9fWtSzCVrW/R8udXV1lN3OCPjCvajfk
         6Bz/s4Dw8wyB2oGsgEbkSDW8D71ilhevQ3b1pFnMDTzdNXTK5fTdWuNIh2VZU7qpcP9r
         9hUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459317; x=1799064117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=XJW19AAWymnTT32OWtv48Pjs/VxVWqmH05yBmgNuIHs2Kj0uZsL1TjHW27Qs5LpHgR
         Nfy3N/jIY2PUv5wMZbeLrRRLe575ZepFFNIL5F5KltHC9Wn5+rd4///th0w4O2yV87Of
         rTbtQc1Gw7D4f5SXZwAuN7xxxSsZMMBZ4VKawGabwFsDCpgGv0o7UU5lI1rGsPsb9jA5
         An2v6uQZ0o/Y1zEKLiuiEq9BEMXjM6sFsVjXdpo0pDnaF6z3Xd4X24N3NIoT6XZrXctd
         h3Roe8Sm6QWHEUpUHV9iPCUIxXCkRysU/a7SYggEgUtM0oFk+SQnjkJEeLgaGmOoJQDR
         PTSA==
X-Forwarded-Encrypted: i=1; AL+hErEaLpEDTZfU2BjSQ0Bft2JpikLyl34oK0hrsS2sdjRV5Rk1x4iJB7Sft+ce5vN7b/xJkfhurtrfTGpkSQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGik63iVsVVyLAtr/uuELJxBw6xahpSIeAEyNC0iC/7kX0SOZmm
	UismnnDr9CbawPk7E/96/AH2OTa4yr38Htajc9nqh13dfw+ygTxlxKe+JJlp3e9KAmUzfRoTkK7
	nJD5FYumkI+lG/DGiPGPgUuBh/4UuBB0=
X-Gm-Gg: AZFdTZcCm8k5alnZx7KcNhNIcuQEqa46BOlaO5rjdB5cOrQhO05Xp/fEsr+cUsd96Q3
	LytK4uachw6agLMruL/twarouMGxWvhHqkti4Zq1/fjcZUOCyQk+uKl4PAdMAnJz2ARbkR7Rbzp
	SoWhGhCmgIUPwdHXCDxYvRJ7PXrKAfuKu8MplHPABTMmV7NTrJTldkzPTLWVamTRubZcU3bHENF
	j9W4nwDy8u3PyTOd1MOkS5CIhUkVzWDqAmi+NLXZKz/mwRVM0e7swsle7NBEqbLFp5/R6guRAov
	mUoCNDSTc9ASGLw+hY43cJfL1xQ7NnNYmlsMKjSkUZ2/qEvmZOK0/wWMPjEfbMA3Goi/MGUSiq7
	+mk8FwboNmQfaAz99r6UzussukPMDSvH9Mlkk/HRPWPwfAksh9pZ4d+xKafHoQFdS828uQLPoEK
	W/lH2GuPmJ8I5EjmqXiyPMqXxw8t3ee9jd9zmDCX7OxIGQKmuzN71e1ZwTB4p5YCyRGVE1VdTA1
	0v8+fkmUmHpbDoYyUMLqQmJ4+dPnAOLdnt2mL8DbwmAw8MSPjHEsxlNxUmz7AZBP89BIevw1Br2
	+mhxPcszIcimVhNdtg==
X-Received: by 2002:a05:690e:1919:b0:682:f1b:680c with SMTP id
 956f58d0204a3-6820f1b6a9amr5744454d50.35.1798459316680; Mon, 28 Dec 2026
 04:01:56 -0800 (PST)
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
 <20261227-b4-spmi-pmic-flat-v1-4-b3488aad9392@oss.qualcomm.com> <20261228112652.21317503@jic23-hlaptop>
In-Reply-To: <20261228112652.21317503@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:01:19 +0200
X-Gm-Features: Aa3M54rTrtVoq80pDXNL2DO73ViIgIvMGAanHyNvumClvFGdJ10a1ugBJRtrh8M
Message-ID: <CAHp75Vf5zCyiwsRDi4kr7WBqCK2amL0Gi68bMqP2tHnE7598GQ@mail.gmail.com>
Subject: Re: [PATCH RFC 04/48] driver core: platform: Prefer IRQ resources if
 the OF node is reused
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

On Mon, Dec 28, 2026 at 1:27=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
> On Sun, 27 Dec 2026 05:55:08 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:

...

> >       struct fwnode_handle *fwnode =3D dev_fwnode(&dev->dev);
> >       struct resource *r;
> >
> > -     if (is_of_node(fwnode)) {
> > +     if (is_of_node(fwnode) &&
> > +         !(dev_of_node_reused(&dev->dev) &&


> > +           platform_get_resource(dev, IORESOURCE_IRQ, num))) {

This might issue a warning message if there is no i

> >               ret =3D of_irq_get(to_of_node(fwnode), num);

This looks like fwnode_irq_get().

> >               if (ret > 0 || ret =3D=3D -EPROBE_DEFER)
> >                       goto out;

I believe if you invert the conditional order, you may make this less
cumbersome.

--=20
With Best Regards,
Andy Shevchenko
