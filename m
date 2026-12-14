Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262923;
	b=W+KvG5VAcr1fE2VNqIvypx/qdrZag77Mk7TyBbxk2gD6w5RKDwQF9ffkdtI8tLXas4eh
	 f2LrKeTMeRn/oxPQPc6ZitB8yLffbQRHByXeatjQibIoTrrsegAT3oGbp5VTQZJUsl6Cq
	 UTTuYRaaZnwrp2z1/bWDPMvjGaERhJRRUakx+ziCf4QakVys9xU1J/OfCnhPQOFLiF0ds
	 yxhhLxi5F/HdCfRxunbEnMUZ+RLYy6cC5xCv4XoNJ3P/O6UnJkUwZZZ/nQO+Kzh/PUlJB
	 Zt4t+/KMHe5iKQ4hQjT0lOmPIgbrk8clqUbsAhSps72PXXksh2mv965qmxYTtuQsIYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uDIJbEeFYf8hDHFejD7yi+OsG6zLQokb/KTl7t6xSlY=;
	b=RvND+MVz+Iymifgm2z53RxzSZU0uEDDM19oupltb5S4WvQeZOkGkzl1mWYar8qBZihoK
	 fxH6HmjfCqrgHgZ+xjhGTwj/rOlEF4VdsXFLajrasK9thelg/+sUPFn4xIEND2XEb/vxq
	 xwhs3ho74nWzRBx4QSz9Ps1foY4i1OZtA+WIRZYb7xIRBcOtDpIXhHUKaKWUQsN5fXsHr
	 /H2HidUjw9pqlS+7JWjeL7NyW6/zLvc4EN54K93cMsSyvDnz/1V4mY7iOpZMCLINtbvEm
	 FynyfvDOaKQhCZyVbQRNewY7tCIpWknrp3TE93p6S1OHdmbTxlKL4mhpw7iKsdNj0tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cRxvOfnm;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E940606A31D
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 15:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E940606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cRxvOfnm
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so7973363eec.0
        for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 07:42:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797262923; x=1797867723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uDIJbEeFYf8hDHFejD7yi+OsG6zLQokb/KTl7t6xSlY=;
        b=cRxvOfnmQ55L7QDHbgtFpT9SvabevD/Tgpt/jCiBeRvjzlS0BUKCc/yaRanR9KsPDN
         RCcg+rK0C7b6PnDhv4cIQT6cIX4f/s/6BUSL6kT3atxdXSCN1Yti8SsJdisHc0dLshvI
         XxwPaG5QQJslYXjGo+tJotBXnMQYyf8p3EWRLY/oc2P50JCF1/wkR2wTuCb7ZL9B0rKX
         LZufvHIK+buaCyQXnLvEwMxEGPmfthbgIVsY1xTs2/2/FwOihsChURtGeYyhxjrZatnm
         NrAmiIov+NFu0P25xMFwERC0PJlx7ZvvZS5LvF0oq12SymA6TXaQt90kdu5vHf83zIat
         WfZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262923; x=1797867723;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uDIJbEeFYf8hDHFejD7yi+OsG6zLQokb/KTl7t6xSlY=;
        b=MzWlCATWhdUnP6VsanM/h/4VaC/hw7IPSTdb92NWFpchTbYLCnKvZAm7SKqytTpr7Z
         76t8FyD/LP5VDJl/Bkmwo6caW3c+LP2baX5X4nyFBvNcnf4MYOzYBcKuB6xpMs68/wF6
         zwEBBeIbvlzvj+OIHHCT3ODyf/PyDg5CAMJ/a/TTLs7WF/YjlEy2fY3VNEe7p1nzVoDP
         3Y+KuVuDPlKxYTzmKPx+gOK4VIy2PyatepCYjFTVULyZ0f+979UTdS3QYiRbSnNahGi8
         DotqgqRi2DDh7OLJp2yMAaHjxATfwELvCRhPtanUkTWnW1TGsnb882KggnWeBtr2Nkdx
         z7gg==
X-Forwarded-Encrypted: i=1; AL+hErE8FjS6hmvvoKYn3lHTZsSeSFOHGcErq60FJahlTepFROz1JupH72BFoP60Z4GhZVk/b2jB4+eMKqMJ3Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGFHcf7JYF9ITK5FBPzFG1X1YI/AMoC+8uUnk2PQJt9ar9sa4qz
	RdSfgRK6ZgtLnaQg0KF/wW3sNLeARJoeO8bNYSigAXfhHEfKjQk81t4Y
X-Gm-Gg: AZFdTZeDNwzk2rFXsDS5aKnkGgTy9+v3JrF+ezt2YFO8fvkhn416NMr6a59JKmgmdUY
	6Hqev4gQnbvOAd8OwIBiHbqrPy6mjPQ4cCetC6nj+JKrS63oUeM7L/agiB/SGvACyVzV/RWJ3sY
	49vVjW5HH5AkyBfSDT/mVcZjp3Fo/64uL6eiLuLAwJefhOf5xvi9AtRtwQBSEtMU8tduKVBEUsp
	NXI98Z/YxVNWyurQOuVZ56E/sDrq0GYOjh4ejk3U9RQ2lwAHz11tmRO3NupYN3/brOQKceZFyES
	OKT17X7Wfsx+f8Nz6MmUWxZoOFhnqKB+f5i2w52h8k+WHoK5B5tbATHIwBvWs5JHzlyv5/sZwbm
	iwa8L1aiz8TRhJrQZmWZtcwq8UkLz6YkUxX/wTpOujRxNeeTagVQp6P3GKaPJf5BZ3AvdRtx/ua
	LKwU/p+SLvMFSJ9xxp9/ERCKqTNZsesBJkuPa/ddXf15r9B+Ra8ekShTWZVhBmCbw77RKQej7o8
	JMtzgQYUq9Vg1yUII/PrcssPLTPAIn01301qDblTZzD5siR2UNVXw3/ukQClaP1BElGkHcYPAbq
	H2vt4s+KfU9vHrvrns3COUVdADWBH4z6Xn4NLzAtlnbahoRrlTbKbV8DPZjMoUcz6ZBgNrH8WUk
	rp3NLXDuc9owORg==
X-Received: by 2002:a05:693c:3116:b0:386:e9bb:d9d3 with SMTP id 5a478bee46e88-389fc9623f8mr9152094eec.28.1797262922579;
        Mon, 14 Dec 2026 07:42:02 -0800 (PST)
Received: from [198.18.0.1] (ec2-18-178-30-16.ap-northeast-1.compute.amazonaws.com. [18.178.30.16])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aaae1sm31381969eec.10.2026.12.14.07.42.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:42:02 -0800 (PST)
Message-ID: <c24d7d46-ded1-4990-8c00-3785133378b9@gmail.com>
Date: Mon, 14 Dec 2026 23:41:58 +0800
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
Subject: Re: [PATCH] Input: xpad - detect protocol for GameSir 3537:1004
To: Christos Komis <ckkomis@gmail.com>
Cc: dmitry.torokhov@gmail.com, doublej472@gmail.com,
 johncarlo.b.austria@gmail.com, linux-input@vger.kernel.org
References: <98bdc327-68a7-4e8f-9ab4-5f838e04a398@gmail.com>
 <20261212195403.150776-1-ckkomis@gmail.com>
Content-Language: en-US
From: Edward <1971701189a@gmail.com>
In-Reply-To: <20261212195403.150776-1-ckkomis@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

BTW, the G7 Pro recently gained XInputHID support through a firmware 
update. I think we could use this protocol to resolve the compatibility 
issues with the G7 Pro dongle while retaining full functionality. If I 
have some spare time, I'm planning to work on a patch to add XInputHID 
support to Linux.
