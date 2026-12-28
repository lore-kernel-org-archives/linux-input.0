Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459416;
	b=cGg31cquz8UldULaDEbGoIJ1caYKjo/7B/WWts1/rhp4fpV4TYFjgiPHY5Hmnxe+HMVV
	 wxtLE4ebZUdZTYaLIALx5/jkYWgvzTj6fW95jtrZIoweamt9B5RAILY/rOzm/ca5/8VF3
	 WSvlVXdlTOuA3nkK5OhkvniicK5awSWRbye7/riftbNkylRbJKcABROC4rPkC4r3aDYeA
	 NdFi0xIp1N6Fbax9Fj3l1zZjQoNmMvXt41FMTWs6dzFXosfkDptQavyLDmAjbrfXIprOk
	 D2Vj1WXQ2RAooc7yxAM3CtVdRy1qjEmI/yx6LthOokZ4lLy+HBwkHYQAedZgv0XlNlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459416;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ws/EIxfQSsg+RvWxz9sluXTn3QEHWMJdznhM+0tcnuc=;
	b=AtZKmogZxI7nD3c0GMFG3Ulw/M3X2LSlKhgoBURQgKnbT4E7feTfv1dU7fT8ox2MZJnu
	 oD26vtYLMLcv/6t+ap5a+Ytv1mGevTeNXQ24+lV451T3r+5Xaq/FcJe3g8FqlYz+2Zws0
	 piDMTUE3JwwZAjCm58keIwXn3x3J75PE2cecwohQLfyNeBA06m3UhcmYwaIstzQfzp3m5
	 WC845ZgNUhI+88gVnk7v5QQyPQ2zm2q19uPWAf2HxwVFB5cwrm2PFroMP+temA77kQYEy
	 NIUvIPao2YDAxukOANXiAb1VWr3lyAztvZXvTzf3qVB7Ih80e6lKyLcgexR1JRkbssQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nl7B91IN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B741606A31F;
	Mon, 28 Dec 2026 12:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nl7B91IN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD5621F000D9;
	Mon, 28 Dec 2026 12:03:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798459415;
	bh=Ws/EIxfQSsg+RvWxz9sluXTn3QEHWMJdznhM+0tcnuc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nl7B91INHS5+2B1jVhz4fTrQMtGE3GotKE/xfcio9RAbJHxQy19Q8ea/Dmgls+W1m
	 PWPsJ7Oc73BFb6dEK0vt6uSFcrW7nD5izQqo+f6StW6zo+Q7Gk7/ZbYQFMPr8wtGDd
	 FD833kGKE1wyV+PPP6OLGZTJDDUjWCcTktJ34c3qvwS3dOQzlRxjHE8xewRq27O6wX
	 S0UJm2Wgsn3JQ1ECotG27VRTyJy+yvMLw0g52xYudcDr8zmAGVBKbPMkbgGbq8sm+F
	 9Ca023feE4KW4arue2LmdZbXocqAvVem17wnpj2vYbFPlQiTeAwZdGeSgeKxZsSccV
	 LjaPaCIf6uU6w==
Date: Mon, 28 Dec 2026 12:03:11 +0000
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
Subject: Re: [PATCH RFC 18/48] iio: adc: qcom-spmi-adc5: Support devices
 created by the PMIC driver
Message-ID: <20261228120311.08373bed@jic23-hlaptop>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-18-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
	<20261227-b4-spmi-pmic-flat-v1-18-b3488aad9392@oss.qualcomm.com>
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

On Sun, 27 Dec 2026 05:55:22 +0200
Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org> wrote:

> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The driver depends on the device node of the function for the register
> base and the match data. This prevents it from being used if the
> function is instantiated by the PMIC driver, as such a function has no
> reg or compatible properties.
> 
> Use the helpers which support both cases and add a platform device ID
> table, so that the driver can be matched and loaded for such devices.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/iio/adc/qcom-spmi-adc5.c | 15 ++++++++++++---
>  1 file changed, 12 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/iio/adc/qcom-spmi-adc5.c b/drivers/iio/adc/qcom-spmi-adc5.c
> index 24ac84580570..a25b2ad1abd3 100644
> --- a/drivers/iio/adc/qcom-spmi-adc5.c
> +++ b/drivers/iio/adc/qcom-spmi-adc5.c
> @@ -19,6 +19,8 @@
>  #include <linux/regmap.h>
>  #include <linux/slab.h>
>  
> +#include <soc/qcom/qcom-spmi-pmic.h>
> +
>  #include <dt-bindings/iio/qcom,spmi-vadc.h>
>  
>  #define ADC5_USR_REVISION1			0x0
> @@ -825,6 +827,13 @@ static const struct of_device_id adc5_match_table[] = {
>  };
>  MODULE_DEVICE_TABLE(of, adc5_match_table);
>  
> +static const struct platform_device_id adc5_id_table[] = {
> +	{ .name = "qcom-spmi-adc5", .driver_data = (kernel_ulong_t)&adc5_data_pmic },
> +	{ .name = "qcom-spmi-adc7", .driver_data = (kernel_ulong_t)&adc7_data_pmic },
I'd prefer these follow the more open format
	{
		.name = ...
		.driver_data = ...
	},
	{
		.name..

Other than that this looks fine.

Jonathan

> +	{ }
> +};
> +MODULE_DEVICE_TABLE(platform, adc5_id_table);
> +
>  static int adc5_get_fw_data(struct adc5_chip *adc)
>  {
>  	const struct adc5_channels *adc_chan;
> @@ -849,7 +858,7 @@ static int adc5_get_fw_data(struct adc5_chip *adc)
>  
>  	chan_props = adc->chan_props;
>  	iio_chan = adc->iio_chans;
> -	adc->data = device_get_match_data(adc->dev);
> +	adc->data = platform_get_match_data(to_platform_device(adc->dev));
>  	if (!adc->data)
>  		adc->data = &adc5_data_pmic;
>  
> @@ -890,7 +899,7 @@ static int adc5_probe(struct platform_device *pdev)
>  	if (!regmap)
>  		return -ENODEV;
>  
> -	ret = device_property_read_u32(dev, "reg", &reg);
> +	ret = qcom_pmic_get_base(pdev, 0, &reg);
>  	if (ret < 0)
>  		return ret;
>  
> @@ -932,6 +941,7 @@ static int adc5_probe(struct platform_device *pdev)
>  }
>  
>  static struct platform_driver adc5_driver = {
> +	.id_table = adc5_id_table,
>  	.driver = {
>  		.name = "qcom-spmi-adc5",
>  		.of_match_table = adc5_match_table,
> @@ -940,6 +950,5 @@ static struct platform_driver adc5_driver = {
>  };
>  module_platform_driver(adc5_driver);
>  
> -MODULE_ALIAS("platform:qcom-spmi-adc5");
>  MODULE_DESCRIPTION("Qualcomm Technologies Inc. PMIC5 ADC driver");
>  MODULE_LICENSE("GPL v2");
> 

