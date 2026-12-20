Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797750900;
	b=nQsahRqS2YHndeGMRs8JI3wA2MsZmnUILokhKjIrzEc6q7par69acwTwU0UjI/R4yenB
	 QYdKtbbtNcneHq3fh+FZEDySZPtvwxVti6wW8M+ef33X11PTaTtZPIyXDOtbSaIyZ1N44
	 3CU1E/T+L8T7XlN1WtI8EMemVchsSmpAGhISOUH6sEv/x82l8B9KdKHo53Z3zxnaMfXFb
	 E/tS+bx64hv9GKZziTZrHJMMBRF3W4oljQ4bN7wBf4HLTD6zlfo3W+422DE/XwnkeDxQv
	 DQ7XOL+TawVQpGpfR9ImLmxJ87LrjZdka0AwxFuoWJj43ANX5JVGygxTV2PBjhT4BOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797750900;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+sBFAq/S5MwlBQDGAAEZxn8yxlmXnA8EmfffMxsXhJs=;
	b=VFTx9hs42GJpMSflD7cWzvjLym2T5JQbt8WSdUaCkL2i/TndptOehkQjiuOQBtdklU3m
	 pbNy6hyt+Wb9T+g7kj1oOCMXCTWQcCPHFdVMTzWRRrugf7wEPqfXRJZYH5/yi56Ijp1Rd
	 vRs1ADIjUEMY+2q74415xJogeDAy+LLdVLf7htxABbcqvJnR7IDOw1Tf33scyi+BM2t+p
	 e+8OQeBtR3ci5Pj9A073PQ3OISORPdHNCk1wZ+zzYcitj/s4G39k2wCl6hqSYbJ0cm/P1
	 yszkR1JfnovSw+aw/xy7hQ+g4YE683UgSnecld+B5vV9CQkTeeOTOWS9VAnY5ZwTmfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DagYkcf8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 096DA606A31A;
	Sun, 20 Dec 2026 07:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DagYkcf8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BB541F000D9;
	Sun, 20 Dec 2026 07:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797750898;
	bh=+sBFAq/S5MwlBQDGAAEZxn8yxlmXnA8EmfffMxsXhJs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DagYkcf8LkIKQGy4hQeGLNjeOete0DWIdhVje4llb2bsYYnqBdPQ3buYkbHTZNBQN
	 vOZPIoe7GwrvdAS7eS3IEhc5+LXiIQfb8HPC4gIgx//fE5+gfEIVxm6IxWwrUXQNGL
	 1lAY1BNpDdZL1nos0sB/jVp3OzXrhtnquLVF7ojHILYUUOoJCSjRp5xYJr7pxeCqDI
	 8QXH7rWVRfxL0HjNxSq9x/LjQ86AmfALav4v5u9/pD72tkcRE8oxgL/Px4WOZOrXRu
	 IAPMcmE9WEn5sunsr26UN60oeE5bGElBqbnqGiPH+K/OEIZxmsLltfNxZYahkof2CR
	 gTc2rYZiYdmmA==
Message-ID: <sashiko-outbox-280150@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v4 04/13] irqchip/at550: Add SiRF AT550 interrupt
 controller driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuugo Yoneda" <yogo.0917.sabu@gmail.com>, devicetree@vger.kernel.org
Cc: linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261220-at550-rfc-v1-v4-4-15a6f2a10d4e@gmail.com>
References: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
 <20261220-at550-rfc-v1-v4-4-15a6f2a10d4e@gmail.com>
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
Date: Sun, 20 Dec 2026 07:14:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] irqchip/at550: unmapped IRQ left unmasked in
  at550_handle_irq()
- [Low] irqchip/at550: legacy irq_set_default_domain() called in
  at550_irq_init()
--

commit 61a9265700e47300883878ca21a81ae4213ee6bc
Author: Yuugo Yoneda <yogo.0917.sabu@gmail.com>

irqchip/at550: Add SiRF AT550 interrupt controller driver

This commit adds an interrupt controller driver for the SiRF AT550 SoC,
supporting 64 level-sensitive IRQ sources across two 32-bit banks
dispatched through a linear IRQ domain.

> diff --git a/drivers/irqchip/irq-at550.c b/drivers/irqchip/irq-at550.c
> new file mode 100644
> index 0000000000000..533d07afb7a20
> --- /dev/null
> +++ b/drivers/irqchip/irq-at550.c

[ ... ]

> +static void __exception_irq_entry at550_handle_irq(struct pt_regs *regs)
> +{
> +	/* Bounded, so that a source which does not deassert cannot hang the CP=
U */
> +	for (unsigned int i =3D 0; i < AT550_IRQ_COUNT; i++) {
> +		unsigned int hwirq =3D readl(at550_intc + AT550_IRQ_ID) & AT550_IRQ_ID=
_MASK;
> +
> +		if (hwirq =3D=3D AT550_IRQ_ID_NONE)
> +			return;
> +
> +		if (hwirq >=3D AT550_IRQ_COUNT) {
> +			pr_err_ratelimited("Invalid source %u\n", hwirq);
> +			return;
> +		}
> +
> +		if (generic_handle_domain_irq(at550_domain, hwirq))
> +			return;
> +	}
> +}

[Severity: Medium]
Can returning early on a failed generic_handle_domain_irq() cause an
infinite IRQ storm?

If hwirq is unmapped (for example, after irq_dispose_mapping() on an
unmasked line, since at550_domain_ops has no .unmap callback),
generic_handle_domain_irq() returns -EINVAL without running
handle_level_irq() or spurious-IRQ detection.

Because AT550 sources are level-sensitive, returning without masking
hwirq leaves the line asserted, causing immediate re-entry into
at550_handle_irq() and starving other interrupts.  Masking the source in
at550_mask_reg(hwirq), logging an error, and continuing avoids this.

[ ... ]

> +	ret =3D set_handle_irq(at550_handle_irq);
> +	if (ret)
> +		goto err_remove_domain;
> +
> +	irq_set_default_domain(at550_domain);
> +
> +	return 0;

[Severity: Low]
Should at550_irq_init() avoid calling irq_set_default_domain()?

As noted in kernel/irq/irqdomain.c, the default IRQ domain is only for
legacy non-DT/non-ACPI platforms that cannot map firmware to fwnodes,
and modern DT-only drivers should not use it.  Setting it here exposes
at550_domain as the global fallback for buggy NULL-domain lookups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-at550-rfc-=
v1-v4-0-15a6f2a10d4e@gmail.com?part=3D4
