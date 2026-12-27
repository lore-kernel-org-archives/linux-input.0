Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798344924;
	b=SkkAV64dRVQ/VfE73VwJ4/ytSm2CD/Proi/PZfS8eWRNN1+29YGqgYae2TI7o6eoc/EM
	 Oaaj0ylW4YnHWiHEmBe0vfLOj1kd+MJn3a9WdhmZZnoamfJc8sp0SmmqPMfiJmVmZ1bEe
	 mLvBBBF1tEHfHb9XOW+A/eqcz1Ryc0SxdA6ATl+bliZadXuCuHOuepv2h4NxijZMshWVJ
	 jteCniVVJYueAn4tB7t26gzqC9++73TbZ7/8h7e6Kl7zZawV+aJ99b1eu88Tp/7JTWwfI
	 cvxSYS9KcXdyOhxPzHcFHI1uOhAZRQHifp2biQkhpLwO98h60DgkXPvV3/ZkLjZcimg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798344924;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1mMzPN3o4j7WAe1gMaaaBUuN/hjrNGImb0ZVxNtgIuM=;
	b=eBWzWMBXxQ6KmTLP4gHCy3hlvwUIH0crebAjGZ/9esuspkEYI1ApFfGIy6AEV17N0wF5
	 3cR51lkhpy9+7SZc5IWg7IkvLckEV5FtoNhs4ywQZtpjDlgrcIwzsJqeoPTeX/ibyd9Dk
	 Tvt1wNxgYrxTMSm5uwW8OEh+jVgYJNJrMpAVz/8CFbLBFQwLdkXSBnQUOkvF4Wq+0r+L/
	 0CaYCM5yo+/wQd8rIR4522QLikUlJdvMBbWb/PPHBN9x+ZIfbUvW1CZ0/ACi4PaXDcvN2
	 bXmsm6waoyhFy/jkXGVhaNXwvqJqpvnm0LFM4UtqJxxTmhC8yB61SL8iidol5gfLaQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCjG5mWC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E34A606A31A;
	Sun, 27 Dec 2026 04:15:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCjG5mWC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70BCE1F000DA;
	Sun, 27 Dec 2026 04:15:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798344924;
	bh=1mMzPN3o4j7WAe1gMaaaBUuN/hjrNGImb0ZVxNtgIuM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fCjG5mWCDApQw7Qi3jnAmMXi9QBJsDWJD1fiExfDFbIWbljrZqJ/QyL5JIayPYUMd
	 2ThZezp9pToGJ+fXL5zyuGk47ACG0dPCklaYXgkDc+3uuaw7z/Wz1hcenHPircD9CM
	 1KzAmZLi7w3TPtQ7oE8g5fWUVGDttXCed0E31A9CMTCqDosCntlxkRaOmndlfN/rMF
	 VBsDnva0wNchUf33ObEtHCvQu9WtMxkvkxxCRQ95RjWTw44z/g/EGXNWiCgKBhtB/T
	 Z+iy+EJ2fbW3iRHhAUnNARccSyds+CIPWpEc5vctmCOsYKmOE6FofbIdDbU2wGHX8+
	 qODT74DNqRf5A==
Message-ID: <sashiko-outbox-289388@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 32/48] mfd: qcom-spmi-pmic: Describe PM8150B
 functions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-32-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-32-b3488aad9392@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 04:15:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mfd: qcom-spmi-pmic: Leaked IRQs on mid-loop failure in
  pmic_spmi_add_cell()
--

commit 66c9e49b2c1caa6caa4dcee7e3de50607d46c8be
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

mfd: qcom-spmi-pmic: Describe PM8150B functions

This commit adds the cell definitions for PM8150B and wires them into
pmic_spmi_id_table so the driver can instantiate PM8150B sub-functions
when described by a single device tree node.

> diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
> index 05c2d11645a23..1e3438bc30d20 100644
> --- a/drivers/mfd/qcom-spmi-pmic.c
> +++ b/drivers/mfd/qcom-spmi-pmic.c

[ ... ]

> +#define PMIC_CELL_TYPEC_PM8150B						\
> +	{								\
> +		.name =3D "pm8150b-typec",				\
> +		.node =3D "typec",					\
> +		.reg =3D { 0x1500, 0x1700 },				\
> +		PMIC_IRQS(						\
> +			PMIC_IRQS_TYPEC_PORT,				\
> +			PMIC_IRQ_NAMED("sig-tx", 0x17, 0, IRQ_TYPE_EDGE_RISING), \
> +			PMIC_IRQ_NAMED("sig-rx", 0x17, 1, IRQ_TYPE_EDGE_RISING), \
> +			PMIC_IRQ_NAMED("msg-tx", 0x17, 2, IRQ_TYPE_EDGE_RISING), \
> +			PMIC_IRQ_NAMED("msg-rx", 0x17, 3, IRQ_TYPE_EDGE_RISING), \
> +			PMIC_IRQ_NAMED("msg-tx-failed", 0x17, 4, IRQ_TYPE_EDGE_RISING), \
> +			PMIC_IRQ_NAMED("msg-tx-discarded", 0x17, 5, IRQ_TYPE_EDGE_RISING), \
> +			PMIC_IRQ_NAMED("msg-rx-discarded", 0x17, 6, IRQ_TYPE_EDGE_RISING), \
> +			PMIC_IRQ_NAMED("fr-swap", 0x17, 7, IRQ_TYPE_EDGE_RISING), \
> +		),							\
> +	}

[Severity: Medium]
Can pmic_spmi_add_cell() leak the earlier IRQ mappings when mapping a
later IRQ in PMIC_CELL_TYPEC_PM8150B fails?

PMIC_CELL_TYPEC_PM8150B is the first cell with multiple IRQs, spanning
two SPMI peripherals (0x15 and 0x17).  Because
qpnpint_irq_domain_translate() resolves ppid_to_apid() per peripheral,
the 0x15 IRQs can map while a 0x17 IRQ fails:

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

Since pmic_spmi_add_cell() returns 0 to skip the cell, pmic_spmi_probe()
succeeds and leaves the earlier virqs and pmic_spmi_irq_dispose actions
pinned on base->dev for the lifetime of the PMIC.  Releasing those IRQs
with devm_release_action() before returning 0 would avoid the leak.

The same branch also swallows -ENOMEM from devm_add_action_or_reset()
inside pmic_spmi_map_irq() and silently skips the cell instead of
failing probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-spmi-pm=
ic-flat-v1-0-b3488aad9392@oss.qualcomm.com?part=3D32
