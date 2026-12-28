Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461350;
	b=DR4uB8Okv6JYhANlh3ifVeQubU+A5tFrZRGzErBAiq9uoDdsM3l30s7o+JIKWWC5PjVK
	 O62998lSzSlsAJvG6wP5mS+cfmsHnU99+q8c2mX6cW6jZFyX5a7Uk7daPkk+8eby9U+er
	 TZaQbx94IdbWT3dJXvrmhua7oIyU6JO4+16tUC4NTPQk2W3soz/pFX67qs3huEyHga9Oe
	 xTUzJNjnh7gA92cwhF+cHUZjcRKc+9Oyxz8E/XqPFDNJtDxfNHj//PPVbCe9rSZBc3xZl
	 hHNqpvZn4TevXAjvwmnCAwR1kQ7sg8osipZD/ubue6OHMhF/JGotDzE+sIVwRw5+LvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461350;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=usWppesPUHSZxu6z1OTVfIjIhwaej7ic8+tU09LaJ9I=;
	b=gTOTKEAr+JFFCOdNY9jwEHI9rjzWcjycait5D73fejZqsHDxVzdAoTtRR+EbdWhD4K8l
	 Spgmo+lDitZ+MGCTBCY6tHV16JeMcnQ21Pc4oZIZ4kY3IVKDGVCRoWdMXti/8fEFqGCHS
	 2AB7OiTZvENT334mcP2111mANozWvauroxF8OAyj8ghgu0/IyafHjNAw5M+rZfGFbJTJv
	 ZDdXy2yobC/gmZGV7k2Mr5osdsVuj8wMSszFLVNWDfENshotFriD/WxgOrFsfmQpN7HeK
	 n6RLts7faUCtdNIDsbkDN3IOJ6yCGeLd2QY9e98M11x2p0fNlOKxTCaeCQSwaw+Wuww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMpIObUB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 183E2606A31F;
	Mon, 28 Dec 2026 12:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMpIObUB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C1E71F000D9;
	Mon, 28 Dec 2026 12:35:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798461349;
	bh=usWppesPUHSZxu6z1OTVfIjIhwaej7ic8+tU09LaJ9I=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VMpIObUB+OhoupofUd3i9PcxSzjiSwBKBg3eZT5+kb86pWBFJUEcG9DxF1jdhzVa1
	 bRcjTzsBAvKtt1siOmw6TkdYb2yc0jFjA4CBxb1WeB6EJQQLVIS+TYYh8DfQ1Kc2AI
	 tSMmVvMmJ/CsWL4M6DdScIYUVjvLR2kX15DVQDosAtQ912+Ev5Ss15lfaeni0Lfhnc
	 y0lpjn2RE+J32qMR51HL3cXjy4qxH86DCmXuCanFd/n8QoZY9vovH3HK+lZ7stgyGi
	 HIcgBhTwuxR7tBjKBMxAC1xlEyM0fMlBmtBHp6K6lo6ZXA/nG7M1LeDJqqQOMljLC8
	 Dvpx+1L0zwybw==
Date: Mon, 28 Dec 2026 12:35:25 +0000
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
Subject: Re: [PATCH RFC 32/48] mfd: qcom-spmi-pmic: Describe PM8150B
 functions
Message-ID: <20261228123525.546826e9@jic23-hlaptop>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-32-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
	<20261227-b4-spmi-pmic-flat-v1-32-b3488aad9392@oss.qualcomm.com>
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

On Sun, 27 Dec 2026 05:55:36 +0200
Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org> wrote:

> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The driver can only handle PM8150B if all its functions are described in
> the device tree. List them in the driver to support the bindings which
> use a single device node for the PMIC.

Hard to find a way to order these to keep the shared stuff together, but
maybe it is worth adding a breadcrumb or two to say that you did things like
PMIC_IRQS_TYPEC_PORT because they are needed in a later patch?  Perhaps
even name that device.

> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/mfd/qcom-spmi-pmic.c | 58 +++++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 57 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
> index 05c2d11645a2..1e3438bc30d2 100644
> --- a/drivers/mfd/qcom-spmi-pmic.c
> +++ b/drivers/mfd/qcom-spmi-pmic.c
> @@ -97,6 +97,9 @@ static DEFINE_MUTEX(pmic_spmi_revid_lock);
>  #define PMIC_IRQ(_periph, _irq, _type)					\
>  	{ .periph = (_periph), .irq = (_irq), .type = (_type) }
>  
> +#define PMIC_IRQ_NAMED(_name, _periph, _irq, _type)			\
> +	{ .name = (_name), .periph = (_periph), .irq = (_irq), .type = (_type) }
> +
>  #define PMIC_CELL_GPIO(_name)						\
>  	{								\
>  		.name = (_name),					\
> @@ -160,6 +163,48 @@ static DEFINE_MUTEX(pmic_spmi_revid_lock);
>  		PMIC_IRQS(PMIC_IRQ(0x61, 1, (_type))),			\
>  	}
>  
> +#define PMIC_CELL_LPG(_name)						\
> +	{								\
> +		.name = (_name),					\
> +		.node = "pwm",						\
> +		.usid = 1,						\
> +	}
> +
> +#define PMIC_CELL_VBUS_PM8150B						\
> +	{								\
> +		.name = "pm8150b-vbus-reg",				\
> +		.node = "regulator-usb-vbus",				\
> +		.reg = { 0x1100 },					\
> +	}
> +
> +#define PMIC_IRQS_TYPEC_PORT						\
> +	PMIC_IRQ_NAMED("or-rid-detect-change", 0x15, 0, IRQ_TYPE_EDGE_RISING), \
> +	PMIC_IRQ_NAMED("vpd-detect", 0x15, 1, IRQ_TYPE_EDGE_BOTH), \
> +	PMIC_IRQ_NAMED("cc-state-change", 0x15, 2, IRQ_TYPE_EDGE_RISING), \
> +	PMIC_IRQ_NAMED("vconn-oc", 0x15, 3, IRQ_TYPE_EDGE_BOTH), \
> +	PMIC_IRQ_NAMED("vbus-change", 0x15, 4, IRQ_TYPE_EDGE_RISING), \
> +	PMIC_IRQ_NAMED("attach-detach", 0x15, 5, IRQ_TYPE_EDGE_RISING), \
> +	PMIC_IRQ_NAMED("legacy-cable-detect", 0x15, 6, IRQ_TYPE_EDGE_BOTH), \
> +	PMIC_IRQ_NAMED("try-snk-src-detect", 0x15, 7, IRQ_TYPE_EDGE_RISING)
> +
> +#define PMIC_CELL_TYPEC_PM8150B						\
> +	{								\
> +		.name = "pm8150b-typec",				\
> +		.node = "typec",					\
> +		.reg = { 0x1500, 0x1700 },				\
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
> +
>  #define PMIC_CELL_SDAM(_name, _base)					\
>  	{								\
>  		.name = (_name),					\
> @@ -179,6 +224,17 @@ static const struct pmic_spmi_cell pm8150_cells[] = {
>  	PMIC_CELL_RTC(IRQ_TYPE_NONE),
>  };
>  
> +static const struct pmic_spmi_cell pm8150b_cells[] = {
> +	PMIC_CELL_GPIO("pm8150b-gpio"),
> +	PMIC_CELL_ADC5,
> +	PMIC_CELL_TEMP_ALARM,
> +	PMIC_CELL_ADC_TM5,
> +	PMIC_CELL_SDAM("pm8150b-sdam", 0xb000),
> +	PMIC_CELL_VBUS_PM8150B,
> +	PMIC_CELL_TYPEC_PM8150B,
> +	PMIC_CELL_LPG("pm8150b-lpg"),
> +};
> +
>  #define N_USIDS(n)							\
>  	(&(const struct pmic_spmi_data) { .num_usids = (n) })
>  
> @@ -198,7 +254,7 @@ static const struct of_device_id pmic_spmi_id_table[] = {
>  	{ .compatible = "qcom,pm8028", .data = N_USIDS(2) },
>  	{ .compatible = "qcom,pm8110", .data = N_USIDS(2) },
>  	{ .compatible = "qcom,pm8150", .data = PMIC_CELLS(2, pm8150_cells) },
> -	{ .compatible = "qcom,pm8150b", .data = N_USIDS(2) },
> +	{ .compatible = "qcom,pm8150b", .data = PMIC_CELLS(2, pm8150b_cells) },
>  	{ .compatible = "qcom,pm8150c", .data = N_USIDS(2) },
>  	{ .compatible = "qcom,pm8150l", .data = N_USIDS(2) },
>  	{ .compatible = "qcom,pm8226", .data = N_USIDS(2) },
> 

