Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798345200;
	b=K+Smp2wrDZD1uh1GR8NTabRAhyUt0Rf5GLGb3afLPRBMuLXKb/PLW6lEK261Fbr68pf0
	 e0SQIEtGJB+FFTvlho+WFpPUaT/9jvUjBxfy+INssMqvsh4Q/MaKJ9KkK8j8guKU5gYjc
	 pyUkE7oCQ3WyUplg+ECk1gDjgg6vFHo/Fhp6Z9Nhh0+6MmBwKdHhN+ATYTnnyRaAnLl46
	 EAtI3w9dQRleib1hfwOGwabIOBGAzVZY3iUikpNti9iTCQrVxmUryzmufIqkASHgetFmF
	 j7HZbygxlKLPZAdx0/yTMm9izeeJgaYhkW8BzXHOprb6vO7HUhUggY2G1NnV8HoVdbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798345200;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BTLHznqrdXJzYVSvf63T5ETDtU/fno37/dWGk22nC90=;
	b=f2YXRbDO9/hMX6qaTlwT9Z8U30BRcBZq0Df0eQ1r2vyMHX1Rn2Sfm2b6u9mjzK5zb2ev
	 pWHWDaVTLOtqsmOfTQKeqdVyQ3MjpFTOMbYWTdpq8cKZ29Zj/N0RjeEimbmgvnueyLYci
	 /L6xNJeu6qbDnF7b30xrOJlSbk9/khKoSUZZXIOOyi8gfElnECZmilwYsxdQqaMb3Jwau
	 kppNfoY5iweEWpwudWwm6/qZhzfebe0l8ho/cqBR+K7On9d2BZBTH2R7oIS1iu0qOxRvu
	 5ryFj+XFA8qolHdnN7kGNYNSElM68ohpemMlY5WI4E7EZVRo4lYcnHSFixiXpIflY8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLwP7wS6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DAAC606A31A;
	Sun, 27 Dec 2026 04:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLwP7wS6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F9A51F000DB;
	Sun, 27 Dec 2026 04:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798345200;
	bh=BTLHznqrdXJzYVSvf63T5ETDtU/fno37/dWGk22nC90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mLwP7wS6FXwdtTzt48wRFrRvA8bQp1rLL1XuJ0OPzMAgSk5tcbK8xYwa0JLiI04xW
	 UEyFFasLfQF3GBRcvyTg4kczoLu37jWS4D2J3liVNqLt8mEwf3V1lGvi4vRBM/vsNZ
	 2Q+PPs9P7lb9LrTGHlLlFpPpeHVsSvCLZ8aSxrlIMZfIcqQs8J8T/JvmlYnUS43WzI
	 WmFhdmxv+1SOQ98x0mpZ0eqCLUVEGdD7eCH60h+cCKr/KPBa6K55JQ0od525Khnr3i
	 mVlQigugIYtwXZnEQZJCFLr6zCCUFqU4wj9uUgjNxv+zNpvtIBoSJUA1Mze1PQsxtQ
	 QFLOHWib9m5yg==
Message-ID: <sashiko-outbox-289395@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 31/48] mfd: qcom-spmi-pmic: Support PMICs described
 by a single device node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-31-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-31-b3488aad9392@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 04:19:58 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] mfd: qcom-spmi-pmic: qcom_pmic_get() fails for secondary USID
  cells
- [Medium] mfd: qcom-spmi-pmic: pmic_spmi_add_cell() skips cells with
  optional IRQs
- [Medium] mfd: qcom-spmi-pmic: pmic_spmi_add_cell() swallows -ENOMEM
  from IRQ map
- [Medium] mfd: qcom-spmi-pmic: pmic_spmi_add_cell() leaks earlier IRQ
  mappings
- [Low] mfd: qcom-spmi-pmic: passing child cell arrays in
  of_device_id.data
- [Low] mfd: qcom-spmi-pmic: separated NULL init of __free(kfree)
  variable res
- [Low] mfd: qcom-spmi-pmic: missing IRQ_DOMAIN Kconfig dependency
--

commit 01e0b690413657bd8af36897b71e31d75da9bf0d
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

mfd: qcom-spmi-pmic: Support PMICs described by a single device node

This patch adds support for describing a Qualcomm SPMI PMIC with a single
device tree node, registering secondary USID SPMI devices and creating child
platform devices with their register and interrupt resources in the driver,
starting with PM8150.

> diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
> index 5ac75acc3c77a..05c2d11645a23 100644
> --- a/drivers/mfd/qcom-spmi-pmic.c
> +++ b/drivers/mfd/qcom-spmi-pmic.c

[ ... ]

> +#define PMIC_CELLS(n, _cells)						\
> +	(&(const struct pmic_spmi_data) {				\
> +		.num_usids =3D (n),					\
> +		.cells =3D (_cells),					\
> +		.num_cells =3D ARRAY_SIZE(_cells),			\
> +	})
> =20
>  static const struct of_device_id pmic_spmi_id_table[] =3D {

[ ... ]

> @@ -44,7 +197,7 @@ static const struct of_device_id pmic_spmi_id_table[] =
=3D {
>  	{ .compatible =3D "qcom,pm8019", .data =3D N_USIDS(2) },
>  	{ .compatible =3D "qcom,pm8028", .data =3D N_USIDS(2) },
>  	{ .compatible =3D "qcom,pm8110", .data =3D N_USIDS(2) },
> -	{ .compatible =3D "qcom,pm8150", .data =3D N_USIDS(2) },
> +	{ .compatible =3D "qcom,pm8150", .data =3D PMIC_CELLS(2, pm8150_cells) =
},

[Severity: Low]
This isn't a bug, but MFD prefers storing an enum or integer ID in
of_device_id.data and selecting the static const cell array with a switch
in probe, rather than passing child cell arrays through .data.

[ ... ]

> +static struct spmi_device *pmic_spmi_add_usid(struct spmi_device *base, =
u8 usid)
> +{
> +	struct spmi_device *sdev;
> +	struct regmap *regmap;
> +	int ret;
> +
> +	sdev =3D spmi_device_alloc(base->ctrl);
> +	if (!sdev)
> +		return ERR_PTR(-ENOMEM);
> +
> +	sdev->usid =3D usid;
> +
> +	ret =3D spmi_device_add(sdev);
> +	if (ret) {
> +		spmi_device_put(sdev);
> +		return ERR_PTR(ret);
> +	}
> +
> +	ret =3D devm_add_action_or_reset(&base->dev, pmic_spmi_usid_remove, sde=
v);
> +	if (ret)
> +		return ERR_PTR(ret);
> +
> +	regmap =3D devm_regmap_init_spmi_ext(sdev, &spmi_regmap_config);
> +	if (IS_ERR(regmap))
> +		return ERR_CAST(regmap);
> +
> +	return sdev;
> +}

[Severity: Medium]
Can functions parented to a secondary USID still look up the PMIC with
qcom_pmic_get()?

pmic_spmi_add_usid() attaches a regmap to the new spmi_device, but leaves
sdev->dev.of_node and its drvdata unset.  qcom_pmic_get() checks
of_match_device(pmic_spmi_id_table, dev->parent) and reads struct
qcom_spmi_dev from dev_get_drvdata(&sdev->dev), so it returns
ERR_PTR(-EINVAL) for any cell with cell->usid > 0, contrary to the commit
message.

[ ... ]

> +static int pmic_spmi_map_irq(struct spmi_device *base, struct spmi_devic=
e *parent,
> +			     struct device_node *irq_np, const struct pmic_spmi_irq *irq)
> +{
> +	struct irq_fwspec fwspec =3D {
> +		.fwnode =3D of_fwnode_handle(irq_np),
> +		.param_count =3D 4,
> +		.param =3D { parent->usid, irq->periph, irq->irq, irq->type },
> +	};
> +	unsigned int virq;
> +	int ret;
> +
> +	virq =3D irq_create_fwspec_mapping(&fwspec);
> +	if (!virq)
> +		return -ENXIO;

[Severity: Low]
Does this break COMPILE_TEST builds when CONFIG_IRQ_DOMAIN is disabled?

include/linux/irqdomain.h has no stub for irq_create_fwspec_mapping() when
CONFIG_IRQ_DOMAIN=3Dn, and MFD_SPMI_PMIC in drivers/mfd/Kconfig does not
select or depend on IRQ_DOMAIN.  Adding select IRQ_DOMAIN to MFD_SPMI_PMIC
would avoid the build failure.

[ ... ]

> +static int pmic_spmi_add_cell(struct spmi_device *base, struct spmi_devi=
ce *parent,
> +			      struct device_node *irq_np, const struct pmic_spmi_cell *cell)
> +{
> +	struct device *dev =3D &base->dev;
> +	struct platform_device_info info =3D {
> +		.parent =3D &parent->dev,
> +		.name =3D cell->name,
> +		.id =3D PLATFORM_DEVID_AUTO,
> +	};
> +	struct device_node *np __free(device_node) =3D NULL;
> +	struct resource *res __free(kfree) =3D NULL;
> +	struct platform_device *pdev;
> +	unsigned int i, num_res =3D 0;
> +	int virq;
> +
> +	if (cell->prop && !pmic_spmi_has_prop(dev->of_node, cell->prop))
> +		return 0;
> +
> +	if (cell->node) {
> +		np =3D of_get_child_by_name(dev->of_node, cell->node);
> +		if (np ? !of_device_is_available(np) : !cell->optional)
> +			return 0;
> +
> +		info.fwnode =3D of_fwnode_handle(np);
> +	} else {
> +		info.fwnode =3D dev_fwnode(dev);
> +		info.of_node_reused =3D true;
> +	}
> +
> +	res =3D kcalloc(ARRAY_SIZE(cell->reg) + cell->num_irqs, sizeof(*res), G=
FP_KERNEL);

[Severity: Low]
This isn't a bug, but res is allocated unconditionally at function scope
with no goto labels, so defining and initializing it in a single statement
at kcalloc() (as done for irq_np in pmic_spmi_add_cells()) matches the
cleanup.h convention.

[ ... ]

> +	for (i =3D 0; i < cell->num_irqs; i++) {
> +		virq =3D pmic_spmi_map_irq(base, parent, irq_np, &cell->irqs[i]);
> +		if (virq < 0) {
> +			dev_warn(dev, "%s: failed to map IRQ %#x.%u, skipping\n",
> +				 cell->name, cell->irqs[i].periph, cell->irqs[i].irq);
> +			return 0;
> +		}
> +
> +		res[num_res++] =3D DEFINE_RES_IRQ_NAMED(virq, cell->irqs[i].name);
> +	}

[Severity: Medium]
Will returning 0 here prevent cells with optional IRQs from being
registered at all?

When an interrupt's peripheral is not owned by APPS in the SPMI arbiter,
irq_create_fwspec_mapping() returns 0 and pmic_spmi_add_cell() skips
platform_device_register_full().  For pm8941-rtc with qcom,no-alarm (or
qcom-spmi-adc5 falling back to polling mode), the child driver would probe
without that IRQ under the old binding, but is never created here.

[Severity: Medium]
Does checking virq < 0 here also swallow -ENOMEM from
devm_add_action_or_reset() inside pmic_spmi_map_irq()?

Only -ENXIO indicates an unmappable IRQ; converting -ENOMEM to 0 lets
pmic_spmi_probe() succeed with a silently missing child device instead of
propagating the allocation failure.

[Severity: Medium]
Does returning 0 mid-loop leak the IRQ mappings created in earlier
iterations?

Each successful pmic_spmi_map_irq() call creates a virq mapping and
registers a devm_add_action_or_reset() action on &base->dev.  If a later
IRQ fails to map on a multi-IRQ cell and pmic_spmi_add_cell() returns 0,
probe succeeds and those unused virqs and devres entries stay pinned on
the PMIC device until unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-spmi-pm=
ic-flat-v1-0-b3488aad9392@oss.qualcomm.com?part=3D31
