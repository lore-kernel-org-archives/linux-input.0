Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562059;
	b=Rx4Q+ob5LHF7vQnFyNlmnzgyLVzFnhMW89h/T/oOE3PvStQMjXzpds0Yg1DQ4gcVskUF
	 pWCv5yxd3URPLKTg0s72JxxJi396lhMWUpXP4YHHoX4eQnwASKuNpEGxsf3eWQ3RJgwIi
	 CywT2ofuhYN0adGkXCz+83BmawS0qR/AOXeTJXTJqQy491Y/4Ld/NPRjk1ON4xI9KGKYJ
	 UPm2mdH5E3pA5GctnL9J8mCeCvm7ckMxHjAT9edJW2GaCfkLQfFZ0gOgXYLT0X20T+VPN
	 AZ9HnPXuz6Vj9IyUAeAaQnK6R43NMZH60UMRJzkimeDr74y1aZxzYmDsyO5T9P4nEQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562059;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Njab+76xXMLL0noy/ZgPlRvTfmOoY2OC3gsbu2FWaFk=;
	b=DYj4pwXkLfjviuqF+NTx8euzMib/OZorEoNjmFkXCkUhzQzVAFGnD9PYTqIOnNXHosQx
	 d7At+eH6ZU1s8FnabD+IpTO4g886o+sXfLD8Kw+Hu+pHLRaQ/0ADpRreQSuDXfVHquXp4
	 T+OTjOP1SQM/6+IshXJwOjmeAMZ5hbwV4SOLlqkTyZ0aJcZzlvAHt+0E2BLAbbEPb35mP
	 4IpoGMRkHBhjcQHYoSrXlbPM/7de9KM2YUcxvcrY3umTxgbIjwHSiex9bXR4/IbglftHz
	 BzVrD9528XKHyRfuJFwB9H07AVoijVyyBvnUgpNA/8vAZY9wO0Y7PgVYa0qMnsWYSDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G/pDFiXO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92249606A31F;
	Tue, 29 Dec 2026 16:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G/pDFiXO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D49BE1F000D9;
	Tue, 29 Dec 2026 16:34:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798562059;
	bh=Njab+76xXMLL0noy/ZgPlRvTfmOoY2OC3gsbu2FWaFk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G/pDFiXOiBu1nAGsSj+04+I8QALrTzpjlnZ+ds+57E7cSNI8mhppWTSR4ZdzaGo/M
	 M06n8Oa/j+qk6eEVuG/Y8EBrptRBc/WmjCUfgq8UyznfL9Z+TdHSjfTOgnL+OHbhUz
	 TqpVwWCPTdD5y6OE7IRyOgjGLb+0BqLqPjSQgIaoJ8q0BpiZFLskhuBwQgLbY7tlVV
	 UWYYHu5uI9XkQd6T5qDuk7hiTxxR2VZ4WYt6I6lTgc7OQtF18VfopzO3/K/CQ3Lzl6
	 bthGWTEFQC/aFCq99dWamH1CePc2UEb5uH9OTqf/qZr7AQwfSXPFaRWMKOERKdqP/u
	 8uSrF42wik8mw==
Message-ID: <sashiko-outbox-291801@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 05/55] pinctrl: qcom: spmi-mpp: Make direction
 changes exclusive
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261229-b4-spmi-pmic-flat-v2-5-93df25316059@oss.qualcomm.com>
References: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
 <20261229-b4-spmi-pmic-flat-v2-5-93df25316059@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 16:34:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pinctrl: qcom: PIN_CONFIG_OUTPUT_ENABLE=3D0 leaves MPP in
  output mode
- [Low] pinctrl: qcom: pmic_mpp_config_get() omits -EINVAL for disabled
  output
--

commit 3512b32628d82f6c95364032bffc4075f8f63ea1
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

pinctrl: qcom: spmi-mpp: Make direction changes exclusive

This commit adds PIN_CONFIG_OUTPUT_ENABLE handling to the Qualcomm SPMI
PMIC MPP driver and updates the GPIO direction callbacks to disable the
opposite buffer when switching between input and output.

> diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qc=
om/pinctrl-spmi-mpp.c
> index d7a0c041c1695..eec1183596c05 100644
> --- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> +++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> @@ -372,6 +372,9 @@ static int pmic_mpp_config_get(struct pinctrl_dev *pc=
tldev,
>  			return -EINVAL;
>  		arg =3D 1;
>  		break;
> +	case PIN_CONFIG_OUTPUT_ENABLE:
> +		arg =3D pad->output_enabled;
> +		break;
>  	case PIN_CONFIG_LEVEL:
>  		arg =3D pad->out_value;
>  		break;

[Severity: Low]
Should PIN_CONFIG_OUTPUT_ENABLE return -EINVAL when !pad->output_enabled,
matching PIN_CONFIG_INPUT_ENABLE right above it?

In drivers/pinctrl/pinconf-generic.c, PIN_CONFIG_OUTPUT_ENABLE is defined
with has_arg set to false, so pinconf_generic_dump_one() ignores arg and
prints "output enabled" whenever pmic_mpp_config_get() returns 0.  This
makes debugfs pinconf-groups falsely report "output enabled" on input-only
or disabled MPP pins.

> @@ -449,6 +452,9 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pc=
tldev, unsigned int pin,
>  		case PIN_CONFIG_INPUT_ENABLE:
>  			pad->input_enabled =3D arg ? true : false;
>  			break;
> +		case PIN_CONFIG_OUTPUT_ENABLE:
> +			pad->output_enabled =3D arg ? true : false;
> +			break;
>  		case PIN_CONFIG_LEVEL:
>  			pad->output_enabled =3D true;
>  			pad->out_value =3D arg;

[Severity: Medium]
Does passing output-disable (PIN_CONFIG_OUTPUT_ENABLE with arg 0) without
enabling input or high impedance leave the MPP hardware driving the line?

When both pad->input_enabled and pad->output_enabled are false,
pmic_mpp_write_mode_ctl() falls into the else branch and still programs an
output mode:

drivers/pinctrl/qcom/pinctrl-spmi-mpp.c:pmic_mpp_write_mode_ctl() {
	...
	case PMIC_MPP_DIGITAL:
		if (pad->input_enabled && pad->output_enabled)
			mode =3D PMIC_MPP_MODE_DIGITAL_BIDIR;
		else if (pad->input_enabled)
			mode =3D PMIC_MPP_MODE_DIGITAL_INPUT;
		else
			mode =3D PMIC_MPP_MODE_DIGITAL_OUTPUT;
		break;
	...
}

The same fallback exists for PMIC_MPP_ANALOG.  Because pmic_mpp_config_set()
unconditionally sets pad->is_enabled =3D true before parsing configs, the
hardware stays in output mode with MASTER_EN set while software caches
pad->output_enabled as false.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-b4-spmi-pm=
ic-flat-v2-0-93df25316059@oss.qualcomm.com?part=3D5
