Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798785307;
	b=DXAq2OvAiVOjfo09uL8k5TKu7T+OSnC7vaCBbK2Q4nLGB2VoGV5Xp4tg8CWGf8tIRuO5
	 9WIJn8OYLS+ZzK5djwrdfsiV9T5scGKjaLyt83DYmt1x/Iar/SwPIzI0PJJkwyUW+atDm
	 zHZzKg5axF2zUzutujnChwLEBh522uFeoAXcLNXQLcWJgUhQIFvJgAlPf/WaXPMXfda4y
	 alRerw4jR+d2/DEA4kGUJK7xICL1GtE4VjGIkJmR+r/M5hurafpSjareBeaFLkdVN2x9B
	 81Ob4VFx9nWWVqNsnYb1Ry/N8SLKsqeWzGFxh/774ks/JPtntkWdfmOCm6gsdGOu/wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798785307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=x3/5TVXoxSJFOsGCD0zL8GWJKVkjFzfwA2f4hm6wUqI=;
	b=QES00e2cCN7EXiUTfnSC8NNWVVHSsZwQHTVj2aJSbvqLhhnpTbo+NHfqF9G9C/VbNGEd
	 iE4PWj9g44s/HvUPToyY0QNnJBzrs7+UhPr5bYMmsIrorseYiZcwfmtAclhS/XINcfHxk
	 ooL+snwoxDylEO5AZUyBBRI3Q64M7vwQQ8rIp5Lz84pCNST/Mf8IOMiBpfUZb8aIMOQpq
	 6FNYkoSstnH9/FV3y9i+siJDPdoblSiBLnCGH8cBaesWkRiTUhf1Ws+vNPx2fwr6ihIyC
	 kaGiIE7zeUwpIF4obUNlngxwsmAdIfiP84FTJtrHer7nL/vF7/+tr1iTDotmjRJeeXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=io+MTdf8;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB2B606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 06:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB2B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=io+MTdf8
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa699ce1cso14738200eec.1
        for <linux-input@vger.kernel.org>; Thu, 31 Dec 2026 22:35:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798785306; x=1799390106; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x3/5TVXoxSJFOsGCD0zL8GWJKVkjFzfwA2f4hm6wUqI=;
        b=io+MTdf8zuPYxzY2nFvNZt5oC8CwesSpNWqFjEs2dSCZNKQ6X/1QTmxF/4MiNb2nYz
         DSXOIYQXvRSu0UdUND6FUlUBbSD8UlPUDTbldDb9qZ3QvNFvaRZ9GjHMoOgb02tlXorV
         CgDMVjgGqwW4Hd5hHH2JoxzLJSkr0kR5uof4VHQF7KMDBxulGKrKxB35s95FaBZT9QdR
         OsbxdWQC6PoCpUlOyt+YrxeVfdnJgSao6MP7IhJ1TGY0FMLhaCoFFXr/p5N8jX/lD6AU
         4Wcu7rtlYUkKlZ02pyCDm7DgAHEcKH158i6X8JR+0M214XIpkgg4ktjcwU4oNRTnG7OV
         CSrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798785306; x=1799390106;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x3/5TVXoxSJFOsGCD0zL8GWJKVkjFzfwA2f4hm6wUqI=;
        b=F5gKLnRNEc/Vg7xxkLgp6BfoRPJkQ6T5YT0SecfLRuAQk58ReP5TRFAp/Iy3kl/lc7
         cT7KKq6unSvYq/QlNQ63g8sh53yps9ReNi93dLf4+ZGyY713LrGo1NkZ13xxGAflYQSu
         nqCacS8QqpE3k97uhu4ZjHGHu62XHKDybRfRpZChZrz42cuybTQf+dHY6Nhctu60GG2n
         fQw6AiwSlzTxMovNNBjKtNGcQBbEElFEyK5VrmTxaGGPKXmkTAOGXI81PfMm3Edh2QNS
         twvrPEjz9AgYQb+JWw7FJhxL+I4fz3ajvxEwEyG/+vx913qPEKbpWXy85D18ouqOv+BH
         QH8Q==
X-Gm-Message-State: AB4q+uG5F9OXBM40CmGIv/CnRDCPLs5m/aQiXMj3cVMkebdDPa8GrBOo
	isHWV4OyNxx8mmz9c5rr8zvtcC2gMi9vo7dxmRV8nHU10Jnm56OM3fFC
X-Gm-Gg: AZFdTZctXVwIk61wO3X0c8H5Is99kSUFMuwMPwfCva1qhlruCMkliVTWf4aBk7EmqZg
	YEC7HNkeg/OzRaX9IQ4YptL6smzo+jLM8jynsWeLQG5M75SzK0urUc4RY1/la3sQecI1TQ68aun
	qLAqDfjN75HkFcZZpfcCmVfPVINN8Y3iW1cBQfjO+wQFuAeH+UsZ+gAWSw54xpSrEz/AmtWO/pY
	UzYEcu6YVkjMH8hH9LAZ3Oo1NOX1WfWZoqau8XDj3FNHVWve6FS/UAuVkJg+2AgWO7rqssu5wMA
	/OeCg35typwv137DfGyEQsnJU/t+dSk7C8kyA8X4dgqVs44xGRGLZgJhyPMQmmDiB4vQ5y7jJdp
	Gl9vgAdHBbhlJ4Py+cJClZzGtXS8fXrJH5DCOkUNyluyXpXc4FB9d7AfyurKa4ARI+/oJIYjVEP
	58iDQFJ7cu182KsJpTkh7kX8yVfQ1eA11Vpaxi80I7aT8jBVNS3BWP7icaJsWlSP6EK54msoHEa
	VfI5eUcniRcbDgbxr7O8cIZdVveyEuWl9fMSPK+rv1ZoiQIyL3s98hor9xIs3SWGH7UWuX1B92r
	ybkHezpWyD5oUNKBwnn7zFFprZAzvOv7YkqQ3K/OxnIweYRKiRFEvKU8OQY9mCKR4QoZUmk2xJu
	kPf9QL961Xd8i71nyvQ==
X-Received: by 2002:a05:7300:818d:b0:369:5583:bf4c with SMTP id 5a478bee46e88-38b278fca2fmr53848400eec.28.1798785306135;
        Thu, 31 Dec 2026 22:35:06 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:1b41:9285:a955:108a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm83259766eec.25.2026.12.31.22.35.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 22:35:05 -0800 (PST)
Date: Thu, 31 Dec 2026 22:35:02 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Anthony Picos <anthony15picos@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: xpad - add support for LeadJoy controllers
Message-ID: <azdJE203tSpqyGf1@google.com>
References: <20261231222811.180522-1-anthony15picos@gmail.com>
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
In-Reply-To: <20261231222811.180522-1-anthony15picos@gmail.com>

On Thu, Dec 31, 2026 at 05:28:11PM -0500, Anthony Picos wrote:
> Add the USB ID 4131:3519 used by LeadJoy controllers. The device
> exposes a standard Xbox 360 interface (ff/5d/01) but is not bound
> by xpad because the vendor ID is missing from the table.
> 
> Tested on a LeadJoy Saber Plus by binding the ID to xpad through new_id.
> 
> Claude (claude-opus-5-6) was used to diagnose the problem and to
> help write this patch and changelog.
> 
> Signed-off-by: Anthony Picos <anthony15picos@gmail.com>

Applied, thank you.

-- 
Dmitry
