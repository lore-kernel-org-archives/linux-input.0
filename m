Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566838;
	b=LUtvEPnyU9Qv+cXXVLQHM92mhfqx4xPegFzAuJVxZjDQJXWytpb5Hf7GhceWiX3mW643
	 qE+S8b4dUT1cKcHUncyIG5ctIqsdDZYs8ZckI4qam7QNAdIAjY6qCVYN8WYS/jgU7buHl
	 VkFlrq2jsK4z3ORV1qTrN3eU5MTMsukEuBPbsXat5Hde7sYfVGQgcyZvCQwDnD1zCWMZ8
	 +vBl5bcoqIY4kUMWOvtWdNj4FPN3OLYo4EStpDQIdMlDoYXQeVlfXv1FF/3nrTMRtWHGk
	 EoNYiYaztNRTvtcxjcASGR2Jcq6Exe+D0Kme8dE33gi2gKrZQSoNpCYCscGuQqK+6Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566838;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tU/oh+bdxm/TlQpbZfhCvHhSJNmy07x+7gJ3hpRhcU8=;
	b=QzcbX92JYSDBla+/6urnNXvH9FH80zvT9Qq4lRsX+pZqkCkpcdGGcUAzdh/+s/R6lYeD
	 otGToXuLN7J4/fz+YGxvQbU/ZkeYYWBLXHsL/B+5+1wkkfawHtK24yHwGKXi8upSmPi9W
	 ngrQ2zwNWX9UtcAkrmapKIljz5kNmLFX1qOb6lA6JarArFWLyjCCNhbMEmgsAWgAcqcL8
	 QsFFBw5D5AGTqP0S7XoYlybq7MbQEAM5/GSO7mBhGkLIQU8RB69EqX5u6+yJEH5/fCp12
	 UksXMDdWbr0iLvn9u91IJHtQ6VfjAaoNneEWIoSZGyvNdoLMG31uhGnPDKuWPV/FplA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1XnCuxJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA887606A31F;
	Tue, 29 Dec 2026 17:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1XnCuxJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0CF41F000D9;
	Tue, 29 Dec 2026 17:53:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798566837;
	bh=tU/oh+bdxm/TlQpbZfhCvHhSJNmy07x+7gJ3hpRhcU8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=L1XnCuxJA7QJgQpuJ0QtoE4hj73CjZNn4SWFColLjFkXkXabpzFz+1u0uVveEHU03
	 a7kKwjiylUPzOphnHSkzHQGCylK8OvdH7rB6En+H/j04io8JmesHn1OeXVOcxz1TlJ
	 gUb5b2AhqWgL5QgKurAGPa9jfLKj9SfFcO0djMEFNDCR8JtkqBfCjdwnBS2YL1eIA5
	 /w7kmIqf3FQLCwwvqyiTZmXA6WLij5ZHOVEjDra/A2iRyVnUsBf3xp2/h+jnVnfZGp
	 856LcBivkNSK26cd+LdEvhEFfem/6sip/NzrjOyGJDkzEQv6l9nv7OkHmeDcF6qhF5
	 dULwnXCk3uqog==
Date: Tue, 29 Dec 2026 17:53:33 +0000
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
Subject: Re: [PATCH RFC v2 21/55] thermal: qcom: adc-tm5: Support devices
 created by the PMIC driver
Message-ID: <20261229175333.0b25939f@jic23-hlaptop>
In-Reply-To: <20261229-b4-spmi-pmic-flat-v2-21-93df25316059@oss.qualcomm.com>
References: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
	<20261229-b4-spmi-pmic-flat-v2-21-93df25316059@oss.qualcomm.com>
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

On Tue, 29 Dec 2026 18:17:17 +0200
Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org> wrote:

> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The driver depends on the device node of the function for the register
> base and the match data. This prevents it from being used if the
> function is instantiated by the PMIC driver, as such a function has no
> reg or compatible properties.
> 
> Moreover, the channel nodes of the ADC_TM function repeat the settings
> of the ADC channels they monitor and refer to them by io-channels. The
> reg property of these nodes is the index of the monitoring slot, which
> the thermal zones have to use as the sensor ID, although it has no
> meaning outside of the driver.
> 
> Use the helpers which support both cases and add a platform device ID
> table, so that the driver can be matched and loaded for such devices.
> 
> The PMIC driver creates the function with the node of the ADC, as it
> does for ADC5 Gen3. Monitor the channels marked with qcom,adc-tm, taking
> the settings from the ADC channel and assigning the slots in the order
> of the channels. Use the ADC channel number as the sensor ID and fail if
> more channels are marked than there are slots.
> 
> Gen1 ADC_TM applies one decimation and number of samples to all
> channels, while the ADC applies them per channel. Keep describing them
> per channel rather than adding ADC_TM-wide properties to the ADC node:
> take them from the monitored channels and fail if they differ. The
> hardware settling time is read in the units used by the ADC, the delays
> which only the older ADC5 versions support are rejected. Channels
> without qcom,pre-scaling are monitored with 1:1 pre-scaling, the default
> of the thermistor channels.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The usage of the new IIO functions looks fine to me.  One passing
comment on a cleaner if slightly more way to handle optional dt properties.

> ---
>  drivers/thermal/qcom/qcom-spmi-adc-tm5.c | 267 +++++++++++++++++++++++--------
>  1 file changed, 202 insertions(+), 65 deletions(-)
> 
> diff --git a/drivers/thermal/qcom/qcom-spmi-adc-tm5.c b/drivers/thermal/qcom/qcom-spmi-adc-tm5.c
> index 12d30affcc5d..d2c04054cfb6 100644
> --- a/drivers/thermal/qcom/qcom-spmi-adc-tm5.c
> +++ b/drivers/thermal/qcom/qcom-spmi-adc-tm5.c

> @@ -774,12 +782,83 @@ static int adc_tm5_gen2_init(struct adc_tm5_chip *chip)
>  	return ret;
>  }
>  
> +static int adc_tm5_get_dt_channel_config(struct adc_tm5_chip *adc_tm,
> +					 struct adc_tm5_channel *channel,
> +					 struct device_node *node,
> +					 const char *hw_settle_prop,
> +					 const unsigned int *hw_settle)
> +{
> +	const char *name = node->name;
> +	struct device *dev = adc_tm->dev;
> +	u32 value, varr[2];
> +	int ret;
> +
> +	ret = of_property_read_u32_array(node, "qcom,pre-scaling", varr, 2);
> +	if (!ret) {

I'd do what we are tending to do in IIO for optional properties and
improve handling of malformed properties on which we typically want to error out.
It's a bit long winded though so up to you / thermal folk.

	prop_name = "qcom,pre-scaling";
	if (of_property_present(node, propname)) {
		ret = of_property_read_u32_array(node, "qcom,pre-scaling", varr, 2);
		if (ret)
			return ret;

		ret = qcom...

> +		ret = qcom_adc5_prescaling_from_dt(varr[0], varr[1]);
> +		if (ret < 0) {
> +			dev_err(dev, "%s: invalid pre-scaling <%d %d>\n",
> +				name, varr[0], varr[1]);
> +			return ret;
> +		}
> +		channel->prescale = ret;
> +	} else {
> +		/* 1:1 prescale is index 0 */
> +		channel->prescale = 0;
> +	}
> +
> +	ret = of_property_read_u32(node, hw_settle_prop, &value);
> +	if (!ret) {
> +		ret = qcom_adc5_hw_settle_time_from_dt(value, hw_settle);
> +		if (ret < 0) {
> +			dev_err(dev, "%s invalid %s %d\n", name, hw_settle_prop, value);
> +			return ret;
> +		}
> +		channel->hw_settle_time = ret;
> +	} else {
> +		channel->hw_settle_time = VADC_DEF_HW_SETTLE_TIME;
> +	}
> +
> +	if (of_property_read_bool(node, "qcom,ratiometric"))
> +		channel->cal_method = ADC_TM5_RATIOMETRIC_CAL;
> +	else
> +		channel->cal_method = ADC_TM5_ABSOLUTE_CAL;
> +
> +	if (adc_tm->data->gen == ADC_TM5_GEN2 || dev_of_node_reused(dev)) {
> +		ret = of_property_read_u32(node, "qcom,decimation", &value);
> +		if (!ret) {
> +			ret = qcom_adc5_decimation_from_dt(value, adc_tm->data->decimation);
> +			if (ret < 0) {
> +				dev_err(dev, "invalid decimation %d\n", value);
> +				return ret;
> +			}
> +			channel->decimation = ret;
> +		} else {
> +			channel->decimation = ADC5_DECIMATION_DEFAULT;
> +		}
> +
> +		ret = of_property_read_u32(node, "qcom,avg-samples", &value);
> +		if (!ret) {
> +			ret = qcom_adc5_avg_samples_from_dt(value);
> +			if (ret < 0) {
> +				dev_err(dev, "invalid avg-samples %d\n", value);
> +				return ret;
> +			}
> +			channel->avg_samples = ret;
> +		} else {
> +			channel->avg_samples = VADC_DEF_AVG_SAMPLES;
> +		}
> +	}
> +
> +	return 0;
> +}



