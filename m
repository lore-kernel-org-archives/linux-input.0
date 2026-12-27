Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798344884;
	b=uQC/PQ5nyfa2TwdFMXTvZ/JbbD6RYhQsIAg8v55qa7t/ezZJZtNQOEvR/DwPqK2PfZ2x
	 /v/COYtWN4F7qHovDANUj/xLRFKg47NZTklubzoT7O+Fa6ZfYd8KYy2/CEn1MbvkN6rvQ
	 +bZFfYucGiFY6stRevOmVP8rHakIrK35jVbLNNXGCShsMyzbADi1mZeyF6jpDRGW6W+IY
	 SkIAeK8BJ8HZ6O0ABH2LkqAR7fYE7cwhtl364vrcs3pcwMCaNrrCKkL2hNMfRxOhGIe8V
	 WobFFWAyhb2Wz8e4mQROWpDZfNCxUcGIoeB/fHBe3IyuHqqhSPUb8Qn6oxhUkB9sOcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798344884;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WkQXcnEUw0nwsKZV+VEMhnfFftZNNHc4hWJLpAU/upQ=;
	b=VRZTYew24phVB7V9Mlcrt2rVhFWi+pd7rRJpiwOqO6+iTcOBwzE071M5sxWKPfkF16o6
	 ACBYlYZf5HGxDox48UgO8pIsmbXmr395Diry92ixp2yoUXj6JYkTBTFmXRiolznUqYvf8
	 GU6Cf6aLT024q4btMo3miFefzwiFiFyt/9GxYopyOcZ9ZjoXhPrddWReX1/MMs/PFmWC5
	 bjXEP+pKnXwrTpPcpQKVoJoub3Yg1CEi++IJdC7SnjdELu5cR4UF7B/4NluQ4vYztkB3m
	 0suovf3L8DTenEAu3i2GuZLj45QTcNZhkdwztYa2vN9hlTBHO2DI60TFanjjVt1UMIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vcwoj8Z6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 305EB606A31A;
	Sun, 27 Dec 2026 04:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vcwoj8Z6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61CF91F000D9;
	Sun, 27 Dec 2026 04:14:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798344884;
	bh=WkQXcnEUw0nwsKZV+VEMhnfFftZNNHc4hWJLpAU/upQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vcwoj8Z6Nhvjp9Lx+GMnkxiY1Du5ZJ6QjUoJC8bmn6rJ60Q0zDOK9Vx8IM5KGevcp
	 q19rlg8HUzFxLEasQzi2Gh1M0fo4gSfMO6TfRtpGzInQfhJ6+BPwlQV+lSnEVWkucy
	 Ua65m6St+AH4XvWwjeSDI6vg+2x1YyKisu/iZgVygDbF40MQ7Px7jtl2hCqodZQWF8
	 ehjUfyaw2kAjZoJQYkMObPKAFLkCmuCJRf4gv6WPNfLBhuINgwd58GHHfPUuRUyq37
	 JIFexNODa0Ete1SCRvOSkXuahrcuz+/d5F5UkxWD+X9Ff3OtbNvtfKVt/Hrv2sEko7
	 VRFAYW1Ct9B8A==
Message-ID: <sashiko-outbox-289385@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 30/48] mfd: qcom-pm8008: Fix temperature alarm
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-30-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-30-b3488aad9392@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 04:14:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mfd: qcom-pm8008: QCOM_SPMI_TEMP_ALARM still depends on SPMI
--

commit 7cf6ab98d5f127d928a9ccb1f429595e11a25386
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

mfd: qcom-pm8008: Fix temperature alarm

This commit renames the PM8008 temperature alarm MFD cell to
spmi-temp-alarm, shares the parent device node with it, switches its
register resource to IORESOURCE_REG, and sets a zero DMA mask on the
parent device.

> diff --git a/drivers/mfd/qcom-pm8008.c b/drivers/mfd/qcom-pm8008.c
> index 8cdf4fa5423ac..d741fc5447ca6 100644
> --- a/drivers/mfd/qcom-pm8008.c
> +++ b/drivers/mfd/qcom-pm8008.c
> @@ -161,13 +161,13 @@ static const struct regmap_config pm8008_regmap_cfg=
_2 =3D {
>  };
> =20
>  static const struct resource pm8008_temp_res[] =3D {
> -	DEFINE_RES_MEM(PM8008_TEMP_ALARM_ADDR, 0x100),
> +	DEFINE_RES_REG(PM8008_TEMP_ALARM_ADDR, 0x100),
>  	DEFINE_RES_IRQ(PM8008_IRQ_TEMP_ALARM),
>  };
> =20
>  static const struct mfd_cell pm8008_cells[] =3D {
>  	MFD_CELL_NAME("pm8008-regulator"),
> -	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
> +	MFD_CELL_PARENT_OF("spmi-temp-alarm", pm8008_temp_res),
>  };

[Severity: Low]
Should CONFIG_QCOM_SPMI_TEMP_ALARM in drivers/thermal/qcom/Kconfig also
have its SPMI dependency relaxed?

CONFIG_MFD_QCOM_PM8008 only depends on I2C && OF, while
CONFIG_QCOM_SPMI_TEMP_ALARM still requires OF && SPMI && IIO and selects
REGMAP_SPMI even though qcom-spmi-temp-alarm.c only uses generic regmap
APIs.

In a build with MFD_QCOM_PM8008 enabled and SPMI disabled, the
spmi-temp-alarm cell will remain unbound unless unrelated SPMI support is
enabled.  Relaxing the dependency (or dropping SPMI and selecting REGMAP)
would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-spmi-pm=
ic-flat-v1-0-b3488aad9392@oss.qualcomm.com?part=3D30
