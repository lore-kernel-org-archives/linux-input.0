Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991224;
	b=mcC0vawti9JEghmB2L82oPxwd271Z8xtinBgr+SCnfC2H9uw2Y9GT8tZD58AarDyYs9I
	 9PLX5tUAX8h/OMm/5W7+jxqdDPdrv78Bo2Y/TCF22ztI7yv53Ji1pXrLqYVKQUes1b8Ii
	 YyiaRzTxej/yXti8yXNVHvTKflzlhOIyz5UIugaPnpL74ZUQE/JoZ5YOi92NrlFn698/B
	 Clibj1n2WqfjLz6mSj6Xd5v/8Vqhgr/uuAHB9k0bd5jA2mF/mMxjhoxY6TN248Bgc+EEv
	 bYE4eug3NZD4fnoBbgbv+oYHSlqDSmMfzqvODvOyECt3mpgZnX2EDAUbge6pzDNtXXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=4lo6y+7+n6IsXohUNLbMxmybDLZ3ppaUxvLJeCZGNLo=;
	b=14JLpcokjleK83OGG5BIoBLkNCVjCfCO/WyzCQJfjEmviJK6KjJmdwnmDh3IYb4dbsdY
	 2zHi0KEwIPxO6uoY72G8tcaIefrbpSVy9RpjRjWwjWUZ/AKglaOwTyhMKKDh2fa9eN40c
	 BeWacl3jNDGxDEwq0EgyiPafQv0hfs7p75cHSCt2kkdKbUaZVqZuAy/u9csi5yG25WfVo
	 71KXxJsQo2KB687E5xAUxTPAaFcgKoIOsU+ya23Kk50814OI5aHkUh1DEgISpF41k/4Te
	 nteW7e05a4EAKknm7wAReKsaXHkRB74L5C1sAFcSSq3HitTS/RP1YuCgjmPEv97RAAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TEfQBgim;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D030C606A680
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 02:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D030C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TEfQBgim
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38d01d7e090so762526eec.1
        for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 18:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797991223; x=1798596023; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4lo6y+7+n6IsXohUNLbMxmybDLZ3ppaUxvLJeCZGNLo=;
        b=TEfQBgimMB2VNt6rLi28SRIsFtGcPzGqfp/QuZAlSNCygFpRjSODi3TxtfAJur3Um+
         5Iuetl3mBPUzC1zw29zj65Ju7Sm128Spkz6d//ySLyJMTHS58zvTNFdp+mxiccXgFnqM
         MmgfD9uAneV1TcNeyk6ONBBKx97sbd1oOS10rLM+u5qHEAXnv0i/A78I1axA9LAH2wyI
         He6KBY9MleKF5ThcTt5CU/izCFt8KoNWo6kSWMgAbHYctw9jX9EYaC2vSUrbIItUk6WN
         o9X+1u1f3kmU2OQ7wkhRmzAdDGhFJ/RvKv5J9Qo+1giX/u9jk02gy1JDwpcbUB1oRqwf
         5Wzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797991223; x=1798596023;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4lo6y+7+n6IsXohUNLbMxmybDLZ3ppaUxvLJeCZGNLo=;
        b=Q3Mw4ReGFnxZp8QkwUZ6X6SRl+whjHcQYBVKZjhKLcwSf0wMNyGhh0mBk69AZcS9WO
         nx6E+Y3XtJvjWhyVWndNg+Sppp2LxpbFMtyMV9Vsjgl5oKWqp7Fg8OpzI8+1VzMgznIk
         lkZOqhQ5vyD9N0rDIcHvV7aI66MIVrp5lSkG/0TI1EUkN+K3GOJvSEcmfaKX72C28+Gl
         V6SmAC5diki9ytOb+tVLIe5cwBaYtV/l1iLzyffTX6yFOknVeeGt+K77s8NQZyPuCYcR
         mVKYMLXTnxVSenjRdwuTZ5GyNG0ZIJovc7A3h3CumBa4g9PM0s9ATUWF4LVVOUJwS47n
         BvMA==
X-Forwarded-Encrypted: i=1; AL+hErHNWkxebi4fqYyrMAfr5fDkmf4zQumKnONyJaqKMEx2KvDdoFuMETxorgKJhcj0DehbkPTXk80aPWjnPw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFa04uxFRmsXVDcnJGYnZjYyYGj6B7cGhJ1ey9ix0zG8Vhc60Lo
	IPZ+RaxIt75CItYtlN63jvl3pdKDJ/5MjnFzFHJxQ8yB3Z8VUlXORAjH
X-Gm-Gg: AZFdTZcDzC08lbUReTXFO1BbC51DdKE9iY5Hmw3cpON40S79bXNGR5B18DG6bG0SXm7
	ucicXqiPmsGtagdUB1b9iJzWxduHktqJ1cCeYirGZOkZMtFDk05p1AuKlF5wZHkkLxeVNZAUvHG
	DpIl1oaKE/SIXvSa6dOYDiLiWqcQ2pzVnXAcfhLZziTgo2QZmlT7UQJWcKwWezfzJEEUm5olwx5
	LRLW1KMayCteenBRMvlA84ge7hn0Le4h2kGKTZtTt+U0PVJbacBIBE6cutiS1FRpvyOaZYy2vK0
	LeReB7MZMWSMJI7zDCsC1jYdIM7SgKag5iBVTW6HS3NUgbSzBGOqorXRfQbqfo0DopDd3356oN7
	odSEJs7+o0/E5a38K63pAaUDdFLLsPaTE0Mmx/7T9edE+RdwjENWkzm7dgs/gd/V8munHoP1pg/
	yVsFj87ltuzW1T14KZPZRMcJx36Fq7b+TItUvwewOoYaz0ajI880JW6NXyTo5EtaCHCYhVuFSzc
	zKBmWEkb00wlJk6YWMpsSiUpUfF1wNYeWE2+MLq4xV1CLVMLkfVPvIHCsydR+rV9t9r/MXotGT/
	7zyyyINJIZoZ0DxbzEjlMZqMeNuAtkb25UHU1xLg4a1mfildI3426J5JjXzo+3nBLhDDsIa18aa
	CJLcqPqbsfPfP6xKV
X-Received: by 2002:a05:701a:cc47:20b0:1b2:42db:8a5d with SMTP id a92af1059eb24-1c9b9c975f9mr3701525c88.3.1797991222696;
        Tue, 22 Dec 2026 18:00:22 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:805a:cc78:fd7f:8838])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm36725730c88.14.2026.12.22.18.00.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:00:21 -0800 (PST)
Date: Tue, 22 Dec 2026 18:00:21 -0800
Message-ID: <c9c97e679884a68e324f62304ef38ace@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Anton Bambura <jenneron@nura.eco>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno Sá <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	~postmarketos/upstreaming@lists.sr.ht,
	Vivek Desai <aqemail@gmail.com>
Subject: Re: [PATCH v1 1/1] input: adc-joystick: support IIO_CHAN_INFO_PROCESSED
In-Reply-To: <20261222212539.695504-2-jenneron@nura.eco>
References: <20261222212539.695504-1-jenneron@nura.eco> <20261222212539.695504-2-jenneron@nura.eco>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Anton,

On Tue, Dec 22, 2026 at 11:25:39PM +0200, Anton Bambura wrote:
> This is required to use with qcom-spmi-adc5 driver on SDM845-based
> AYN Odin handheld console.
>
> Signed-off-by: Anton Bambura <jenneron@nura.eco>
> Tested-by: Vivek Desai <aqemail@gmail.com>
> ---
>  drivers/input/joystick/adc-joystick.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/input/joystick/adc-joystick.c b/drivers/input/joystick/adc-joystick.c
> index 71aa1f07bc443..fb10ff4a75546 100644
> --- a/drivers/input/joystick/adc-joystick.c
> +++ b/drivers/input/joystick/adc-joystick.c
> @@ -41,7 +41,11 @@ static void adc_joystick_poll(struct input_dev *input)
>  	int i, val, ret;
>  
>  	for (i = 0; i < joy->num_chans; i++) {
> -		ret = iio_read_channel_raw(&joy->chans[i], &val);
> +		if (iio_channel_has_info(joy->chans[i].channel, IIO_CHAN_INFO_RAW))
> +			ret = iio_read_channel_raw(&joy->chans[i], &val);
> +		else
> +			ret = iio_read_channel_processed(&joy->chans[i], &val);

As Sashiko pointed out, calling iio_channel_has_info() directly from a
consumer without info_exist_lock is unsafe, and we should determine raw
vs processed once in adc_joystick_probe() instead of checking on every
poll tick or falling back on -EINVAL during polling.

We can't switch unconditionally to iio_read_channel_processed() because
existing adc-joystick DTBs specify abs-range in raw ADC counts, so we
need to keep preferring raw when available. Jonathan, would you be open
to adding a locked consumer helper in drivers/iio/inkern.c to query
whether a channel supports a given iio_chan_info_enum attribute, similar
to iio_get_channel_type()?

Thanks.

-- 
Dmitry
