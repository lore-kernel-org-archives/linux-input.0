Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993463;
	b=bt1twqYRz7ijiQfu6IRCNitF5dWwEUduu5yHUI9Hu90GX9efqPJy8bQCAdVyea8KgaUk
	 y11qhROaWiM1Xk33mSxkHS21bKMxQlMnoSNyorhtMwHyqzOFg/Y+Sn0qbl0q4RUVWODeD
	 maGssOc1jD/R7FHqNKs4/o2exHcLY4Gpzt4mRC+GfGQNX7myj8nuXjjJcwEEpwdqBZBN1
	 pvOFNqDvIgmiYipR9pSxv/EpzdsrsVbKH3z1ferPnGhAx6yvh2lHxhjcCJJq+0y/ZM/+k
	 RerYDhV1gqsZF5ffugFUb0KTZtiNpeZJjZw9kBuTOR5tvn51XAS/xxlSrrYj2UZHfjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=SWdqTkZ2wA4m0GxlvHz3bY/luQ7/cxQpCOO2yib+aZ4=;
	b=V50LXDcV09B7U8uJemJ87xvt3apBFJDti1Pt5lMdJWnM23O2VOeYzywEMabHumdVrCFm
	 2tWKmPTyzTAs6QgzfjcxQwsnZYUlDHEYz6+04+eggCD81dBzZ3yqWWLcr/6hNEVY9TTYD
	 Mbci/nzPiXn+rvyDJJMgWE0HYE5ilY2BKApQ2XoCFq+EMRztR1mEG4oM41Y8E+a+vdSmf
	 PJQUfY8EttWNaCMBTCeLmMDHxAi7D87tHjrJBrJxhAtHAkK7xVT9hmlYWMAc9oBIYzgp8
	 RnVCApxYQlGXbFwCsyi8mdVnYvmI7STZ+kTZ84RAcu1OjRaXPzkiZv4SVbVN/bte+vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjCXNpyf;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC853606A333
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 02:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC853606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjCXNpyf
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38d03109f4cso1119520eec.0
        for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 18:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797993462; x=1798598262; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SWdqTkZ2wA4m0GxlvHz3bY/luQ7/cxQpCOO2yib+aZ4=;
        b=JjCXNpyfMjWqlT7+/rZ+K9FQX2Uwb5hdWeA1A5k6velIP1Pu5+M0BFWFCTylPVmu8r
         ZxhZXXZwAdugzgMeb0i4VNvhyX6ijVo25iFZiPBT/QP9GVw0zXBIJi5ua9tTXixRFLyM
         C2kMOtW+9TjWzLvI0j0HwYFSAf8WLZH5Uiun0VCntziw4AvHrRKEROJAsxK2mToGwtpQ
         O48f8TlnhiyPMVy0ebewzPvXlTWamDcqBpnV7IfDUitPkGmW1chutTMCQMsXcIfWYRe9
         K0QOzz5NYOMFCFVUJ6csRg1cTr2Rl6vU5Z/xBgVgFalbDcO2Qmgc0h5rwL2pIr+2DYFF
         0faw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797993462; x=1798598262;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SWdqTkZ2wA4m0GxlvHz3bY/luQ7/cxQpCOO2yib+aZ4=;
        b=QMKZ2zbc0O9p69zS+kP4CQwO+pEQ8bJeBIJa/ir1E84Xp8WeSTm1XI90T4nWjFabZJ
         85yAJnFaEM3+jLcvzjjFJyNnXxAAEMyShqWQv5r4qHQRKTbphgZYv81RaGclNQO6k3je
         SlWqkWYe0LfFNgbNYAMXmbYnP9YUCO1Sfj08i1Jc69Bu2azl0wR91VfHVPn1ECWlUVAs
         1PNBOcIHP0HrSSYDn/EeBv9TgzVdxMStqbo9HAliBCxZWBX9KVJoq0XqYnmZfUOSyWma
         3OKRE4wdLzeYwoyF62jttcZ/wxLoHX2HpCJmI169iSUSyl4g3IgElYE88U/4ifvCBiaT
         iJVQ==
X-Forwarded-Encrypted: i=1; AL+hErH1lWbQO2ZRpWh/n5gGfV8Wii2P7zAdahiR9YjCXw97p/KjGQQ6j9ghoGIB+l774C4weBw95rj/TtCg8Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ0fMliSABRFPEV+XkRGXAcZ5Cqr8qnAk8iE32kjqtUsNdPT8i
	QBw6XVi7ZttReuN3CqByG+lejA8075XuYIF+rJQQhP6zUzNBPSasm8F+
X-Gm-Gg: AZFdTZd2AiO7wH4JMgxzeHX9UHSzMtSLx8NgV1K9pdzurpfaD0AmjN/Q2Efj1kqO3xr
	1D+OP55uLG+O4fkKIFeaxD109oFlUHhQ6Zc1SRh/AWbzUAcRBTqFA/lei+qlfgp9uQ6ivUxrb72
	CCGG9u1ofgrU5o0mIgdDhtXrExKRIigJWw0+gCNAnXMN53QxxYXMXyoyh68TuKnKB6ognurTJqA
	uLCi04aJhho+xdjBjTs/SLmSrzDNGXXfJaBvzmmcRyvzVNKDWczOqf+eKFugOyaKSzvHkCrYD/j
	oQ07hOxWln355pFG/f4hpANOM+iOR/wBK+1XJG13wEBoftFlqwc7nkZhdIoGI8juH2YS4V7gd/A
	HCtnlZjAejfsrX8dYr4fg6CahY6IItXq9w2oyE4MvDfOZzWgtMhXP9se2RKSvuJ9PMfMSkWOqYG
	Mp1zXQCx4wxPw4if32uj1+RZKDUhCjICF3TYNpSnzZCt2KQp3bobljjwvpDpI/CAcmdOf/R2CYX
	U5k7vJdv584/C9E3/HBU88wZ3B1VGHYWTYZFtzehsdhqVCE2nZ0mfGka0VeKx9ZS406S/TlLhBn
	iBe0Sxvj32Z+VtnV6oHgSm7Zv5P1a3fpvvyHFF0bbnDiDNx3cp/JZZqUM395cHjPBgt67ZeAXBB
	tT0c0M429nsgoffU=
X-Received: by 2002:a05:7301:6589:b0:38a:cc6b:bba4 with SMTP id 5a478bee46e88-38b277e5eeemr6065247eec.26.1797993461711;
        Tue, 22 Dec 2026 18:37:41 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:805a:cc78:fd7f:8838])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm37592920eec.17.2026.12.22.18.37.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:37:41 -0800 (PST)
Date: Tue, 22 Dec 2026 18:37:40 -0800
Message-ID: <f7d6dcfa3f01144da8b357c9990fe5d6@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Liu Weibin <liuwb@xiaopeng.com>
Cc: Nick Dyer <nick@shmanahar.org>,
	linux-input@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] Input: atmel_mxt_ts - reject a T5 object that has no message size
In-Reply-To: <20261222084013.895547-1-liuwb@xiaopeng.com>
References: <20261222084013.895547-1-liuwb@xiaopeng.com>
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

On Tue, Dec 22, 2026 at 04:40:13PM +0800, Liu Weibin wrote:
> T5_msg_size is derived from the device-reported T5 object size. A one-
> byte T5 object yields T5_msg_size = 0, and kcalloc(max_reportid, 0)
> returns ZERO_SIZE_PTR instead of NULL. The interrupt path then writes
> message data into msg_buf[0] and beyond.
>
> Reject the object table when max_reportid or T5_msg_size is zero.
>
> No hardware testing was possible; verified with a userspace replica of
> the affected code path in QEMU.

The info block and object table are already protected by a 24-bit CRC in
mxt_read_info_block(), and this is an internal I2C controller where real
firmware always has a multi-byte T5 object.

Checking only for 0 also leaves other overflows open: T5_msg_size = 1
still lets T9, T15, and T100 handlers read past the buffer, and
max_reportid = 1 allocates T5_msg_size bytes when
mxt_process_messages_t44() reads T5_msg_size + 1.

>
> Fixes: 9d8dc3e529a1 ("Input: atmel_mxt_ts - implement T44 message handling")
> Cc: stable@vger.kernel.org
> Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
> Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
> ---
>  drivers/input/touchscreen/atmel_mxt_ts.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/drivers/input/touchscreen/atmel_mxt_ts.c b/drivers/input/touchscreen/atmel_mxt_ts.c
> index 35b7eaf12ae8..1cccd43ca304 100644
> --- a/drivers/input/touchscreen/atmel_mxt_ts.c
> +++ b/drivers/input/touchscreen/atmel_mxt_ts.c
> @@ -1833,6 +1833,11 @@ static int mxt_parse_object_table(struct mxt_data *data,
>  		return -EINVAL;
>  	}
>  
> +	if (!data->max_reportid || !data->T5_msg_size) {
> +		dev_err(&client->dev, "Invalid T5 message object\n");
> +		return -EINVAL;
> +	}

reportid is a u8 starting at 1, so max_reportid can only be 0 if it
wraps past 255 to 0. Checking !data->max_reportid misses every other
wraparound value and logs a misleading message about T5.

So I would probably not bother with this. If you still want to harden
object table parsing, please bound T5 size and reportid overflow
properly and drop Cc: stable.

Thanks.

-- 
Dmitry
