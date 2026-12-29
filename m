Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562210;
	b=l/nWQPMYGvOWs/8euHHcaruaIkhkJCLWLHcLOIaHMYn1213TZtebJeGKCQGLX5ST6wXT
	 1riPTDWhA7KwyD26AGkXujuzOmmuJN68YUnDfBStbFnYVyF5zXjsOuiFYWnKhgdBGlrIg
	 +c1YTm1HjmR4q7mFubn9W83cV8zP2x8IuXl9ItQvZ/LtzoIe5YeuljVNX1xtggppj5xri
	 MIJtGqujQK0PepkBKxzTeKkVkQUrhIVa3JNLzw06J8o7MNmXW/t2RiDcmwbCo/97343Gm
	 D+Gme/DsxaMm36B3C9/b7YqSMj1tZ9jc80MxJL/wslWdYqWaeIhos0A7ekH4yLaOK3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562210;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yfI1tiMRpTJKVylRmiMMeUOMkufEXrN8XU3XXFo3pso=;
	b=1uyxyFiJTZvWCBuG6Fjsf+5Br4nvZdEsfcKAULcCIaecFG5TkPeH5CvfiNWI9qOOOej3
	 Fg8pHtKCO9fRS5jOQeh/OCcnt7V/ytnizggRL/jzJWLFXHOPLuUDD+OzmauABHSYNQSMK
	 36ygcW2WNm99w270pm4Cro3w0taP57FpSre94kt8YekMCmZwYilINOZsQovD3jdkrogJR
	 5A1Fh8KCny/jNZzYG5IPZz48mu4amyWSzoSy0N5g5lQSe+ElLtFlZWgE49/hFW9dQbr26
	 umCR38klbrR5k3HvRPZ9UNkc24ddB7/xpjuTHFqS+C+4fvTYSAPgNiu0F2UjFmsCaEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AljC4Iok;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EDD1606A31F;
	Tue, 29 Dec 2026 16:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AljC4Iok
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D89B81F000DA;
	Tue, 29 Dec 2026 16:36:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798562210;
	bh=yfI1tiMRpTJKVylRmiMMeUOMkufEXrN8XU3XXFo3pso=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AljC4Iokum7zHZ99h2nMma5yn/qZqGwx/KZrHfLYG6awCn4C996zyG/ORKw5Dpg3a
	 ljqY/MoH7LSq8Av+dpvBxYLMBsNqRSGZXJnEUEMU5YUOU3eQRthWdoA46sLKHdFsTJ
	 kedjNHiGuCwnaY6oavePJZYBkEpNmEBiUWK0KLkG8Wdc8H1c1JmNwFz1kGtpIR1zYk
	 /iNRU4BWTpGi0u3mudClvwHnasqIFVtf29C2sNPwJcj1JHvghA3YrzIsXwEcmhUmla
	 5qYkOy4RDGmYlG0ebPq6HPOcPjhlkw0M3r5xVb+/GdvVRagHGu5YrTInTHZREfeOyY
	 hRTtw7unPXJpg==
Message-ID: <sashiko-outbox-291817@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 30/55] watchdog: pm8916_wdt: Support devices
 created by the PMIC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261229-b4-spmi-pmic-flat-v2-30-93df25316059@oss.qualcomm.com>
References: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
 <20261229-b4-spmi-pmic-flat-v2-30-93df25316059@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 16:36:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] watchdog: redundant platform_get_resource() lookup in
  pm8916_wdt_probe()
--

commit f0d1be6424a4a4d008835bceb25b18a3aa8e26b5
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

watchdog: pm8916_wdt: Support devices created by the PMIC driver

This commit updates pm8916_wdt_probe() to look up the parent regmap and
register base from IORESOURCE_REG when the watchdog device is created
directly by the PMIC driver, and adds a platform_device_id table for
matching.

> diff --git a/drivers/watchdog/pm8916_wdt.c b/drivers/watchdog/pm8916_wdt.c
> index 16778c67d4292..cf13440df0ca6 100644
> --- a/drivers/watchdog/pm8916_wdt.c
> +++ b/drivers/watchdog/pm8916_wdt.c
> @@ -9,6 +9,8 @@
>  #include <linux/regmap.h>
>  #include <linux/watchdog.h>
> =20
> +#include <soc/qcom/qcom-spmi-pmic.h>
> +
>  #define PON_POFF_REASON1		0x0c
>  #define PON_POFF_REASON1_PMIC_WD	BIT(2)
>  #define PON_POFF_REASON2		0x0d
> @@ -157,14 +159,22 @@ static int pm8916_wdt_probe(struct platform_device =
*pdev)
>  	 * of the pm8916 mfd device. We want access to the pm8916 registers.
>  	 * Retrieve regmap from pm8916 (parent->parent) and base address
>  	 * from pm8916-pon (pon).
> +	 * If the device is created by the pm8916 mfd driver, it is a direct
> +	 * child of the latter and has the base address in its resources.
>  	 */
> -	wdt->regmap =3D dev_get_regmap(parent->parent, NULL);
> +	if (platform_get_resource(pdev, IORESOURCE_REG, 0)) {
> +		wdt->regmap =3D dev_get_regmap(parent, NULL);
> +		err =3D qcom_pmic_get_base(pdev, 0, &wdt->baseaddr);
> +	} else {
> +		wdt->regmap =3D dev_get_regmap(parent->parent, NULL);
> +		err =3D device_property_read_u32(parent, "reg", &wdt->baseaddr);
> +	}

[Severity: Low]
Can the struct resource pointer returned by platform_get_resource() be saved
and used directly instead of calling qcom_pmic_get_base()?

qcom_pmic_get_base() repeats the same platform_get_resource() lookup and
sets *base =3D res->start, so its fallback paths are unreachable here.  Usi=
ng
res->start directly avoids the duplicate lookup and lets this file drop the
<soc/qcom/qcom-spmi-pmic.h> include.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-b4-spmi-pm=
ic-flat-v2-0-93df25316059@oss.qualcomm.com?part=3D30
