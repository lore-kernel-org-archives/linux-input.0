Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858099;
	b=fm8FjBzjTbbSgfxse46PVVRb7qGoLxOF6g7M/lPGYa323yEW+eTV6vRW/Kw6ktPQ3/r5
	 OCb9qfsGHotjKaDgghAfv9rXCu4u521rY6n5OJQy6C7TVGgER8HT4xVUbeXiImduC74Rz
	 4PK3OXTOKW8Kxc6IrLmpZUpiJotAyQLkxjgqOEsKfO8++nRCpbfAO3jMC188MkuE9B3Fa
	 WQVYew/bFp802CFxXTFH+ju6FTBb/X6qLV3ujEDF/vJ95GUfiPKFu1zrVJpPpYfTvtSe/
	 ycy/G63kmTNudOhPXclbpTc8Crl80H0W9IQd3tPkasd34CCG5FKiui4jiaEk6I0imqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=B+5iLvAe/NbYrK6VmjZwXrFAlVdAHUhhnslhNYRqP5g=;
	b=yZO6CK/6L781UxOeLIPqVO6jqwS9yLTpmdDTPUxgwECuLo3hfi6kTIwfd/hloZZThudp
	 tDBuIxp83oxpYu6Lj+3+NVzd2mAa1VmA7i4UULuq4NKFToVrikKZL8eS8rtbnVw0ft31p
	 0jE0cuu5krVYxSVp7kayN5D6KaZW11ifez3ndX4v9pd5QdSssABUfRqF0391AR9zA+qdG
	 LPYN+3BEKTUgtH+YiFFsZ7s/pcUY+RtfkFw+jx3Aq5FoqgCT9jlg+63LNyVybgOs2W7m0
	 lLnGS33FpwdAcgxjRkqOQRWDnArM3Dp3WZ9S0enXaa1SWkP7xlsCAXeXJrkBCDzhskg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AfGH34xy;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA57606A323
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 23:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEA57606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AfGH34xy
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b546061d58so2852553c88.1
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 15:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796858098; x=1797462898; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B+5iLvAe/NbYrK6VmjZwXrFAlVdAHUhhnslhNYRqP5g=;
        b=AfGH34xym4vPmTnRV7Pix1eCVUm9eHSooAdBgjOcwUUeDimuOtKrST95wLyCbN4NXr
         53By5/PkibYiLZdIbx94FICCP+q/2mj/7mIReCDuLlJCZ1Yy2nrdSbM7NFPS+qGMCIzI
         dNeQihi/R45vcZdgT+S9yTV5qtMToUObtOO0Jl9gqo9r/g2fu99b5624EmshPQ4U1u0n
         xp7100SV52IO0lkrOUl5NKoQUIvj96YB2vPqXuyU5J9hXd3BI+8l7+PnupBwEl9kKe5y
         AZFCaRvBRM/6a+sevpcynmTjalY8J/XpcYj0ZANHHmyhMy5bjhe8+pihOBewQlIQy5EF
         lBmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858098; x=1797462898;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B+5iLvAe/NbYrK6VmjZwXrFAlVdAHUhhnslhNYRqP5g=;
        b=bF+7GQjniL8Mlb025sGInblK2//SNaWK+GlqRpcuxm2AVUx5HZ7y2xS/BRjSRy7wWY
         UVSfbEXndrgW4ioHKlkCzs6rrwTlC+60WQjAN/r5K8+0BMbCu8pOqoqXi72xpOdPAVF+
         OWQbfX6wNd4vLpzijU5mhsuNgypWDvX8C2kqMcO4bbGRPeeDR3vjkxjck5fWuaNw2hl2
         SKIuzJfuQuFZd8vSarOlVfzhjMCYWC1c3iwrETYrDjUOdwj61u3zbHhCa3okemd79RFy
         tdRHz7n8BJjn7hqyo+AldqcxHUwm5+TjIW9p34cWptzwwpGPj1i0L0PznSVd2BT7FrHC
         OMaw==
X-Gm-Message-State: APuU4Z/KU7VNn494Ga92stvXeqgwvf4rWSjfCrvGOnf+eleXTuurZTaT
	VNvAPBFfvJopT0H7fqccYNoraPiv6tuOlrDc/LkdbcC3DzU9AJmG67SCHEi4Qf2DgVo=
X-Gm-Gg: AZFdTZdkhiUXB7s3EqoEGudGEKDjdnr9EwAkp5h2Axw1wj3jdUck3ffjO19pgHRpErQ
	3D3ncDOeSJ9fuOgaDDFPiJ9qGleg/jdhV6bERcyE6fA6H0eFvRgYPsqQX2hN+xfw4HRkQi99lMo
	Z08u291wZ9iVvyvaDapWRGq6IR4ibFZQLALb9nFLRzwl0zs5dHXtBKkanWYXMhB0AQQ5xj8MzsG
	3frpEuXiygSHdcssqFmx+oaUZ5ROPBDo7R/WpNd1nm8Hn4h4Vbc4h/PjWR4Q+C3l+QC90Tha5qi
	h3NFG+7I0EGdDPAhTnYC5Fg7q6moaoJ76ufWfzzqV3Jdi32f/os6jbSsTEr3f7xOGLhUko/IHWH
	j18yB5Tmc5I/k7oLNwDIBZaiyQgVjEDPlQlg0IY6JaSUT0+2eA6jHkvkENazIRg0iUMa3G7C0ZU
	BAINu7aYfgkgfj+DZUkt3K7CBbKcdjmnWBd1KHcMiGT/DZdCnaLcpKoJDLKW4BcxwJ3NeEHO0Ex
	nIipxpCq0MyXMyxwRk+xyqF8U52UIpzO94SRE73F2HPLIOGz2tM7rrDx2SpauHgFasSrkpbaf+w
	yck3ysKJc8LCMs4/UPVlBhgrssoz9wDO7CrO1xelfwA/RvW8HDFd7Dtg1vf7KD0Whf4t2ozHv7h
	EA/usrcbGxZnI1XFuboDTVyzVmayPJmXNQ0EwiKLqZpO7f7I=
X-Received: by 2002:a05:7022:1507:b0:1b2:60ab:1e9d with SMTP id a92af1059eb24-1b5fe89297bmr4047391c88.37.1796858097757;
        Wed, 09 Dec 2026 15:14:57 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a16ccsm12895147c88.2.2026.12.09.15.14.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:14:57 -0800 (PST)
Message-ID: <5159590d-585c-426b-b10b-d537b8a8d105@kernel.dk>
Date: Wed, 9 Dec 2026 16:14:56 -0700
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
Subject: Re: [PATCH v2 1/2] HID: uhid: convert read and write to iter based
 ops
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
References: <20261209-nowait-hid-v2-0-6e2d6e83abfb@kernel.dk>
 <20261209-nowait-hid-v2-1-6e2d6e83abfb@kernel.dk>
 <sashiko-outbox-259406@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-259406@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can returning -EAGAIN from uhid_lock() lose wakeups for
> IORING_OP_READ_MULTISHOT?

Hmm yes. devlock is also held over device teardown, which can
potentially wait for a while, so trylock is the best approach here. I'll
change it so that the waitqueue is woken when devlock is dropped with
events left to read, which will retry a read that got -EAGAIN.

> [Severity: High]
> Does uhid_per_segment() split ITER_BVEC and ITER_FOLIOQ buffers at physical
> page or folio boundaries?

I'll change it to handle everything else as one buffer.

-- 
Jens Axboe
