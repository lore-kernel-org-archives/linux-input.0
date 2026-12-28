Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461066;
	b=oYYC7NTw0Ry2Zhma/veZ4f635u3cVw9BGWapViZLZjwyakqcOQClpzvSAVL5WxoaI2eF
	 DzYhRF7qD+STjRXKt8CcAH8MSJg+viimty45+/BFaJsXe37IPN96PVUISI9Onn5/8ffsE
	 iPwXCkMD0tr3ym90a4RfYJgtm3S2QNOE0eglPuMqM0YJx7AjjA6Gdnh4ZsL8XqZ2fLL7K
	 04wGssIDpOvJaKKjNC4ZnlvolFFulNcl5eRoa2QDKRIRSyWe3FLd7VLcaCrcxxUp8V2t8
	 kDE7HoeCZ9P1QlqU67BJK22qVMyNZ5dhmCoxrl2/N5wiKMsob4Z/FyUNLCESj3RgS1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461066;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=F94FQFVPtHFNIT8SFWKEcmrS59DGOwDxWU4U5bDuy2E=;
	b=x05NGRki1IWPzXMIjJ3/I+RGSFMAOm/xfdLvHvPEljNSpwxoijetPtm4lZQdUk9OJaGh
	 rZxu8grMXNVjFEldraLTMmvsKwlevTaskt2WpA3XoSY61GkmDWicPfazO42D+f4fNO3eo
	 cZgX3BYbxoLumIhdIpZG5Gx8FOxMkyWjD5vjXonLm7zQpFjdAvxgr3D1YxvQdJFDc/3Lr
	 zRxBuJfCXDQk2mowS5lifBt1tb4s9xZ0TiJfQtQ11XVf/9+WuDORiOLRaSMY6BYi/yGM+
	 hsO2lZBSOIgz4O/m1ZbsO6hxPtrkTrwmTuL6CZ/EXNIeZ5XFRfeh/dZqXJhCWu3eaPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYj1641M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF22C606A682;
	Mon, 28 Dec 2026 12:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYj1641M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 908AF1F000DA;
	Mon, 28 Dec 2026 12:30:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798461065;
	bh=F94FQFVPtHFNIT8SFWKEcmrS59DGOwDxWU4U5bDuy2E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=XYj1641MtAJq5gpmAuaxKPDTL0O/rzOlM7A9/6Vf5y6kkOglz73IstIWWYxEIsZrC
	 FL/2D7parptaJ30yGiXLnrAev9qUdQD5z1I+/p5n6nVj/T2pqX2PWrPhFlgHFwM8/M
	 ml2eSahm7/JO7+ME9ZCZJzbFpRwVyPuIikwOb7SRa4ArE/IgZn6RNrBhNpeQ42tz2+
	 NC3jZHtGLB2PMpnUBsaEyc3Q48sqQLtgCGtjH9sQieVX5WT2HYcRWOTS+1lVIBDCtm
	 QsJjJ3PhLDC5sxhxtTfx4MRZmFi1xtZPvnc09F7E7EgjXD9qQU6lnIKfKmR8fFFead
	 MEh9X3IRU3KzQ==
Date: Mon, 28 Dec 2026 12:30:40 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Cc: dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>, Abel
 Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee
 Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, Griffin
 Kroah-Hartman <griffin@kroah.com>, Bjorn Andersson <andersson@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
 Saravana Kannan <saravanak@kernel.org>, Marek Szyprowski
 <m.szyprowski@samsung.com>, Konrad Dybcio <konradybcio@kernel.org>,
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>, Daniel Lezcano
 <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, Lukasz Luba
 <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij
 <linusw@kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>, Sebastian Reichel
 <sre@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, Wim Van
 Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Nam
 Tran <trannamatk@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, Mark
 Brown <broonie@kernel.org>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, Jaroslav Kysela
 <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org,
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-sound@vger.kernel.org
Subject: Re: [PATCH RFC 31/48] mfd: qcom-spmi-pmic: Support PMICs described
 by a single device node
Message-ID: <20261228123040.0462e805@jic23-hlaptop>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-31-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
	<20261227-b4-spmi-pmic-flat-v1-31-b3488aad9392@oss.qualcomm.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 27 Dec 2026 05:55:35 +0200
Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org> wrote:

> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The driver relies on the device tree to describe all functions of the
> PMIC, including register offsets and interrupts. These do not depend on
> the board, so all users have to repeat the same data, adjusting the
> SPMI user ID in each of the interrupts specifiers if the PMIC is
> assigned a different one.
> 
> Let the driver supply this data for PM8150. If the PMIC node uses the
> new bindings, register an SPMI device for each additional user ID listed
> in the reg property and create platform devices for the PMIC functions,
> passing the resources to them. The parent of each function is the SPMI
> device it is accessed through, so function drivers can continue looking
> up the regmap and the PMIC in the same way.
> 
> PMICs described by the old device trees are handled as before. The new
> description is recognised by the lack of #address-cells and by the reg
> property listing all user IDs. The former is not enough on its own: the
> second nodes of PM6125, PMC8180C, PMP8074 and PMS405 omit it.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Mostly looks fine to me. Most of the comments are about not following the guidance
in cleanup.h.   Whilst you probably won't get a grumpy Linus reply like the ones
that motivated that set of docs being written, it is definitely good practice to
follow them even if it results in a bit of jumping through hoops.

Jonathan

> ---
>  drivers/mfd/qcom-spmi-pmic.c | 346 ++++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 343 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
> index 5ac75acc3c77..05c2d11645a2 100644
> --- a/drivers/mfd/qcom-spmi-pmic.c
> +++ b/drivers/mfd/qcom-spmi-pmic.c



> +static int pmic_spmi_add_cell(struct spmi_device *base, struct spmi_device *parent,
> +			      struct device_node *irq_np, const struct pmic_spmi_cell *cell)
> +{
> +	struct device *dev = &base->dev;
> +	struct platform_device_info info = {
> +		.parent = &parent->dev,
> +		.name = cell->name,
> +		.id = PLATFORM_DEVID_AUTO,
> +	};
> +	struct device_node *np __free(device_node) = NULL;
> +	struct resource *res __free(kfree) = NULL;

This is not following the guidance in cleanup.h. Linus got marginally grumpy
about people not declaring these at the top and wanting to have constructor
and destructor next to each other.  I've not seen anything saying he changed
his mind of that and in general I agree with that it makes things easier to read
than doing this + avoids subtle ordering issues.


> +	struct platform_device *pdev;
> +	unsigned int i, num_res = 0;
> +	int virq;
> +
> +	if (cell->prop && !pmic_spmi_has_prop(dev->of_node, cell->prop))
> +		return 0;
> +

As you only need a reference in one path here, the best you can do
is put the destructor as near as possible so declare np here. Or you 'could'
avoid the problem by factoring this out to a helper and instead getting
a reference on the fwnode in both paths. That way it's unconditional
that we need to release it. Bit fiddlier but I think that is my preference.


	

 +	if (cell->node) {
> +		np = of_get_child_by_name(dev->of_node, cell->node);
> +		if (np ? !of_device_is_available(np) : !cell->optional)
> +			return 0;
> +
> +		info.fwnode = of_fwnode_handle(np);
> +	} else {
> +		info.fwnode = dev_fwnode(dev);
> +		info.of_node_reused = true;
> +	}
> +
	struct resource *res __free(kfree) = 
		kcalloc_objs();
should do the job I think.

> +	res = kcalloc(ARRAY_SIZE(cell->reg) + cell->num_irqs, sizeof(*res), GFP_KERNEL);
> +	if (!res)
> +		return -ENOMEM;
> +
> +	for (i = 0; i < ARRAY_SIZE(cell->reg) && cell->reg[i]; i++)
> +		res[num_res++] = DEFINE_RES_REG(cell->reg[i], PMIC_PERIPH_SIZE);
> +
> +	for (i = 0; i < cell->num_irqs; i++) {
> +		virq = pmic_spmi_map_irq(base, parent, irq_np, &cell->irqs[i]);
> +		if (virq < 0) {
> +			dev_warn(dev, "%s: failed to map IRQ %#x.%u, skipping\n",
> +				 cell->name, cell->irqs[i].periph, cell->irqs[i].irq);
> +			return 0;
> +		}
> +
> +		res[num_res++] = DEFINE_RES_IRQ_NAMED(virq, cell->irqs[i].name);

Ah. This is where you can't get the IRQ type in needed in the thermal driver.
Just define the resource manually and you should be able to do so.
Something like.
		res[num_res++] = (struct resource) {
			.name = cell->irqs[i].name,
			.flags = IRQ_RESOURCE_IRQ | IORESOURCE_IRQ_HIGHEDGE | IORESOURCE_IRQ_LOWEDGE,
			....
		};
Those helper macros are for common corners, not exhaustive set of what can be
provided I think.

> +	}
> +
> +	info.res = res;
> +	info.num_res = num_res;
> +
> +	pdev = platform_device_register_full(&info);
> +	if (IS_ERR(pdev))
> +		return PTR_ERR(pdev);
> +
> +	return devm_add_action_or_reset(dev, pmic_spmi_cell_unregister, pdev);
> +}


