Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795933640;
	b=USuu3qNHDRhDjtSt2PrROb/1pbZ+sevCc7LYflu14RBIxOyWvPvInyyQq+bb5qvJ+7iJ
	 PjS3LFsOGMqxV9tUS/MQnys54fuCmkFlTkwJzqmFsi1Qo1MaTwctB6PCshDBOSz6Awp0M
	 BlTowcDS54S8HDbZP+ROQ2xft8+0WlP42RoSPlbNDlWUn4HodvcwsCfVT9eartxgE8jdT
	 SKhLue2lwZ4YwZkPiRui63uzz8jT91A2PRA6sEx1jnS0IbNpaEboGpxngcOcpoUG4BkCZ
	 h7FHRCn/FjVm54/wNU+Uti76B1B9dztr+xyO8QEIlBbbHWKLRg9pc0pcSihWK1f0nZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795933640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=y5VboW3BBuR2IJRBGJ/opHVgtNfNVG+05OQWXskwBM0=;
	b=pn0TKJv2uR5tLKL95Z6BX5xjXefDGgH65yh6p3O8ypDhE9Z/X1Xrj97ziXknllrmxxH5
	 Ei30qvXt4nmLa9CJXqfEuE02Grp+0BHIrfZPRB1z8k9cE8ZJ4okY1WJjFBFfGU/nS9iej
	 4RUIdkmtz5F8eKUZwf0F2Hh5c6J2CneCPJpuDFSKXjrlwnECuODcD6p/yiSf6vkdXv8kK
	 fZzVgs1IPMeoNH4bpwXcprU/OfJ7gDdKpDlWMUIg87yRVGNQudIs1oNT6LqaW4mpZLblq
	 iGSbK/eSbXa9hVgRacf9nsViREcoIZrxjKJi7aJ30KJdv2DJJyukh6NR15f4p/45/mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Cm/+1UWk";
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED286606A31C
	for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 06:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED286606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cm/+1UWk
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a2af4c8d00so11695898c88.0
        for <linux-input@vger.kernel.org>; Sat, 28 Nov 2026 22:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795933639; x=1796538439; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y5VboW3BBuR2IJRBGJ/opHVgtNfNVG+05OQWXskwBM0=;
        b=Cm/+1UWkcwLgNXQUhwhTK9HXu9JH+Cc8TI6n/B/NDcoEiHHlieeT8qB+rr71H43UjY
         0stQzBBLpL9eWACg0AE45J4MJkicWoP/tGcYALWOR5WAd+tn4eYdXp4NzycKe/3qya3I
         1tnlC1suYdXORWb4K8ejnuRSx6JpScEzXFrfOriih8/c6yrYeIkx6qO/zcLS+Ra1yfZ9
         G8zuJLL7IY73c2VFWiW+/9K5EHiVAgXgK4hp6EhAxuVFfEI/Jrejn8Q3s9PdA5fVdzxi
         oiwRDbXEoqLKOpGzs8RbaGQG/hj9/5U17ewwgiF22PFSfBvqSsy1oFl8Ddl4Cv8rX1dn
         auew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795933639; x=1796538439;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y5VboW3BBuR2IJRBGJ/opHVgtNfNVG+05OQWXskwBM0=;
        b=EVEyPLX68lC/S8S0zS/Nf4IXwh2YnBU4PA4T7Q7RTTgD60DjyPfKa4UrNcci7qW2Ef
         aJiWblTeE1S2tbFX9vFdSZKANmSgXTJEfJUtsRWLdeMeKnhhz2ZMw6Qk1t9eZznj5yUC
         fc7mVbMh+jCXZjR4qMLqTJshBvG9lZbE52/fp+0iAkTfkTJdRbsGZJ2wBe9HO029g3aB
         bklzzACXbFgIuvvnpdHbmdJ9OJ6dGxk3nt0LF/W5ssY7HSmIUc3Wb/IVxeeQN+hKyTFH
         s68d/OvtTBQKNr037ilrqb4/k6h6G7Mh7poH1ijh/EG/OdeMbgUV2tgJoZcp74ZoI6FG
         raDg==
X-Forwarded-Encrypted: i=1; AL+hErGif/MzcCi1hXeGn7k/+68ZiNeGPZXouaBchDEcjixHMTxC21jCoUgvqPzq+pBsWIOaaRbCLkbQiACKpA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8fbZK35pYsfA5wKKHLKjH1nL20asvOHBuz+hvssFa1CEvOnGU4
	UMkxkNreRUDNCWRYP/zR+NNKeOGY9B5oTheja6sYn8H5ns2Cr3RF1+0XTUWYnA==
X-Gm-Gg: AZFdTZcWp84yJ7FTs+dUrXwrp2htx1rwoIunUq8zdePeP4FVB/s8Wy1EzbYCsqHum66
	GslLwEtigTBUkLqrAjqs9hNFUuTNx5do32MjRUgtVWa5zCA/M2a6ZdDJGsTLi2K7Ed+AV/elVDq
	nMWchQj6h4LzAt5Px8SInMZ6T0FTtc4ghj3wT9Hb70C9SyDClRfZjlbG27j3tLZD4MwB1bLrSFP
	hELnecaBWi4rXgbo8/8cnmSjOX4oUZ382gh79QylUgSKlmBsSkd479POZql1Rgrs6O8oSIODRVB
	AEzYHy4wjuHaUD5OwRkCPIFcAnCUE0fOrehAqgzv2XnUPT8XrlI7FwXgH+ebZFjPWRnx03iw4dq
	wrX9/3eGHgeS5gvnL/yyqsRdd2VwqbzFXlPgsv0t14PqjpTAlLd2JnNy+seouYoXuTfLcD68Vm8
	53NCqTRwSRCCp5+yciBGUdFAx0boYTIg7hi4GmGBUaVC51XQdjgYm+A+oLBhTZaGPZMKLzg78nu
	MSIJsWqU3dULgyV9VmOTlscwVD7rR9htmIo4Lnsjow9gCh0tYd27K5PU4xgvosiN13O5Z1GIQht
	8jRgYs5z8AywwpBxAW2h/sPf+tC20pzskvSJ3CNPFgujJnvx6oiS1A7Kn8fxCJYjogxkpHo=
X-Received: by 2002:a05:7022:1711:b0:1b3:aee5:20c5 with SMTP id a92af1059eb24-1b5568ac791mr25545806c88.22.1795933638933;
        Sat, 28 Nov 2026 22:27:18 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:bb1c:13e6:7cc0:289a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c1142sm66948281c88.2.2026.11.28.22.27.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 22:27:17 -0800 (PST)
Date: Sat, 28 Nov 2026 22:27:14 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jeff LaBundy <jeff@labundy.com>, 
	Jens Reidel <adrian@mainlining.org>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH 10/10] Input: goodix_berlin_spi - validate ic_data and
 SPI max transfer size
Message-ID: <awvFK8MEL5shuSjR@google.com>
References: <20261127201050.3532488-1-lee@kernel.org>
 <20261127201050.3532488-11-lee@kernel.org>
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
In-Reply-To: <20261127201050.3532488-11-lee@kernel.org>

Hi Lee,

On Fri, Nov 27, 2026 at 08:10:04PM +0000, Lee Jones wrote:
> goodix_berlin_spi_probe() dereferences ic_data without checking
> spi_get_device_match_data() for NULL, and subtracts the SPI read and
> write prefix lengths from spi_max_transfer_size() without checking that
> max_size exceeds both prefix lengths.  A controller reporting a small
> maximum transfer size causes an unsigned size_t underflow (or zero
> max_raw_read/write), bypassing regmap transfer chunking.
> 
> Return -EINVAL if ic_data is NULL or if max_size is not strictly greater
> than both the read and write prefix lengths.
> 
> Fixes: 3aa182bbc5b6 ("Input: goodix-berlin - add SPI support for Goodix Berlin Touchscreen IC")
> Fixes: 4d395cb071a3 ("Input: goodix_berlin - add support for Berlin-A series")
> Closes: https://sashiko.dev/#/bug/linux-a8b8e506-08b4-44c4-bf67-3c8ef31c6da7
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/input/touchscreen/goodix_berlin_spi.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/input/touchscreen/goodix_berlin_spi.c b/drivers/input/touchscreen/goodix_berlin_spi.c
> index 01f850f484c2..377c81a3e3c5 100644
> --- a/drivers/input/touchscreen/goodix_berlin_spi.c
> +++ b/drivers/input/touchscreen/goodix_berlin_spi.c
> @@ -133,6 +133,9 @@ static int goodix_berlin_spi_probe(struct spi_device *spi)
>  	size_t max_size;
>  	int error = 0;
>  
> +	if (!ic_data)
> +		return -EINVAL;
> +

I think it is still open question if we want to stop this at driver core
or bus levels or litter each and every driver. I'll sit on this for now:
the operation is privileged so it is just users shooting themselves in
their foot.

>  	spi->mode = SPI_MODE_0;
>  	spi->bits_per_word = 8;
>  	error = spi_setup(spi);
> @@ -140,6 +143,9 @@ static int goodix_berlin_spi_probe(struct spi_device *spi)
>  		return error;
>  
>  	max_size = spi_max_transfer_size(spi);
> +	if (max_size <= max_t(size_t, ic_data->read_prefix_len,
> +			      GOODIX_BERLIN_SPI_WRITE_PREFIX_LEN))
> +		return -EINVAL;

Could you please split this out so I can commit this separately.

>  
>  	regmap_config = goodix_berlin_spi_regmap_conf;
>  	regmap_config.max_raw_read = max_size - ic_data->read_prefix_len;

Thanks.

-- 
Dmitry
