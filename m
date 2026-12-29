Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562033;
	b=jAFCo0OvqiZkOTay1hh6PK9g3NHEg+mVuZiVjQiCeoQIsisA6hVWXTrGl6n+OiJgV5lH
	 On/H8dV6m0/XqwNzehug4wy48FyppoLmee/xWJpErRIKLXh4VZhiiAH+zdxte7OCAtc6m
	 FCidqasBN+WCyd0P5b6sY7HLiZjlCoJs4ZaB4xP/X5Ff9qt06hKpi+XVvRin1mh3zzevT
	 QishuxtJ6ECdGo1aNrixQ5JSvVQt4BqCR3GRHc1BAPmfhoL95I5t06lLZ3xEV4Zm7hFxx
	 kyG6y/oM1gly09Kgo8IyuDYflgWSPHaT1YqqKRZdnfTSs+G9aQBrjFMCLrirHXtP4zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562033;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IIZtbSOwfEo0sZKdqqIFx0hMXtO8OT0J5my+/aPqkfM=;
	b=cvQpu6IHxY+PC7B4KZsj0rlqkmve3Amf5qKS6pKK8TFanrXGXqwuUacGj7id69oRuyqJ
	 aB/HIDj7Jubbik94MvX6jVtH2r1ciD24d8G23T6j90bDdz6cLwTIYKfXn+Jxru3SuOMDu
	 XbjH51BLqCecJMDUTQi2qTcDP2DTt36EdZb/cfJeARVGhf6Y+sTodACKIovXyJj+XY+vK
	 34NJLq7FwOKoekYzkf3dlDmLosXhCFiIcLI11RBoUeCOjwy57pkhEXcqc5U+JXBcB6JiY
	 5G36pkvth8iqB0caK0+KoEIcUcsEem5V4HBiffC57mU+s2mTw5bMqkqyTnENEH+zLpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONXM3Y4w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C18606A31F;
	Tue, 29 Dec 2026 16:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONXM3Y4w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5ADC1F000D9;
	Tue, 29 Dec 2026 16:33:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798562033;
	bh=IIZtbSOwfEo0sZKdqqIFx0hMXtO8OT0J5my+/aPqkfM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ONXM3Y4w6MweEV2Rn37ZeXcuFcPojGkWAcsfE0mEUeUflUENNiLy0rAloRTN5Qffm
	 Rkh4iEo5la9j6t9RAAAHSEtkS5IQ8CiVbA7Vf+NuZmmDGpE96INd4+1jjAuUbd1iFz
	 htoBjtwHT/sWri53ClStM7Qjh0D0VtIMwPWn3cGcj/hVmOzXMMmCVePqYF5bb87Geb
	 53vSN9fojUYdHd3oalbf3Odm7ptXqPK2PY3kIVA16DOY1wWlckjsO42dBuT5RWQnMt
	 V2iTdBf4z2MGEW/IqnhlbnwdFM/qrMUZebCG7dahkrgeAJnI5nSAPkL6ciWnBFm8CI
	 JwCX7Vsq0pTwQ==
Message-ID: <sashiko-outbox-291800@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 06/55] pinctrl: qcom: spmi-mpp: Report the
 direction of MPPs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261229-b4-spmi-pmic-flat-v2-6-93df25316059@oss.qualcomm.com>
References: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
 <20261229-b4-spmi-pmic-flat-v2-6-93df25316059@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 16:33:52 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] pinctrl: qcom: spmi-mpp direction callbacks do not switch pad
  to digital mode
- [Medium] pinctrl: qcom: spmi-mpp get_direction breaks IRQ lock for
  bidirectional MPPs
- [Low] pinctrl: qcom: spmi-mpp get_direction disagrees with
  DIGITAL_OUTPUT fallback
- [Low] pinctrl: qcom: spmi-mpp get_direction races with unsynchronized
  pad writers
--

commit 71fe1bc80a3b1b1646e869554b342d92988be3d6
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

pinctrl: qcom: spmi-mpp: Report the direction of MPPs

This commit implements the get_direction callback for the Qualcomm SPMI
PMIC MPP gpio_chip, reporting input or output for enabled digital MPPs
and -EINVAL for disabled, analog, or current-sink MPPs.

> diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qc=
om/pinctrl-spmi-mpp.c
> index eec1183596c05..c30d1d960b77e 100644
> --- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> +++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> @@ -593,6 +593,20 @@ static int pmic_mpp_direction_output(struct gpio_chi=
p *chip,
>  				   ARRAY_SIZE(configs));
>  }
> =20
> +static int pmic_mpp_get_direction(struct gpio_chip *chip, unsigned int p=
in)
> +{
> +	struct pmic_mpp_state *state =3D gpiochip_get_data(chip);
> +	struct pmic_mpp_pad *pad;
> +
> +	pad =3D state->ctrl->desc->pins[pin].drv_data;
> +
> +	if (!pad->is_enabled || pad->function !=3D PMIC_MPP_DIGITAL ||
> +	    (!pad->input_enabled && !pad->output_enabled))
> +		return -EINVAL;

[Severity: Medium]
Does pmic_mpp_get_direction() return -EINVAL even after a successful
direction change on an analog or current-sink MPP?

The commit message states that a GPIO direction change leaves the MPP in
digital input or digital output mode, but neither pmic_mpp_pinmux_ops
(which lacks gpio_request_enable) nor pmic_mpp_direction_input() and
pmic_mpp_direction_output() updates pad->function to PMIC_MPP_DIGITAL.

If an MPP was left in PMIC_MPP_ANALOG or PMIC_MPP_SINK by the bootloader
or an earlier pinctrl state and is configured via gpiolib without a DT
pinctrl state selecting the digital mux, gpiod_direction_input() and
gpiod_direction_output() succeed while leaving the hardware non-digital,
and subsequent gpiod_get_direction() calls fail with -EINVAL.

[Severity: Low]
Does returning -EINVAL when both pad->input_enabled and
pad->output_enabled are false disagree with the hardware mode?

pmic_mpp_config_set() sets pad->is_enabled =3D true and accepts
PIN_CONFIG_INPUT_ENABLE=3D0 and PIN_CONFIG_OUTPUT_ENABLE=3D0, which can
leave both flags clear on an enabled digital pad.  In that state
pmic_mpp_write_mode_ctl() enables the pad as a digital output:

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

So the hardware is actively driving as a digital output while
pmic_mpp_get_direction() reports -EINVAL instead of
GPIO_LINE_DIRECTION_OUT.

> +
> +	return pad->output_enabled ? GPIO_LINE_DIRECTION_OUT : GPIO_LINE_DIRECT=
ION_IN;
> +}

[Severity: Low]
Can pmic_mpp_get_direction() race with pmic_mpp_config_set() and
pmic_mpp_set_mux() and return a spurious -EINVAL?

No lock serializes reads of pad fields here against writers in
pmic_mpp_config_set() and pmic_mpp_set_mux().  gpiolib only holds a
shared SRCU read lock around chip callbacks, and pinctrl callers do not
hold it.

CPU0                              CPU1
pmic_mpp_direction_input()
  pmic_mpp_config_set()
    pad->output_enabled =3D false
                                  pmic_mpp_get_direction()
                                    if (!pad->input_enabled &&
                                        !pad->output_enabled)
                                      return -EINVAL;  <-- spurious error
    pad->input_enabled =3D true

pmic_mpp_config_set() can also briefly expose pad->is_enabled =3D true
before clearing it for PIN_CONFIG_BIAS_HIGH_IMPEDANCE, and
pmic_mpp_set_mux() updates pad->function concurrently.  Commit
"pinctrl: qcom: spmi: Handle GPIOs and MPPs with one driver" later in
the series narrows the config_set window via a local copy, but still
leaves multi-field pad updates unsynchronized.  Since
state->chip.can_sleep is false, any lock added here needs to be safe in
atomic context.

[ ... ]

> @@ -650,6 +664,7 @@ static void pmic_mpp_dbg_show(struct seq_file *s, str=
uct gpio_chip *chip)
>  }
> =20
>  static const struct gpio_chip pmic_mpp_gpio_template =3D {
> +	.get_direction		=3D pmic_mpp_get_direction,

[Severity: Medium]
Does wiring up .get_direction cause a regression when requesting IRQs on
bidirectional MPPs?

pmic_mpp_probe() sets state->chip.can_sleep =3D false and
pmic_mpp_irq_chip uses GPIOCHIP_IRQ_RESOURCE_HELPERS, so
gpiochip_lock_as_irq() now calls gpiod_get_direction() whenever an IRQ
is requested.

On Qualcomm SPMI MPPs, internal pull-ups require
PMIC_MPP_MODE_DIGITAL_BIDIR (both input_enabled and output_enabled set),
and MPPs do not support open-drain mode so GPIOD_FLAG_OPEN_DRAIN is not
set.  Because pmic_mpp_get_direction() returns GPIO_LINE_DIRECTION_OUT
whenever pad->output_enabled is true, gpiochip_lock_as_irq() sees
GPIOD_FLAG_IS_OUT without GPIOD_FLAG_OPEN_DRAIN and rejects the IRQ with
-EIO.

Similarly, requesting an IRQ on a disabled, analog, or current-sink MPP
now fails with -EINVAL from gpiochip_lock_as_irq().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-b4-spmi-pm=
ic-flat-v2-0-93df25316059@oss.qualcomm.com?part=3D6
