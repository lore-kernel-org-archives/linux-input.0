Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127748;
	b=wBf6BBHvG67eKzGi92ejtFa4nXYluuLrU0pZ0OzVUdg+yKoEvktlM1zldGBDQ0t+N+IK
	 LTxMrNHkdWKGVK9fTxfDqP7lDJF52qM/7qhSjFU1h3EwX+AzsI3/z+N7vLQ/c3v73QSIC
	 fUTBeHgEU0UH5vVjdonRim5arja0+P1a82O+3bP+CxIz0r19J7Iv2Sw2hPoVFvEckczqo
	 b65pfsI9ewtFNc9b2muWY4k9L8NP0UTj51qxyeqFeIpkWZNvrfq6mDdVO6mBJk0Y7elnX
	 3jcgA2MJoBfUq7CogTgzhAM68/FxTxARuLSoM9S0DMB6JL51YNjxYXGgBDaf0/bfEJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127748;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=WLfSMIb/BsxbSIHwS13fiPfO4mwUuUsX2PpAQJslxdY=;
	b=U3XbVd7QRVmiSj0g8aksn6iFgbLujEYVA7V528EZVnHxYZt9bH9udGZqrxX1GFK4DOrT
	 daudhwqj7/8j+BuILwl+swlGQz+gbpYnnM7FfOT6ioEEkrmBM3hVDUUAeDMyNHFgrnpPs
	 5XEelOYbh5GvePpSVvjOXsKoORunwE0bmWET5g0S3Nq7BxVB99vaQckXrcDlOjtTVMV3f
	 6J+AaXU3DSclqrLm4CmKTXwlcUpwU15baZbDHRIgIN5qBKZVWT15O0MBMpvVOtr8aUUqP
	 /hO8EMRj7/Pu3+Pz6OP5g9oNjosCjwDHzutsHSRuLzZhB7Q+8NwSuYaDKubboDqESHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5TcfR1+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F7E606A32D;
	Tue,  1 Dec 2026 12:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5TcfR1+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 415341F000C1;
	Tue,  1 Dec 2026 12:22:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127747;
	bh=WLfSMIb/BsxbSIHwS13fiPfO4mwUuUsX2PpAQJslxdY=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Z5TcfR1+nros1PPULlJkQe0ERwQX6T1DsA8ii4Sv0+CtLemjnh6lwPB8rCfdxdi3M
	 UpYCfdr2LEwBDpaMfWGQP1mWLl0ySFE8UA8xJEyV1akI4OVuAhSHI55nDOkgIn3Q7O
	 +NgX++bGoaC/g0sjYVKeR/IwiT4s7uB5y3kX7R2oSd9ixter23N0FMaHCXsgJEeNHr
	 RQc2f5RKpOs2mOD6HtRqy/GINTXSrk1c/GZROK20ngQKkxU58GUip26qZAhSpn7Tc6
	 TzFLWvvwB3jczshSHLQhkZWmOzHItQg+scwBFDNVDyO7sbZcPXttg5yg00LVnZJc2v
	 2lMjnhbfDC94Q==
Date: Tue, 1 Dec 2026 13:22:25 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Haowen Tu <tuhaowen@uniontech.com>
cc: gupt21@gmail.com, bentiss@kernel.org, dmitry.torokhov@gmail.com, 
    linux-i2c@vger.kernel.org, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] HID: mcp2221: Keep IIO initialization retries per
 device
In-Reply-To: <E306BF64E970F03A+20261113015517.1434489-1-tuhaowen@uniontech.com>
Message-ID: <7q957p51-267o-84ro-3162-530832588958@xreary.bet>
References: <4861CDE55CCD8365+20261113014036.1430473-1-tuhaowen@uniontech.com> <E306BF64E970F03A+20261113015517.1434489-1-tuhaowen@uniontech.com>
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

On Fri, 13 Nov 2026, Haowen Tu wrote:

> mcp_init_work() uses a static retry counter, so all MCP2221 devices share
> the same retry budget. Initializing one device can exhaust the retries
> available to another device, including a new instance after unplugging
> and reconnecting the bridge.
> 
> When the counter reaches zero, the post-decrement also changes it to -1.
> A subsequent instance that receives -EAGAIN will then keep rescheduling
> its initialization work instead of stopping at the intended limit.
> Different devices can also update the shared counter concurrently.
> 
> Store the retry budget in struct mcp2221 and initialize it before queuing
> the IIO initialization work. Check for exhaustion before decrementing so
> the counter stays at zero once the retry limit is reached.
> 
> Fixes: 960f9df7c620 ("HID: mcp2221: add ADC/DAC support via iio subsystem")
> Signed-off-by: Haowen Tu <tuhaowen@uniontech.com>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

