Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566008;
	b=zeY71mhAnB/dogxEIkuvkDZ1yuC70HJ977haktxcT/qytq0pRN2Ua2ndsDwD9Vh4/1t1
	 49/qHyXYgVLe1HAc7/hLx75gfLIWFeXGwspxc8oWuij+c0cOlV1ohFRgYlqxrjZnI82N3
	 qP55TRvCTVmBKKooS6ObVcYbYAnF4whPHwv1kVk3cev0kPQgz1Hont18SMI/EfNdPWBmP
	 gq2F7DVkDm3SWscePo4RQQjFPovj8IM9h7NAUFWuIUHHuXB6MJaj74jkXPNF0AQusLDfX
	 fDW8EFQAFwMp/bnITZ/I/SI0QtrMCvI0W8GLX+1tXve1ys+OaHGcvM1jyHs6Ru90wBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566008;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bh/CiNyetigxYCh7qjs4NuqXAOCO/XpUPpK21fxtxXU=;
	b=L/D8l4sqt0VYsx1Y8Rx1HgzTvTHd7+TIXQx8wtY0ROX/waeDGY3q4p313LH/CvQaZdYE
	 sDo+CYWlqlDyMgp3KpELCNszW05GWvv+JQd1qx4ZNKZ5fWE2P429YnJOD9Avoinnzr7tt
	 0V534+u6vunIxFoG/H/gq0C9h1qbKVEGkD3NeqFhePEvCkoAImLfDd3fIl+uYJQaqZKIr
	 tSKh3CiIDoQrk7u5yyHukpFbh4MO1qpqg58SnecLuaNtvnZqo4OgRCNYOVyRd1w61EvOE
	 fzFZWphGwzzO+DOkAODYv3We7Fbh4lHX/2zBvLaeWfalK+uoQ5Uj9LLetrJDYK3hG3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iskInpT6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA66606A686;
	Tue, 29 Dec 2026 17:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iskInpT6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA71D1F000DA;
	Tue, 29 Dec 2026 17:39:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798566008;
	bh=bh/CiNyetigxYCh7qjs4NuqXAOCO/XpUPpK21fxtxXU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=iskInpT6YD1yg9VdNPmnF0uk8tgDfNftfjU+dlUcJLU8apv65eg1gto/3kX0IH1It
	 menYxqO6zTjXfVbjb4mexgKHsBiQXwvmL0PzqqYVqG+F9h0iPC1neEMavl0JdO5Mj8
	 trD72ZCQFSq90qQYMvZDTYbsga24pzccup06zqmKxk0j1N1NNF5Pia6+UGwBqXUR5Y
	 rC3NG//e3ULpPvl7EyfzRTT9V9Gtjcj4rrAhW8QE/K9XRlThqCqI9DjfbV3f/YL/7e
	 gGMjBh9a+GuqwRK9ELVxWlLg9zgYrPA7mc9VdA94WenGOpy1L6a+4z8Eg3O15FOjzG
	 tBlBrdf6YPl1Q==
Date: Tue, 29 Dec 2026 17:39:43 +0000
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
Subject: Re: [PATCH RFC v2 20/55] iio: inkern: Add a way to get a channel
 from its specifier
Message-ID: <20261229173943.22561bce@jic23-hlaptop>
In-Reply-To: <20261229-b4-spmi-pmic-flat-v2-20-93df25316059@oss.qualcomm.com>
References: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
	<20261229-b4-spmi-pmic-flat-v2-20-93df25316059@oss.qualcomm.com>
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

On Tue, 29 Dec 2026 18:17:16 +0200
Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org> wrote:

> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> Consumers can get a channel only from their io-channels property. Some of
> them refer to the channels in another way: a thermal monitor of a PMIC
> ADC can be described by the node of the ADC, with each monitored channel
> being one of its channel subnodes. Such a consumer has the node of the
> provider and the channel number, but no io-channels property to look
> them up in.

I think I follow what is going on here. Given folk who look at this
may not be looking at the rest of the series, perhaps an illustrative snippet
of dt in this description. e.g.

            pm8150_adc: adc {
                #address-cells = <1>;
                #size-cells = <0>;
                #io-channel-cells = <1>;
                #thermal-sensor-cells = <1>;


                channel@4f {
                    reg = <ADC5_AMUX_THM3_100K_PU>;
                    qcom,ratiometric;
                    qcom,hw-settle-time = <200>;
                    qcom,adc-tm; /* This kicks off creation of consumer platform device */
                    label = "board_therm";
                };
            };

> 
> Split the lookup of the provider and the translation of the specifier out
> of __fwnode_iio_channel_get() and export it, along with a resource managed
> variant, to get the channel described by a specifier.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

One trivial thing below.  Otherwise looks fine to me.
Given this code isn't exactly a low churn area, I'd probably want this one patch
on an immutable branch (either that I create or someone else does).

> +
> +struct iio_channel *fwnode_iio_channel_get_by_args(const struct fwnode_reference_args *iiospec)
> +{
> +	int err;
> +
> +	struct iio_channel *channel __free(kfree) =
> +		kzalloc_obj(*channel);

	struct iio_channel *channel __free(kfree) = kzalloc_obj(*channel);

It's under 80 chars on one line. I wouldn't have minded if it was a bit over
for that matter.

> +	if (!channel)
> +		return ERR_PTR(-ENOMEM);
> +
> +	err = __fwnode_iio_channel_get_by_args(channel, iiospec);
> +	if (err)
> +		return ERR_PTR(err);
> +
> +	return_ptr(channel);
> +}
> +EXPORT_SYMBOL_NS_GPL(fwnode_iio_channel_get_by_args, "IIO_CONSUMER");

> 

