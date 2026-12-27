Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415155;
	b=DX6vPmLj49zkDthfmdV+uG5YBTQMuHM8iCEcRB2ehTQD9f72/GkTb2+uxVoEL9rmd+9D
	 IOeTiAfNI+Tcj0R/JeZM27seRDxG6HHG3VCDsBd3hu8WclSGlmFXAbzw6RcEa7YaIKR1U
	 K0r/w1piKcyjQIsf/8rMDBrsb4eUZbzkIKrElQ171+Vki1hPlACa5PO6Hg5YZLpZDSJZb
	 G7KjXRCNV572ygUNig2EiReKwIm5/2rjzILoPok58gx1LJEV9jwT0reuJa79AZZmjsTCS
	 iCbtBgyTgjyNN2DDVBdlAz4heh08I4LoRNJalfjfnwmA76FJs7/gPIILTJWRMNjnnqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=RQ5F92nz6NqTScbD+K1uO8xXyAw+txJWK5YNQUyfAFowQqrJx7lBbp8uyBYJyRn9SJtJ
	 r8gqkqPyJn++4hUovXKh651gw/ixAgUAIFMIbqIkgGCS1XkG+GfI/Qvwl3pISY6xA0kpe
	 pNXLGg0Lxv0xj/EeVXtWCo6DAWRTkZLdBQ4gh48RRfJaC6FjmW414zEibiUTgTIcbA3LG
	 B3rQuIauvUqlVhtB7vnovDcGHQa00LJsplhxHD3AaFywfVrLIz8JK4Tu/sfs+0CKIyNky
	 yxToAtMyXOtLJQAODnnmPYeyiorRRGiQH/sS+hdWe3ok6whQMa1MIYvuv/ogeIIQ0Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hWq3vKPG;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13DF4606A338
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 23:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13DF4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hWq3vKPG
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eff4679153so4083112f8f.2
        for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 15:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415153; x=1799019953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=hWq3vKPGaY4FCSR1Ls+7zTe7m1SHMCb4qKomSk9YypgVhU4K8L5WoCrDaFeZ8ZE646
         ybuEu9Cc3icxKqwojvOp7XkKSx2+jourEqt4e7dPydRHTOqvLUbxKy06UwAhv3mjUUdh
         JdvZhBYnssda6JfwNFDYENiVAkhGs95TtNML3bwLaoQ2R1vQRxHe+bBaNFdSXjM3/7Og
         GEzdK6cYu3TIhq2o8aXO5FY0yWmwILl+YFxoNHfCpsFyRu9DZ3oeJSLEaTU1KclcfC5K
         lwW7EsFnQQr4uASQ5GYqoQFwMqv1v/rK3J+vm2Ltfk1Dv0sy5JQ7+zzM3X0DtMGlKo+N
         F1jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415153; x=1799019953;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=eYNKjPuaJTK3xLjN+beWQ0idejS857q/gVhtfNJBQQb78QYlCu0+FKLdaQJgzp3oj8
         XIc5fVQjEHBsh6FVPj0/4xM9ZmP5aA6gfGYIIfbz2ene1o7Y8bMbVBGBdKYvf8KmjbAa
         6gjjABrLyz4RMbzywPM9HzJ0GM6bgXb+n4S1sOr376uqVsDbKaCiteS6whGm+4TKK5Do
         Xe/Uk4ZdJ+3VCECiI7HAhjgBR4pacteQKl/dyUz3V+vDvth7zHPmv5uAb6MTSzgFoEJt
         i7jIerlSwp2JLWb0ci3HUbsfgF/E5mr5hQDV7cZaKGfnWhpIMfn+S0aNkkPO9vEIzkXC
         1lDg==
X-Forwarded-Encrypted: i=1; AL+hErF0pijHvc4pEhR/YhDhDxFYoPxLj8E2FWVaTusth8o44UNzaYInM6hzCMOgsBc6Re0rpEekJZ9uqDqW/w==@vger.kernel.org
X-Gm-Message-State: AB4q+uErD1mt7MYcEv3C3lSLSj7S7/8EAOHcp6SYIdqrFHuiNa03Q1WN
	8+97G3ojjFDMd9pVI3yDqxjJQJ+K5ToMHXtUmM8d/xRQc2FBJX3zLfM5USiEjQXaRrM=
X-Gm-Gg: AZFdTZd5s3hNg4+9yYpc12kyBvBaNRIvkiR8vG2hX9bSbK2lnHFigkL6qVbJQWnozyQ
	6eax8XMRcJZxrGR38kMtaZGAmop3ypDoJ0RiLG5AYGYSfiM71AmIVpff6zt/K9PYI0JDlb8CFNo
	2b4TAWTR9f4KhWtmPvp4wFgIqHOjI8TTUja2KM3z3W9ZIugCOgGAJu5MVuSEjyJ7vzB5p1hB3Yn
	TmuJz0n2yHum9u+gAlgi4tk+by1hvfePO/b+njkaw/xmhQW5peJE3nqb+O5+7NcPZbQ1Y8ujT5I
	aOFDipynSgalCaOgnaV+wE4qJP4yfnsoUu1RCGzOFXmxNeXabQoxbDb91sSqKHp7ooWsrakTQXg
	AJrTwoKtr4A6Yk5S6XeQCXT1HT9psJcWBPMu96slNe86yiv/jxzUF9XG8tuiyQk8waZRn9Mflv+
	PYPVXt+kRA3WqIj4K3DlQsXjovF4vjJrq0q/Qf9AqOmnWhLSLNVgdGOttyruqbO60J1sW8r5eyU
	4RQcsTTVC9CG0VYiuJLLW0kSNaLrswa+G0Iko0XZjgyz3zwadz961gyYg3rjMxs8Vcvke+qhDMx
	ohubkAvLpNBYLt84UZ0aMVnFTcMnsW9u8aJCJe2j2Btsx2crvvBlTkdjuGj9zA==
X-Received: by 2002:a05:6000:26cb:b0:4f1:5768:1419 with SMTP id ffacd0b85a97d-4f157681581mr14981152f8f.57.1798415152736;
        Sun, 27 Dec 2026 15:45:52 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm29834605f8f.29.2026.12.27.15.45.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:45:51 -0800 (PST)
Message-ID: <857ee496-0d9e-47c6-ac94-640e9f30b36f@linaro.org>
Date: Sun, 27 Dec 2026 23:45:48 +0000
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
Subject: Re: [PATCH RFC 28/48] usb: typec: qcom-pmic-typec: Support devices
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
 <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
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
