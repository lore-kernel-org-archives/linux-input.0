Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486345;
	b=zxKT2zLpKO51uGqBaE+Jx+EF3r07rmme0U/6z0/t46FSN4cBNEeQnqGjsFcBWBMpj8S3
	 TQQ4hM7vOXVG/i0QlK0fWQ52CPlJ8pBgdaLXSaK/jDg5HsHAhtRms3/cloz48fdOcc34k
	 wb9EpUk5lAtuQ9KYYiAItfZrhr+Ugsg6l79Y8BD6mGqB708e/BJtF7nOfbg3XoY0LqIYJ
	 8Ydi10wxA8zVpJdAE8KVJwIzpFnyrmhjQh+1sm9HmhBXaNapwbHjSrg8NBg3XUsyvpgsy
	 93uZGG0yPJnXQuy8geDBc3mjwkdtdv3iDuXSjB5qXTUPJjn4BbCI5B6eyxsobJYoZTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486345;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=7Zw/FBLz6OtpuKUrRNFbCt2u1qGBHQG1m4DR8TEczh8=;
	b=S60S3SrTZWeeA2htqygk3pPQbQfHy+nn1fWIbbBAC8CaYVPZ5e2XlpNibBOMeY2jGXNA
	 UYsPBcMYOApKMIeFwIHvjAg0C0gn7a669lRFSkrJ6xUxwbVTCoeUYMnpyA70+9ZulJ1eb
	 6QjTR3kKTILsB+CyTWL1mT8Uq7i+L5Sr/ie+6IBCBbngF4l4/KUvChMtOuL5lM4JrVb0+
	 L8xqpMqb1RDIEY6/xVbD1V/5F0ZopBX8zIq4Ci+0zyl6vsCMI67sPpvXorXfTu+DJvdil
	 T+XZ+84ihKWGLGwZb9QvbUOfL990XldvYsXNw5Q/7mHrWbbwHdSpVThelxsluP4Abkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+bbgdWA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC29606A68A;
	Mon, 28 Dec 2026 19:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+bbgdWA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4A5A1F000D9;
	Mon, 28 Dec 2026 19:32:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486344;
	bh=7Zw/FBLz6OtpuKUrRNFbCt2u1qGBHQG1m4DR8TEczh8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=c+bbgdWARmaSmEfK5C0WQBc3Jh829Rgc+sz94jCCR8WTuDoL/xaE05CxwKqSzU6PS
	 bFROaQvVAUHV34pOEN1kZ17l07w3Q7/uhMR1LsUhRuOir+RZg1RjJz+CxwEvvwCo1E
	 FliLwO9UoL1Uo/YchE7boDK3/4ZD7ZYG/Go8rQHAThMSZsY60P8NqdevXSArL/p52o
	 sOeL2gFUYTkQepMI6dKi5sfkagIfwolTRtyWk5O8/LMIaMQ2fMb3/UlY+TsuXlP77b
	 daMNGqk5vI0MYeQswBoaC51NcVTzGBmRqSVBuNpN8PBhUnaWP/tLhU2lLPXrNi6vCq
	 adkHwM7Dpta5A==
Message-ID: <00da05fb-ee7f-4a7f-9034-2b7e25ab8ea8@kernel.org>
Date: Mon, 28 Dec 2026 20:32:21 +0100
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 2/3] platform/x86: x86-android-tablets: Add Yoga Book
 TS3A227E
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, i@rong.moe,
 linux-input@vger.kernel.org, ilpo.jarvinen@linux.intel.com,
 dmitry.torokhov@gmail.com, platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
 <20261224232935.572695-3-mauriziocasciano7@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261224232935.572695-3-mauriziocasciano7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Maurizio,

On 25-Dec-26 00:29, Maurizio Casciano wrote:
> The Yoga Book YB1-X91F/L firmware describes the TS3A227E headset
> detector as a secondary resource of the RT5677 codec rather than as an
> independent I2C device. No client is therefore created for it.
> 
> Instantiate the device on I2C1 at address 0x3b. Let its driver
> request the active-low level interrupt. Match the button reference
> to the nominal 2.7 V output of RT5677 MICBIAS1. With the Android
> kernel's 2.8 V reference, a Blukar headset produced spurious
> volume-down events on resume. This setting changes only the
> detector reference.
> 
> Allow one second for the plug to seat before impedance detection.
> At the default 90 ms the switch sometimes classified a JBL headset
> as headphones. Repeating detection without touching the plug then
> found the microphone. At 150 ms we also observed an incorrect button
> event. One second is the next available setting and adds 910 ms
> to the nominal insertion delay.
> 
> Request pinctrl-cherryview before the one-shot probe looks up the
> interrupt GPIO. The client driver supplies the trigger flags.
> Make the detector optional to keep the BQ27542 client registered
> when its interrupt provider is missing. The sound card still needs
> the detector for safe jack routing. A failed setup leaves audio
> unavailable until the tablet driver is loaded again.
> 
> OpenAI Codex assisted with trace analysis, code, testing and the
> commit message.
> 
> Link: https://www.ti.com/lit/ds/symlink/ts3a227e.pdf
> Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>

Thanks overall this looks good to me, but please drop
the "optional_gpio_irq" and "lenovo_yb1_x91_modules"
as discussed the cherryview pinctrl driver should
simply be always builtin.

With that fixed:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans

p.s.

Do you have a matching alsa ucm config somewhere?  I would love
to give this a try on my own yogabook.



> ---
>  .../platform/x86/x86-android-tablets/lenovo.c | 36 ++++++++++++++++++-
>  1 file changed, 35 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/platform/x86/x86-android-tablets/lenovo.c b/drivers/platform/x86/x86-android-tablets/lenovo.c
> index e45188094f030..eed9860adf54f 100644
> --- a/drivers/platform/x86/x86-android-tablets/lenovo.c
> +++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
> @@ -262,7 +262,19 @@ const struct x86_dev_info lenovo_yogabook_x90_info __initconst = {
>  	.init = lenovo_yb1_x90_init,
>  };
>  
> -/* Lenovo Yoga Book X91F/L Windows tablet needs manual instantiation of the fuel-gauge client */
> +static const struct property_entry lenovo_yb1_ts3a227e_props[] = {
> +	/* Match the nominal 2.7 V output of RT5677 MICBIAS1. */
> +	PROPERTY_ENTRY_U32("ti,micbias", 6),
> +	/* Allow the plug to seat before measuring its impedance. */
> +	PROPERTY_ENTRY_U32("ti,debounce-insertion-ms", 1000),
> +	{ }
> +};
> +
> +static const struct software_node lenovo_yb1_ts3a227e_node = {
> +	.properties = lenovo_yb1_ts3a227e_props,
> +};
> +
> +/* Lenovo Yoga Book X91F/L Windows tablet needs extra platform descriptions. */
>  static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __initconst = {
>  	{
>  		/* BQ27542 fuel-gauge */
> @@ -273,10 +285,32 @@ static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __init
>  			.swnode = &fg_bq25890_supply_node,
>  		},
>  		.adapter_path = "\\_SB_.PCI0.I2C1",
> +	}, {
> +		/* The jack-detection IC is described as a secondary RT5677 resource. */
> +		.board_info = {
> +			.type = "ts3a227e",
> +			.addr = 0x3b,
> +			.dev_name = "ts3a227e",
> +			.swnode = &lenovo_yb1_ts3a227e_node,
> +		},
> +		.adapter_path = "\\_SB_.PCI0.I2C1",
> +		.irq_data = {
> +			.type = X86_ACPI_IRQ_TYPE_GPIOINT,
> +			.chip = "INT33FF:00",
> +			.index = 77,
> +			.con_id = "ts3a227e_irq",
> +		},
> +		.optional_gpio_irq = true,
>  	},
>  };
>  
> +static const char * const lenovo_yb1_x91_modules[] __initconst = {
> +	"pinctrl-cherryview",
> +	NULL
> +};
> +
>  const struct x86_dev_info lenovo_yogabook_x91_info __initconst = {
> +	.modules = lenovo_yb1_x91_modules,
>  	.i2c_client_info = lenovo_yogabook_x91_i2c_clients,
>  	.i2c_client_count = ARRAY_SIZE(lenovo_yogabook_x91_i2c_clients),
>  };

