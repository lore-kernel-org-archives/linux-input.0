Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291789;
	b=JlLq8Jau7IfjxrV9a5oBCYpgioEhpOPd5uDUmLowmDb2SpNAJZxKZ0xquCekkT1IGUvI
	 l+EWCmPmhLpbPFQdxifZpOKELxIa3VMO6loW/1zC9Yl8YVRamdvXH2A9pRCgxOZbKaToX
	 iXFnxTFZwEXyJpsfk5qtUYy5NZt91CghBVBFtdCyWyRoTH54ApFFNIAlFWBX5jyntv0yN
	 2FKIpclckRZQhRrKomvqTE9A4oRjfeJCoFFGHjpVw65Zt8VX1nTfhZ91GYeja0fgFWxH1
	 ZAOfJv0LGjgXHk0aXbHhIJQpl2a7D65GZIiTq6Z9SzMZpIeOkgYkq+x30Za19BAwP8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291789;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=508VkYT/Ww04ubmoXBg3U/LD9UtZctYPSd9xISqaPmA=;
	b=j3zYRbKxee3xybF2wXPQbIKJRdbxIpUvnhncVpYoAPyjeVRVFwiO2PU62o4vQ9yCHDT+
	 1vHUikQFHZL6BOST+JgdeC8L5rrhK7OaqMLqmptzp9qBdWkHuGKIPZkVwbCscqwfUjtiX
	 GvuCbDnkLIBF6nWzPbqCk3foam+o1V3VjSuOlzoROxragLJjLwe+DpoMmaDtIRIueayma
	 k2dyaPmL25dM5iQfF3qEdlgIm0jh+iaivoCb28JyQIy5Le6iwguwYQ+2DGYJPQbbcDYFa
	 xrP6y3U5aaFrAeQ0ViVMhBIewvTu+TK0JYWYSs2j96uugvkGjuLho/WgvO2Eq74sN/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9zqZRNh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A718606A31D;
	Mon, 14 Dec 2026 23:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9zqZRNh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C8901F01564;
	Mon, 14 Dec 2026 23:43:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291788;
	bh=508VkYT/Ww04ubmoXBg3U/LD9UtZctYPSd9xISqaPmA=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=m9zqZRNhR1+6DcD5xtbFTShNmTCbPJU2CNsWYib6Fo91NUAVXN23b3bmcbl63PsFg
	 N9z7qoer4zpTyUF3MHe59Q4d9xiLXrDDAM9jLaeitPlg95jd4e4arNgRWmbRZ4rEX6
	 HkBjQAqkTMIAPehyOvNbNRbuo1bdobzz0YzzcATT+ht8WX8D92ZpyB/amhV6Q4Zbe7
	 nyorQwxfC9vWuqa0KcT26VW5Kxk1Es5+YPZrgpMwMDtvCVE9Qu1XsrZKY8iX/BqTGk
	 Krkz0K51xoHl390HyRemGcYiklkVjBNAghMAKh/D42At4QMMsrrLZl6jU6AmgrACM4
	 dWUdTJja7MhzQ==
Date: Tue, 15 Dec 2026 00:43:05 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Jens Axboe <axboe@kernel.dk>
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-kernel@vger.kernel.org, 
    linux-input@vger.kernel.org
Subject: Re: [PATCH RFC] HID: hidraw: don't block on later segments in
 readv()
In-Reply-To: <84a64544-6479-420b-8468-a756bd7ba294@kernel.dk>
Message-ID: <672rp3sq-19s7-n9rq-0s04-qrpnp40sqp37@xreary.bet>
References: <1n6n4093-15rn-r4ns-1pn3-653s56o33n45@xreary.bet> <a3ab8ee7-8b9a-4145-9acc-9baa804f3990@kernel.dk> <34noq418-5os1-oop0-3011-736o56q64r1o@xreary.bet> <84a64544-6479-420b-8468-a756bd7ba294@kernel.dk>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Mon, 14 Dec 2026, Jens Axboe wrote:

> > Yup, I agree. This behavior only occured to me when I was taking a second 
> > look at the read_iter conversion.
> 
> I had a v3 coming with some tweaks - since it looks like you queued up
> v2, do you just want those as follow-up fixes? I can send those out.

Yes please, ideally on top of [1] so that we keep track of development 
history and avoid rebases.

Thanks!

[1] https://git.kernel.org/pub/scm/linux/kernel/git/hid/hid.git/log/?h=for-7.5/core

-- 
Jiri Kosina
SUSE Labs

