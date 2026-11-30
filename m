Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019106;
	b=Wdi0Hya8EnsuqQiOM7KHjwqQT1O8N9CM652rhKCbj7rvaa8ymM/kOQb+dwFX6A1+kjTx
	 4CKlAiHo/VvpjUMjEyBPzMhSXCRCWnEJmapo67kRJNTPgXlaLMZPKk+LJVSn6eya+uQq5
	 3goSsWs/9kMOvLao1JadFkFKVbEgxSjvyVJsMFfukYqqfxaaDuThQmVFcknted9+k7fr4
	 u42wAnUEVypZ9xAQThacBJQ89TkD9QyQTsUQMk95ZOJZPE0vv41BkJxRGKocYXZUja0p0
	 6APUumRhqDZJHSTqmLRd5LG9O/wTohfhv+CLH8nf4D23Fu2c5X/UYqrn4u5fVrkbXWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=C8nbaWxeHTBFfBtVgiE1qDJUgVCrv2i6CoHWk9MzzVw=;
	b=VrIuS5A6FjXrbnYqgOKjkq7P0i35nqGOVAefghUjFwfGfDKi3+E+CRow12Aw4yDJlFw6
	 eR61Ux3QivAsrLxqcyHiEhFRlUyAYM+FtmbcNY2OogqQQIWTV0W5/iKCadjKyxWIY0FMH
	 Ld+ZfOyqz3LLhmEvEBolmmVhS8Xbq9dtZdgcA8EmMsyCZ+tXYzkmPnniSJyXUv/2GAFlR
	 SSAJl5jzCTYOJfMaQguTLteemQoKyi71yz9VWbSwkZJQtoG34XSwCL1/kuG9y6kN9B9S5
	 VG1CqngtzeuoE8OWT6UUpKRe7/oc6ggEAQ605AxJSj/bgxILUOieL+Bx4+vxjARpJCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAxpM1QQ;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720BC606A31C
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 06:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 720BC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAxpM1QQ
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso4867911a91.2
        for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 22:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796019106; x=1796623906; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C8nbaWxeHTBFfBtVgiE1qDJUgVCrv2i6CoHWk9MzzVw=;
        b=aAxpM1QQw4+qwtbjJrKnMAVlqqFpDO+c9oDCLdvD4ZtobwUSRi6vBNNrZS1JHUDmnv
         2ni7YXFWb51F2nC/9sYFPunN2Gp/tx5mdyZ+Ozgoz7ps5NhoVI5P7rcfEADbqF3BjBCm
         idhFngIJrUBKNnnBgzpbzriQJori6AT1EBa8McMPY9TBpyG6kyBE5fBGtcs37xdKVwhB
         HyM5B8WBMNxE9k++iRZNyRZqW0v624TfySnwlgDhz0nu8UbM3sbJ3gYEcxtf6Kzbiht2
         IsPnnBea2di3tnDffz8vdjTwar6pOZtsoUZ7KRmAVknF9Y8y7k1q8hmj+hLhslUXPTri
         Oa9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019106; x=1796623906;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=C8nbaWxeHTBFfBtVgiE1qDJUgVCrv2i6CoHWk9MzzVw=;
        b=tbFtkmaVfDL5vRbo72DoOfZJXM55mnQdNSCt+CkN+f0FqDS44zm2YGNyD7v8cmyeX/
         QRN/XqzEFDF9paktSRajrjxkj+2gtvyo1QwozWN9NRuF8fZQTVh/amcxOWR+/iB33V2L
         il/OB+8JnWQ+WhBms82StIukuycqrr+ox4AVIqWzHD2KS+/r82xyyRLGlwajMJrD95uu
         YFvL8A8l5JNda/2Al6xQLkTuiVRevLJp8pr7D2UKFsduGmQg20mF6cFrX9xCF5NVua92
         2ragvbT4INL9ml/WyI9kidIOkiAVpAjGxHRjgH6fcy16C6Q7kII0GMZWx8zgjrC2y9eF
         q3bA==
X-Forwarded-Encrypted: i=1; AL+hErH/7HiJhYOgte3oMTak0KnETJ5coQr6nHA6OMZ/YdKy+gTe0LE3e2NDbS2WJVK9nWedK8mLkwwdeobcYg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8FuiGf4iKNS6Fi5E3Cd8NG8FtGVchG45mqH1wabw6sYYKj0wLI
	0UsKt2Y117VwjGTL68psGroyXf4xEFEPihT17sh+SuN0r7ZCe9KZAPlQ
X-Gm-Gg: AZFdTZc3CanuYRr+kd9tONskum1ZnjRJMzsgCXmnQUV/b3dxJJkTfdAkB6zcwd+qR+4
	yE6YI/xGKIvm1AKgJ+T9Hol+8dbZS+HNToTKvvb4Hbj5gMGyGV0uCp/OIuDx7zEqHdFvqOafto3
	c1QDTjc1fPTwpgFiUMkhaDhsZ+e1rK3Dp8910WqqnZlBQZO5weI0UmmSh7gWh/7YHPpGgSCJO+n
	zvPBP5+8QkTFXaKE9L34mRPdlYOkfSrtariEfBR2X+imD0qTJHfsE1p2jPOLzAEaEWbMvStBpho
	a+EgG6hSyhsOrwzqUPaxKM4NnUMseOXpi9P5wn64brqWr+84sYI6rRdsMGbf+SgwMygd1+WC4ui
	ePXF5GL/h+T/4LHt5Ug2I7Qv0zA4OXTTqwPSLJybVvJ7pgO0G4+3ldvP8wa/eC06QlWZrtWeNKq
	ZYr/4SUC4TIqWIYjOUaKO9PKilYh09XMNknm3PCw5PtAZFlHHWw9ufl5UldIGPXPCCYkPU6wXTg
	2wE7fL/lxMI9PKLzxHjqEHP32sSH+XIEasIfR0yLl+KWPhwlkJ9RNMviep9J8ejNWBcJbAW1sv+
	CyFcfXW4iBGt1P2NfGlba94FcJoDURO6OUHA4GhPgIAtIet39grNOmzcf6zYQvKNs3GsxAUyDYW
	KTA87AytWFlGKDQ==
X-Received: by 2002:a17:90b:5887:b0:3a0:4668:4cb0 with SMTP id 98e67ed59e1d1-3b41c95ecf5mr32677513a91.47.1796019105681;
        Sun, 29 Nov 2026 22:11:45 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad92c07sm51682543a91.13.2026.11.29.22.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:11:45 -0800 (PST)
Date: Sun, 29 Nov 2026 22:11:44 -0800
Message-ID: <8f2eb3d31ef10a1854ea1f73ed48d918@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: arina.kharlamova@mbzuai.ac.ae
Cc: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>,
	Jonathan Cameron <jic23@cam.ac.uk>,
	Alan Cox <alan@linux.intel.com>,
	Eric Andersson <eric.andersson@unixphere.com>,
	Albert Zhang <xu.zhang@bosch-sensortec.com>,
	linux-input@vger.kernel.org
Subject: Re: [PATCH] Input: bma150 - Fix runtime PM usage count leak in open
In-Reply-To: <20261129-s2p-c10-v1-1-a4e4c4a3cdad@mbzuai.ac.ae>
References: <20261129-s2p-c10-v1-1-a4e4c4a3cdad@mbzuai.ac.ae>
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

Hi Arina,

On Sun, Nov 29, 2026 at 11:26:31AM +0400, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
...
> @@ -347,8 +347,10 @@ static int bma150_open(struct input_dev *input)
>  	int error;
>  
>  	error = pm_runtime_get_sync(&bma150->client->dev);
> -	if (error < 0 && error != -ENOSYS)
> +	if (error < 0 && error != -ENOSYS) {
> +		pm_runtime_put_noidle(&bma150->client->dev);
>  		return error;
> +	}

Please switch this to pm_runtime_resume_and_get() instead, which drops
the usage count automatically on failure and returns 0 or a negative
error code. Since __pm_runtime_resume() returns 1 (not -ENOSYS) when
CONFIG_PM is disabled, pm_runtime_resume_and_get() returns 0 in that case
and the check simplifies to:

	error = pm_runtime_resume_and_get(&bma150->client->dev);
	if (error)
		return error;

>  	/*
>  	 * See if runtime PM woke up the device. If runtime PM
>  	 * is disabled we need to do it ourselves.
>  	 */
>  	if (bma150->mode != BMA150_MODE_NORMAL) {
>  		error = bma150_set_mode(bma150, BMA150_MODE_NORMAL);
> -		if (error)
> +		if (error) {
> +			pm_runtime_put_sync(&bma150->client->dev);
>  			return error;
> +		}
>  	}

Plain pm_runtime_put() is sufficient here; unlike bma150_close(), there
is no follow-up check on bma150->mode so there is no need to wait
synchronously for suspend on the error path.

Thanks.

-- 
Dmitry
