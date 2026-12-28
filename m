Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459287;
	b=zXxuvoNf5tux42mp9kGyiPvFSVNX59aOIIz8OANWBbIl8G0xj/ThyqyeE9t2zpEenw7o
	 zp407GAdPoUmzghLywuk9WjVzwfXH4bt+6AMuslf5bruOqXyTxEY02XbYeGu5GODV42vt
	 jUAwHVRADiP4fdEEGML7dFDAnCt+Z5je1aX4cArtYES0fVh0u2bdKTmcptO01zkaHUnCD
	 LnnlJ1vqpvrDMQ5pfPDF30ggBQttgTQ1gLPSprC+KKctMg0pwTavKzYsa701KkR0unc2h
	 s3flSqkjfxRu40rixXsHWwFhBCaEbOFz/+R1kKaAt1no9XQpgupJYBgma3EUarIkKMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459287;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=L/cP9Zz14kdOzqqNn/YsO6vyX2Nz8mpO28NcA42BNaI=;
	b=ucgACRZzke4NFaANdZ9CWFI1rQhqAYb1T5wkNhQAxeMBQAyVnObKDQtPjnv7CiqdCNVE
	 qcoiK9XvBfhfSPKNPg+VS58QPBM7p07gKIz1vgZLvj1CQUSbXMMwJiszBW2dZOUIL+URc
	 fHinNCDmmOqxF9IIft5Ad+OevyA8Ivd62BCPGj0X7svJMSODlIzJh9efEAKzEvbmqsaaz
	 phG1z4fywHUDBAltvzrqO1RSVI7kq9/o5k2uLImEwbSDCxDhOtx/sFuemkvDI8RrdLaE4
	 KcUtooGfXvaQFn2EqCHDKXcdml0aCBQ35+nZ1eG4INC7MhljTTwVJJDy1tiTKyl05Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cr4BqTE6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38564606A682;
	Mon, 28 Dec 2026 12:01:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cr4BqTE6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA7F21F000DA;
	Mon, 28 Dec 2026 12:01:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798459287;
	bh=L/cP9Zz14kdOzqqNn/YsO6vyX2Nz8mpO28NcA42BNaI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Cr4BqTE6XAjyNbBVqMx77SpMwmtYiIZbqSTv8XyBnQiAWc50DdKYCXLkGYWWd549F
	 EhrnH2kjYf9WNOhNvJGbhbm/VxNNtj8bPN1yMr8EB5zOgmI+KoXq1/rdf6knP/z5ya
	 dqUkGFs94F9eHRTLNu2Q2Zgo44jaEgCFpfa3gWnRyaGjBEJk5ZLturlIuNaEqfR1Wh
	 b718BwpFnxo6b5gBDeiNZ9/j7SXnhKkNQlPd1ytk6keOpfXTkArZPeS+EWBemAM/jH
	 KI6XQCAEwXXOYYgCeSElfAEquwaXRPlk8o7QIUrUX+8/9YWosa0h1YBuYfwqra27JE
	 2ECF8DswLh72Q==
Date: Mon, 28 Dec 2026 12:01:03 +0000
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
Subject: Re: [PATCH RFC 15/48] thermal: qcom: adc-tm5: Support devices
 created by the PMIC driver
Message-ID: <20261228120103.383f9545@jic23-hlaptop>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-15-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
	<20261227-b4-spmi-pmic-flat-v1-15-b3488aad9392@oss.qualcomm.com>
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

On Sun, 27 Dec 2026 05:55:19 +0200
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
>  drivers/thermal/qcom/qcom-spmi-adc-tm5.c | 17 +++++++++++++++--
>  1 file changed, 15 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/thermal/qcom/qcom-spmi-adc-tm5.c b/drivers/thermal/qcom/qcom-spmi-adc-tm5.c
> index 12d30affcc5d..939c4fbc2546 100644
> --- a/drivers/thermal/qcom/qcom-spmi-adc-tm5.c
> +++ b/drivers/thermal/qcom/qcom-spmi-adc-tm5.c
> @@ -20,6 +20,8 @@
>  
>  #include <linux/unaligned.h>
>  
> +#include <soc/qcom/qcom-spmi-pmic.h>
> +
>  #include "../thermal_hwmon.h"
>  
>  /*
> @@ -950,7 +952,7 @@ static int adc_tm5_get_dt_data(struct adc_tm5_chip *adc_tm, struct device_node *
>  
>  	channels = adc_tm->channels;
>  
> -	adc_tm->data = of_device_get_match_data(dev);
> +	adc_tm->data = platform_get_match_data(to_platform_device(dev));
>  	if (!adc_tm->data)
>  		adc_tm->data = &adc_tm5_data_pmic;
>  
> @@ -1002,7 +1004,7 @@ static int adc_tm5_probe(struct platform_device *pdev)
>  	if (!regmap)
>  		return -ENODEV;
>  
> -	ret = of_property_read_u32(node, "reg", &reg);
> +	ret = qcom_pmic_get_base(pdev, 0, &reg);
>  	if (ret)
>  		return ret;
>  
> @@ -1055,7 +1057,18 @@ static const struct of_device_id adc_tm5_match_table[] = {
>  };
>  MODULE_DEVICE_TABLE(of, adc_tm5_match_table);
>  
> +static const struct platform_device_id adc_tm5_id_table[] = {
> +	{ .name = "qcom-spmi-adc-tm5", .driver_data = (kernel_ulong_t)&adc_tm5_data_pmic },

Format these consistently.  Style below looks better to me.


> +	{
> +		.name = "qcom-spmi-adc-tm5-gen2",
> +		.driver_data = (kernel_ulong_t)&adc_tm5_gen2_data_pmic,
> +	},
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(platform, adc_tm5_id_table);
> +
>  static struct platform_driver adc_tm5_driver = {
> +	.id_table = adc_tm5_id_table,
>  	.driver = {
>  		.name = "qcom-spmi-adc-tm5",
>  		.of_match_table = adc_tm5_match_table,
> 

