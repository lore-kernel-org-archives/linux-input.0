Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797995373;
	b=fSOJvpU0Xd/XfKfzf4hA/BdlysldFDo2zBPKKH5LYijbDg6ZAyMQGYfLeMFchpeEnf3U
	 6xG+ZshjyNALVb4SRA5kFgVBH2FWc73wMU405Yz6g9dvsjPgc58zfSkMdbfWSS+bFBYcb
	 kup/GL82Gt8h1D0xOp2OkSZuQaLzrLCwWNcef00qhCVqkLB383dsHy6ybPC70havXBwA/
	 MQnuGrFlegRUw6fu58XfaipfjkJb5TIjE1eo3XhXWASk1Xo7LEShRGsdJhfsDLBjidq9O
	 iMZSkWfDxq8jfOAttibbkGQZTs/MlPA8JkDCnIj5Yoy5XTtyrhzuoAo7nEJdOCl7iLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797995373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=d9Xf/II9OlGF+OteyRlIua64SpjsdnIs04FOR8JJcpA=;
	b=tNb1FXd0dGOQev76ay9v30jE9RaMNggsgqx6pBcRZLQPGtbqqOZ0J+sXePnFcjJxWDUR
	 eVZnvLq5zx7QFeXllbQsG3SomVYuAhMD4QKhy/xfeg1wec3S9427Y7eGw30d65Y8fQ+OO
	 7vrh4K9IFdhXs/wXrcYTDELuOd0rWQncImIfB+UTTr4cPahIOf/jY/QAUpvOI6WTH+4V1
	 MKS8YruxlIbcg+TQXRhsgKWljZ/eGNzu/+roSUcZaALm1FuZ8+2HOgoMYbDCN8ORPyvEn
	 jhZ7e2cRErHA2rua24PXTWlcbMxWyQIfh5Fb8foaIAY2szrvHZ/7JS7ExwtxJ2KJvyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gcxhL+mq;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C9FD606A31A
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 03:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C9FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gcxhL+mq
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1075068c88.0
        for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 19:09:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797995372; x=1798600172; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d9Xf/II9OlGF+OteyRlIua64SpjsdnIs04FOR8JJcpA=;
        b=gcxhL+mqGBh46vhSgVVYqNXoTNFfsV2lAXTyHjhZpUo2JLCnCfXMwmcdHdgBwdryUz
         IZyfqmj83pRjJBUffSW900JU7DhG4jGUjDzFmxBVjaaRKESrqapEB13p9MXZ9hr7ojPG
         RtGtejsXCbtmpH7Xnn0zkwBYlfdykbxbas3USiho1/7NfjVgBfXIM6sSnT8uz65xe/gU
         HZzDSq0NPTnStYG+H6fAliReRCCYz8OjkDRtY4pJC3GDQUxwDY8xbHQjeSOE8GD63eyG
         4y3xBgKUmHtoVROKhgrYh5xFdxPUUPgLy9CzVLa86WyJUGQDNDnr4kvjAO01out8UBT4
         VjpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797995372; x=1798600172;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d9Xf/II9OlGF+OteyRlIua64SpjsdnIs04FOR8JJcpA=;
        b=LAM9OARyQTMdybavP7JW9ZcqmvrYroWBgys1zxOfJ1j61JFzyArWcQk6iOh5CLSV83
         eVS+kZi7xoY7PEGXrhE+1vvvZ7+QIgtcw2Orqf7QGnNk/wqA41QohkZWu5K7sHYq0l6a
         r8B8891K3RNOMQ6s7fT7H9VyFbzvi6OMPbV2qgotzIapD+1puggo6MAmjuefsc2iduoI
         4kmK/J/PCMvVVmkmkZF/63JwgaWKULzHd7zCVM4fAruyxHPSQxxQgZhvTVbWab+2DIz9
         Ijbz8nm0/wCCkIZjbdw9HraJs6YWfwWm4RHbop8kHtWsxEuMOFG666JBIHeHmT3/yoMB
         VYLw==
X-Forwarded-Encrypted: i=1; AL+hErHp665ef78pm8qnsGp8K45YMVWcdz4E33kH+mD3BYwKInxdVBVXogUF+Azb/QmQILz/0DGCG3EqTuWODg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH1LrkpF1prVJi28OLVaCGYxONCV/jl2npqdLJZbH+md8HUswXw
	GtoOTlMklW79Welgbk0/q3uOImfhu57XWF5roLALWmZh+d/nJ2X7D2IC
X-Gm-Gg: AZFdTZfAhsIPHhATVfnK9sGqKA1NFdRkjDONDPpp4x5arg8xWE2mwslsEojk+IrEnuV
	1iebUPdmOI7h7AD1BOpK5mMJGihzemGn99JKvXaCiMG0T2d/QGcP3ZudkFTbHk3aUzwyQlxNlOS
	WqZnoXQOQJIqunt02R62obSfxhVfUW9klxJMQG/S20uzKz6K+Ty5HiHbxYhj5wORmjUdNnvAuoe
	zVeOXAWOeRazhrkDxbBbVJBc4c4Mp17dgG+MSdpXwDhjIMXi7LmKJCY0bwH92bxIxh+3cdLufh7
	ovB2BuOA4SWTv6VDaA5z1kAS8afVXPYyHL9XodIvjoD35H3zqJk6/TNtzIgs9CVFIuGjWoJ223I
	eCLHacZOwTr+RDHYYWqh5JLLcbWwQeoAsRwLNy1C+rTYqt2nO9fGKAwZiQF7fbGtbcTaGCTy+1x
	3oFbdUcniwO2VIV0IjnwlZGrSR57w6VCxTkgrZ+pZ5liC+KzX1nx96GOEK5s/gjWbRecHYCeKu9
	T+8stM7Nxzt09y8W8OjCdyc4DXap0hhILz4Enz8LgmohsB6p055Jxw6+YI1JeSvKGkjd3Yg+AD9
	udYOCdbcLUEwePqUTCLficPudjoUb6/bdYvNe1DC3d7rNEtY1S61QtCB2kkp7ICvpDEmrUWNpsD
	Asz2XjGM/PaBjhPE=
X-Received: by 2002:a05:701a:cc5d:20b0:1c4:aa60:2f49 with SMTP id a92af1059eb24-1c9b7db3f34mr3881158c88.14.1797995372017;
        Tue, 22 Dec 2026 19:09:32 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:4f41:b0b6:750d:5ed9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm36449813c88.15.2026.12.22.19.09.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:09:31 -0800 (PST)
Date: Tue, 22 Dec 2026 19:09:31 -0800
Message-ID: <8125d7eeff38272c0cb96fa17613a443@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Liu Weibin <liuwb@xiaopeng.com>
Cc: Nick Dyer <nick@shmanahar.org>,
	linux-input@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] Input: atmel_mxt_ts - validate T37 debugfs matrix size
In-Reply-To: <20261222120148.2874076-1-liuwb@xiaopeng.com>
References: <20261222120148.2874076-1-liuwb@xiaopeng.com>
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

Hi Weibin,

On Tue, Dec 22, 2026 at 08:01:48PM +0800, Liu Weibin wrote:
> mxt_get_debug_value() uses the device-reported matrix geometry. The
> buffer is sized with data->xsize and info->matrix_ysize, while lookups
> use data->xsize and data->ysize.
>
> A ysize larger than matrix_ysize, or an mXT1386 matrix_ysize not
> divisible by MXT1386_COLUMNS, causes an out-of-bounds read or division
> by zero.
>
> Validate the geometry in mxt_debug_init() before allocating the buffer.
>
> No hardware testing was possible; verified with a userspace replica of
> the affected code path in QEMU.
>
> Fixes: 2786489f324e ("[media] Input: atmel_mxt_ts - read touchscreen size")
> Cc: stable@vger.kernel.org

Please drop Cc: stable for a synthetic hardening change like this.

> Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
> Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
> ---
>  drivers/input/touchscreen/atmel_mxt_ts.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/drivers/input/touchscreen/atmel_mxt_ts.c b/drivers/input/touchscreen/atmel_mxt_ts.c
> index 35b7eaf12ae8..47b9c5c11f25 100644
> --- a/drivers/input/touchscreen/atmel_mxt_ts.c
> +++ b/drivers/input/touchscreen/atmel_mxt_ts.c
> @@ -2706,6 +2706,13 @@ static void mxt_debug_init(struct mxt_data *data)
>  
>  	dbg->t37_address = object->start_address;
>  
> +	if (!info->matrix_ysize || data->ysize > info->matrix_ysize ||
> +	    (info->family_id == MXT_FAMILY_1386 &&
> +	     info->matrix_ysize % MXT1386_COLUMNS)) {
> +		dev_err(&data->client->dev, "Invalid matrix size\n");
> +		goto error;
> +	}

In addition to Sashiko's comments on the MXT_FAMILY_1386 buffer bound
and the subject, please also check !data->xsize || !data->ysize so we do
not allocate a zero-sized t37_buf or register a 0x0 V4L2 device.

Thanks.

-- 
Dmitry
