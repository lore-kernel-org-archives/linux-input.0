Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674342;
	b=z4c8Kw2mS8kAFIHDUYVo1qIGhYCwkHtVNB316FypC6tskYf2orhMRcIIXOl7CJ+ZYrs/
	 b3x81e5WGR1PVfEwuNmYRU9l7p4ErS95hHVTALxa9IXw+35wE+ZEqWy20HlOu1bbRWf6I
	 VBMBgn42MMQZpBY3KJ4FS1LMsfModGJ0tJVqDMKUHUCXyKjNAu0bN9XD1YtiY9LEVJU/D
	 pF+O0iueBQnWFlaelB9WiAUHM5fAnEX4Yo1E6TxbcQ3LBO6y8n8vL5aLfJh9SszeuDd5b
	 TOD0FKc1KwszQJBl6vzIC1i70a5pd/2KfbTapIl7WSe0X4UCmmYo2ODyNQ4ymjGHhsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=a1iQhX312UeLL2cAl2/7MUI280uWxraz1RLBUxCrqj8=;
	b=ge8iafpX6vyZA+8kO/9O2HL+vG9a8YZNsdMF2YSnn/3ArFAHwH1ftPEnAH4XqnZqrO8m
	 U/vgrWUWJrCoN65ZkDmIaSN/n+AYp/ngi/5NLCsZRJgfXWhwbHEaDKakcg/OO09xnaFtH
	 BScHe6Uqnl5tCcVqTKZbmll9LcrSrDF3M0J2wpZiro+S25suYGU0X3CzNYXLNV57Nyrw8
	 BolQITzxQ8Tsg0vfgAXc+DkM1s7eD5Pqo8RRhYbwEJWmsCfnT0FvWPi8hkIv6+kOaRk/9
	 lmk3R60oHkp1excj76sjvbRZSsr6TNSLdT85GGlHJJBztwVj9kMROfypMlFkgTtHVQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Z2o/aGJF";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D74606A338
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 20:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5D74606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z2o/aGJF
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so37686335e9.3
        for <linux-input@vger.kernel.org>; Mon, 07 Dec 2026 12:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796674340; x=1797279140; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=a1iQhX312UeLL2cAl2/7MUI280uWxraz1RLBUxCrqj8=;
        b=Z2o/aGJFg+RDfnzn5eAZqvp0TVMdfGkHez9TSvBn4w/EByc/L9q/pI9PDeHX7sy1uI
         xiU1EucvCnA5vYkzCDB0PLM1VpfoCMdxeoduNdD96pGMsQz6vaQZq3a6QVVmjjXwqPDG
         mGXaveJscw8KRsdsvwmOVTEcLoiMoedL9yWH5/QY5l8Z0+YCDWu0+37JzkdRaTiv/89A
         tMV4k2K8X7kHcq2VqtWtKU961lJwTbRc9iIv8go+me0TQ2Q0t4bsJaCut03ZIqP+RQGr
         L7VKSwAafnS7n/3OiR+cD5g1IvOSmHb3PHzEyA4Ch3eFaRGEBVselBpmHhhtvG1/RrS5
         D6Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674340; x=1797279140;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a1iQhX312UeLL2cAl2/7MUI280uWxraz1RLBUxCrqj8=;
        b=miTiYi3riQLFoPywLXAqLT3cdEyaMC4HjtIoQCqkiKhCQSU4jVw2xYusqZTygCpy9J
         10iQbFZhwoMINCF8jziJKBKkMORik0Qd19WzJ+GHFkm5PTpmkovlGEpRisi5/1sjEJ7A
         u1F0LmTC/y7FicrfgQTdbAriQfoXwkbItdCYs/7kO820TIUJug7oSXuYxkPemHM8hZ7U
         2sw0Jgob0ZJupcy8LlovQHOJpTPTXEJbqQf+UKg/QlfYkb0LWF0rywKnXfgjC7AI1a0E
         NX75x7PJXmV/XXS6UHdOamUwOs0wBtUK+fkh1Juc2Zse3DAiPvljSEsKx5E4Oyt7EpaR
         hR7Q==
X-Gm-Message-State: APuU4Z/un7BJA0Hk60ufB/BcSMLJV2MZCK3sG4r+Jyen5+kK76jT9Rc5
	YyqvXqm/kFPCszuK5IePRHhcPiiOJGnuI+eWq1BdJa8scmPedj5kcKaHWjlnFvUdbXQ=
X-Gm-Gg: AZFdTZfs0TVuzttj8JkejKsia8/J9dmvRw63J0ZjAByaPfaJmAi2hqmugBzR+4bHLGR
	K1yIWcRxQmXj3QnftN1ZSU7tT0aomTqZUB8wytvdgs1uULZF2dJR77mnN5zZK0KJDSVDSUvM+/5
	/g9+DrCDV2pcBSHnutWl9Gq8K5vrVfLWCAxUY9lZKgHg7vBCSsOs5IdTcQcKsXHJXYfuKdaJbD4
	80OkmKtKHLF7Ja+8M6FwQqmW4B0Q72WA6etPsJvJ9nSj3QkDv13jvPUy0frnrIyyP/vSo297dJg
	fXLUkQvtPKjqOgVA+Iq9X5vJKlqc316htB7rInxrG9WLbtVXe+0beXKl0yVsRC9k+nEVvn4NGcB
	mcCGoLwLU59wLgtyhytwmfJ0LrQW3iB1p1vwj3AmmnR5POCAnF5goJCAIiTpf2rHfp6spNK/oT+
	DvPCW52stePGAEJBQI1mzDxmyxPp/WQRCzG8IAqPkwpXju/nqFTBMk5S4NO68QU+Hte8jzN2HCa
	10YuaVoWM7TiLUHLPZB7jHUV9wusqVl3XCePlxxA8D4LaG/Qt9wNoARaOGncfgwf5vZwV/GG3RR
	fW5lvNKs9/nSptSVXDaORpyLJxZmhm9kio2TBA==
X-Received: by 2002:a05:600c:628b:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bbeb8dc56amr241499875e9.20.1796674340264;
        Mon, 07 Dec 2026 12:12:20 -0800 (PST)
Received: from [10.107.160.30] ([80.233.70.38])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c12652sm13030275e9.5.2026.12.07.12.12.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:12:19 -0800 (PST)
Message-ID: <b3fa802af9c1a18280f8855b92b236c71ea5b620.camel@linaro.org>
Subject: Re: [PATCH v2 6/7] arm64: dts: exynos: gs101-raven: add S6SY791
 touchscreen
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Lukas Timmermann <foss@timmermann.space>, Dmitry Torokhov	
 <dmitry.torokhov@gmail.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andi
 Shyti	 <andi.shyti@kernel.org>, Peter Griffin <peter.griffin@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>, Alim Akhtar
 <alim.akhtar@samsung.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org
Date: Mon, 07 Dec 2026 20:12:19 +0000
In-Reply-To: <20261128-lat3st-google-raven-touch-upstream-v2-6-1be5c1029087@timmermann.space>
References: 
	<20261128-lat3st-google-raven-touch-upstream-v2-0-1be5c1029087@timmermann.space>
	 <20261128-lat3st-google-raven-touch-upstream-v2-6-1be5c1029087@timmermann.space>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10+b1 
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Lukas,

Thank you for your patch!

On Sat, 2026-11-28 at 14:51 +0100, Lukas Timmermann wrote:
> Configure USI11 as SPI controller and add the S6SY791 touchscreen with
> its supplies, reset and interrupt lines.
>=20
> The touch SPI bus can be muxed between the AP and the AOC coprocessor
> via TS_SPI_SEL (gpp26-1). Hog it low so the AP owns the bus.
>=20
> Signed-off-by: Lukas Timmermann <foss@timmermann.space>
> ---
> =C2=A0arch/arm64/boot/dts/exynos/google/gs101-raven.dts | 50 ++++++++++++=
+++++++++++
> =C2=A01 file changed, 50 insertions(+)
>=20
> diff --git a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts b/arch/arm=
64/boot/dts/exynos/google/gs101-raven.dts
> index 7c4273796a22..02b19e39055a 100644
> --- a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
> +++ b/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
> @@ -47,3 +47,53 @@ &framebuffer0 {
> =C2=A0
> =C2=A0	status =3D "okay";
> =C2=A0};
> +
> +&gpp26 {
> +	/* TS_SPI_SEL: low =3D AP owns the touch SPI bus, high =3D AOC */
> +	ts-spi-sel-hog {
> +		gpio-hog;
> +		gpios =3D <1 GPIO_ACTIVE_HIGH>;
> +		output-low;
> +		line-name =3D "ts-spi-sel";
> +	};
> +};
> +
> +&pinctrl_gpio_alive {
> +	ts_irq: ts-irq-pins {
> +		samsung,pins =3D "gpa9-0";
> +		samsung,pin-function =3D <GS101_PIN_FUNC_EINT>;
> +		samsung,pin-pud =3D <GS101_PIN_PULL_NONE>;
> +		samsung,pin-drv =3D <GS101_PIN_DRV_2_5_MA>;
> +	};
> +};
> +
> +&spi_11 {
> +	cs-gpios =3D <&gpp23 3 GPIO_ACTIVE_LOW>;
> +	num-cs =3D <1>;
> +	pinctrl-0 =3D <&spi11_bus &spi11_cs>;
> +	pinctrl-names =3D "default";
> +	status =3D "okay";
> +
> +	touchscreen@0 {
> +		compatible =3D "samsung,s6sy791";
> +		reg =3D <0>;
> +		spi-max-frequency =3D <10000000>;
> +		spi-cpol;
> +		spi-cpha;
> +
> +		interrupt-parent =3D <&gpa9>;
> +		interrupts =3D <0 IRQ_TYPE_LEVEL_LOW>;

I haven't looked at this in-depth, but noticed this one:
All pixel DTS files use interrupts-extended. Could you please
keep that style.

Cheers,
Andre'

=20
> +		pinctrl-0 =3D <&ts_irq>;
> +		pinctrl-names =3D "default";
> +
> +		reset-gpios =3D <&gpp26 0 GPIO_ACTIVE_LOW>;
> +
> +		vdd-supply =3D <&s2mpg10_ldo25m>;
> +		avdd-supply =3D <&s2mpg10_ldo26m>;
> +	};
> +};
> +
> +&usi11 {
> +	samsung,mode =3D <USI_MODE_SPI>;
> +	status =3D "okay";
> +};
