Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798785508;
	b=rcucLBKt8qrJS9Yisg9oaepsv3bACiwSuhic1ZGNWb0lF0I3lAuoLNBG62n5wO4DSJ3I
	 iH+se/Gw3cB2hvUy6vT7A7iwTjEUNNHYxqEup1PPbL+ldHO51d/kZjZkFfl84/9rPbzsC
	 cZ0hbDCnjCwlt7suxnSjVZSIsZSKO6ygjltY4QcLHzApi6dBDKF//snLRUSsO8ZVUetTZ
	 caBr410oODGfaagWC+SsmniJgpokWp/nuWhtEBZiRNkSIvTqEIxVFgbmJrDlDkYxALwW6
	 hAn9Cl1hOh2em/l4J14fiQQAwrc9uomdnNbRBNCB1KskkArUKEW8cUSF0YxaMWu0uzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798785508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=b9Kx+lKvKFcBy/rAEyhbDv9WcZzvZntg0lyiAgW0HxI=;
	b=NqP4J+jTcw1FPisGOU0fmD5+GzooeQuoNORC9XVfeXHmY67YdaJq7Ypg2gRiXmT4B9Dy
	 QVVhMoj9I9ujeM6WgoTqUdZ0DU6THF7rq9ur5uHEJfPIwnHazoc3pV19OaqgpMd7IRRrC
	 PY5oW85g744Lt14bZWQJvhjQ0A8JhbHAt3JRCUWIpS69A02TxIsqJTyTdtx6G2rWtyT2j
	 HFfVfn3r2RQ/PG2uuM4nbyCh3cWTLFBx3P6S+YZKsfu7Wsx5EkmBclHqK0owbNA/eKM9i
	 O4nzlI7ATM4w1vsO7N+1e9O9zvJqDAxu98W4osK0AbSmoJ6MBVQYWMJ3fL29+pb7pHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBHhSk+2;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACC7606A684
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 06:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ACC7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBHhSk+2
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33fb4680717so17807792eec.1
        for <linux-input@vger.kernel.org>; Thu, 31 Dec 2026 22:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798785507; x=1799390307; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b9Kx+lKvKFcBy/rAEyhbDv9WcZzvZntg0lyiAgW0HxI=;
        b=SBHhSk+2hn4HutIfhlmU9KSxeacbxaq8LWXH+GieIEh2celrsJUmQtcITy538qJ3IC
         KGrwogu2mEYfGhyhXArzEgGkkQ/clwMp8kdtFHKDy2mQNgQEfGHQno7jC/mJJg5s80iv
         oFCTq4giUwnNCt5FtFohGIy8BU37WI/yw5hT/XEY68ohWcSra78FcboVz3hGu8/aWF9n
         xf7xMFYwRah7AoV2GeGgRTpNg76gpd078nZXdV7vC/TxU7A60+I7gUWbfelod+6jWQZR
         2mNKjphHwB0UWjAedHakfPbpKD/yXS+ytzgsnx+ubDxZl5g3Uxf5pWzhU5U8iWNEzsQ4
         pPGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798785507; x=1799390307;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b9Kx+lKvKFcBy/rAEyhbDv9WcZzvZntg0lyiAgW0HxI=;
        b=B0pVuHZ2ErcHRN8GT3fLP7fOmyOKKesVbTGP1dLhfiH7eCHg0syswwdZA8xl7ABW+S
         3T9keo3uUxtFo4rx0vArCcRiyGtOFm1y7lNsS7mP42pEcq0iJUdH1E/mJpxscrT4ugYX
         s/aXldyGOofX+PbQ7r/OUaEboKU3BkZJqShFH20P+E/uT58aoKMcIMCkDoaFVcgdKJBU
         spCop9MqiRgVSJwZcywJ01klIlFR6cgISJ0618uVEYx4HnqJ3AO1C1lbwxENmxCi7ssF
         3dd++lDk8fcQVpC8yoYAaNv+Bs2jUo1dt6pAIBQkeTFsvwzwJvqmZqB0qs3nXPg86aGW
         S1vA==
X-Forwarded-Encrypted: i=1; AL+hErHANIXS7/wxJ5XSkBJ16hcoiiCwjlQWjubY+AcwnRQvck2d93MmQo2Fx+bq++7epeaQeOc98ABkylQYAg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGKPxEEwYcJ5LQuR0econ7btkNp8pORJq3+bgmG3P23GVZKMPXV
	t+fBzSlX8PU8FdVjwYN6XFOarszr3MKUbuqVm75MWwVznnkQLMXI9STi
X-Gm-Gg: AZFdTZc+Uv3xnzjKrfPuWoZVrNkfTgyZYTpcPRZlRl+mLX96kf3ZPpyVbRTeHKByRjg
	MaRbOvUj3+FFj36NEGOvkGe4D+yMco5+5uEHmv0K0OhkqVmOfgBC+VCVD5fyTa0nQzhL4Bmvu5I
	lJ14QoyP731p6TPTEg5cHQyqJecfiuZwnQVzxUAi4v+Y4HSMCyS6h6QZI2vpcg8fPDmcBOC4Tto
	WGJnSNk9zxtPJnkdulgygU5utlAZSJvbKoIizC38VAPvBW+1o/xvnOivwPYMHFaz4uFL6H5M0Pw
	3P+2mNO5b4C4coGfDFUUnBIq/cS3L4piGWQLnEQlNoKBChM1NC10vhZ+7K9ivJUL07CtzSDPkZm
	GpY0ypUFb/R4wgpbvms1vWHKb2BTBfXq99zxrjF2ELN4LwLDv16aH7FaSqslqPTdUjb1AC4QMMp
	JAkhpgZNwFXSmcQW/V+a+7/Vc8iW4K939CwX+JpQvVhiT10UTrBeRdUfSjwvbBpL5nMJbiP9z6I
	D3h/DSG1bRKkX/XwQsCINyVGkJJdJMHlt9C8QTw+X0IPR0Yfw4yxWXt4SncN9c5RPvq6N6ZnKeK
	nBVAwr2I/iF+TKuVmLlQ2YUnuCTen4pxA6QcrnxBHwK3/4iDaQ4t//wlOJrhIC1ZKwFhOZi4Iaq
	C+zHHNdmWOF73Gqm5og==
X-Received: by 2002:a05:7300:dc05:b0:38a:b4f3:1e48 with SMTP id 5a478bee46e88-38b181ea948mr43992022eec.2.1798785506597;
        Thu, 31 Dec 2026 22:38:26 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:1b41:9285:a955:108a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm118895676c88.0.2026.12.31.22.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 22:38:26 -0800 (PST)
Date: Thu, 31 Dec 2026 22:38:23 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: mikhail.nezhinsky@gmail.com
Cc: Guenter Roeck <linux@roeck-us.net>, Sebastian Reichel <sre@kernel.org>, 
	Linus Walleij <linusw@kernel.org>, Emil Dahl Juhl <juhl.emildahl@gmail.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, linux-hwmon@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] hwmon: (ntc_thermistor) Fix the ncpXXwm474 sensor
 table
Message-ID: <azdJcG5bgjuMaeSN@google.com>
References: <20270101-ntc-wm474-v1-0-fee10c8b1ae1@gmail.com>
 <20270101-ntc-wm474-v1-2-fee10c8b1ae1@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20270101-ntc-wm474-v1-2-fee10c8b1ae1@gmail.com>

Hi Mikhail,

On Fri, Jan 01, 2027 at 01:18:01AM +0100, Mikhail Nezhinsky via B4 Relay wrote:
> From: Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>
> 
> The table for the Murata NCP18WM474 was read off a graph at a few points,
> with straight lines between them. The resistance of a thermistor falls
> roughly exponentially with temperature, so most values between those
> points are too high, and the entries at -20 degrees C and below are too
> low. As a result a true -15 degrees C is reported as -12.4, 10 as 15.3
> and 35 as 38.7. The error grows to 11 degrees near -28.6, and below that
> there is no reading at all, because the first entry of the table is too
> small.
> 
> Use the nominal resistances that Murata publishes for this part. They
> give B-constants of 4500 K (25/50), 4571 K (25/80), 4582 K (25/85) and
> 4614 K (25/100), the same as on Murata's product page.
> 
> Below 5 degrees C the new entries are more than 429 kOhm apart, so this
> change needs "fixp-arith: Fix overflow in fixp_linear_interpolate()".
> 
> AI agents found the problem and prepared the table and this text.
> I have read both changes and take responsibility for them.
> Only the numbers in the table change. The temperatures above were
> computed with the driver's own functions, after the previous change.
> With the new table they are exact at the entries and within 0.3 degrees
> between them, compared with Murata's values in steps of 1 degree. The
> driver was compiled for x86_64 and 32-bit arm. Not tested on hardware.

This paragraph should go below "---".

> 
> Link: https://pim.murata.com/asset/pim4/ntcForTemperatureSensor/NTHCG204_TXT_NTCFORTEMPERATURESENSOR
> Link: https://www.murata.com/en-eu/products/productdetail?partno=NCP18WM474E03RB
> Fixes: 13e6612fd333 ("hwmon: (ntc-thermistor) Add Murata ncp18wm474")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>
> ---
>  drivers/hwmon/ntc_thermistor.c | 66 +++++++++++++++++++++---------------------
>  1 file changed, 33 insertions(+), 33 deletions(-)
> 
> diff --git a/drivers/hwmon/ntc_thermistor.c b/drivers/hwmon/ntc_thermistor.c
> index 3ed5048..204a123 100644
> --- a/drivers/hwmon/ntc_thermistor.c
> +++ b/drivers/hwmon/ntc_thermistor.c
> @@ -220,40 +220,40 @@ static const struct ntc_compensation ncpXXxh103[] = {
>  };
>  
>  static const struct ntc_compensation ncpXXwm474[] = {
> -	{ .temp_c	= -40, .ohm	= 10900000 },
> -	{ .temp_c	= -35, .ohm	= 9600000 },
> -	{ .temp_c	= -30, .ohm	= 8300000 },
> -	{ .temp_c	= -25, .ohm	= 7000000 },
> -	{ .temp_c	= -20, .ohm	= 5980000 },
> -	{ .temp_c	= -15, .ohm	= 4960000 },
> -	{ .temp_c	= -10, .ohm	= 3940000 },
> -	{ .temp_c	= -5, .ohm	= 2920000 },
> -	{ .temp_c	= 0, .ohm	= 1900000 },
> -	{ .temp_c	= 5, .ohm	= 1614000 },
> -	{ .temp_c	= 10, .ohm	= 1328000 },
> -	{ .temp_c	= 15, .ohm	= 1042000 },
> -	{ .temp_c	= 20, .ohm	= 756000 },
> +	{ .temp_c	= -40, .ohm	= 24751661 },
> +	{ .temp_c	= -35, .ohm	= 17127169 },
> +	{ .temp_c	= -30, .ohm	= 12014762 },
> +	{ .temp_c	= -25, .ohm	= 8524305 },
> +	{ .temp_c	= -20, .ohm	= 6113811 },
> +	{ .temp_c	= -15, .ohm	= 4435437 },
> +	{ .temp_c	= -10, .ohm	= 3249216 },
> +	{ .temp_c	= -5, .ohm	= 2403515 },
> +	{ .temp_c	= 0, .ohm	= 1794358 },
> +	{ .temp_c	= 5, .ohm	= 1351294 },
> +	{ .temp_c	= 10, .ohm	= 1025870 },
> +	{ .temp_c	= 15, .ohm	= 785018 },
> +	{ .temp_c	= 20, .ohm	= 605252 },
>  	{ .temp_c	= 25, .ohm	= 470000 },
> -	{ .temp_c	= 30, .ohm	= 404000 },
> -	{ .temp_c	= 35, .ohm	= 338000 },
> -	{ .temp_c	= 40, .ohm	= 272000 },
> -	{ .temp_c	= 45, .ohm	= 206000 },
> -	{ .temp_c	= 50, .ohm	= 140000 },
> -	{ .temp_c	= 55, .ohm	= 122000 },
> -	{ .temp_c	= 60, .ohm	= 104000 },
> -	{ .temp_c	= 65, .ohm	= 86000 },
> -	{ .temp_c	= 70, .ohm	= 68000 },
> -	{ .temp_c	= 75, .ohm	= 50000 },
> -	{ .temp_c	= 80, .ohm	= 44200 },
> -	{ .temp_c	= 85, .ohm	= 38400 },
> -	{ .temp_c	= 90, .ohm	= 32600 },
> -	{ .temp_c	= 95, .ohm	= 26800 },
> -	{ .temp_c	= 100, .ohm	= 21000 },
> -	{ .temp_c	= 105, .ohm	= 18600 },
> -	{ .temp_c	= 110, .ohm	= 16200 },
> -	{ .temp_c	= 115, .ohm	= 13800 },
> -	{ .temp_c	= 120, .ohm	= 11400 },
> -	{ .temp_c	= 125, .ohm	= 9000 },
> +	{ .temp_c	= 30, .ohm	= 367480 },
> +	{ .temp_c	= 35, .ohm	= 289186 },
> +	{ .temp_c	= 40, .ohm	= 229014 },
> +	{ .temp_c	= 45, .ohm	= 182485 },
> +	{ .temp_c	= 50, .ohm	= 146215 },
> +	{ .temp_c	= 55, .ohm	= 117828 },
> +	{ .temp_c	= 60, .ohm	= 95420 },
> +	{ .temp_c	= 65, .ohm	= 77718 },
> +	{ .temp_c	= 70, .ohm	= 63584 },
> +	{ .temp_c	= 75, .ohm	= 52260 },
> +	{ .temp_c	= 80, .ohm	= 43166 },
> +	{ .temp_c	= 85, .ohm	= 35808 },
> +	{ .temp_c	= 90, .ohm	= 29828 },
> +	{ .temp_c	= 95, .ohm	= 24961 },
> +	{ .temp_c	= 100, .ohm	= 20955 },
> +	{ .temp_c	= 105, .ohm	= 17668 },
> +	{ .temp_c	= 110, .ohm	= 14951 },
> +	{ .temp_c	= 115, .ohm	= 12695 },
> +	{ .temp_c	= 120, .ohm	= 10824 },
> +	{ .temp_c	= 125, .ohm	= 9259 },
>  };
>  
>  /*
> 


Thanks.

-- 
Dmitry
