Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031224;
	b=feLM9iRhT+OQdEd8q6rfTgsCNZ1/7inGcKhz/I8nPuAumE25xXViPre8kHmT3N2zyUUZ
	 x9OI02n0iTdhOLkoQUEpkCGLuEqMtK80a2QHSbZWjJDNM+zaZfx5HJflAn7uTJaHN7sn5
	 5DSsxmcXVWTJVBRpjkYuHIpt4V9Juhw5pBYVkq3N+t76PeMOZw/DH4Ka1of/DcAowQs1F
	 jqHQlFVhKm6E5+6m0ZIx59JV+UVmrV9Xp1GtS7754WOWUSsr3yoQCGg6fyiRwn4W2/ptQ
	 ovrF1fY76mvDZExTN/iJFDVHein+ix4h6ZO99/2wW1jD9/qdZlHjwxnkyvDvjsZXWyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qmk1CaPFM82kw6UQr/SM4MtKAlh07jh0sjQ343bSQV0=;
	b=hUe6TUEtwI+Fznx8J8u581lAbXLXXV0qI47o/XTG5RfBCpl1W1ep33pjH2aSe8LkT6N+
	 63YiEZpUfePQKYdGD/7OIAw83GUZEemZZIT362jD8sihXJJtFF9+K0ZP5I737U0A5AznL
	 wf1JE4sLwegfPTwZM4IP2OKVxcQO8nf7iBczGzSn8TlK4/zyuia3B5/CLoIs/zhhQfE1X
	 lVCaG5D9Am/Xs5WAhhVfetUKroCvCw49SckxxWs0FBeDedqd/FijituPmNdljn/mHmMDi
	 0rtOAO5PQsGeUoZGi73tWraBmUPgemonUEKB24zUReUFOMI2sx4T2LHUxTnUCuR/vRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cbNOetnc;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C16606A69B
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 09:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3C16606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cbNOetnc
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so88108355e9.0
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 01:33:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796031222; x=1796636022; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qmk1CaPFM82kw6UQr/SM4MtKAlh07jh0sjQ343bSQV0=;
        b=cbNOetncd2auqo09tA0f0FkxacsV4IF+/IV8AHq1TOD1sy8Q0r10BnUeYwbJPktzcB
         X6ChX8FhDsx/eE/nZilByN8CqWHKCNa5sfknRPj8ouD06Plt1FPWbWTqNnqmU4O6GlMt
         gsfs/TDrxFuOwAq/VQn0NaNr7svaH6P548DhlDuh8g6IA3AzoGLzn0mwdMx7EJzjachw
         qt3rr4oNyv+btJ56DtregX/aTm1pLiyaY+TEiFiEV3/c5W1tsnvwBzJA3XAxzFg/tGUq
         R4fzYc80eoZJnIGyoAuyY3FwCoO0DiwgIR0hOclrlSVl6L4bDLk1C2kcy85wo9GDhD4Z
         fmaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031222; x=1796636022;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qmk1CaPFM82kw6UQr/SM4MtKAlh07jh0sjQ343bSQV0=;
        b=Sn6aTnflqnFrv0nudKwdWIRAHkV9oKc44NwgdiQexhG25tTHJ6WzPCvi5ksmwC7foB
         1XZG0iOjg8x3+3SLQgrQarIxoksDp9af5Uo6x6gOwE7/BMulU9eEANda3k7mED1S/OMJ
         tbTaf4fXnJm/iLizMducDpXFTTeh6TNIgdZBVYhsqNeTqa5Ea2R0yqs4vdQVfet6vHol
         Fi1MMTVVDP7oGtfoz4mkCAWlVDP5thJtZSnCNObGPmerf61eN7WgxDXnWN+Z+JRXyOQ6
         yUlNeCf4xe0IlE1CX2nZxLjNty4ifPimjL53yYJO55diruEjmH6BdPcmhzv6QGr7e3ms
         bRgw==
X-Forwarded-Encrypted: i=1; AL+hErG1PV7pEfBLTJYCqhBjDn7UrJOwu3PboRIQLaq9c3MsVyUrIRBBMa3MBl9FYyamE0MO02PUFYtogjWr+g==@vger.kernel.org
X-Gm-Message-State: APuU4Z8azEmhnaEjXHhHFt43ozLV5p24QomTn6xhgOUziFPaJfpZWyPs
	9HyxxuT3mCKcO3fRpTUm6w+DIeA+uYBKiL+7FSyfybX6cipt9bVWnKRuyWCFxccV8kU=
X-Gm-Gg: AZFdTZfu/aVla710ey+a5Z9z8gykkH2U9eqyle4XkewS/n1LU7KbrYPhFBVv9tsrHtG
	FLxkw+3RpuXxcp5SC3XcZ1H/8Uqythy08TY76LqrEjmj0SPPwYK9ot/pY3j7vbUGzmglvXjGxOd
	1jmKjFi2hvRCIkt+NHFEDaXN2UoQws+lDBbwtHHlGrTKOtyPfOG5QBUKvbzNJzyu6GSaBPbgItF
	c2PRGAM4SBKPTm02rMmbm26y5MufxLZq10ZNh2qJ/oKYWeAjf3yOY4LTE5EE5Bi92Y5eD2/Uim5
	7PO1G6VtLBeal5CCYp4S/7AVSKFnZl1OMYYm/BcNWPotUA9oghX+NIPMCUMYV6Q6KEvYGsaMon2
	K6oIFpuD0G4wEZt/+X9EgL6A1PQTlmsmOLfO+9DeY++eP0rueeOHYK91RBwwbr3rt/r+KFmXwfC
	BOJ6fPDo/xbDPl03yGtAO6nJh0Egx+jgiplw/46Zdg9ELKS8eP06MDV1I4yS2yrOWgP3W3xDy5e
	sqrtQB5sdvPtXjOsauTgmF1H2YJCWi3FnBgD/mgvhuK6dTiU/iUOlkl/AUI4F1znVG+Fl8TRbuV
	VE42sGDWoNFuMV0mgoS1ltrJIxl1wmMNPMKJK+lZI/FI+vJq7u63PHDVkcg2WeCyVHVrEN4CafD
	4QqYEBbZGxtq41cwpxpcZ0tmnsaivh9j/+idk
X-Received: by 2002:a05:600c:1389:b0:4bb:6519:477e with SMTP id 5b1f17b1804b1-4bb88813b35mr669690545e9.17.1796031222076;
        Mon, 30 Nov 2026 01:33:42 -0800 (PST)
Received: from localhost (p200300f65f125a08387e7f7fdd460e07.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:387e:7f7f:dd46:e07])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab6bb989e3sm64820371f8f.52.2026.11.30.01.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:33:41 -0800 (PST)
Date: Mon, 30 Nov 2026 10:33:40 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: David Heidelberg <david@ixit.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, David Collins <david.collins@oss.qualcomm.com>, 
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>, Casey Connolly <casey@connolly.tech>, 
	linux-arm-msm@vger.kernel.org, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev, phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
Message-ID: <aw1BmxXL1y-JYj7X@monoceros>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
 <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="6gqmpodsjyzi4grg"
Content-Disposition: inline
In-Reply-To: <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>


--6gqmpodsjyzi4grg
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
MIME-Version: 1.0

On Mon, Nov 30, 2026 at 01:13:50AM +0100, David Heidelberg wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

<linux/platform_device.h> already provides of_device_id without the
unneeded transitive includes that <linux/mod_devicetable.h> has. So
please drop the latter to reduce build dependencies in your driver (and
to not interfer with my quest to remove <linux/mod_devicetable.h>).

> [...]
> +static void pmi8998_haptics_shutdown(struct platform_device *pdev)
> +{
> +	struct pmi8998_haptics *haptics = platform_get_drvdata(pdev);
> +
> +	pmi8998_haptics_stop_all(haptics);
> +}

Is this really needed? If yes a comment describing why would be awesome.

> [...]
> +static struct platform_driver pmi8998_haptics_driver = {
> +	.probe		= pmi8998_haptics_probe,
> +	.shutdown	= pmi8998_haptics_shutdown,
> +	.driver		= {
> +		.name	= "qcom-pmi8998-haptics",
> +		.pm	= pm_sleep_ptr(&pmi8998_haptics_pm_ops),
> +		.of_match_table = pmi8998_haptics_match_table,

I'm not a fan of aligning the = in such initializers, because it tends
so be broken by later patches (or they have to touch more lines than
necessary to reinstate the alignment). Sometimes the alignment is even
broken from the start ...

If you ask me, just use a single space before the =.

> +	},
> +};

Best regards
Uwe

--6gqmpodsjyzi4grg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNQvEACgkQj4D7WH0S
/k4q9QgAtXTt/n345SjxFP7FNSYEFuRlMGc+BkBt8SCg0GvpUoAKj6sPgUpSrqBO
aFhW7wKBaAbqxYonmb9i+0JjvpNTZ+DP0xjrWqxez9V0W85i2o489RCNf668wKQ5
fknVMXNZK3K6JK8UFaM0xKdRS44BClOc/ewz+fsrgWtFUCseoKmYLTZuVMjxqyWL
YQ2xKQDvLOzVHHtLTzoEb84fkj4bspslrSf84LPvlF7QuodvjWM1iAK3p9XCSTIt
SEQ2CAqCdF95T5V2cR+eMfzNUHR435JMcWu3Yq6iYfsJDP0V7X4lhXZ39AIFo+Es
BuSiaCCJ6TTKu804w8asiSrDWFUu+g==
=VWAU
-----END PGP SIGNATURE-----

--6gqmpodsjyzi4grg--
