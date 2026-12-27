Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415195;
	b=xDQyqTvjy7nPpwSAhO9UJIy9S+SyP29T34/AXJvE9dbbzkMW5srR5WW8wR+nR6o8N38E
	 /8d1OMfEEFhJwmQB7thbI4qKzI8WXRoJmcheMCnnkdeNnJzfGfM/wrZh9BHIAJY1C83W3
	 Gd4Sv33B5JsQaN59rbQv/HiRdzhy3Our1dp2cUH2B4giAzXVociKYHWwg4g4T0xjyUSnD
	 UsusvoRQ+nHOAQJSuc7io43Tmer3qJ4iRJHR03jAbhOuXsow5fSpAB14C7cn2mHQnvlr0
	 XFKZjUofHSwqAAuglDPiyvdIT6WfhaZIIJmXdi8v1RFj7yTcfx414B26LEJcEFkz1jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=2nwOSBcLetiWVjHwJJxlH4pxAoKNuv7H2Vq7gw2pSoxYqHdyS3UCFiJxnQFz7a27FhgE
	 AhmQC1LjNG1RLTbhCp+wtNS/YJNsCYc4+kqeZtREQOSpWxBPatHBeuZL4MX7huTAUzoh0
	 vGF+TYRCXwd9X6XV72hwZHVgXKAh5yonbEyPT7Lp/cEARnnedH3K+BdVYQAlK247N5Q+U
	 xBZB1YGY49Ha2GQ3P3Ke0Jg0jN2f+tKmnSjYlnzhK0QKMJGgdz++PrzBZEA7gyvZlSoT+
	 /+apvsjJ0wtQXZXQ+cLtzUkzcPgpPz+y05nBMkyj0PcaVyhAkZYMt8FmJ/fP8XI3b5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QRKBQsgt;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766AE606A32C
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 23:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 766AE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QRKBQsgt
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso37665355e9.1
        for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 15:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415193; x=1799019993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=QRKBQsgtV05SpEMHnu4HkrLyPu2IcXv0XQ1hUIAOz2k8oEeVywvguTE48ExmrPGhhR
         7Np1cWP2h1sjltXfnRifOdjVgD5SPAmUTZA33j2jA1kcK8mOSJ2RliOO67UJO+7PPv9t
         zP3TW73Ic7faruOi+yJm6gXgg2VtwIhtiFWXvtjtMhMyqZpeudaKE+azbmzafdno3tub
         jkdkbAR9Jj780nhvO8KUCAz7G53xEy4LpPvMEGpJHny48xybTvSGLMSbR7wHnMvsFwde
         2qoNB65aRLSJdyCRmJ/17zW/0xLRb7Tl5KCOM/14syzsDZCDDk9ROuOizBfjj1rv+d5P
         khGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415193; x=1799019993;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=yqgGmL2ZeS1IW2fqlfn+R3wG76unMdN7pOfudTLzYNt9+WkBKcudO9Lw9GBXOU89WK
         aJpJukpwN6e9Bwv9cDDLWd1h5/H7b7s+746bnDJINNTO/S24tl5HQX70OUNebKaF3tM9
         EGnl4F+98uYVXv2QMjDEZTv2+x8F0twwPyCwtsmQ3bFo8MP3gVMpZpw9UeyN1aP+sh7l
         uR0bFRXjiIgR1G5JbnANPKXm+owz2cJcFLuK+fSG/D0bCdWAB3Lki5RUg+KQ+sfrbCYi
         FAw/w8BN4frkOGRkGVGuMgZNh90TmPa250ajl/AT4ognhxxrwdIVM7Ef9uXapMbcgckl
         AWJg==
X-Forwarded-Encrypted: i=1; AL+hErGCDjLnz2f2Ud7aq2jga5yhqgsRX8Le63/ctzq3WJ76XHFgPors34c/SlX3RHfbWyREsPCiuFyiPxIiKA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGniCwMAS59vM6XeaHp4cCiY8A1Hn5cPoY9CTB2mPwQ4iHuu2Tr
	oM0bI9UQyLiIiewG9JyR33J7lF5hlYv+2tzDjUp35MioSvEiIA2gSViijRn1gRTzDHA=
X-Gm-Gg: AZFdTZcwm19bkfpJWgWc6HZVA9CgRIj5HxbOW8lQN7skI4iZb5wYqZNcuhr/pM48bez
	5UiPQ+HIEBiTCh1YFtF0zcD0fzvaSHmrdOWXyuu3BGTbKiGjRq45DtBOBU8rfaIyrqiTXFmcRPj
	tPLNRBGxCn6RBAnqIxH3EA8ZrvMVH/CBSXXdPu4esNsgSfUI4afINR0AKcUOkqiCWtfdDYXuFXJ
	P2UgrjKxYh6alFsnVwNRPQvJ7FI8SidoAQyfYnfWc6bBNQBatT8YBPeLpdLpo7CbDYkEJN6BH5m
	bBjz2bYLw3kX6CmI+GC/RewtrhY/QEXMet9QGMj0P7LM8TzzXDmkaHJYKQW7s56lhhZ89I6iyum
	PJLUpkXyQUHcSh32E0sHipu6qcutyz9DLpRZ0UU0/X3y0Uz/4CKmAIsfGJ8Mlz/86zdBB3fN801
	YANmA9Bmv+m/5FJ8LpKBi4hz9T2y0isINrl8rN4vVuoFjUKvtY4OtLR0nyhEmo6rMLG6FRNF6gT
	kvXi6tn4L9q16cAIrCYPZDmryPWt0F2ykZJZEndL9ir8esmBt7GK2qv704j1imVrkc8s24aG3H5
	8y1+jHpx2P0LbKgC28Sq1hrXOUwtX2xfClDLLOE9yMOf2kxK5Mxq87e4N+jPUA==
X-Received: by 2002:a05:600c:4f06:b0:4bc:67b9:d1f1 with SMTP id 5b1f17b1804b1-4bdcf8beb44mr289497765e9.7.1798415192925;
        Sun, 27 Dec 2026 15:46:32 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm637774855e9.14.2026.12.27.15.46.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:46:31 -0800 (PST)
Message-ID: <74ba3a4b-f1e1-4695-a0f7-8897a70548e0@linaro.org>
Date: Sun, 27 Dec 2026 23:46:28 +0000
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
Subject: Re: [PATCH RFC 27/48] regulator: qcom_usb_vbus: Support devices
 created by the PMIC driver
To: dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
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
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Sebastian Reichel <sre@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck
 <linux@roeck-us.net>, Nam Tran <trannamatk@gmail.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org,
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-sound@vger.kernel.org
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 27/12/2026 03:55, Dmitry Baryshkov via B4 Relay wrote:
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
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
