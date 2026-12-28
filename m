Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457829;
	b=C9ovu6HbBhlNIIw6Grm1HNue3gwh+MFuatnK/vDMIxVy2JIy+SAGEhWoyjVBNk5TH0Q9
	 yvKea7fNc0MwbPZaIw5Act7oXDc0ra3S1GcEZaeCA2xAkwpcZp5dnpvFb/l7GW4m2Yu/z
	 J/0uuovgIDlPsU4bGwE/zR2BZbl77Dx+DyfPNWmMgPOLj78dlXY3vpwbd1PmtSOKgCy9/
	 HzxqRpbpKDjo/w7uKN5tQvR4e2vp9t7z78qcvKONvuUHkt0pqgWPHD/WibqEawqLqgOQw
	 x0CK+c+z8NVE+0HWVhuJt5I+QidOH5F2dIR81XitAPuWLEzEBq49zxXMK/NCho87P1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457829;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1oWTIFrxgbUBKRwdC42yuxuMLUCpNdGGxPp4rodIy38=;
	b=xNMyOpbTqHJzmZrJGKpDA0M1d0vwLFQSX/bogBE/aVStm4F8lYr22uONwCVB0qT6YKuJ
	 dl2KkhPxNBypjujYVqyDOvNLXmPAt47sEBT2cJMrQWhC+j1YcOEDZjxAzvt7j1QFPARgp
	 oCJdvdZ77BGDh6OFG/sfxot8tvZqAVpA+DfvG8Bav/Qbz2ssKbFjwspLUSQCxRF/RpyXh
	 w1BARjN2lWfVMjl1eE5rHfrV70W5tIxQEmgHMATw/Egi8XUuiOXOv2ACC4tRUgIBuqsVj
	 7gtxCk6Imczl+VzuF1aPfn3loz7STuj2PDTxwskc3EEz6vlTpZdhOD2UN8RZi9b/7uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NoudoEMB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 705CC606A31F;
	Mon, 28 Dec 2026 11:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NoudoEMB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC7551F000DA;
	Mon, 28 Dec 2026 11:36:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457829;
	bh=1oWTIFrxgbUBKRwdC42yuxuMLUCpNdGGxPp4rodIy38=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=NoudoEMBPjw16i0048pa2EH15+rZpR5neQIRsHrUfWkf0wKd71PU5TIrKj9BdtrWZ
	 tqRZB9MKuGa8qceO+qx1kRFuMIaazhmPXfZdoB4rIxrQdWrWmq1SeRrnrup74UdMSm
	 uMJRdAoTvDLgKyytun66QiLNQNN5yDURY1b6UpdwgK1xmCi+Q/OXFv7mdtw854KOLw
	 aI13uVf4F34wGPIgWzkqFRB4NBYblU5xD1x3P6GbHLtpJcB1udnnZZV20rg/GRZw4W
	 5fiOCVHC8ELi+xAO811MFpSaDsLrALbLcBY4lL7foJw0nTl9p9DfyOuTXqg0bq9lYJ
	 T4uxrzoeBQ2Gg==
Date: Mon, 28 Dec 2026 11:36:44 +0000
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
Subject: Re: [PATCH RFC 07/48] mfd: core: Allow cells to share the OF node
 of the parent
Message-ID: <20261228113644.6a637147@jic23-hlaptop>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-7-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
	<20261227-b4-spmi-pmic-flat-v1-7-b3488aad9392@oss.qualcomm.com>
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

On Sun, 27 Dec 2026 05:55:11 +0200
Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org> wrote:

> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> If the functions of an MFD device have no OF nodes of their own, the cells
> are created without a node. However, a function still needs one if it is a
> provider, like a thermal sensor or a PWM controller, as its consumers
> refer to the node of the parent. The function drivers have to replace the
> node of the device while probing it.
> 
> Add a flag to share the OF node of the parent with the cell and a macro to
> define such cells.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/mfd/mfd-core.c   |  3 +++
>  include/linux/mfd/core.h | 14 ++++++++++++++
>  2 files changed, 17 insertions(+)
> 
> diff --git a/drivers/mfd/mfd-core.c b/drivers/mfd/mfd-core.c
> index 16ad4fd26357..7f5dae618568 100644
> --- a/drivers/mfd/mfd-core.c
> +++ b/drivers/mfd/mfd-core.c
> @@ -191,6 +191,9 @@ static int mfd_add_device(struct device *parent, int id,
>  	if (ret < 0)
>  		goto fail_res;
>  
> +	if (cell->use_parent_of_node)
> +		platform_device_set_of_node_from_dev(pdev, parent);
> +
>  	if (IS_ENABLED(CONFIG_OF) && parent->of_node && cell->of_compatible) {
>  		for_each_child_of_node_scoped(parent->of_node, np) {
>  			if (of_device_is_compatible(np, cell->of_compatible)) {
> diff --git a/include/linux/mfd/core.h b/include/linux/mfd/core.h
> index faeea7abd688..12bb550413f8 100644
> --- a/include/linux/mfd/core.h
> +++ b/include/linux/mfd/core.h
> @@ -43,6 +43,14 @@
>  #define MFD_CELL_RES(_name, _res) \
>  	MFD_CELL_ALL(_name, _res, NULL, 0, 0, NULL, 0, false, NULL)
>  
> +#define MFD_CELL_PARENT_OF(_name, _res)					\

That could be very easily assumed to mean this was somehow defining
a node that represented the parent of something.

It's a bit ugly but maybe

MFD_CELL_WITH_PARENT_OF_NODE() avoids that?

Or maybe I need more coffee..

> +	{								\
> +		.name = (_name),					\
> +		.resources = (_res),					\
> +		.num_resources = MFD_RES_SIZE((_res)),			\
> +		.use_parent_of_node = true,				\
> +	}
> +
>  #define MFD_CELL_NAME(_name) \
>  	MFD_CELL_ALL(_name, NULL, NULL, 0, 0, NULL, 0, false, NULL)
>  
> @@ -97,6 +105,12 @@ struct mfd_cell {
>  	/* Set to 'true' to use 'of_reg' (above) - allows for of_reg=0 */
>  	bool use_of_reg;
>  
> +	/*
> +	 * Set to 'true' to share the OF node of the parent, if the cell is
> +	 * described by it rather than by a node of its own
> +	 */
> +	bool use_parent_of_node;
> +
>  	/*
>  	 * These resources can be specified relative to the parent device.
>  	 * For accessing hardware you should use resources from the platform dev
> 

