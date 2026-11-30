Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031386;
	b=P04t79JBOG6AxpIHu82uuVp9zDEpYyZQVXtDxTGBW3xGNMZ6cGHLyU0oNDTP6ihETB95
	 HzoxHLgTVDCMQ/aXJWvvkxaXt6ZFPj7m/0OsO5roOaasH1SS0w086FLJwYncOZt0sHPT8
	 MRUufbcGVm0iOUk/nrFEyGrK72SdbRYO+NEizWY71JsrEHe7uOU8LXUolau026AFRHaM4
	 hsvLp56VFQvNBlyVPDWyoIPJQeNr7gPoBnw4FWKWmlqWcW9iVbZXk4KfJbCf52AD+pvp2
	 U+oHDU13sGgYRsuRoLUf6LxH1xiXR0/qX4fxaTDHmGie7Kuj5bIyBDdNNEUqerD3Vfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jFXSRwrRfRzERi0IU0veRbFEZDnMe5mBUrBtw7Yzy0s=;
	b=gWpuFp4hmR4Y+sEbYvE5o6av1QE3CUfX3Gb/o2DJfvzfIzUYxI6Kt1o6JNl2x+q8RGEf
	 vrLvbY4qvuMPnKNMGHyntfp82AnKWUAZd22E7+wvZculHUmGO2Mrf0Ub/DtL7d9JtoQIv
	 jDoeK3SXB57RekLxwOJdfdikjfFYmqx+NtrBtHRn6cbd1515x7BCruVFQTk4nvbnBVJqf
	 MzIh6yYDJQag4Wes7lvF6p37e1G6qlB4Q42Y2OVjducPwTYPfdtON7lH2gUs1+8/2iSgh
	 cTsfH5OMhNfsFCHo0mwkrEpmmfNmb2j2kHwV1W29FjHGJLj4TOLHSC6u0uEHrDEiJ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l9spRbXP;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72FA3606A339
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 09:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72FA3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l9spRbXP
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb606491faso53200315e9.3
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 01:36:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796031385; x=1796636185; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jFXSRwrRfRzERi0IU0veRbFEZDnMe5mBUrBtw7Yzy0s=;
        b=l9spRbXPZQqW7xYlyQhH/HoPFEwIjBhh3B6NoanF3Na5z/cQqN2F9nZ6vH0tmsF98i
         s+l1XzpQL7TgUFWndJ14FjXyGgXke4y53UpRUdXcvKjc6NbYBIuruAdc5VDgPyzLOXDU
         u5n4IRNFPoNOZ3JBND2eRl8mKKJYe2PSOLtnwdFhb5yyYBjZIm3bYEg3C9tasaHgLwXL
         1Ccjf063zzy7eYCg+BXPr355zFixwUqpuY7yHXoJgavtzp7NsWwUVmuNxHMXFWyQ5JJD
         Isj02VxFaGf4pQdnpB7+Ypn/snGQzPL10izcIiIJJzSjmtu7Rn95MlmBoKkd9LYurVtG
         3vPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031385; x=1796636185;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jFXSRwrRfRzERi0IU0veRbFEZDnMe5mBUrBtw7Yzy0s=;
        b=u247QUAr7+7xlebbm7l+PT3Qs39MWENsv+UGw6w54glsVvcByjzjaIKlaJ8pPmfLkK
         wW0y5jGCgUgLfWmjWHxjr2oRjq/O78Z/lcqazQUb4BMR3Z9N8MCqsaIaFurGR4XKv9AK
         8nAmzA55rXE8p99bUgkEse2RAvqOd11NBaa5jolrIoWaqVjXE1JajLbve5eAyJPqVL4h
         yfqHNAWKmBpSYljaOeytBRrRg6kwyPyu66KwgWUHL3ITEzsUwO1Qlj57KppZ9HSTIU7r
         bFH96GDBQTz4xLpMLVB53BPrSEWWQyKNQn6ZCW+Ng92I6RXrPtEGPESBbRAtZclxKrvJ
         /HLA==
X-Forwarded-Encrypted: i=1; AL+hErFNhkYJSKrw0q8Q8YrG6VkzmhApTOKhJikD+r0ua8jDo8mqHmA5zXVxfy4F9Tcm6lUNGIz8xWIgAoHp7w==@vger.kernel.org
X-Gm-Message-State: APuU4Z8xxce6SCVWryAmAXr+A/y2JueYL7bEFJQoT4M1M4gHgEDwYq18
	ciosUQFJxDJ7qojrUfmily5Kx0H1Q+ufHSYTbz3uzy0BPqJONwPITAVc2hGl8t4Rndg=
X-Gm-Gg: AZFdTZdOp68kdzGorGHLmRYHhFImKY6O0v9nW3Wbp1mopSUR75ul+JDeduCx3iQ3I2G
	+sO7cW72qPrY4cKGQX99r797KpdHGLkg013RhFwZfd2GuJ0mqdLd392u4aqE2vU1v6JBQU4Fs6C
	LVRnMvyEuqQl3Yxe6HPx+9vR9kKTQzLexR65F6TjaL+EKm9S5wTXk3LsoMxMAUcL2oxH1dABznf
	atHex3NC+Ra92uapU8DwpFrKyVJUSeuvm3xy2G++5tlAt9Giq4ckic+MedQh1W36RKFu5gl4VN6
	dwBGHCGu3AVel1tHGP32YMMiB4nY54DzRmS1ynW4kppvJ77TpbMP0F8QttV9ZiFFHnpD+8jqC2I
	J6MqRcqp3iF3kQTmoc8vUg3ibXcamdUH1CGARB14RMSnoxaAmFg8d4InGex9ysNrr8eYcvO7hUC
	J0jDslzkNKNgym5mOn+isFRQWg7Hap6pnRNsJjELh7ZDGUR8PfGLEhXfMpkmgfLJWvf6wYdM1DK
	5Hykf/obByQUNL51jWvn2cOTlkINB3Q5SeqU10urfE8gF0PZdPzexxsJs+UrNKrTRBdH7Fu2VLH
	6MmPgJ/KLvKu8AZwrTpjSwUTJLDzTqh0RjVs1Rw91Htckc73TLvRPzhg5DnHtQV6IJP6BFMFXXb
	Y6yKMgnsz3ySFc5D1qS0UpJqkMGbSPVQga6ue
X-Received: by 2002:a05:600c:638e:b0:4bb:6c5e:b006 with SMTP id 5b1f17b1804b1-4bb887e265fmr623049935e9.3.1796031384768;
        Mon, 30 Nov 2026 01:36:24 -0800 (PST)
Received: from localhost (p200300f65f125a08387e7f7fdd460e07.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:387e:7f7f:dd46:e07])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb90660cb4sm901500475e9.2.2026.11.30.01.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:36:24 -0800 (PST)
Date: Mon, 30 Nov 2026 10:36:23 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Patrick Fischer <admin@tsv-stahl-riesa.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Henrik Rydberg <rydberg@bitmath.org>, 
	Svyatoslav Ryhel <clamor95@gmail.com>, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC 2/2] Input: add Maxim MAX11936 touchscreen driver
Message-ID: <aw1DBJkxptRqqwJB@monoceros>
References: <20261129-upstream-touch-max11936-v1-0-6f98b121b56b@tsv-stahl-riesa.de>
 <20261129-upstream-touch-max11936-v1-2-6f98b121b56b@tsv-stahl-riesa.de>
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
	protocol="application/pgp-signature"; boundary="lgf5vtx7a63axtlk"
Content-Disposition: inline
In-Reply-To: <20261129-upstream-touch-max11936-v1-2-6f98b121b56b@tsv-stahl-riesa.de>


--lgf5vtx7a63axtlk
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH RFC 2/2] Input: add Maxim MAX11936 touchscreen driver
MIME-Version: 1.0

On Sun, Nov 29, 2026 at 07:54:49PM +0100, Patrick Fischer wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/spi/spi.h>

<linux/spi/spi.h> already provides spi_device_is and of_device_id
without the additional headers (and thus build dependencies) that
<linux/mod_devicetable.h> gives you. So please drop the latter.

Best regards
Uwe

--lgf5vtx7a63axtlk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNQ5QACgkQj4D7WH0S
/k4f2ggAgrYCiVrReBClzX9tXpyN/Z1+tT/fvYHL7HQWZLv7l/P6RWMjxgt7F8NJ
k6WiqxVTjM7xd9xKISGPsOfOgHcs7yvCosT+desh5mpes8TWqfRt1S36xwl67uKQ
ab68V0iP/bG9Va/qdsjbcKeINVyUbhUXYzeVBmgH8Fwr0gVLmeftekGsviqb20P4
qNW2iafXCeXZ4q+kEg1SAkKd74g1ANyLYW6P5mfIwLEltW+CelVBRTIH3u7Xcick
b4n4/8Gn0qxffet34jwmLWGnWcwKapqIe1VFwrxHifW/9RhgKPxZrdKCnpjcJ8Vy
7XbGYIDjOxstZMx97fD3DqKAlQbm8g==
=2snB
-----END PGP SIGNATURE-----

--lgf5vtx7a63axtlk--
