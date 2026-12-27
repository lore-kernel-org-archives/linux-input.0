Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412733;
	b=TbaH+NAPU+9l+siSHwQcFqz5upC04K+cANEJr1LT52kKDZeUH6CQMZbNzZZTNcv4Mt3S
	 Wot7bbW2MC+FQoH5i64MpHGkO2UCi6dRWnccgmDRIfWA2UAHKpumfn09tef6vJW6GOVm0
	 6xcT0KJ4FshkE2NmWTBlg1sMEQG/Mszrklb/6oi0zlIBy3a13R9zU9F0j8p6H5L8l+nya
	 PhvzuoSscI+0Wpf651CAtt2+2iORjcnuTfs5JU+u4zxz5Djm3u8bC0sbebwIohWH2H68Z
	 PjN2IR/jggGKuinPiPB7a19Y/JUFoEfPdnGWzxFsg/A2p9rjxSnVuTna+9+pxYdXlXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412733;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cUiOR5fcUNyZ+KAm9pcopgIAwqIre/M1U+2XRBsURHA=;
	b=hhc2LxhfefqNAVvLRL++MhNpa6DMtpQXXq2ckpjh6JCD/0ziNLgR1EJ3pJwGjys68LNZ
	 ZAIp9pv2zXo3CfAWhSFyb08Kr+R26q/Dk+BwPgp07+ABp3GDqX9ceuboV0S9KJrM75mdt
	 QIOU443Ax2A+LQkRpc2DD3/ETTVms/K6CEv50RkcuCF0Yj3k79jogDxnhXX/lwn6bsBLY
	 KHddzrlOVlHBDnslkif3nwVs4t0e425mQGt5V8WQ9JJ8muO55jrZ0jIJ+Ac3tlvgz0BL0
	 GcQOOM+oioeUk+7jW+vG169+Lbb1pWzKE5vUVC9GJ12KtrWoPhAeHHyLEwfYFOlJ24Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOsZwJJL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2986B606A691;
	Sun, 27 Dec 2026 23:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOsZwJJL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D5991F000D9;
	Sun, 27 Dec 2026 23:05:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798412732;
	bh=cUiOR5fcUNyZ+KAm9pcopgIAwqIre/M1U+2XRBsURHA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=AOsZwJJLmA3xaEdf6kCsPWsGhmfgOrH8ind3m2nfvhCF6CGSbywr2eY9I1SR0x61V
	 ZToCXX6ZL+mAd1xvvK1S+BEq/o0kFjT8rJAjcPPDaRjszF7R7SgAcHO0HwPDTdNBBx
	 RXRfZiSlovZlPrUeevejp7AtXaLDVYkZLBrwK8z0Q2bkfaKaXwTMd9gSPxhYlfgGvk
	 yTEE/qbOxDfrL+hPDvbu9fxoOTPRygT0UXyio/wVHZARli5o+SqwJ6ndrEsz3KzxYh
	 ELob5Gqd5+KVcE4rIp8Z+uXwZUEaiI5SFdLQB/evhAphlp32D9jcw75XOSKraIZaBA
	 nOcSoyuXwmP2g==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 188144172D79;
	Sun, 27 Dec 2026 23:05:30 +0000 (GMT)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RFC 27/48] regulator: qcom_usb_vbus: Support devices
 created by the PMIC driver
From: Mark Brown <broonie@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
 Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Sebastian Reichel <sre@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Nam Tran <trannamatk@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-sound@vger.kernel.org
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 23:05:17 +0000
Message-Id: <179841271700.962067.5551725054284238319.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=594; i=broonie@kernel.org;
 h=from:subject:message-id; bh=EKwebYv5c++7EO24cFV9cto5FnILTLSx2O3zBBJP7/4=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLINZ66bxlm4592B95cUAn8nbvz7w+GamEZPbdgn/42ek
 pVv9ojrdZSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiFk0Mf2XkVlZs8K0XFVpy
 NvH+oRnPnjxcr/WzqWHhy01bwng3/V7JyNAnZlpkKZqv6b40JvmEoKvzhJjbdVf6ppWHmN0+xrS
 ohgMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 27 Dec 2026 05:55:31 +0200, Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com> wrote:
> The driver depends on the device node of the function for the register
> base and the match data. This prevents it from being used if the
> function is instantiated by the PMIC driver, as such a function has no
> reg or compatible properties.
> 
> Use the helpers which support both cases and add a platform device ID
> table, so that the driver can be matched and loaded for such devices.
> 
> [...]

Acked-by: Mark Brown <broonie@kernel.org>

-- 
Mark Brown <broonie@kernel.org>
