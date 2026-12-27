Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798345028;
	b=Y36YaVZOBrdQGDLPlYlE1LM53angE0rwdVUGLDU+029MaH3U5RAxCCb7o1+OPjanenMC
	 cQ/bqN/b24Sh/WzwjboXqubRBPWWTgWnrh/kZC2PqhNk9hbL4fcsZAit3En2V/Wopr7HL
	 BHjJvXk9/xFuux+dxsuG8MKVqUolBWwakZkWGyEQGv/56bAP0/98mch6rBcn9rLlKRD+k
	 LkYU9dJWPGiRGz1pNHVSAIW3VW7eVp6YkNVmaqwB+IcOT6nCKNjby31As6HrjXfPcfvTo
	 H1V5rpainO7Tk73l6wajSZxoMyiLzG6XEwvY+fjgAqWFokuWCgJebFcEiPuSaZtJN3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798345028;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FbH1IXWV9g/hORFiIEVaa1MaY1kxO0Rsxom5zCkL3fM=;
	b=GjEXu4t9w6PTcYhqL4aOl5QE2C0hY8EaEsFDMOgyn09y6Ct5wrWBsUNj/nhFC27vxRiq
	 t5bikFIFxQa7wO5o+hBOQdJ4xvmktb12/6LvPJMwoyA/lbKU5/O/KJW+LEMz/yM3xECdO
	 e/C04GF/TXxc7iDBVvhCr3pKSldnSp1B9aUjYsrF4E19mpyc3tdAFYcvZU5vi6oM5830d
	 W3BMTOldpo05/fvZq0LADftrIUNVPTncT32byT7SCy5aFz5ATKn6o1pNpVBdd8IVR7wrz
	 Ie2YLVvfv3cfWYCFpP+UIKK/e0f0OWCGE4OMmFezC5KQvJXs72ATEZyjO//PknLYmVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aiBKOwoC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46384606A31A;
	Sun, 27 Dec 2026 04:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aiBKOwoC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A0471F000D9;
	Sun, 27 Dec 2026 04:17:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798345028;
	bh=FbH1IXWV9g/hORFiIEVaa1MaY1kxO0Rsxom5zCkL3fM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aiBKOwoCFsVNNqkahbzTwEccZyPHcL0f6PzrWFzudfsKeMepECYzSSV/FAL8QUQg0
	 d5fUyMIC6/WILgNQwOnX+buz/qOJHJUekDpBsjsAg7ARWvsYYBVwBy2DS73ElK90b5
	 kz9oOnKEcAgtk51UH+jHGME5OzrAstJazdpUSVQFYU5YqJdDnz2ipw+aeVlfbTrFGv
	 N3w/7aK4HW735Ih9WEOaOWB19ShafJyqI/J3bo0umsQwGOUM2JxPCHci8k2nA2g+4k
	 OhZyrMafewpjM7TXR54Nd3WA4gS+PJiLuGNqCTRjfHP59SI1Rzm340O1YRc9iTval/
	 qeHWqOdiMqKiA==
Message-ID: <sashiko-outbox-289393@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 35/48] mfd: qcom-spmi-pmic: Describe PM8916
 functions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-35-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-35-b3488aad9392@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 04:17:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mfd: qcom-spmi-pmic: leak IRQ mappings on skipped cell in
  pmic_spmi_add_cell()
--

commit 85a508046d7fb1f07e27bdacb20b183774ae6121
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

mfd: qcom-spmi-pmic: Describe PM8916 functions

This commit adds a pm8916_cells table describing the PM8916 subfunctions
and wires it into pmic_spmi_id_table so that PM8916 can be instantiated
from a single device tree node.

> diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
> index 0093eb9434c6e..83533707434b8 100644
> --- a/drivers/mfd/qcom-spmi-pmic.c
> +++ b/drivers/mfd/qcom-spmi-pmic.c
> @@ -251,6 +251,43 @@ static const struct pmic_spmi_cell pm8150l_cells[] =
=3D {
>  	PMIC_CELL_LPG("pm8150l-lpg"),
>  };
> =20
> +static const struct pmic_spmi_cell pm8916_cells[] =3D {

[ ... ]

> +	{
> +		.name =3D "pm8916-wcd-analog-codec",
> +		.node =3D "audio-codec",
> +		.usid =3D 1,
> +		.reg =3D { 0xf000, 0xf100 },
> +		PMIC_IRQS(
> +			PMIC_IRQ_NAMED("mbhc_but_rel_det", 0xf0, 4, IRQ_TYPE_NONE),
> +			PMIC_IRQ_NAMED("mbhc_but_press_det", 0xf0, 5, IRQ_TYPE_NONE),
> +			PMIC_IRQ_NAMED("mbhc_switch_int", 0xf0, 7, IRQ_TYPE_NONE),
> +		),
> +	},

[Severity: Medium]
Does pmic_spmi_add_cell() leak the earlier virq mappings when a later IRQ
fails to map for a multi-IRQ cell such as pm8916-wcd-analog-codec?

Each successful pmic_spmi_map_irq() call creates a mapping with
irq_create_fwspec_mapping() and registers pmic_spmi_irq_dispose on
&base->dev via devm_add_action_or_reset().  In the mapping loop added in
commit "mfd: qcom-spmi-pmic: Support PMICs described by a single device
node":

drivers/mfd/qcom-spmi-pmic.c:pmic_spmi_add_cell() {
	...
	for (i =3D 0; i < cell->num_irqs; i++) {
		virq =3D pmic_spmi_map_irq(base, parent, irq_np, &cell->irqs[i]);
		if (virq < 0) {
			dev_warn(dev, "%s: failed to map IRQ %#x.%u, skipping\n",
				 cell->name, cell->irqs[i].periph, cell->irqs[i].irq);
			return 0;
		}

		res[num_res++] =3D DEFINE_RES_IRQ_NAMED(virq, cell->irqs[i].name);
	}
	...
}

When a later IRQ returns an error, pmic_spmi_add_cell() returns 0 so the
parent PMIC probe still succeeds, leaving the previously mapped virqs and
their devres records allocated on &base->dev for the lifetime of the PMIC
even though the cell is never registered.

Returning 0 for any negative virq also swallows -ENOMEM from
devm_add_action_or_reset() inside pmic_spmi_map_irq() as if it were a
skippable missing IRQ.  Releasing the previously registered actions with
devm_release_action() on skip and propagating errors other than -ENXIO
would handle both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-spmi-pm=
ic-flat-v1-0-b3488aad9392@oss.qualcomm.com?part=3D35
