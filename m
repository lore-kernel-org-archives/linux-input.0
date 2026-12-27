Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798344890;
	b=vga0LQdKxKeCp2Eoj7i8lvPrrU7iJ22WAUaFz9sWY15d+sN6aMVAvqP0PvNFJ5PMoOsR
	 Ogvb9dLCztxF0ICbP7SwHVMOiaWQOOl5qh4HGfUSJz1SpP+1Laatkvv4nV+z/48qPUvBE
	 OqJXbb+s9UjsO9jcQQowFncRfr5c48uZg7ak5WLEB0D8wYvILqwM7lI6zEo4/W7ebK/vv
	 r8tSNchY98VfjyXToXWOXyoP81prSYf5laId7fXcveULBK3it/5Ik6rQ3XB/FU4pRsTIW
	 lzbXt83ODSwkLx1kG+2WS0zN02KoQ1k/T8h7e2daK8GLtfa+c6ZrvKEpYmGrj7c1Mcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798344890;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FulRcehbd5p7VDm01SM3jB8A8CqARVHXFKxK7SMyKBU=;
	b=ZQl6JPLJjAWmc3EPFRoV4jhFyvPR78X13d9B1mpx7/5biBuD6IMpUDlGrHOPqUKgtYNT
	 zJo2pPyQN6Ll1qBEBGKq/JtMNuaI8PYB594u8waOMniWBf4TwZU8IrQB7879kx0t1p52o
	 SPLGCpWHiNAfhJ7Cbu00fWt9a71t5VKI9AfUTSFhH4OScqeS4oVD5om/WOVg/QCXru0MM
	 3W6b3Ne8T3Txb0vRPJmzDmF2tZuf3PqpgcOK5XSCJx02bbZrECEjgTgpZkMUex3NxtVTT
	 a8wF7rnPq6oteV8r3KhFO6pQ6Oqt1mkDX83azHq4347qqmt0l0uHkUnFOkkkalIEGVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VkKGoXQ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93191606A31A;
	Sun, 27 Dec 2026 04:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VkKGoXQ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 837D81F000D9;
	Sun, 27 Dec 2026 04:14:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798344890;
	bh=FulRcehbd5p7VDm01SM3jB8A8CqARVHXFKxK7SMyKBU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VkKGoXQ/r2JRjXsrGvT4xAdjaiytRNHMnh1aP9EBFLPcfoQPzPlEXugasmbnH5ncu
	 X+RnJoVZ/j2Y6/fs7ZDzaHJXvHdpAApOSB2jaPYBCpUtcMtKY/Nrb62txxnbZYbi1b
	 ZZRDW4TO18/38fn9yk+ccpghMIbg5fqzM2oKBmE19TIqYJoV2VI2fD0l7bfi9gUOTX
	 D+QdlCMrTXgZSA4B9xwG7pbAf0gbyY5e2dRQ0PBwq/G0aGauqdO1+WfdrJldboWvqz
	 Zc3Xd6zRIiDA/9M9zKa+oSc86JekBkXzq0mUksHP5lTAhPzuIBicZrsVqtFaDbdMgY
	 a9jYlBiclfhAQ==
Message-ID: <sashiko-outbox-289386@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 36/48] mfd: qcom-spmi-pmic: Describe PM7250B
 functions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-36-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-36-b3488aad9392@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 04:14:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mfd: qcom-spmi-pmic: leaked IRQ mappings on partial failure
  in pmic_spmi_add_cell()
--

commit 9ea3f51c1c173d724eda2df7ce5854f794b4ccd6
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

mfd: qcom-spmi-pmic: Describe PM7250B functions

This commit adds the PM7250B cell table and compatible entry so the
driver can populate PM7250B functions from a single device node.

> diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
> index 83533707434b8..0d8f1a915ac83 100644
> --- a/drivers/mfd/qcom-spmi-pmic.c
> +++ b/drivers/mfd/qcom-spmi-pmic.c
> @@ -212,6 +212,15 @@ static DEFINE_MUTEX(pmic_spmi_revid_lock);
>  		.reg =3D { (_base) },					\
>  	}
> =20
> +static const struct pmic_spmi_cell pm7250b_cells[] =3D {
> +	PMIC_CELL_GPIO("pm7250b-gpio"),
> +	PMIC_CELL_ADC5,
> +	PMIC_CELL_TEMP_ALARM,
> +	PMIC_CELL_ADC_TM5,
> +	PMIC_CELL_VBUS_PM8150B,
> +	PMIC_CELL_TYPEC_PM8150B,
> +};

[Severity: Medium]
Can pmic_spmi_add_cell() leak virtual IRQ mappings if mapping fails
partway through a multi-IRQ cell such as PMIC_CELL_TYPEC_PM8150B?

Each pmic_spmi_map_irq() call creates a mapping and attaches
pmic_spmi_irq_dispose via devm_add_action_or_reset() to base->dev, but
the loop returns 0 without releasing earlier mappings:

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

Because pmic_spmi_add_cell() returns 0 and pmic_spmi_probe() succeeds,
up to 15 unused virtual IRQ mappings and their devres actions stay
allocated on base->dev until the PMIC device unbinds.  Releasing the
mapped IRQs with devm_release_action() before returning 0 would avoid
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-spmi-pm=
ic-flat-v1-0-b3488aad9392@oss.qualcomm.com?part=3D36
