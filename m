Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457624;
	b=jY9Oo3YeiQWq+mB+5ZuZ0RoFS9m/3rqK7CbR66APiVuLJIy/YHi2t8aOto6naPi03OR9
	 pH1ZUsCjjS80Keg3cv9ogxzoIA5jV94xgPqSMicX60yMymFvE+qRR/Vq+l4hZxw6mGIUU
	 WgtsdbNwoWlqPvmW2wSf/ZPrdmgdg6zMzLTg8/4h6UbjIKcN0iWa9AsDhAqdRLEvxgQ0Z
	 VytUygZD3rnHhM058pox5yCbpWrNn7gA7bgAQfvv6iL11HpYcmvJJcBfpbipM/BeMQSCf
	 AsxlXDJYoAJWxwDwSCLQN9dtmhG2mWEL1trB9rc/7E7Bd5du/Spw6EWMcEnU9nJhVmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457624;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZrAI0VWxOMsYF+s3H1L5YvQpO0kHvzzuQlICb0T1muw=;
	b=Ff929Kir/LVy/MnrvFyCvSEBdZTn+xfMLPJu6294j0bwwsM7W/W3oHATZF8MhX7F5iiZ
	 G1y/9OGh4H1ZuNbHPHPuCSQLg2pyCcYkq831cxQZU+2ecfeNtr90BU1JcKTJzjUpiPsfn
	 K6xcmgVNlz0U1x2GbP6yM+DzjDA4D/MIDgZPKKRdAXCei0+tI568NyPRQL5Eiam9/G4Yh
	 A3UXyo0TXda2UnSrZjqOAYyyB3wRIKTi84G8Q6J+/p6ZL9eTxUCLdNW9Uxh7dWFjJtDFY
	 E7zGbNnCvvXh0h1GCVT+DPXF/FD0Rd4RL0wk60xjHI7R0ZlFR1EEs5s7DqFvi6tXt7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YmKqUd//";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7839606A690;
	Mon, 28 Dec 2026 11:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmKqUd//
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30E3B1F000D9;
	Mon, 28 Dec 2026 11:33:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457624;
	bh=ZrAI0VWxOMsYF+s3H1L5YvQpO0kHvzzuQlICb0T1muw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=YmKqUd//uwkao9ZEeqN0F3rGfACqOKJ8ZBqv9bpRuF91bAOSn9uKVi1P84AceJAHi
	 XkNKiwnr3fhN9X3jRGZridLP/HrOc6qQv5EO2aPpptPluD6vpwYlHLPOvYhhrhNV/V
	 s8GoCZl1ErWADQ/qzC27UVgjj0i6hfCpwzJVVsHyysmqx9t2diCDinZYj8G4i4xonr
	 6dZqf1ZE5i7j4TtPrdLzWGxHdnrsHmHY/7ukob3/DFRPoEwdNPKE0nLY9CGpwSJSkD
	 FPNU6xnKhDlYCwGiqkf3Brz+cbBFAPXIMBH3N3FTc8LaxwStq3Ut5LLQlhpd/4N/NM
	 WozsHekiLXq4w==
Date: Mon, 28 Dec 2026 11:33:20 +0000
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
Subject: Re: [PATCH RFC 05/48] driver core: platform: Add
 platform_get_match_data()
Message-ID: <20261228113320.30109780@jic23-hlaptop>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-5-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
	<20261227-b4-spmi-pmic-flat-v1-5-b3488aad9392@oss.qualcomm.com>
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

On Sun, 27 Dec 2026 05:55:09 +0200
Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org> wrote:

> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> A platform device can be matched either by the firmware node or by the
> platform device ID table. device_get_match_data() handles only the former
> case, so the drivers which support both have to look at the ID table entry
> on their own.
> 
> Add a helper which checks both, similar to i2c_get_match_data() and
> spi_get_device_match_data().
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Good.  I've asked a few folk to do this as part of various driver submissions
over the years, but it never quite happened and I never got to it myself.

There are some sashiko comments on possible use after free, but I think
they apply to paths that don't matter for the ways this will typically
be used.  Maybe it could be hardened though so take a look and
make your own choice.

For me this is good enough!

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


> ---
>  drivers/base/platform.c         | 26 ++++++++++++++++++++++++++
>  include/linux/platform_device.h |  2 ++
>  2 files changed, 28 insertions(+)
> 
> diff --git a/drivers/base/platform.c b/drivers/base/platform.c
> index 7e3d874c9208..766c77d661f0 100644
> --- a/drivers/base/platform.c
> +++ b/drivers/base/platform.c
> @@ -1232,6 +1232,32 @@ platform_match_id(const struct platform_device_id *id, struct platform_device *p
>  	return NULL;
>  }
>  
> +/**
> + * platform_get_match_data - get match data of a platform device
> + * @pdev: platform device
> + *
> + * Get the data from the firmware match table of the driver and, if there is
> + * none, from its platform device ID table.
> + *
> + * Return: match data or NULL if there is none.
> + */
> +const void *platform_get_match_data(const struct platform_device *pdev)
> +{
> +	const struct platform_device_id *id;
> +	const void *data;
> +
> +	data = device_get_match_data(&pdev->dev);
> +	if (data)
> +		return data;
> +
> +	id = platform_get_device_id(pdev);
> +	if (!id)
> +		return NULL;
> +
> +	return (const void *)id->driver_data;
> +}
> +EXPORT_SYMBOL_GPL(platform_get_match_data);
> +
>  #ifdef CONFIG_PM_SLEEP
>  
>  static int platform_legacy_suspend(struct device *dev, pm_message_t mesg)
> diff --git a/include/linux/platform_device.h b/include/linux/platform_device.h
> index 3bd0f1f0d870..60ffe95fe794 100644
> --- a/include/linux/platform_device.h
> +++ b/include/linux/platform_device.h
> @@ -43,6 +43,8 @@ struct platform_device {
>  
>  #define platform_get_device_id(pdev)	((pdev)->id_entry)
>  
> +const void *platform_get_match_data(const struct platform_device *pdev);
> +
>  #define dev_is_platform(dev) ((dev)->bus == &platform_bus_type)
>  #define to_platform_device(x) container_of((x), struct platform_device, dev)
>  
> 

