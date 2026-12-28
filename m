Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457236;
	b=mrrCFFVLxD1f8/a6Lb9n4gvHKcLshDZC1eti8NZJJ7QyEYladQQjMOaLTMlRFd74PDgK
	 Ie2VJJ7iCM6ZvwCtgimDzVietoyP6BIFKI2SXrmcDKYyfCiaU0jAFITLg2oojZvo8VqtC
	 +eSs4tfDd1L1eqNC1gCRcdvOjYRLWFYRLjWoRxmXCyLAfw3tLieuGzrngWXRpz6O6HJui
	 QDObso23WqApiWmQo/W9jsKo62nokdyxfI1t0Fo6ujXhdYCrq0dmJpCQTTTwk359+mVkI
	 j5BxlSBrOG+pISdpF0fZl6f7V2Jiy9ueDfqwUpVjWYw6d22aIOfOI57wkRW08Gfqf9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457236;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jnRDiN2AU4pKd2B6d84W7lTDbhUH/JFuIMrPVfIzYsw=;
	b=c1ZltksYhdklW03I4ix+oPZ3aTGfXfOhHbZPfBz+ak/r1SQemJh0Wi60iV50/MN1PXEz
	 Fydh5OVOB+H5zzGCPWZSM0iOAyQ5Eb+pMCmRIBjeo+oaI1eTNXZTXyJW9d85Onrukcyzj
	 tMoja4KZrdrC97wGNxxIm3WEaGP71IRmcItsi3zEiOpxNVA/RRzkamvIyIo4CHCwHSEsx
	 0LkeuTGy5MLeEBlsLjTUH8QTZ4ItUSqa8OmamjTsZgjHR+tlt0ZPhGYyPB5386nsTSmVk
	 Ks+/WVH9P/m4BJRJRXFsqatGIn40Af0WdSRePTpgyF+x/YFbm77ihGDsyT1fK5/fX0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EeeLocWD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B9E606A31F;
	Mon, 28 Dec 2026 11:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EeeLocWD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 635CC1F000D9;
	Mon, 28 Dec 2026 11:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457236;
	bh=jnRDiN2AU4pKd2B6d84W7lTDbhUH/JFuIMrPVfIzYsw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EeeLocWDoaM/zRvksrmu5+TLd5F6oHRbXH/G9pdxNVFis1aAb9pc058yKwJ+8fhxd
	 hJzc2bsOb5KrprRUjZbi4/RHzqIwvpEEutKFfJgzJN3WJ3+u01WK/lXfK4ouIQ1gDM
	 WK1hPq1y/HCw7S8x2m+AXzSFn4vN02ySlkKgMkkdcn6KTWbopoccfwfoGHKxadE86t
	 ZoD6W+N2nyzCD8ZFYNdhVD+j/y5rDNNXtTaM8XH9R5gPwIOwnutyxVHsoqHjMNvI2F
	 AuSGtYmcW5E5sD296KQKYixoEnSR/jZcsdK8pwAcxhRlQCgyXCNKJQGd7e4ptDq2qd
	 +gGxddWf7cBLg==
Date: Mon, 28 Dec 2026 11:26:52 +0000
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
Subject: Re: [PATCH RFC 04/48] driver core: platform: Prefer IRQ resources
 if the OF node is reused
Message-ID: <20261228112652.21317503@jic23-hlaptop>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-4-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
	<20261227-b4-spmi-pmic-flat-v1-4-b3488aad9392@oss.qualcomm.com>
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

On Sun, 27 Dec 2026 05:55:08 +0200
Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org> wrote:

> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> A platform device can share the OF node with its parent. If the node
> describes interrupts, platform_get_irq() returns the interrupt of the
> parent, even if the device has an interrupt resource of its own. For
> example, functions of an MFD chip get the interrupt line of the chip
> rather than the interrupt provided by its IRQ controller.
> 
> The drivers have to work around that by assigning the node only after
> getting the interrupt. This is fragile: max77620_thermal does that, but
> the node stays assigned after unbinding the driver, so binding it again
> returns the interrupt of the parent.
> 
> Use the interrupt resource, if there is one, for the devices which reuse
> the OF node of another device. The devices which rely on the interrupts
> of their parent have no such resource and are not affected.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Should work, but overall it feels to me like we need some docs to explain
the priority in this function between potential places to get an interrupt
number from.  The code is getting a tiny bit too complex for that
to be obvious any more!


> ---
>  drivers/base/platform.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/base/platform.c b/drivers/base/platform.c
> index 9317bb2ece2a..7e3d874c9208 100644
> --- a/drivers/base/platform.c
> +++ b/drivers/base/platform.c
> @@ -193,7 +193,9 @@ int platform_get_irq_affinity(struct platform_device *dev, unsigned int num,
>  	struct fwnode_handle *fwnode = dev_fwnode(&dev->dev);
>  	struct resource *r;
>  
> -	if (is_of_node(fwnode)) {
> +	if (is_of_node(fwnode) &&
> +	    !(dev_of_node_reused(&dev->dev) &&
> +	      platform_get_resource(dev, IORESOURCE_IRQ, num))) {
>  		ret = of_irq_get(to_of_node(fwnode), num);
>  		if (ret > 0 || ret == -EPROBE_DEFER)
>  			goto out;
> 

