Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798344440;
	b=bYKsVfcxsJesAQudUEzur6L527TCSbuCd4OHDGBKM3AI7WyJuM1eFuulyhk5YuZdThOX
	 ea7JTN5bMH4wRPg4b4qT70nBGlMrjFA/1rDjch5lgJ0Zumh1RFuDSR5ZRB9wbbxdoJNkI
	 tx7tWLcpFyI4Ya5XffurLKFBtwvJguPyoBgiNEV6D1Qfw1MnFIJwRWnhlCR4hNJwXnZ2b
	 it0DK14AV3fQoYX8YfgUv+8mVoVldqrH73P/YWlomYd9Wcy1drwTL40EZrSUGzglZVTI/
	 8hVzqY4SwTUpeyHq9cAQJHGVRxS8vqnXaki9qkL6SV/FDl28/v3y0Cha2wuvgW73gXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798344440;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3b/+To0I3wQuX3WN1EkigC1oq5hzLd2AMXYBalghCQ8=;
	b=5k1EABWX7WY7h2wUaFLkT7hk1yjc11NljblnQX9ELz2b4vhZFZyeMD04dy5CtTG7H3P1
	 oGfy3VzJshsoC1CCkmQsOZW357esr+u7M9eykBeDNwBv+CXQBNCIPQ0MhN+Mv/IPng+qS
	 cSZW/xY94wDS9aAxQxh8Uwej0k3a+JW09D+wyKwgePygIn0FeyR25VzJkcrxB29sUaFbx
	 8seF3eMbo9YRUi6pM++HRvQUCf/MRP1k3BnmDksuGLYWr916d0Sqt+yG5hPHwIAIo3TfT
	 kUfl4FgOQyHs2/2PDXGwoZxz4JNLyF7ftQjus7mxFLY105SJnxXbj/sYi+l6om3Lo8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUUQ+yN9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C924606A31A;
	Sun, 27 Dec 2026 04:07:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUUQ+yN9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7663F1F000D9;
	Sun, 27 Dec 2026 04:07:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798344440;
	bh=3b/+To0I3wQuX3WN1EkigC1oq5hzLd2AMXYBalghCQ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NUUQ+yN9M49G/wknixYYvjj7NwEKtOo3QoY1Uz4iVH054vNlmdECgR1sUBTCEZ0oz
	 jQXWplXqpa3QT5t5VTbwOHfal3qq1IaJLDYTxyO/dhx+BxuIvXEJkDkZmtCJKbDsuJ
	 nZe5GZAcpC14zR88QPrFFm9r0GZLAz4cO+pz8Zw9NXFbLS1xH4uly9NRr1NvAqQUFd
	 ZGAVN4THaKA72mcRdRu8tPY6SXXHO4rGArFA87f+AxLQ2C4BjDW/oXwo/ATJEoPRjw
	 U3s52npoAR8to+Y7X6lp6uaGByCW6NMCoSsJypj+Ev8VUhAFmKLD3o0DmEJaFeGFii
	 ez28qbd3EefKA==
Message-ID: <sashiko-outbox-289355@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 14/48] thermal: qcom: temp-alarm: Support devices
 created by the PMIC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-14-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-14-b3488aad9392@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 04:07:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] thermal: qcom: temp-alarm: duplicate qcom_pmic_get_base()
  without reuse guard
--

commit b84c7667ec020effa632a3f9d1d7417b6d9765d3
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

thermal: qcom: temp-alarm: Support devices created by the PMIC driver

This commit adds support for MFD-instantiated temperature alarm devices by
reading the register base from IORESOURCE_REG, defaulting to rising and
falling IRQ triggers when none are set, using a fixed IRQ name, and adding
a platform device ID table.

> diff --git a/drivers/thermal/qcom/qcom-spmi-temp-alarm.c b/drivers/therma=
l/qcom/qcom-spmi-temp-alarm.c
> index 9fb63fa36fa73..4b047587fe305 100644
> --- a/drivers/thermal/qcom/qcom-spmi-temp-alarm.c
> +++ b/drivers/thermal/qcom/qcom-spmi-temp-alarm.c

[ ... ]

> @@ -777,9 +777,14 @@ static int qpnp_tm_probe(struct platform_device *pde=
v)
>  	if (!chip->map)
>  		return -ENXIO;
> =20
> -	ret =3D of_property_read_u32(node, "reg", &res);
> -	if (ret < 0)
> -		return ret;
> +	res =3D platform_get_resource(pdev, IORESOURCE_REG, 0);
> +	if (res) {
> +		chip->base =3D res->start;
> +	} else {
> +		ret =3D of_property_read_u32(pdev->dev.of_node, "reg", &chip->base);
> +		if (ret < 0)
> +			return ret;
> +	}

[Severity: Low]
Can qpnp_tm_probe() use qcom_pmic_get_base() here instead of open-coding
the register base lookup?

Commit "soc: qcom: spmi-pmic: Add a helper to get the base of a function"
added qcom_pmic_get_base() in include/soc/qcom/qcom-spmi-pmic.h, which
checks dev_of_node_reused(&pdev->dev) before falling back to the reg
property.

Without that guard, an MFD cell that reuses the parent PMIC node without
providing IORESOURCE_REG silently reads the PMIC bus address into
chip->base and accesses unrelated regmap offsets instead of returning
-ENXIO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-spmi-pm=
ic-flat-v1-0-b3488aad9392@oss.qualcomm.com?part=3D14
