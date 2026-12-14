Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290415;
	b=JNXMtPFulPPfi2l6W+ShmFV7D+ympovQTJZfSuBE0mvzFyU3T8NgmV+67yd9IB8ux9hL
	 imMdHcELaImnmHER0OQ70wnypt6uIwiQGh4HaQTYHV5LnA8IeBnxIBJQTqrl3ItdSpyn2
	 ZzVD6uQdobo+JDl4gm0tSS3uJ48yBcQi6rLgvcE5OMEdNytucagZohgZ4GIYxPnaodM6q
	 sCwr44SqMA1p9aw3C405vtNfm97QQTPmbOfyUkz+kMzab2DIORFclJ77p03vbEOzEpxur
	 9PsAa0dTcXUfnex5X5CH19z4+Y+DaPEF9VezvdXYGZW9QVlN9qvzhtyPCuN2n0QjrZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qhFERGbrtBDmmbU0nh+jNB0ZcyHOS1/KjOzbzrjFgB4=;
	b=zJ2AuTJ9NVXs1m2oyWf7JUJbFrhWZlJCCw/cg7rh3Gt9V0ZOS0xaP0mIKsSp+qlZRYZo
	 E9th6KHbXDksmmfvFMFf8uvx3u2g1muU2W3vMzJ0zR1EAYrwvZrqE5KCKzU2L16pYqWEw
	 /gSsUXxOatJLJhtDP7IxiXopqaSX12L6o2Qu+6Qpl22JaYABwITYaww/dMJGRk0BmgKXj
	 yHwk1gWnwLTcy3YzM3Y5FoXD1f3SuyF0rpAY5uiAmmqdJvyYZRY4ZdAo1+zfT0Zcm3k9D
	 adqo+O5xSXXOQnT9VXIf4W/mTqGngwhOZX3RXWedRrLa/U8wAO2R5/zPxuNXdj1EyNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UQjjp2r7;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9AC606A31D
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 23:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F9AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UQjjp2r7
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso25766a91.0
        for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 15:20:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797290414; x=1797895214; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qhFERGbrtBDmmbU0nh+jNB0ZcyHOS1/KjOzbzrjFgB4=;
        b=UQjjp2r7OXXSG2OQC0/MvLSNnLbLTIaG6vnFEg60yZyxfvEKg8Dr4GYFz0qT8PyhM0
         4cMd69Df/b5hKDQxX5YVgK7CX/3Ub24Ake2TsxK6tz9nr8U52fyarrdRcDe4zRNJxDK2
         tLgXFBsonyRHD5Mxe5PBF77918axkN/FTSmJC+R8bSnbf1PCP09rLk0K8YfCJ0ECboR7
         vd45k/laePZjqQZXDWh0DgQxjViJkuBffNNosPeBdxEEjW++OOXJMTa91fbYB+HuNPne
         qhdgEF92c+lxkgQssE+y4UH+4Z1FT4WzbG4U0px418E2OC9HUqvia/JAq387grwyMOtc
         N87w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797290414; x=1797895214;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qhFERGbrtBDmmbU0nh+jNB0ZcyHOS1/KjOzbzrjFgB4=;
        b=ediiyw4S0oAeZuZcQhFInGUkdHiwOO2yw6ZYhBkrCblKV+t67rC2XZdEDkR1mW/M5j
         ayS4RL7E6QeIpMmpxFRBTCVKLjmdPIkffELcqQqkwdiqPJ8tKS6Fw0WtirlWrvG29DrL
         5r3FPRY7bGyPU5cq7Yh6eTuxZtad0ET8k01wZiwZnxarcFV291jGRdFV/vX+O2dkfiKO
         2gUkwYXqUS95ez1L8Cl6ephbjyl9QxSynRvGGySEo5xYvE9VaJQ0sEmPUZ++RWUFg3O3
         LuDhca8EoAiFlvtsTknbe2OtqYhfvGun2Bp5C/nWnT6fOYUUpbB5jYqxFSvhe6Y8lw3l
         n6Ig==
X-Forwarded-Encrypted: i=1; AL+hErHDsKlO9cznFoVPVDnmZpRwtZjLUqPAFnAAbtI2XhFmWgMgvDFJPzSvPuTIv/zJpg197JJ49lT6EVgA2A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEHdUeDiDjK8W4h6yC7jR984KJAanL4cPoILls14Asvf/i3Iv1B
	C0kaG07XooE1ErreHqK8myezGn5vdb7kNFm3/4nUbLVr9T+eaVdnAlZXTHX9RDU32Xw=
X-Gm-Gg: AZFdTZfXDYX3gv8nko0OFhkELY6iA+pOurOUWrqBDIV39hU6AcdQinJIceOM6OOg9Xb
	1dZzPmOBU2ZM9DSAgeX0NWH6MCEYWJn1l7SJ17oQw8rCo8xW6T76T9rOB5d20Kkm8Os580r+md/
	lu4OOvP/taUheHwa0wqcCvYwJVAsw44XWHbpycnXPbzhILR/6qUVe9e2X0r2h8JYm6JdUlAxaqq
	r1IxookugA9qyKvRU/fH0OYSW2lszsFwlR3hzb5TxLCWCBXBng3bEsIeRkRXEEwqlaeLjtCXazk
	TSAiWgh20tK6EmayS/V+2Cclwf+L9SAyN7qdZTNV7P4/vMpR6dHDFslMRvftmWQNMSSXsFEs5de
	oyZzs4ZLZiVMicdfuJ69Xmni7Lh3Vi3TPWpaIvSsM41dWrsuk/yAp46tWHmyEjRnJSe9H2kohtw
	2wd1dVVTumO7mDo0xaTJzu0qCxh5mXtesH4oawRNl6QrCS0z3y+7hLxoH3/TEK61/tg/g+45jEz
	+raMjrRR+vLIscbO4T+L5Hxg+gwLgbGPRUej4z95epF9xAQb0VHERZ7BgRgtGClTqkTM7TtGuv4
	I0dZtT9WhZKLAmlYw/pc1fhU6GgxZw4tHAxO/GTgK03rf84F4UM9QCtS3Xy3mYWx6gr5583rAue
	c/uUWteDvk//w6vXyh+5gYWWJA04FxbtynqMUCc7WuvaMD7MY
X-Received: by 2002:a17:90b:1fc8:b0:3b3:b632:7f2b with SMTP id 98e67ed59e1d1-3b931c38be3mr383645a91.51.1797290413624;
        Mon, 14 Dec 2026 15:20:13 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92d29ccb7sm1426174a91.17.2026.12.14.15.20.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:20:12 -0800 (PST)
Message-ID: <a3ab8ee7-8b9a-4145-9acc-9baa804f3990@kernel.dk>
Date: Mon, 14 Dec 2026 16:20:12 -0700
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
Subject: Re: [PATCH RFC] HID: hidraw: don't block on later segments in readv()
To: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>, linux-kernel@vger.kernel.org,
 linux-input@vger.kernel.org
References: <1n6n4093-15rn-r4ns-1pn3-653s56o33n45@xreary.bet>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <1n6n4093-15rn-r4ns-1pn3-653s56o33n45@xreary.bet>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 3:40 PM, Jiri Kosina wrote:
> Since cdda2ee22fa5 ("HID: hidraw: convert read to read_iter"),
> hidraw_read() loops over the iovec segments and calls hidraw_read_report()
> for each.
>
> After a segment has been filled, the next call could potentially sleep
> waiting for another report, so a blocking readv() with several segments
> does not return the data it has already consumed until either more input
> arrives, the device is removed or a signal is delivered, which breaks
> userspace expectation.

I don't think that's new. Before the conversion hidraw only had
->read(), so readv() went through do_loop_readv_writev(), which calls
->read() once per segment and only stops early on a short read. Each of
those calls is a blocking read that waits for a report, so a readv()
with several segments waited for one report per segment then too. The
loop in hidraw_read() was added to keep that, it does the same thing
do_loop_readv_writev() did.

Hence I think this is a change to how readv() on hidraw has always
behaved, and not really a fix. Whether you want that change is of course
up to you, just listing what I think it does!

-- 
Jens Axboe
