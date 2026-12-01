Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127316;
	b=rjl644mOzkyqEcb3Liw34lZICvyingJQnmDGXT541H04r+Z3z9OWfriWxlpSfgLbh0Ke
	 moQ56tevvxHOr0tjKoDUsBrXRxNEKTj2W+cFTVmBZUQEASRAMGR7vH38AYazbvSEXB9iy
	 ZxPjE4gm4K3oTgxBZO0s4CzGtgX+jGY5hU598yEYDn7dBX8EzYjI3nhdf2BuUNJnyVIfD
	 cUdNWKqbRmj0YxPv/JUvw53moSLlvYFn+6YFAfLWuMX9fXlh+DNhWgJAT61yPsNwd408P
	 wEMfExCRVKO3F2+g9c/ETFj7rOf5L+5pzxOvwbmvH8hooXe1zamK7h+QyzUlDTcblGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127316;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=uQvgZkBJRSEBaA6VYgAr3q85yjQPL2qSPCFHwt1/Ksk=;
	b=Mm2nqSEt68G25q0PgRypoRLzA3l/Ux2pKn6C/o7gN1Y5bRbYsO/muyygW3Bbsk4rXbOV
	 9ZiUVWAMUBBnPyT+rmlApdtoW/cH0qUhVhIy2Lcs2WN5mb2GUVADC/gRaLJCXLjsiGCkv
	 1z1qIHbNFhlABEPSdNU6mHLL0RhCaDRRus5ZfJ09oN9UhVOL8ZxSHmJy+NIWVAd8j7j57
	 B4G3XD251S6CB7/N2TrTLHNOB5G/xhPU2xMpZv11O4KbrdTHL6zR+sYIYniN/7JxGPaKs
	 6+y1XU1H2cliclT7uMRw73L4y7v7UW0NiemH3d8KD+iRDdEpiKThmWLa8te2TPJsGkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBlWXVEq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D5F5606A329;
	Tue,  1 Dec 2026 12:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBlWXVEq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3016E1F000C1;
	Tue,  1 Dec 2026 12:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127315;
	bh=uQvgZkBJRSEBaA6VYgAr3q85yjQPL2qSPCFHwt1/Ksk=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=nBlWXVEqxDcO3RcSxBBJO6pT/gTeKAJeDoyW8EPJGsrV7sxv5QezNCZLfOoijKj/p
	 4+qrDhf6ev7k51Bw5FQTs8fzD964yHpQzltMhtB225kJ6zi+oeCCxaag8/9HKkFRCQ
	 Kl7PKTp8HnPstF44Zng8XlCwI0r2+O5bSl/4kftyBjgkXxrck3eF0Dg/E/vjciTa2a
	 d9L9AF0glBtQrdVHnlYEstal+Ak4jsyKWffJqsWzIuvQZTwFTUGieCEU6oRnmIyNsF
	 6csJRM5qKXWLts9vx5qYOHLL5YirimoECLtIo6+aGeV3A+J02iZKZ3Iih74NEi3pMa
	 gpe2xx3vSvzXg==
Date: Tue, 1 Dec 2026 13:15:13 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Liang Haowen <nbg2974@gmail.com>
cc: linux-input@vger.kernel.org, Benjamin Tissoires <bentiss@kernel.org>, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: add ALWAYS_POLL quirk for YJX-CHIP EWEADN a8a4
 units
In-Reply-To: <6ae75618.320b261f.106342.b1ef@mx.google.com>
Message-ID: <0523q024-13r4-696o-165p-o4q027rr2o58@xreary.bet>
References: <6ae75618.320b261f.106342.b1ef@mx.google.com>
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

On Sun, 1 Nov 2026, Liang Haowen wrote:

> Replacement receivers with VID 0xa8a4 first appeared here in
> October 2026, and the mice themselves use the same VID when
> connected by USB cable. The interface layout and endpoint match
> the original 0xa8a5 units, and the endpoint carries the same
> 9-byte report 0x02 payload, so extend the quirk to keep those
> pointers alive on boot and replug too.
> 
> Link: https://lore.kernel.org/r/20261012154240.33221-1-nbg2974@gmail.com
> Cc: Jiri Kosina <jikos@kernel.org>
> Cc: Benjamin Tissoires <bentiss@kernel.org>
> Cc: linux-input@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Signed-off-by: Liang Haowen <nbg2974@gmail.com>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

