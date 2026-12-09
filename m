Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859009;
	b=t4m6Yb/SbbUlXJzIlM00GaMk0gePuuZInFUsj24TlHyG2C3Msiv27k/xTG8csyb8HiIl
	 6FU2prw6Y/JG0AEIuo7CCaWbZV6+Kj5wG4Blw663gnsmMiBN8oY7mjE1F/KVZ/ZlYvqK4
	 iV1/wi3wHnP4SkBamAjV2Qc3kFhY1W99x+ME54JTgZ73qkWpjAjFCCcVN0UEOSszvLt9N
	 spW0LiHu42l84vW5Vnwd4VNHgEBr6qmcPhlksTSGk+5Oedz7z4fsq6KdH0PXNig5p5yUX
	 lqW82AxnZDlN0Umq91B4vTwXeRJ9EayDYWZKsy8guLYcaIk9aF34Pz5eSZ/21wC/K3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8M/N3YVRP5BG6qjd8OiwYgAS8BdhYM7yDMPdP27F8RE=;
	b=y9gYzBwF7yfOLAXECsU7CTAji7yq7P4hzF7oi1ptN4o7Mv5t6hGt22n+NE/oLyAkWEKR
	 IUHOpwCpLkQLOZ00luUHv/QJJxK5O28n693M8fqsjgMvFfZrjyptghj/+DSuSyFPbicQ1
	 qt0k94wzXzUScU1sreIN6TdP0OVjhWFfurdsC++++RVnt1rcr57I7jUSp/PX01HTDtzHj
	 00blvKAWC7E4vLfhh2Nmo04uvnY4jJgA2b6eaMZ8LSntRthAoObsViYbMJNh860Gzn7V+
	 BPNYB9tIaLU7i0Z4gusCoO9qnoUoEmZfMGjNNwDGeYhoDkCVhdF/sOJstw2HgTZiR7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LAjD7mH3;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70181606A327
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 23:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70181606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LAjD7mH3
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38190551625so2338460eec.1
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 15:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796859007; x=1797463807; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8M/N3YVRP5BG6qjd8OiwYgAS8BdhYM7yDMPdP27F8RE=;
        b=LAjD7mH3zvEtwW6MFNABZhaanKvHdDzLzrVkwc5M1j+WLPGecB024CXbbdfRi2BBVR
         UCjxaliHK9cbEnMZheLnikrphYCT7iRAcE9vM4PpxzHyif1CirE7fsH4prjtNeQWsvNj
         VmJkVe+FYTPKkt3BONiO/Zt45f/0jJcvdpTLWpddw0k7cn7SS4v3UJ0Ugglq47+C4Rtl
         1EeC0Bp9AKGa8ada6p7t9eUb6EC+H390b/gVOunY0Iju7R7Y5u4KgFWq7A58wQFIp/Bm
         QOH12EnMyebjK7/scM9VNjeMcy2Cn/stm0VQqrOvrD2Hf82FA/a5Rpc16rEhj75bqg3O
         5bPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796859007; x=1797463807;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8M/N3YVRP5BG6qjd8OiwYgAS8BdhYM7yDMPdP27F8RE=;
        b=eNTXe0loQdzTLMIRnzw2e/Els5u66j/PEOH0zezuznBKC8m3NuBWZeKIAR2V0pYqSg
         OEMkpOydSPdqu+eg6Q8+bC3UyO4X/cAbRjtC9f67ts5TqMKGss1ENZ9M9ooqSeqpEbVe
         Sc4b7hRgjVMSfufXVaBrRf+xQPB6zI+hQQDjU42cddAAhgvSTME6xQifQ1TYiCjEg+eT
         t2V8cbEI824dd2QaAjlJHKfvvGbmWzKMQFR6OwjDLAGsgvLYHhyf3A0wMv38iAqMHjO8
         w9jluVLoUh1Prf9NylIy5bw05lgU5AnL2WbV6Au58RSvlyYJT7e7xQf5TT40CyBQzMJQ
         a3cA==
X-Gm-Message-State: AB4q+uHNmGNqRX1TL4ogvQJdwzRJgMzJdG+/AQxACE72P8TzQGAL3W3r
	UZ6NHC5rmP9NqvuIf+4unnaofK/BGrjkNhbf39zTnN9QUf344lQYoKkrbpCV/0iWp3hKSxJCBHy
	XkEkwqGw=
X-Gm-Gg: AZFdTZdb/agvQtZEMG4QWbX7158EugQA3TU7W+9z+A3Ro5SY5KOgOTTD5vANFdNlLJD
	UEzpRxYQNYAZMmO9ZYVwpbIgcaaBxOjUGJg5EeTZ/G3iPug2QtrOB55AJwCYLOD3MKccigdRBwL
	+8JpagMzBKtQGvLmL2yivkG5km6Ypp1OoTpjmBdeMZkdikRzoibaQjqCAeqaFHnrZ0QuxvbDBgn
	VNPpvn8sOjv8ckLj4zT53czVeGMDmg/wJgZ3Ff9wqUpw5BYHLi9+mH7A3GzXJx2YZa8ksjjmEO6
	mrvec9SXAxfonYhR2CpMPobOuRzbaxjb/pC0+BhpNJ/TQNDFWJRCZdiKEWfjd4d3Jpc3dFEaVDP
	z99wYyQiOxRXq8oO1iLMiLr80rmx49OtSeykVmroCPzy3ZbgobCj7PAHLb5P5WSRIrWe69qipcs
	ItQf6F8L3rH8Ly08RSi9RTup7Qve5VMgvhIyj3JmPbUMqIbCcSbTd6dTax2hLsFvV4YAAmYbnla
	jBw2MGj5rUnf171lP6sZWkwU4kJcx25zoIvu1L0tG5V+W+PGU5M3SJ5HlQDzSo3e9a3CC5/x3F/
	kH6n14fZigRCgffqFjgAcFMQGyDSSSHPZlnKWNT7jA2GqVXu6Fh6+g0dwZGNEticvN3PmtszNmn
	lH1g9shO9HY+eLxuKm3GtuHk+6Fs7zwtplpVgarIWlEGwOUs=
X-Received: by 2002:a05:7300:f894:b0:387:235e:da0a with SMTP id 5a478bee46e88-389bc5b43aamr3867836eec.22.1796859007229;
        Wed, 09 Dec 2026 15:30:07 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm11853764eec.16.2026.12.09.15.30.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:30:06 -0800 (PST)
Message-ID: <a6f84901-3688-4181-9322-dc610a1fb0ee@kernel.dk>
Date: Wed, 9 Dec 2026 16:30:06 -0700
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
Subject: Re: [PATCH v2 2/2] Input: uinput - convert read and write to iter
 based ops
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
References: <20261209-nowait-input-v2-0-a255fbfe60e1@kernel.dk>
 <20261209-nowait-input-v2-2-a255fbfe60e1@kernel.dk>
 <sashiko-outbox-259402@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-259402@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 11:57 AM, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Does returning -EAGAIN from uinput_read() on udev->mutex contention lose
> wakeups for io_uring IORING_OP_READ_MULTISHOT?

I think moving off trylock was a mistake, I'll make it work instead. For
the next one, I'll get the waitqueue woken when the mutex is dropped
with events left to read. That will ensure that a read that got -EAGAIN
because of the mutex is retried.

> [Severity: Medium]
> Will returning -EAGAIN from uinput_lock() on mutex contention trigger a
> 128-retry poll spin in io_uring?

It'll retry, yes, and then go to io-wq if the mutex stays contended.
That's what should happen for a file that is ready but can't be read
or written without waiting, and it takes someone else using the same
uinput file at the same time to get there.

> [Severity: Medium]
> Can input_event_from_iter(), input_event_to_iter(), and input_event_size()
> use the wrong struct layout for 32-bit compat io_uring callers?

Yep, re-re-hash at this point, see reply to patch 1. Not related to this
series.

-- 
Jens Axboe
