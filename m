Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459497;
	b=RDqqPmBqeTVGdBL03EZspV7WJykzZ495UHbSXL/2ncNGrjMpMYajBKnXsyOPpK4UYMNd
	 +GsVhUAL57iNwLXPF1V2lADhqZ4IZ3442bBGmIR41MTMbq0zKdEQxDTmcR4/jabVch60U
	 PdOKY9jAgHYKV/VOD7qrYPS28Zzstxi+A61O7jMe4qsqkAseeRRMaBdkc//1oYtk/BPTE
	 nAfQxGzgLI7fVlfp0OJssYsWev/V0pYZLnzlvUcHxbENvuwdNwNDavqXJZv9uSyfvGyW9
	 ZSkQE9Vno2iPaQQrLS2oc48mRVymu0zyQipMeggQgZB8RJqCZ5AYzbf8uTP9nfrBxIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459497;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rdflemjdL2lrQ7Z1DyIvZRDou9UwXkxOQ3LYzlld7QI=;
	b=jBqoLlU1wkuRAif/Pmxr/wu2ca5dS8ujfitJQxMrdSmkXaP0hX7rZkEtn4eUFRn3ae9d
	 sEIgPniCFXUxaXduDvDNPh00b54fDm+5MHqqXLWXSYpUHOBEHjT+V0faPMzuszFYqOh9+
	 B/oQs5Cin0rD0/vTcgVuJIzHwgOZtpNtiyZ3ST53Cv/R6bnKybkznb36AuXiDHSo4bh/n
	 NOCqdi8CDGeebV8zGaR2m5rZLdMJeykY4LLAMZ37BuGwjwf0txM1sUjnS7pF7cJsuxvrO
	 9YgX/BRxWrAOux853qK6ogv0OC29wUBRM1L3LiE3CKoxtGWGt5q2u5rFSaSNFzA6p6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZuW0kKJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7340F606A31F;
	Mon, 28 Dec 2026 12:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZuW0kKJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 357581F000D9;
	Mon, 28 Dec 2026 12:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798459497;
	bh=rdflemjdL2lrQ7Z1DyIvZRDou9UwXkxOQ3LYzlld7QI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oZuW0kKJiNb8KyvkS2HicVoCmhOycUJIpVzvJOI5v2wa1zbyj9ECq9c6+h+S/yak+
	 t4aB+1weCq+cK4Wc2TArcPWmO4PQ7e6h7ZA7Ko803EH5UgtfJuOri+VZQMa1zgSt2H
	 V73iXfsXrIpDRW768Yv7Q+F1G1p0y6xqH6AW0coE3rBvzj5Uskdgqv0X6+Ep4FHD1A
	 WujPqH0Jl67xxO2Cj79GnaM5cXWvrEa/6M69yPnYQCxsUkcuwg94ioOf7UcqnhV3qx
	 rIeD3FWUCaOWOhfSYWeLkW7+dy9PNiWWehHXsYSK+AD8e09FYZFICLrw9ql/01Zayj
	 dFsnwmIvVPKqw==
Date: Mon, 28 Dec 2026 12:04:33 +0000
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
Subject: Re: [PATCH RFC 19/48] iio: adc: qcom-spmi-vadc: Support devices
 created by the PMIC driver
Message-ID: <20261228120433.021a3c9f@jic23-hlaptop>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-19-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
	<20261227-b4-spmi-pmic-flat-v1-19-b3488aad9392@oss.qualcomm.com>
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

On Sun, 27 Dec 2026 05:55:23 +0200
Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org> wrote:

> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The driver depends on the device node of the function for the register
> base. This prevents it from being used if the function is instantiated by
> the PMIC driver, as such a function has no reg or compatible properties.
> 
> Use the helper which supports both cases and add a platform device ID
> table, so that the driver can be matched and loaded for such devices.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Acked-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
