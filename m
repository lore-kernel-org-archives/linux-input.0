Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562004;
	b=YETMuu+sq00l5MOijxmQ44CbbNIm29y+/pOSTH89UMo/RITy2g4co7Eno+v0tLerOwQ7
	 zJaoJu1qrzZDvrW01wsEK8RhgXo/btrsY0O4AQcYhWflCxgARU+urPBc/RW0UvnNYGmHQ
	 bOmAw4424fvpVuD/PZ2OFPewQhUd7ivCJHrVgXJZ4B9gPL8t6vSyztMo+v2M6Ov3LpLUf
	 46MhsNwlfY+YdoFjyZVhwa1CE79vFy240ehv9aLSMUkM/7W3Yc+D/q1BGIp+Nr7GhyX5V
	 U5+jy97z2BqZK4cm+vmENxfkoOLK+x9N5Eb8scY2HSMBVsur1Zm0hxvZ6oUhuR9MjtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562004;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FBcieGaWbjtkGwqjABf3bPlLoKQqx9nEn45PWmusrKs=;
	b=D3nz07lQeMXeIRfGQ8mvIsIbli5704UNs9um1TCLbcW2siL9rVp/lRpyITKYdcQu9xqW
	 eauAlnvuNEEsUy+IW8zBjBV988hrECjx1ELvuk79ihKBUr1Gewz19HMiJ5YQ+3jYmDSbJ
	 q+3jvM15tpyr3UROwtj0Hk5m+p2paCimDEzRC+oUDFSzcR/etcD5usS+u2cdWJHUEdq1k
	 Pe1sJ7onN6gkryQutdeoh4J3SGNm49OoGvyWcfh7wtkUzBV2i7WqCdGH2StA5mFUypczT
	 qt7BNySxSWhKTpgJMeXRWZOCkFTrJ+QVN3lsxxwEyzwiHOliBoWd5Fn8+Y3GDsYwoLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IBe6GY9n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B541E606A31F;
	Tue, 29 Dec 2026 16:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IBe6GY9n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2C3A1F000DE;
	Tue, 29 Dec 2026 16:33:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798562004;
	bh=FBcieGaWbjtkGwqjABf3bPlLoKQqx9nEn45PWmusrKs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IBe6GY9n0vnp7K8s8LM7PeEiOqbZrYNjAXKgNoQPs8XfSrKeWVk1Mpm63+QI97yRF
	 scPT335F1b0mxQa7vVZNx9fO98ESuGRsU79ht9Ihqz+AZmszpl/P54BbbX7h6d3ZJd
	 6NGT0fUc1fci27jp7tLVusBH6bJ4lMyRopGdewhvTjueGWIS2C822lnEWvH8pJgpfQ
	 R/gWNLFGWl1cFHLJkhBh4DErnU8oqcklCN9zJ4174gvvpz8DvU/E3nYsXg2LVdzKBr
	 oRuFhcBT/ZwGZBjT5YOVdXjCdynsOgsZ9LifqP5wyNw+xJssC/nKUTyHs9Rwa09EX6
	 efBy0xGqIlh2w==
Message-ID: <sashiko-outbox-291796@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 21/55] thermal: qcom: adc-tm5: Support devices
 created by the PMIC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261229-b4-spmi-pmic-flat-v2-21-93df25316059@oss.qualcomm.com>
References: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
 <20261229-b4-spmi-pmic-flat-v2-21-93df25316059@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 16:33:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] thermal: qcom: adc_tm5_probe() logs -ENODEV and overwrites defer
  reason
--

commit ef6a003f1b45ce8d6d24fb88dc6ad0286cac23b4
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

thermal: qcom: adc-tm5: Support devices created by the PMIC driver

This commit adds support for ADC_TM5 devices instantiated by the PMIC
driver using a reused ADC device node, reading monitored channel settings
from ADC child nodes marked with qcom,adc-tm.

> diff --git a/drivers/thermal/qcom/qcom-spmi-adc-tm5.c b/drivers/thermal/q=
com/qcom-spmi-adc-tm5.c
> index 12d30affcc5dc..d2c04054cfb60 100644
> --- a/drivers/thermal/qcom/qcom-spmi-adc-tm5.c
> +++ b/drivers/thermal/qcom/qcom-spmi-adc-tm5.c

[ ... ]

> @@ -932,16 +996,72 @@ static const struct adc_tm5_data adc_tm5_gen2_data_=
pmic =3D {

[ ... ]

>  static int adc_tm5_get_dt_data(struct adc_tm5_chip *adc_tm, struct devic=
e_node *node)
>  {
>  	struct adc_tm5_channel *channels;
> +	bool adc_node =3D dev_of_node_reused(adc_tm->dev);
>  	u32 value;
>  	int ret;
>  	struct device *dev =3D adc_tm->dev;
> =20
> -	adc_tm->nchannels =3D of_get_available_child_count(node);
> -	if (!adc_tm->nchannels)
> -		return -EINVAL;
> +	if (adc_node) {
> +		adc_tm->nchannels =3D adc_tm5_count_adc_channels(node);
> +		if (!adc_tm->nchannels)
> +			return -ENODEV;
> +
> +		if (adc_tm->nchannels > ADC_TM5_NUM_CHANNELS)
> +			return dev_err_probe(dev, -EINVAL,
> +					     "%u ADC channels are monitored, at most %u are supported\n",
> +					     adc_tm->nchannels, ADC_TM5_NUM_CHANNELS);
> +	} else {
> +		adc_tm->nchannels =3D of_get_available_child_count(node);
> +		if (!adc_tm->nchannels)
> +			return -EINVAL;
> +	}

[Severity: Low]
Should adc_tm5_probe() still wrap adc_tm5_get_dt_data() errors in
dev_err_probe()?

drivers/thermal/qcom/qcom-spmi-adc-tm5.c:adc_tm5_probe() {
    ...
	ret =3D adc_tm5_get_dt_data(adc_tm, node);
	if (ret)
		return dev_err_probe(dev, ret, "get dt data failed\n");
    ...
}

When adc_tm5_get_dt_adc_channel_data() returns -EPROBE_DEFER via
dev_err_probe() because the sibling ADC device has not probed yet, this
second dev_err_probe() overwrites the per-channel deferred probe reason
with "get dt data failed\n".

It also emits duplicate error messages for DT validation errors already
logged with dev_err_probe() in adc_tm5_get_dt_data() and its helpers, and
logs an error on the new -ENODEV return instead of exiting quietly when no
qcom,adc-tm channels are present.

Returning ret directly from adc_tm5_probe() and letting
adc_tm5_get_dt_data() log its own failures would avoid all three issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-b4-spmi-pm=
ic-flat-v2-0-93df25316059@oss.qualcomm.com?part=3D21
