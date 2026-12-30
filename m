Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636692;
	b=yK/F02MdGfDB5nvXaYNugIoG2jAxUokwqCGc5PRARtzuwBddlQiqZIODfstdatnzu0lr
	 suxd9Fc/JC00Kp92tXB34arqZutxyhMEBpubwBVQkqyIvNOv3aRE31mYIj496EWfhbIOc
	 XKy2vP04hSuQnu9NWH0B+YUwnyKcK6tOv1wet0IoOKd47staIhWcXt1m/OzthkdrzZ9+B
	 eBROFpOB8zChC8aAVZ4kCtHVp6hntg7oeaLaIvxcC4DvFLnMc386+W3m7h/xVYmq1zD3p
	 5R4PG/pFj78Jkh13zdVNwLUQ6s0khQVpdpXGQUZ5B3zPbc49cWCMQvMPEf63cuZgEbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636692;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=D5Nqp5z+Rl0D9zkKyEPYj/gw/whHnp4EsLPrRUrZ2jI=;
	b=5BOwjg3GrEFGCkmN7KPpuzcNltnMF4ALYvqkdu3fttpP+cxacQ9XHMVwtvqG+V/DF22T
	 YQnhydu8rQRB3Ygv65sjwSNbKybCTcHG35K2Ap/pJVNydbIhTU1E+55wzr+x9VgA+r/ry
	 VpUsJbivIrKJek3iLdFfembtk5YKQru3ttNykacEE3tdXyNTjko/N+b/5w8ctt2TD7tro
	 FiW8QKauAgtgxBCl7HkxO0tSn7iNyl+zchw+J+34VoCkv9E7nKOVU8TeKaVQi1gtHSExM
	 njtjO/PvhyBjKfuYSjxa7f2i5Iq395wuNOOwSPsGRQ28EjkJw+Gfy0A1I706keN575w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oLMI5Rx4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F2D606A31F;
	Wed, 30 Dec 2026 13:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oLMI5Rx4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 980DB1F000DC;
	Wed, 30 Dec 2026 13:18:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798636692;
	bh=D5Nqp5z+Rl0D9zkKyEPYj/gw/whHnp4EsLPrRUrZ2jI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oLMI5Rx4/L/70BiIkdrOpgHO8gBc9o6Zizg0dnvQDUmoO6Jxur5m8yawk3OuCeAzR
	 GbcU8Pnd+31gLuJIQLw2qAEBSaY2cBFFYS8Vrth7hHyYxgbYFqDvGnp9iyhUXSFFcm
	 2U6VHz8TAndjPh3k9Zw5403Bwod1ho0QmTs2T0VE=
Date: Wed, 30 Dec 2026 11:27:50 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: River Zhou <riverzhou2000@163.com>
Cc: dmitry.torokhov@gmail.com, hverkuil+cisco@kernel.org,
	sakari.ailus@linux.intel.com, i@seaslug.moe,
	linux-arm-msm@vger.kernel.org, linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v3 0/6] input: Novatek NT36523 SPI touch and Y700
 input support (RFC)
Message-ID: <2026123019-unchain-convent-9c01@gregkh>
References: <179861768606.17124.13496759685606759675@163.com>
 <179862619044.18252.14290742692752625399@163.com>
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
In-Reply-To: <179862619044.18252.14290742692752625399@163.com>

On Wed, Dec 30, 2026 at 06:23:10PM +0800, River Zhou wrote:
> Hi all,
> 
> I am withdrawing this v3 series from upstream review. It contains only
> follow-up changes and depends on the unmerged Novatek NT36523 base driver
> authored by Jiekai He (ShioUmiusi), who will handle the upstream submission
> of that base work himself. I will not submit, re-author, or take over those
> base patches.
> 
> I will hold these follow-ups and rework and validate them against the
> appropriate upstream baseline once the base driver is available. Sorry for
> the noise.

Please don't keep doing this.  Stop sending out patches until you
actually know they work, and have properly tested them.  Otherwise you
will just end up on maintainers "ignore list".
