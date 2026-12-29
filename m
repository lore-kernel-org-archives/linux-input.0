Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562572;
	b=lhi1mqqamnwHwpd+XeP6dByigUyfJNyEhXR5Dng4oZqt7Gwxb7uDvU1npT5+tcWuwgio
	 Xy448ZVN9tnhkmKdiT6OjtS/KHzHpChwJ2nqGdr4d665FqRIdGf1uGV7Lsh9rUMYo9qzd
	 NKgap6RQDCeXZorE9m6g6DQH1tm5lwtSzNfmyRsmAAb34gXJ88zzGXrd4fkCKcOEcPigL
	 +nx1CHqhIAL3SCZui0WLXMV4V3yKgUic8ML6CZ1i3ZYxBlCXIaD6dutxTf+ZNshcfWG3t
	 Fjd7WLe4A+0UxTFGdMI+52yQpoSylkjl6SDPTbuxKQWG5gtU08AWL97obZ4qUPDYMtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562572;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MlLvsAXMpMaZcJgLTcPY/nviaG5Zk6UOqCdJ9nMrWq8=;
	b=wBGlJTIxIwsmeJQhY/BByF2TctMPSO9LQvic+vgszAwltsJfbptXXGo3oR5j70oZNr9t
	 9wCU8jyfT4ZXsyRzkiBrcY3PM4QkMD/aOJg9EyycVlmrbbc9CCx+P1fGcoJf9J5w85NHN
	 cEQ76BmVi7kTIG/ca+AyWyPIhehQSlEEsLkec8J6YLvNDXalRcdVsfM8z5x41ah4Zxobx
	 zYh1M+Za0okF80ogqco/mcREskWr5HUp+6AnPytDkAycfL++FtyAQx1o0D+81xiGpoTei
	 hP8M2Pq+uKv47M1cQHKCxEs5bfBqE/o6wEA4wn8G/kiF3iJk6T+dxcGEn3lbJIEhv9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U/7sfAgF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 460CA606A31F;
	Tue, 29 Dec 2026 16:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U/7sfAgF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 285F41F000D9;
	Tue, 29 Dec 2026 16:42:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798562571;
	bh=MlLvsAXMpMaZcJgLTcPY/nviaG5Zk6UOqCdJ9nMrWq8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U/7sfAgFT2/BGyQL6Q16Y6C2bsFjt/1yyBcHo6WNTN88QKQeatUM7iZVmMbOxCJ+7
	 RRX3xK/14WOd0KSmbmhjCF0bX9w+w7CGSbhjhfuUoH31us78t9CRobpQIj2hqo+/aM
	 xA/fijBI2z/Q7bXSxUU6ct+QrWESNA/mOPMBKReC/oBaSvrnzdFbt6TtqnlMbtoYlt
	 458LyVINHG0xqsN66KcYjhnNmjQ4TwMXDd79jREdmmOQODqBd4pdb99VLyjGpjMzkn
	 yQvOd2goI2vlhp4cHNdwanArtCWgTIOP6AdoqgpLVYUNYKA1aEm4NRDa90QRA1f+0F
	 kQvDUY5ZpizZQ==
Message-ID: <sashiko-outbox-291838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 42/55] mfd: qcom-spmi-pmic: Describe PM8916
 functions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261229-b4-spmi-pmic-flat-v2-42-93df25316059@oss.qualcomm.com>
References: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
 <20261229-b4-spmi-pmic-flat-v2-42-93df25316059@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 16:42:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mfd: qcom-spmi-pmic: wrong IRQ trigger type for PM8916
  temp-alarm
--

commit c453d414fb0485e231c21ae5fb34a8c46842b4a7
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

mfd: qcom-spmi-pmic: Describe PM8916 functions

This commit adds the pm8916_cells[] table describing PM8916 subfunctions
so they can be instantiated from a single PMIC device node.

> diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
> index d18ebd0b9c51e..92f5121634c44 100644
> --- a/drivers/mfd/qcom-spmi-pmic.c
> +++ b/drivers/mfd/qcom-spmi-pmic.c
> @@ -258,6 +258,43 @@ static const struct pmic_spmi_cell pm8150l_cells[] =
=3D {
>  	PMIC_CELL_LPG("pm8150l-lpg"),
>  };
> =20
> +static const struct pmic_spmi_cell pm8916_cells[] =3D {
> +	{
> +		.name =3D "pm8916-gpio-mpp",
> +		.prop =3D "gpio-controller",
> +		.reg =3D { 0xc000, 0xa000 },
> +	},
> +	PMIC_CELL_TEMP_ALARM,

[Severity: Low]
Should PM8916 use IRQ_TYPE_EDGE_RISING instead of IRQ_TYPE_EDGE_BOTH for
the temp-alarm interrupt?

PMIC_CELL_TEMP_ALARM hardcodes IRQ_TYPE_EDGE_BOTH, whereas
arch/arm64/boot/dts/qcom/pm8916.dtsi configures peripheral 0x24 IRQ 0 as
IRQ_TYPE_EDGE_RISING because the Gen1 QPNP temp-alarm block pulses the
interrupt line on both overheating and cooling transitions.

Since qpnp_tm_probe() requests the IRQ without an IRQF_TRIGGER_* override,
qpnpint_irq_set_type() programs both rising and falling edge triggers in
hardware.  That can latch a spurious second interrupt on the falling edge
of a stage-change pulse, running qpnp_tm_isr() twice per transition.

Parameterizing PMIC_CELL_TEMP_ALARM by trigger type, similar to
PMIC_CELL_RTC(_type), would preserve IRQ_TYPE_EDGE_RISING for PM8916.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-b4-spmi-pm=
ic-flat-v2-0-93df25316059@oss.qualcomm.com?part=3D42
