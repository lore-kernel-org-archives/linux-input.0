Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309357;
	b=J1CYG4JWQpN0zemmeJoX/N74nGXhjMl3Cix34tUB5yuHS8B7Xy67vcCmpb+K55LaI9m2
	 f02muMAG1AsedVAcGkdI+h6+85XixTBwjGltzVy6m5P25UfuGjDVtTBFWEfNjOzQtYzZv
	 QWcRYaojrqCQnHhl5yKuCVrAayIvnVIOuWWdKq1Aedk3qWJ+NVQT/VFaxaugjP6tSDrPg
	 Kq3xbSYuF7rFQrB6mhUwho83IvgMW+e3BmdTDPcBgzNXR0/AF9Q7BrjK2j7ZqS35kM08e
	 DqW3lnEaMa0l2+ZeBGMuCwvZ9H03cGLml4cvvTQRAU/jIgloujI1QQy9p5nEOGKjFvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309357;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K6Rhm800YNAfJ+9nqrR37u75/ytXVunEACt94RysDwM=;
	b=DeC/rdPkbQEgIoVdTOu5T1p5Cm7vU7kZ+Mxje5C8m9DbatSHQ9uWfe1Ih3T6EFYMuNDm
	 wxF8DzRCCd53yOx8fJ2hjBk0EcA5hA6oFz1OTHoNd6jT7lWpVwUncm99pnk39rAN/XEJe
	 hoaocvK67XTgpZVjjx+sjBJ6r+cwbyhG8YbC+kpGs2Iy7tBF1UoG0iMcz0H5G50j5lIrq
	 6pUs7hSbsnXKVadq/kqYC97c3Tc27rjdWxvdwFok8z2sZTwYe/JgwJVBXXLtBgVu8YLEP
	 vlxOVTaGiLuUDLW/9PjiSyN/X2serKViRopq5yoTnX7AZcJUeYJJFUcTMVAagkKaiIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+mtsKpH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBBE606A31D;
	Tue, 15 Dec 2026 04:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+mtsKpH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CDD11F00936;
	Tue, 15 Dec 2026 04:35:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797309356;
	bh=K6Rhm800YNAfJ+9nqrR37u75/ytXVunEACt94RysDwM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f+mtsKpHsu7OqZtoQW/V+MMipQhB3MdoL/36/JROiK8W6xvMfuqA3cYfFYWWNUHDS
	 z7aHpYh+7beIz0IgzB3LodQTsd0+W1320mss5+iDqKK88swbjm2wAw8mWJWwne7xxl
	 7EPqH1SqvvT4nEljMbG5h9kyZjrFYy72LHZn0PmuAfFpCwQBIM/UulUllqQq76tU/q
	 tRBVzKKJZJcMLGmQq+nEEayAlx2Ikf7cTxAxuuKwD+nNdz3E4ZYTox190QGIehI9mu
	 5Gy1Zq92TWJ43MvWJx6S1pqvHqP4PtMI/jwEBOudO/GXOgejvQ+nWa0gZQxTrPH7rg
	 9PXHlo8fLAifg==
Message-ID: <sashiko-outbox-269985@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 5/6] Input: touchscreen: add LG SW42902 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abdur Rofik" <rofikcoga@gmail.com>
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215042726.73674-6-rofikcoga@gmail.com>
References: <20261215042726.73674-1-rofikcoga@gmail.com>
 <20261215042726.73674-6-rofikcoga@gmail.com>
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
Date: Tue, 15 Dec 2026 04:35:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] Input: touchscreen: TOUCHSCREEN_SW42902 Kconfig omits
  COMPILE_TEST
--

commit 97f06c6eaba82774accfbc3322928eea5c7c8705
Author: Abdur Rofik <rofikcoga@gmail.com>

Input: touchscreen: add LG SW42902 support

This commit adds an I2C multitouch touchscreen driver for the LG SW42902
controller, along with its Kconfig, Makefile, and MAINTAINERS entries.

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
Should this be "depends on GPIOLIB || COMPILE_TEST"?

sw42902.c only uses devm_gpiod_get() and gpiod_set_value_cansleep(), both of
which have inline stubs in include/linux/gpio/consumer.h when CONFIG_GPIOLIB
is disabled.  Omitting COMPILE_TEST prevents compile-testing the driver in
configurations without GPIOLIB, unlike the other GPIOLIB-dependent entries =
in
drivers/input/touchscreen/Kconfig.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215042726.7367=
4-1-rofikcoga@gmail.com?part=3D5
