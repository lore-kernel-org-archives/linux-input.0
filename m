Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938809;
	b=Nh+UMTWWU6yO3UJQ7GA7rnpf6O8qq9RSwJaZmJ+IjUCuP+JBLuEpYVsrntfc5PPsAysp
	 TA/ahz5rRN33idDuFpE6ag3cSw6CBRKNrAknybS6Xuq/R+HehyI5NzNZd3Lw8jJnRYrtJ
	 wmOUeoGrT4MWia1oS0Ze1RrpqSUjgX0NRmjhs5EbZ2d9Is49tDjyP1ElNJWVger985jK4
	 XU7WiLnDV5nQ0Kr1UEznynhTzGXU5ftlDx0Byy8lcjZ0O/XVszC4T2wQeXfoq7pJTgD5Y
	 D17rosHmQGkwXQEM8YnlRHVHCg1Y+N1RW2jDQZwNuRLnWJ6TGGEdp+PoOudWfG5MTOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=wlHa3GZnGGIq5UACdVORy6klVLoL3rRXBHkXThyMOAI=;
	b=DUSRDiRyrury2tj1nBqCjU1WBflmc+mRkDfE01UuUsRb0sTDmpmb3gk4bclPMv1U8dWg
	 xET/HF1SHkR0PYmpmzLbYqBFYbJi7QosmzWx4eF1ENy6nMO1twBKhZLyMxfOsRWPYPu01
	 GmJtWrLs81qPK31/YA5zzvlkUNLKeZBX+76lFAa1PUoPK7MINlc5jrz9isakdDrFBqPe8
	 TK20Qz/AS8Dih5L+w1ProqCgHuZtKpS2MNzV1wZd/AcmKsRYQtAZrfnia2uRFHbCr7bpl
	 KMDLdDhgBpWGFmlzg7r5FuZ6FTPs2ztbCKula9B3qYSy09uwudggY2XlF6jSp6VPm9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MLc9d297;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52C3606A31D
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 21:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B52C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MLc9d297
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38431138772so26489eec.1
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 13:40:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796938808; x=1797543608; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wlHa3GZnGGIq5UACdVORy6klVLoL3rRXBHkXThyMOAI=;
        b=MLc9d2974kfADpy1uPvqSq17MK5AgL6XyXWlUBO/iW5xwyyT/PSUaBFeZFoTQmzZWN
         +OBMhA2m+mNq0LRNBnsYJOrJ/xMYDXkFnlnLmT6nkPctdAMrT+IbYNOIQybtkPI8rh42
         S6ggx+KHlz5j8/YRGKei1Hedj7r/d8WP023MPEwqboTxAT5XpLbb+ds6gu+IYEzBJghn
         FzNuBluqHH2fV7/mWx5a6uNmbsE9w30DSZAQLDzczvPRzbsIC8/mhIO359UaTQy7g3MN
         lrMPUyx4tX76S1ETTJ50Mpo7LQ37CAuvZUo0Xw+vXsEp9kqfXkHi+MmnwEFKBX7iHY3S
         SmCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938808; x=1797543608;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wlHa3GZnGGIq5UACdVORy6klVLoL3rRXBHkXThyMOAI=;
        b=zU+VR8uDu2UM9l+kWxCa2g4u8dP46FB5cwCWjqsavTZXEoZHlrjpKyhjirRpRMbyoA
         9pCYSiQFKv3eWzBCDglq9rig2brZ+xi4W3ZqkcbE4+eAD9fGyEaKR8F5Je6Dz5HkSRPy
         xCgl65edRIVP8rj52EogvFG65dtEaGVbzNJGzauKgHY6UU29ux+KHwfUbcvTwtD9q4Dj
         hcblAxFSq6CKjtxAu0iNXpH70gG1NVOPNGX8PaSwZGjY20IkefgTbsFlPnvlvs+oSLVT
         r9ulH/I5D+5BL/vkh+r1HkrN/CZ36pbeJB8FtVZicEj41nHQa3y3hufkWRXddFrglKnf
         WJMg==
X-Gm-Message-State: AB4q+uGKArB0GreWRcP8lzzhdXK7jR6e4r5b3Sf7+FUWDTOUC4mMPGvP
	oZYPtHFzRF9BDQbmihOvLSKSof8kokKWD2ueCxzLdqXJBDMAhZV6NzXmBFQDDVSp7WG06dpDntA
	rmhZHHOM=
X-Gm-Gg: AZFdTZdHBzF/FrzNX0hTWZQGFVAcoMZsC9M+W47YIlQICHv5kWT9grLqDVtrseKZ4Eg
	clF0LOjy9lXfRhwzZLEqGPJ6jkZkxrcrFRzBrRhq7c10iyrLwMJNUNfOPDwJzLVB9v5zgQftunC
	Q4HsNmIYa1+E0QbnR/IF+/ThWxpgDzY2JpJ1yg/1KE/wwys8zxd+ftTDWHWgt67rD7B5265flZ2
	jqv7YAZdO23Sb19YbPcL5QOk1sX/iDMCK3ugCUuibaOBWm+s5A6WvQGA5GgvGdecJKmOlU1u/54
	i+gWBsOBj0aPktfrrtU/mBBdjbRL7ZxlFAVAO7d0oRHgvAfIa/y1KfSybwHWmwHa4+qjyjcjgHv
	3MZWioboH+ffWDovNyHMtUQzMSrTCBM8lxupzdzxBtPR+6ivGkt0B68Ipwk8w4O5ttZLjUYOJcQ
	KQAzeJGSA/M63XuPJl8x5LpH2eKTUBFQ5Lv3VN8HkIAlKrLHFy/+vwGsYF5AktUsFRGMWt3beSJ
	Q4dNbacte7ru3mKrsMmJRmcMnQ9AqQK/sSKDWpBRMBhRfSxABUKtkz5zjDFM8qGFMC27x3O1Cjl
	EKnGkcqlPTs4E7zu9NTDAWvEXbicCfcTUL7xS6XAVTsu8drW/lnwKW/jcEaE7EtWTdQy7MW8QUH
	M17gOcUE8/Aov4/gmFQt70tZizQyiQczncXGVKdq71fO/MSF8+EHZgWUsiyXxgEQMTdso0Q==
X-Received: by 2002:a05:7300:6417:b0:387:43db:4d9 with SMTP id 5a478bee46e88-389e3623321mr419748eec.16.1796938807602;
        Thu, 10 Dec 2026 13:40:07 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46ae440sm373512eec.20.2026.12.10.13.40.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 13:40:07 -0800 (PST)
Message-ID: <5e08a137-a551-44e0-a2a3-fb4fdb891f18@kernel.dk>
Date: Thu, 10 Dec 2026 14:40:06 -0700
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
Subject: Re: [PATCH v2 3/6] tty: honor IOCB_NOWAIT like O_NONBLOCK on read and
 write
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org,
 dmitry.torokhov@gmail.com
References: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
 <20261209-nowait-tty-v2-3-7a3d24c4a141@kernel.dk>
 <sashiko-outbox-260592@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-260592@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 1:57 AM, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does returning -EAGAIN here cause contended io_uring reads to spin when
> n_tty_poll() does not check atomic_read_lock?

Same as for v1. That's what a nonblocking reader gets now when
another reader holds atomic_read_lock, poll has never known about that
lock. The io_uring side is bounded, it ends up in io-wq after the
retries, which is fine for a tty that has multiple readers going at
the same time. No need to change what poll reports for that.

> [Severity: Medium]
> Does gating want on !time break blocking non-canonical reads with VMIN > 1
> and VTIME > 0 under IOCB_NOWAIT?

I'll change that to return -EAGAIN until VMIN bytes are available,
regardless of the timer. With the timer set poll reports the tty as
readable from the first byte, so an io_uring read retries and then ends
up in io-wq, which does the blocking read with the timer. The selftest
now checks that the read returns all of VMIN for that case.

> [Severity: Medium]
> Is a memory barrier missing between mutex_unlock(&ldata->atomic_read_lock)
> and waitqueue_active(&tty->read_wait)?

Don't think this can be hit at all. I'll spare you the details to avoid
arguing with a but, will switch it to wq_has_sleeper() to shut you up.

> [Severity: Medium]
> Does this post-unlock wakeup miss pending packet-mode status changes and
> hangup events?

...which is what a contended O_NONBLOCK reader gets today, but it's easy
enough to sort. Current version issues the wakeup for a pending packet
mode status or a closed other end as well, and without a key, so that
it's not just for EPOLLIN. hangup issues its own wakeup, and the reads
don't get to n_tty after it.

> [Severity: Medium]
> Can this unconditional wake_up_interruptible_poll() cause spurious wakeups on
> every partial read even without lock contention?

It's not unconditional, it's only done if there's something left to
read, in which case the tty is readable and that is what the waiter
gets told. An edge triggered waiter can see that more than once for
the same input, which is harmless.

> [Severity: Medium]
> Does returning -EAGAIN on ldisc_sem contention need matching read_wait and
> write_wait wakeups in tty_ldisc_unlock()?

I'll change it to wake both wait queues in tty_ldisc_unlock().

-- 
Jens Axboe
