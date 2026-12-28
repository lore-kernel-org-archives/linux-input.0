Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459182;
	b=WUMrldMIEXTgMF8+4JTa7nkIQHAxjyziejgz9iQ2AcKN8mwBhegLBoZ9F7nnBd3gQmu3
	 a33FpzY4Bz1xBig0Q1GEPFocLtYcp1gYTqsZFibJft+l6CVLnSXKtIjZpYnsb+76JkoUF
	 de+nJMh0lic4K3RX5ClFk4OPU6kUuZfziTNAhxNgHbwRoYANmqAnftATgJScz6MCmqI0c
	 ZyorkNNg26HddscC6+mzQMgI0ev9BitzWt9lLyA6qlVA1BB1kkvINSAamS55sihCgAA79
	 HblbzJvvo1YhO6cyu6oSwIt/1moxRWcSi35iXIK8BvaCVE/DzBu1gHHT3kxEm1H4hKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459182;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WF4TRmX1rkSZj7F1+GsP5vkV34GLXGyED6lCCA3fQlA=;
	b=y/6hRiURSGyqjond4PypnHzScSKKnPNCJKi20ymCZCkjdYeG45HdeuOukuQlqpqUcCh/
	 KiPn+3khDwFfF2bG5ZIjMVYyeR9zH71593eNaKyz7g3Z7hs8fep6QrjErR4prmDcTc1Xh
	 jJtWrhCA+yuBznoAe5bcLKgnKuLl3S9usr8cjMkSSvFvBfFjkZuDJU0lc3voRW6TMl0wz
	 dDWDwJr8/V0gAHy2KqoogeeQHuKJ1Vl1Js8vltk2SoyXpz9kGpnkBTCVIdqKXhSFKpAS0
	 TTt/Jkt3fbTJvJxKmpcJiDBzg2mSpZsxgsmTGJJjvOOWm8be+Ql5Y+3SVP5EnbkcL3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Id5q6GtI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C0E606A31F;
	Mon, 28 Dec 2026 11:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Id5q6GtI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F0C61F000DA;
	Mon, 28 Dec 2026 11:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798459182;
	bh=WF4TRmX1rkSZj7F1+GsP5vkV34GLXGyED6lCCA3fQlA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Id5q6GtIo0K+eURwe6hXg49Syayh+kpB0EWNbR5AYDQXtSM2Z5H2NxXaVXanKSYEz
	 SBd+0o8bXnV74cUZswKkONEct80ZjoRjoKJ8UNmQOi6wp9PQvH4k5r4tua+SgE+N/V
	 BctaX2gJkPrmbOJ6jx0hkBXUvPP+0KZ74GiigWgj97f1piQ8mQwRgHlOs3jNxYXb0I
	 UYjS92gLPkmiBdLNcfRlb+m+uSVk7rt7JmStzs6FdHilTKQ6B4oKsEmNITKY6LXHSe
	 ItwnZTlvKwYOWuiP/eerITSyU5OmUMVEhT4seVo4CJqGSu2pun3Q1+/bOGn+5lyXu+
	 pc7wx2JY9KUgA==
Date: Mon, 28 Dec 2026 11:59:16 +0000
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
Subject: Re: [PATCH RFC 14/48] thermal: qcom: temp-alarm: Support devices
 created by the PMIC driver
Message-ID: <20261228115916.3761020c@jic23-hlaptop>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-14-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
	<20261227-b4-spmi-pmic-flat-v1-14-b3488aad9392@oss.qualcomm.com>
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

On Sun, 27 Dec 2026 05:55:18 +0200
Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org> wrote:

> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The driver depends on the device node of the function for the register
> base and the interrupt. This prevents it from being used by the PMICs
> which describe all their functions with a single device node, like
> PM8008. The temperature alarm is created by the PMIC driver there and
> has neither reg nor compatible properties.
> 
> Get the base from the platform device resource if there is one and
> replace the module alias with a platform device ID table.
> 
> There is also nothing to specify the trigger type of the interrupt for
> such devices, in which case it is enabled without selecting any of the
> edges and never fires. Use both edges by default, as most of the device
> trees do. The type specified in the device tree still has a priority.

This seems very odd..  If it is a fundamental characteristic of the device
that both edges is correct, then fair enough but I'd probably expect
to see a bunch of fixes to DT to first bring all trees inline with that.
If not, then there is a reason to set it and in your conversions you
are going to run into that.  Therefore a way to provide that info is
a necessary precursor to this series.

Mind you, I'm not immediately seeing why you can't just wire it through
in the IO_RESOURCE_IRQ magic bits for trigger type. Is the point
here that the mfd parent is irq chip so there is no firmware anywhere
and you have decided to fill in the details here rather than in the
mfd? I think I'd do it when adding the resource (so in the mfd)
mostly to bring those inline with what happens if there is firmware.

Jonathan



> 
> The interrupt is named after the device node, which now can be the PMIC
> itself. Use a fixed name, matching the node name required by the
> bindings.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/thermal/qcom/qcom-spmi-temp-alarm.c | 35 ++++++++++++++++++++---------
>  1 file changed, 24 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/thermal/qcom/qcom-spmi-temp-alarm.c b/drivers/thermal/qcom/qcom-spmi-temp-alarm.c
> index 9fb63fa36fa7..4b047587fe30 100644
> --- a/drivers/thermal/qcom/qcom-spmi-temp-alarm.c
> +++ b/drivers/thermal/qcom/qcom-spmi-temp-alarm.c
> @@ -10,6 +10,7 @@
>  #include <linux/err.h>
>  #include <linux/iio/consumer.h>
>  #include <linux/interrupt.h>
> +#include <linux/irq.h>
>  #include <linux/module.h>
>  #include <linux/of.h>
>  #include <linux/platform_device.h>
> @@ -758,13 +759,12 @@ static int qpnp_tm_init(struct qpnp_tm_chip *chip)
>  static int qpnp_tm_probe(struct platform_device *pdev)
>  {
>  	struct qpnp_tm_chip *chip;
> -	struct device_node *node;
> +	struct resource *res;
>  	u8 type, subtype, dig_major, dig_minor;
> -	u32 res, dig_revision;
> +	unsigned long irq_flags = IRQF_ONESHOT;
> +	u32 dig_revision;
>  	int ret, irq;
>  
> -	node = pdev->dev.of_node;
> -
>  	chip = devm_kzalloc_obj(&pdev->dev, *chip);
>  	if (!chip)
>  		return -ENOMEM;
> @@ -777,9 +777,14 @@ static int qpnp_tm_probe(struct platform_device *pdev)
>  	if (!chip->map)
>  		return -ENXIO;
>  
> -	ret = of_property_read_u32(node, "reg", &res);
> -	if (ret < 0)
> -		return ret;
> +	res = platform_get_resource(pdev, IORESOURCE_REG, 0);
> +	if (res) {
> +		chip->base = res->start;
> +	} else {
> +		ret = of_property_read_u32(pdev->dev.of_node, "reg", &chip->base);
> +		if (ret < 0)
> +			return ret;
> +	}
>  
>  	irq = platform_get_irq(pdev, 0);
>  	if (irq < 0)
> @@ -794,8 +799,6 @@ static int qpnp_tm_probe(struct platform_device *pdev)
>  			return ret;
>  	}
>  
> -	chip->base = res;
> -
>  	ret = qpnp_tm_read(chip, QPNP_TM_REG_TYPE, &type);
>  	if (ret < 0)
>  		return dev_err_probe(&pdev->dev, ret,
> @@ -876,8 +879,12 @@ static int qpnp_tm_probe(struct platform_device *pdev)
>  
>  	devm_thermal_add_hwmon_sysfs(&pdev->dev, chip->tz_dev);
>  
> +	/* MFD cells do not specify the trigger type */
> +	if (irq_get_trigger_type(irq) == IRQ_TYPE_NONE)
> +		irq_flags |= IRQF_TRIGGER_RISING | IRQF_TRIGGER_FALLING;
> +
>  	ret = devm_request_threaded_irq(&pdev->dev, irq, NULL, qpnp_tm_isr,
> -					IRQF_ONESHOT, node->name, chip);
> +					irq_flags, "temp-alarm", chip);
>  	if (ret < 0)
>  		return ret;
>  
> @@ -892,7 +899,14 @@ static const struct of_device_id qpnp_tm_match_table[] = {
>  };
>  MODULE_DEVICE_TABLE(of, qpnp_tm_match_table);
>  
> +static const struct platform_device_id qpnp_tm_id_table[] = {
> +	{ .name = "spmi-temp-alarm" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(platform, qpnp_tm_id_table);
> +
>  static struct platform_driver qpnp_tm_driver = {
> +	.id_table = qpnp_tm_id_table,
>  	.driver = {
>  		.name = "spmi-temp-alarm",
>  		.of_match_table = qpnp_tm_match_table,
> @@ -901,7 +915,6 @@ static struct platform_driver qpnp_tm_driver = {
>  };
>  module_platform_driver(qpnp_tm_driver);
>  
> -MODULE_ALIAS("platform:spmi-temp-alarm");
>  MODULE_DESCRIPTION("QPNP PMIC Temperature Alarm driver");
>  MODULE_LICENSE("GPL v2");
>  MODULE_IMPORT_NS("IIO_CONSUMER");
> 

