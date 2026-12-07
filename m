Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.255.230.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653405;
	b=gIaAOZCe+9b2D+/1KbHGP6JilCcK4KtI9KGFjk9dTvptp13/ZKDl3C2DyHsE6uKAPiyW
	 j+VmScfnZ9GF2Ekuryr87j+ZBTe3K/DXPs9asOoe30m+c5JN1sbgCKuZkqhSCzTVFosbj
	 J92JrY7QwDuJETJY+nILMBaswG+k/JJWgp3dusrIDG07LxCDylrh81ldcNxbpMZ4DBI4V
	 CzLis0si0CtJaiUrv5tlmykXpnzgFDHlsKBo8uZpvF88GST9EGua12DMP1E+lzzlY2Wco
	 uQ1ZnY6UaqvoZ0FNjoabnc48WN7lTwM5dyCDwz6M+t2Hn5G3z/jSyE25gdPwJIUIziQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653405;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Bounce-Cookie;
	bh=CmURsmbxB3YHgfvym3vibNlYd3C3CuYXKVT+d+z3O0M=;
	b=tuCEx8QZESXsoN0Rk1kJiB8UbO+MAZ1deOrxivKZitvSZEoqQ5/Dhx2u70dCBm0APFv4
	 bm0f+Wk9RFGzg89agJbOcd5bBlSAA6aYlbrmEwvcPdm3fXQdxaXoMlr2VKDBPmFxv2Jli
	 CEreD3Bk/kiADKOAoeUncbeejR51DWzCEYWPrvA3iLmgVZH/0TBXuFI6aIWcjdZMzqc6f
	 gPo4HM2tnSMG2qMoXA7e8V1rGMxzrfkj0yNELQtKG4z4x3IhY6Rl7I1KJbuTS4UmBHWbo
	 qvZ3xWAfn9geaXibL1+2f9lodJ6h2T5PpNfyI3LbdVyQvLuhhnIrRTAmyRybINxoHlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ucw.cz;
	spf=pass smtp.mailfrom=ucw.cz;
	dkim=pass header.d=ucw.cz header.i=@ucw.cz header.a=rsa-sha256 header.s=gen1 header.b=NTCrMjx0;
	arc=none smtp.remote-ip=46.255.230.98
Received: from jabberwock.ucw.cz (jabberwock.ucw.cz [46.255.230.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B8C606A31D;
	Mon,  7 Dec 2026 14:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30B8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ucw.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ucw.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ucw.cz header.i=@ucw.cz header.a=rsa-sha256 header.s=gen1 header.b=NTCrMjx0
Received: from ucw.cz (unknown [91.219.245.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: vojtech)
	by jabberwock.ucw.cz (Postfix) with ESMTPSA id 2A30C32925A;
	Mon, 07 Dec 2026 15:23:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ucw.cz; s=gen1;
	t=1796653394;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=CmURsmbxB3YHgfvym3vibNlYd3C3CuYXKVT+d+z3O0M=;
	b=NTCrMjx0+yRpbR1JIQlhgFBgzR3tSfw4HLg5NAJ7vwvpm93N4j0RjC4k+zbTpksL4GOQy7
	dHeTf4FZLQzaXE0oiV36JOiqDgpB8E5ENSLb5gBI6NQHfL/LkEcP6obU6vNaVJIOsRuclV
	x6LldZcNF0p4EUWLrUM4L0cbLIH6k0Q=
Date: Mon, 7 Dec 2026 15:23:12 +0100
From: Vojtech Pavlik <vojtech@ucw.cz>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, Lee Jones <lee@kernel.org>,
	Guanglei Zhu <zhugl3@xiaopeng.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/8] Input: adi - bounds checking fixes and driver
 cleanups
Message-ID: <axbBUOiHAO_73f3u@ucw.cz>
References: <20261130054245.2215181-1-dmitry.torokhov@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130054245.2215181-1-dmitry.torokhov@gmail.com>
X-Bounce-Cookie: It's a lemon tree, dear Watson!

Yes, those all are cleanups that make sense.

On Sun, Nov 29, 2026 at 09:42:37PM -0800, Dmitry Torokhov wrote:
> This series fixes packet bounds checking and ID packet validation in the
> Logitech ADI joystick driver, followed by a few follow-up cleanups.
> 
> The first three patches fix the off-by-one packet buffer write in
> adi_read_packet(), bound the two-stream merge in adi_move_bits(), and
> consolidate the parallel model tables into a descriptor array so
> adi_id_decode() can reject underflowing or out-of-range axis, pad, and
> button counts. The remaining patches switch to explicit fixed-width types
> and const tables, simplify device name formatting by dropping the
> temporary buffer and dynamic format string, convert remaining warnings to
> dev_warn(), adopt BIT() and GENMASK() for bitmasks and bit checks, and
> clean up coding style across the driver.
> 
> Thanks.
> 
> Dmitry Torokhov (8):
>   Input: adi - fix out-of-bounds write in adi_read_packet()
>   Input: adi - bound two-stream packet merge in adi_move_bits()
>   Input: adi - validate ID packet axis and button counts
>   Input: adi - use explicit fixed-width types and const tables
>   Input: adi - simplify device name formatting
>   Input: adi - use dev_warn() in adi_id_decode()
>   Input: adi - use BIT() and GENMASK() for bitmasks and bit checks
>   Input: adi - clean up formatting
> 
>  drivers/input/joystick/adi.c | 301 +++++++++++++++++++++++++----------
>  1 file changed, 214 insertions(+), 87 deletions(-)
> 
> -- 
> 2.56.1.839.g22a8290db9-goog
> 

-- 
Vojtech Pavlik
