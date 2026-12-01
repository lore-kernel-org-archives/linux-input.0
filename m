Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139298;
	b=TICwJro7x1C8usc71NTPO6+K2KiL/lO5dL2B1lqs9kSt/zlFZHyTJP14js4x96eE+B2w
	 RHQSkdMe4lvxrcMt2j5un8lPOr9RPahHkK1LXy98zgXAK12H7UKeSCu3TziU3c0PVSdoA
	 tUv1RqFw/iimvtbNANuLX83h+iXmmejH85D5RrpHsGVrCTVLe/Tz1yn8FbPEbB6XceL1N
	 wL7x045eD3NdM9GHK2TBZGIBis7rRwgjw1+ovbsjU4KnrlJa/7AxxZRZz2aDIT7lcLC3i
	 47PI3HlrVrgxdD/0zvzGbZQsujbDNtnYwFhfe4jClPTDVFb6oR25BG8KLkNMXKoZDGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139298;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=787jwHELXNdWhuaoZiZIPiLFMAnt0zeKTwJy855ynYI=;
	b=dAU031JGtkfTNK8UUhW/5ZleRtUIi6PlfuztQxSAPS+oj82YnBnvuZE02wGkuKP9Ri5a
	 sr7Ast/0u5xbDvAb73XVHYqvne1tTK1RrQ/D6KlNQ+O3IvDVKgQC+wls7MC0vGgI/axT/
	 CFIYq9T9FpLYsgwipbvl9YT6a+vdoANAl1Fk1gwHBHFbCxtSE2vaBPQXBrch+L3RaYOE0
	 wm94CYR7NMTiEOxaKMqTKuW9PURgsv6jxTe799j4KARWZqQex/RZUCO63dN1b4vPY89qA
	 ML67h4Jng4fZeJT9yaoo7XdxFDI/cXkjmpatK8I1KT6kHB+Kgks1QOeR6gSg7nYTYJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adtFZv1U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C893606A31A;
	Tue,  1 Dec 2026 15:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adtFZv1U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6EAB1F000C1;
	Tue,  1 Dec 2026 15:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796139297;
	bh=787jwHELXNdWhuaoZiZIPiLFMAnt0zeKTwJy855ynYI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=adtFZv1UX9Mjx333rvldFWeN/jkY2Q+z0qkP3KT+hIIpVw6vwfHArJ2kI2RWgN6AX
	 QciMHH7ifCdq47EjU+ToF+A7n2dJ1NmINOzjT4AUgj+k6iv0SbGAfB4habbBrELEk3
	 tCJ6hAf4UHnLFa3N67B85461SsRL9Qi0oGL0ZuM11tKTObGX+ch9SSrkA9f/FsObZN
	 +NWmJtBB9P9aafFt2IdDVDOIJINyPRqDkSA7p0PaFzryzvjxHPZqb8+bqg8YeANyCZ
	 aAtfwsDBoyQVcJxYpychDqSZkbU5pMCAkPWiMrcNXjhCu1krj5PMSRenO+HrIuxIKR
	 xv+T2SZUpqgcg==
From: Thomas Gleixner <tglx@kernel.org>
To: yogo.0917.sabu@gmail.com, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>, Radu Rendec <radu@rendec.net>, Ulf Hansson
 <ulfh@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, Adrian
 Hunter <adrian.hunter@intel.com>, Jonathan Corbet <corbet@lwn.net>, Shuah
 Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Russell King <linux@armlinux.org.uk>, Arnd Bergmann <arnd@arndb.de>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>, Linus Walleij
 <linusw@kernel.org>, Drew Fustini <fustini@kernel.org>,
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org,
 linux-mmc@vger.kernel.org, linux-doc@vger.kernel.org, soc@lists.linux.dev
Subject: Re: [PATCH RFC 2/6] irqchip: add the SiRF AT550 interrupt controller
In-Reply-To: <20261117-at550-rfc-v1-v1-2-5879573cb825@gmail.com>
References: <20261117-at550-rfc-v1-v1-0-5879573cb825@gmail.com>
 <20261117-at550-rfc-v1-v1-2-5879573cb825@gmail.com>
Date: Tue, 01 Dec 2026 16:34:53 +0100
Message-ID: <87se0hovz6.ffs@fw13>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Tue, Nov 17 2026 at 22:06, yy-Local-LLM via wrote:
> From: yy-Local-LLM <yogo.0917.sabu@gmail.com>

That's not a valid name, unless you are an LLM... See
Documentation/process/

> Register the root controller through IRQCHIP_DECLARE and a linear
> domain. Validate the chip ID before writes, mask both banks during setup
> and route sources to IRQ. Keep dispatch bounded and leave the DSP mask
> registers alone. The register operations derive from the 6.12.60
> YPL514si bring-up. The device owner has now booted the 7.4-rc3 candidate
> through JWM on this upstream initialization path.

This is bogus change log as it describes what the patch is doing and
nobody cares about the 6.12.60 bring-up and who booted a random kernel
with this patch applied.

>  SIS 190 ETHERNET DRIVER
>  M:	Francois Romieu <romieu@fr.zoreil.com>
> diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
> index 136bab41f..abf704110 100644
> --- a/drivers/irqchip/Kconfig
> +++ b/drivers/irqchip/Kconfig
> @@ -852,4 +852,9 @@ config IRQCHIP_XILINX_SMMU_CSR
>  	  ZynqMP-class platforms where a vendor CSR block mediates SMMU
>  	  interrupts.
>  
> +config AT550_IRQ
> +	bool
> +	depends on ARM
> +	select IRQ_DOMAIN

The entries in this file are alphabetically ordered.

>  endmenu
> diff --git a/drivers/irqchip/Makefile b/drivers/irqchip/Makefile
> index 16a5fd126..0aa36c7b8 100644
> --- a/drivers/irqchip/Makefile
> +++ b/drivers/irqchip/Makefile
> @@ -136,3 +136,5 @@ obj-$(CONFIG_MCHP_EIC)			+= irq-mchp-eic.o
>  obj-$(CONFIG_SOPHGO_SG2042_MSI)		+= irq-sg2042-msi.o
>  obj-$(CONFIG_SUNPLUS_SP7021_INTC)	+= irq-sp7021-intc.o
>  obj-$(CONFIG_IRQCHIP_XILINX_SMMU_CSR)	+= irq-xilinx-smmu-csr.o
> +
> +obj-$(CONFIG_AT550_IRQ) += irq-at550.o

Ditto.

> +static void __iomem *at550_intc;
> +static struct irq_domain *at550_domain;
> +
> +static void at550_irq_mask(struct irq_data *data)
> +{
> +	void __iomem *reg = at550_intc + AT550_MASK + (data->hwirq / 32) * 4;
> +
> +	writel(readl(reg) & ~BIT(data->hwirq % 32), reg);
> +}
> +
> +static void at550_irq_unmask(struct irq_data *data)
> +{
> +	void __iomem *reg = at550_intc + AT550_MASK + (data->hwirq / 32) * 4;
> +
> +	writel(readl(reg) | BIT(data->hwirq % 32), reg);
> +}
> +
> +static struct irq_chip at550_chip = {
> +	.name = "at550-intc",
> +	.irq_mask = at550_irq_mask,
> +	.irq_unmask = at550_irq_unmask,

Tabular layout as documented in:

   https://docs.kernel.org/process/maintainer-tip.html

> +static void __exception_irq_entry at550_handle_irq(struct pt_regs *regs)
> +{
> +	unsigned int count, hwirq;
> +
> +	for (count = 0; count < AT550_IRQ_COUNT; count++) {

for (unsigned int count = 0; ...

> +		hwirq = readl(at550_intc + AT550_IRQ_ID) & 0xff;

                unsigned int hwirq =

So that variables are declared in the scope in which they are used.

> +		if (hwirq == 0xff)
> +			return;
> +		if (hwirq >= AT550_IRQ_COUNT) {
> +			pr_err_ratelimited("at550-intc: invalid source %u\n", hwirq);
> +			return;
> +		}
> +		if (generic_handle_domain_irq(at550_domain, hwirq))
> +			return;
> +	}
> +}
> +
> +static int __init at550_irq_init(struct device_node *node,
> +				struct device_node *parent)
> +{
> +	int ret;
> +
> +	if (parent || at550_intc)
> +		return -EINVAL;
> +	at550_intc = of_iomap(node, 0);
> +	if (!at550_intc)
> +		return -ENOMEM;
> +	if ((readl(at550_intc + AT550_CHIP_ID) & 0xffff) != 0x1230) {

No magic numbers. Make that 0x1230 a proper define.

> +		ret = -ENODEV;
> +		goto unmap;
> +	}
> +	/* A set mask bit enables a source; clear level bits route it to IRQ. */

Clearly your newline key is broken. Please structure the code so it
becomes readable.

Thanks,

        tglx
