Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007406;
	b=Owt1tyIHHRxnpLsDe2/uV/TW0zv6IxoruHHHj2NfNMxo5RACw/wXvkQRln9W4/GzLR4P
	 wv7dgiJeghghel4rwJiEe64C5XcrDzWwjySbbRIRPJbr2abzvBm+9krs9LspNK+VdKn5n
	 sKRDND1lZc8vs8uioWNm2AJaWHSaKOTtwI7zTQDBElaDz+1+EijO2OIploVUh2JMiFh0W
	 E7u9kKc5kTqZxztF+fotaNS08e6w1T9VLtfCSIJLO9smfCuOtWAQ2BFmGQy57lwEGZCBK
	 JnhjPq6WtgQalFGMxM23h5Fsriuf3+j7TQMTQUVXbLvIe4kmnKWv5vzTx+rpe1327VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007406;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=+Jqgh2+FK1BOyslnVoXjOh7axLs/CrYwzjVj3a8SmDg=;
	b=nLu3gQQt/zx1XP+BBcWZ7YmKduYzJzDWN0ww+xpyIS3mZZePDeaq75bitqOhpaSs6Z6E
	 8NvaZRmX1eQMLNIjHAcwikFXFAxC7CVOj1KM9336djjxQC4de0/bliRd0OU5qIL/0SOf4
	 WAILVpewn2y9wbJ5XKxSAdPru6nX0vqgavXwcdBbpEsDgjYitZ8P+Bz3aV9MGklQ95k/K
	 SdQHWJtYghu3FrQFEX/2nFuGy2jxW4Fy8xOPJDdJVk6eyTiZhKZMnVNce8JmTk45fztF+
	 PFBvzrUSehZnYSeTNMq87QDtEpcF0+1uUiAlz99bdW2P7321BDVXRh9mnYRbv3nqcrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3TsHjRU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455D2606A31A;
	Fri, 11 Dec 2026 16:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3TsHjRU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 505031F01562;
	Fri, 11 Dec 2026 16:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007405;
	bh=+Jqgh2+FK1BOyslnVoXjOh7axLs/CrYwzjVj3a8SmDg=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=m3TsHjRU7jTwkw2IUlLTxsMU/d9IYOWjn53nnCgzr7vxKJrv5YG8TBCZ7hraJdtQi
	 7fbB7/DPXNwUajycQnMmnG7EAThXW55q5Ekn1IoJyhzY6khct3uWhBunmiAZfAjS0P
	 9GUTJqgNKkdOrslhFP3x4YUXGCPWlIv07Sbp8INw4OjImFi6S+DeLGCTzVmmvzWJMB
	 B5rWPCwjlHOmVi/Nll4qk1xvQiADIf0lSYklxCPx232LccmuwvL4zqj2GHefzkNxVg
	 vBqmEDvf5dTQn8qYVewcCFtKq2GbKhxcUUuNHM55JTNbgBcP7r8CqWQeaJ9/43l2IE
	 T5g535/V9PP+Q==
Date: Fri, 11 Dec 2026 17:43:23 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Shirong Zhao <shxzhaosr@163.com>
cc: linux-input@vger.kernel.org, Benjamin Tissoires <bentiss@kernel.org>, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: gembird: bound the report descriptor check by the
 pattern size
In-Reply-To: <20261117121315.827019-1-shxzhaosr@163.com>
Message-ID: <r85815o1-40rr-qr14-0q37-r6s5o0527640@xreary.bet>
References: <20261117121315.827019-1-shxzhaosr@163.com>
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

On Tue, 17 Nov 2026, Shirong Zhao wrote:

> gembird_report_fixup() compares the report descriptor against the
> 26-byte faulty pattern starting at offset GEMBIRD_START_FAULTY_RDESC
> (8), so memcmp() reads rdesc[8,34).  The guard only requires
> *rsize >= 31, so a device reporting a 31-33 byte descriptor triggers a
> 1-3 byte heap out-of-bounds read.
> 
> If the adjacent heap bytes happen to match the tail of the pattern,
> the fixup body then runs and memcpy()s the fixed pattern at offset 8
> into a buffer sized *rsize + delta_size, overflowing it as well.
> 
> Any descriptor that really contains the faulty pattern is at least 34
> bytes long, so requiring GEMBIRD_START_FAULTY_RDESC +
> sizeof(faulty pattern) does not change behaviour for real hardware.
> 
> Fixes: 931830aa5c25 ("HID: gembird: add new driver to fix Gembird JPD-DualForce 2")
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

