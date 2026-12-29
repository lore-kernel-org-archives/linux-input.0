Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566973;
	b=PRBlyqpQlF7viHtyWHJfYk20z2LZjj2JNJzOObRQDsOLBb2cW5RIAUfKwXesm4GzV/Zd
	 PL/fnQamyqlSaddCn9vwTPm5/Pcqr9DdYWNL/G/MTlUSwmkMpXHhGVX8Lq+zLdNBlQ21p
	 TIhH6/GeQ9a1uHwyuyVlKwEtyMrns4IwwdryTKovevsPsn91AvrMz7EJ4scFp0H02dEl3
	 UA05lxeDDvrDtdLqIWUXHN2Zfoq9U8t66elkLz2SmxKJznSel6MAQCGPHBB+oaG1eOgTy
	 lt165GIbu4JDHWY0MZ61Nh63AT/4gIBDioN0AGOMYDzmioyjZgg3TtCNvhzEwzdfMgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566973;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zDV1qNIBVW7iy1vTT8kuhTl5/QVIblBOgnrFntyclGI=;
	b=x/Vc2WqbB4cJ77gj3Dka/vwC0IbTdIK8l4A+I4IkmHULFm/jRpkMFdfnwv/4LHpBysoh
	 ssU329iSlSVyXPGZZfCci1EfzZg9/DC/dPWKYwRdcOlfozZB80IQ4uwdUd1Y0va3WB+NB
	 565QkknBPff4RUMVrMLe2rHQ8UvMEe0g4RJwonyqGJWwAVQCkhcQFE/rFStPAQVF7/KFG
	 1FVLYBOApkW4pn6GpnH3Anj0Um57DqndX0LNMnQzyko0f5eFJ/1gPdqLvdaC0RJ4Jm+Jo
	 lnS3wK91hp3cLXM9uGHx0SB0dU3m/P2EpOf5c6nVBuM2om6sEnbQPH7XyKvZfKtcobQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KEDNfhP9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C2F606A31F;
	Tue, 29 Dec 2026 17:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KEDNfhP9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5037B1F000D9;
	Tue, 29 Dec 2026 17:55:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798566973;
	bh=zDV1qNIBVW7iy1vTT8kuhTl5/QVIblBOgnrFntyclGI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KEDNfhP9D1cGQe+fqQyfp0SqiKu0QveIrYX7BIbtjW2eOhPGpQ9sbcVaZbVYxR75M
	 numL4m5vcfdOvII9Q69+YqUEnIN2trHFrk6XKdBLft2iiXX5FNR+tsqXjzyF88qtLA
	 KX8sHOQrmDyrdCY6dE2WH5l5dk53SVbIYermZmIqI2aMux2hXLxAJGYcf+zmcgDpMe
	 S2A41teNB7HwjXEsMy3wjd4NVYwiePaHezlk3BbuIjVxk1NA8OYxYQeDu5iISM140S
	 tVoe/o95Q5QfsMwyL6Pl0MkaVHJabKoyPHjBI9aGlGfTYYmiKX7RAVE2EntEyP7B9X
	 OC7ReyOkKgkgw==
Date: Tue, 29 Dec 2026 17:55:49 +0000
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
Subject: Re: [PATCH RFC v2 25/55] iio: adc: qcom-spmi-adc5: Support devices
 created by the PMIC driver
Message-ID: <20261229175549.13dcb8aa@jic23-hlaptop>
In-Reply-To: <20261229-b4-spmi-pmic-flat-v2-25-93df25316059@oss.qualcomm.com>
References: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
	<20261229-b4-spmi-pmic-flat-v2-25-93df25316059@oss.qualcomm.com>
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

On Tue, 29 Dec 2026 18:17:21 +0200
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
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
