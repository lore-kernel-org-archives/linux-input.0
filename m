Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747310;
	b=DZkdr6fIw7hM1QXkYNNbLRFIQrsyZYXwdRitkMtu6LLb3Ha7vGSH3ZduNfrBObweJ+F2
	 heWHiAq6kJn0fw1ZmJeEjhvCOEfENMOet6t/DaX6NTaDd4GxLtfm5dTC0C+e8etd3KNJj
	 8FqO4bg1HpgL/eRIOneKmMFtnpH3Z/iGdtwhARvp6Rg3hTiu+y5K2UltyzzB+nAYtajVu
	 5bRAQHz7GFkEan8kJSDaVXJ3YsBRHMWc+yP05EpotkqixkXebOlTfHChcdbzufmRPMj0N
	 KSm4an8czKE8d52bfSxiXMnZOq7qd9FweYBQZSr1Q93+OYiH14qV4VhHPm2IbotVIJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kXUzsxw/MwoRjqMlKhFTbcAQB1da1BMPbxEabcCRMzU=;
	b=YZFZrDGvNgpFwBGiUUSyMwVrKY8oxe8WMY0jrJZx4NXrPgNI0mOq6lyg9EpJpP/9EYGv
	 MDi8GcW44Q/Kf4PBF5zlNudWAtm1UgWmdtcFfH+VAgpnlyloxxkUp48ld6fSIXrtoG6k0
	 +OLCox6OiWk7+XUnyPdjuDGMdHY7PyXnm8qFaH5FKK2Sfctckfd4vC6amYVd+C9xCl/Hm
	 ZN+FXfQH8BjU1HwNLeF3WEqJmsSqve8T+chskJXoy3bTvyj70FB/HEj4LUNyW89Me22w1
	 jMCrSDoYZhSUU2XwZy0litJrq9PDfVc7tDQ4jUvStn9MFmxg9nzlfHGFCUH9RjeCBog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ApaM9Cu0;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 422DE606A335
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 16:28:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 422DE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ApaM9Cu0
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387609bc451so963576eec.1
        for <linux-input@vger.kernel.org>; Tue, 08 Dec 2026 08:28:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796747308; x=1797352108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kXUzsxw/MwoRjqMlKhFTbcAQB1da1BMPbxEabcCRMzU=;
        b=ApaM9Cu0IQ7VrvHDo+DQyu/yljOW4rx2NM4Vo/LEyX2Jhmk8w/ilJg98ZLXqlW2btS
         g9GILTAuKRVs08//7xxeLimZGScvbvcHEZiuSI1fH8Te6UUn2MWh2fvm3jTl+wvMwOBu
         bGBApBRvtdfqwv+4/WMTKjtK1vqhi02kxWzC4e4CNObH/2rRK8WoajxSRshZ/PDSFqh3
         XAmRU8kPS4w5bECEbfXSUnmTH5BUAO8DD8RNnZWvWLVUl/ICu/DBCYuNmh+/Sow7PKfI
         xywxUagbS85s97kw6ECk7igAOcd8pwupFsL/3g6Rinb7CGRnZX707okkmQN4/oXTM43d
         J7VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747308; x=1797352108;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kXUzsxw/MwoRjqMlKhFTbcAQB1da1BMPbxEabcCRMzU=;
        b=mzcB3Cox3yO0GFqpTVzJzTFdl196fG+27tmr0gK4ZxYNooR3a2bjCv3E1i7FdRy5fg
         sRO4lgFWnTnOxarDKPGdgwjXrRfWKblYxpV59rgNlGzHIKOUMoeIUVWynvCaMO+B6pd1
         U9T6iN3inm1GQcHlBjPB4+AkHSF/y72alStv6nO35ZoR1OKArzCkvaDhSzFHqWBPTusn
         OZstS7IFB5qCGEAIjJbkK08YfHhm+I6CDIByp8UWOWKLL7EP0dnBHPIxX/DYSDq3GdaK
         t94sCo3hFE+zDzApo6AVEbiJbw6N7UbnvbNvvhzO64Bp0jC+SoAB8faU9EmzFBdUthNr
         gJog==
X-Forwarded-Encrypted: i=1; AL+hErG+OrcR31An+D1PlzugUWmRSDc8nmcp1r2ljPnQamI2iGEVOE40DI/VINvqfbK2kSoZPIYVKWkVV38O6g==@vger.kernel.org
X-Gm-Message-State: AB4q+uH8sMFJeqIqsoVbX6M81ebAjLmINIwUYFR/G6XvmVtTueonx0yd
	WDAaOSt0Fp9BZr/8yWDZyfxTutH+MTL7CNU4wcS8xm/3hxo1/JjXz8ffTB4ZKXDkeOg=
X-Gm-Gg: AZFdTZeZjD/iIwGs6Qv/Kgpikp7deKaW9ydGP3YpQQGUR9kS6mUNt/Qvidmmp/eWaeq
	7ygrE2+KgVcnkwfc1HUIa0jA+lDKqTKxltYIjKpgbC39KMqBehNY5q6qNHMBXbUdAKiCvE+UxJ+
	rP/oYRmI+IX3er4kPQztfRg/HKtn83gYLrz9hda31Uumn5w+qQpydFxfE/WI6Hob04oP2DyZyl4
	UlNsP3xYu4qlBx3JJYXiOg1F/0rGJ365+tykqTtQxEtZXEdlLTLV+qriCLJXl6wNyrQVMGKezl4
	Iz9GNp8p7WuuaqSr2G7/wxvLGmWFd0eiI8dYzrK/l7/bAPksZy8n3ae5C4nY4uwqpxQh00zhozy
	uMeYI+Y08zjqnRxbWzXGfYK2YI81dP53YdjKnsQtQfipplMs8Jbe9Rh0YU+WyFnUWV40QSv+bnL
	a304KJ3h9l+4uqMmVrDLEDISCXDq64XBSrC9l3PaZrBs6hUg8BUgHBXpnkh5Bc9w9Sv8VFSZlWQ
	LUfzd9l2LRtWAVo4XghPsLCt73ZGQDI+ktihH+8/eN+6FsX4P6jodZTyv/yHCVpRV03a+0ibEqe
	d5SrxacYK1QzinyyqGTCeNeUPYDmnm/+xRQo1UaJODrv4x/cSmBnLnAh6x1B8YHpVMPCAT+tvP6
	xsxoirT3UGyul6QXFLogPfkmdVTKCSGZnSdPyzgPqhViHtD7a8maJicsJsYHea2ISTrUM
X-Received: by 2002:a05:693c:8955:10b0:384:a3c5:35b8 with SMTP id 5a478bee46e88-389abec5aa1mr2755425eec.8.1796747308092;
        Tue, 08 Dec 2026 08:28:28 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm88230239eec.18.2026.12.08.08.28.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:28:27 -0800 (PST)
Message-ID: <9a5a209c-b52b-4e3f-bb35-92aa62ecaf7b@kernel.dk>
Date: Tue, 8 Dec 2026 09:28:27 -0700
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
Subject: Re: [PATCH 1/2] Input: evdev - convert read and write to iter based
 ops
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, linux-input@vger.kernel.org
References: <20261207-nowait-input-v1-0-1d624ff07b04@kernel.dk>
 <20261207-nowait-input-v1-1-1d624ff07b04@kernel.dk>
 <sashiko-outbox-255223@kernel.org>
 <9fc769f4-fbaa-4400-8c80-47f92dcd7d64@kernel.dk>
 <489adbe40aec601c50072a927bb419d3@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <489adbe40aec601c50072a927bb419d3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 9:23 PM, Dmitry Torokhov wrote:
> Hi Jens,
> 
> On Mon, Dec 07, 2026 at 03:23:15PM -0700, Jens Axboe wrote:
>> On 12/7/26 2:58 PM, sashiko-bot@kernel.org wrote:
>>> [Severity: High]
>>> Will in_compat_syscall() select the wrong event layout when io_uring runs
>>> evdev_read() or evdev_write() asynchronously?
>>
>> That looks correct, but it's not new with my change. A 32-bit
>> task doing io_uring reads or writes on a blocking evdev fd has those
>> issued from io-wq today, and in_compat_syscall() is never true there
>> either. So that case already gets the native event layout. Separate
>> issue. Doesn't mean it should not get fixed, but it's not related to
>> this change.
> 
> Before and outside of io_uring, all evdev (and uinput) reads and writes
> ran synchronously in the context of a userspace syscall, where
> in_compat_syscall() was reliable. It was io_uring that started executing
> ->read() and ->write() asynchronously outside syscall context without
> preserving compat mode.
> 
> If evdev is going to be driven from io_uring, whoever added that support
> needs to fix compat mode first instead of piling more on top of a broken
> path. Note that we can not just record in_compat_syscall() at open()
> time, because a 64-bit broker such as logind may open /dev/input/event*
> and pass the fd to a 32-bit process.

Yes, things with ABIs that didn't factor in 32-bit vs 64-bit differences
(like evdev) that need compat are indeed broken. But we need the iocb
conversion done first before we can fix that, as the cleanest approach
is to carry it in an IOCB_ flag, similar to what networking does for MSG
compat. Hence this is not "piling more on top of a broken path", it's a
step towards also fixing that.

-- 
Jens Axboe
