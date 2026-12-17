Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514748;
	b=YDtClUSUcpwUVhZoYup+/S0BWr5Rv/EXG7loG1nm2yoHnj2nu9bB6JcHzRtV134t0+IS
	 8XRxNTe4iTgJCBFwxn33zAcaMr8Ag2rJhRJpvliqFXlA9JVTsy0zrwMbj5oWSAoIN+nuC
	 2xkz6le6vp/+Vlf1Rp0eliNgKYpiFTKofRD2dQx8OvfbabuDjFlvm59deCmj75WTLcTbs
	 wJ3MmMQzm0ct6GcJgW6aE5LEG8jDkd2vpf8KOaO2ILNhiqf0uQSmxn6dwgHv6lGLpAuG0
	 ox8zMQqQr83dYsHpLoPdAz9zPXieIOqgDr5Bv/O6ke+plgr5YONGuz3M2YL2w+5DxiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514748;
	h=DMARC-Filter:DKIM-Signature:Received:To:Cc:From:Date:Message-ID:
	 Subject:In-Reply-To:References:X-Debian-User;
	bh=OaRZta8RbNWzE1ZR/x//QR2m7291m6bRojEqWJosjxE=;
	b=PdLBxwGad+gji9VJPywLFoTK7HDWL57AF3mHljmZ3Hp7C42S6D0MoCbLbZ7nFWHos+AO
	 gw8Dmv3XX7He8dIe+LoIdnKYsTcKD/caofNUdl4SHjE4ohC9CWr6my8Kh5mXUz6aVEfj1
	 GfMdT29g143295cyPswdffL2kfJKLZ9Pg5AR11UNt+gAXnATa6uKj+sAhe5yGkhwRPRPq
	 pjNW7Lu3t0HcWZw3jrxiGlIs2+B5HSiWkCzvgC53f3QUkOzRP0hLdyWgVXW669ZCXF/UE
	 Jy/LgoaSTPG+51PwU/vaJBSsmaaHXwXjx12RiEevb7IEzhVgz8lrNm92S48xdWcIQxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=NTVA7NMy;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89352606A680;
	Thu, 17 Dec 2026 13:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89352606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=NTVA7NMy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:References:In-Reply-To:Subject:
	Message-ID:Date:From:Cc:To:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=OaRZta8RbNWzE1ZR/x//QR2m7291m6bRojEqWJosjxE=; b=NTVA7NMyVH0pc5MfEgH7nZN8Ja
	mdHK4ABS6fwdQA8N/+osxxjqVuBKTVchIq30ioE0qzhnjl1cOQc0LX86BMWAA5DafiG87qEH0NnhO
	Sc+XaxyZkrs5X2TaGf43mCHCOnTQmLjGmiwPU+GM07vDpB3/WsdlSSil1HRbou2mqmo1uWzOJNKrC
	OBRXfc96MvLrMDQCgFZ1baLhsI+GHjOgRmobduOvPjeRAvTcespLaVSdlSGq0as+oBQiATU99Ebq/
	q462qN93ivMN0Zeg+SFvXsJyVuoBf+2b76Ea9JkB+y1T40cltbUev6kWgApJc5fgAv/TwJXu+yQ2J
	W7x2wClQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xeBhF-0063GF-0c;
	Thu, 17 Dec 2026 13:39:01 +0000
To: Even Xu <even.xu@intel.com>
Cc: Xinpeng Sun <xinpeng.sun@intel.com>,
    Jiri Kosina <jikos@kernel.org>,
    Benjamin Tissoires <bentiss@kernel.org>,
    linux-input@vger.kernel.org,
    linux-kernel@vger.kernel.org
From: Emfox Zhou <emfox@debian.org>
Date: Thu, 17 Dec 2026 21:38:45 +0800
Message-ID: <20261217213845.reply-to-even@debian.org>
Subject: Re: [PATCH v7 1/2] HID: intel-thc-hid: intel-thc: restore PRD table capacity
In-Reply-To: <SJ0PR11MB7704C8F0B41DEDD734755CEDF45E2@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <20261117105427.319242-1-emfox@debian.org>
    <20261117105427.319242-2-emfox@debian.org>
    <SJ0PR11MB7704C8F0B41DEDD734755CEDF45E2@SJ0PR11MB7704.namprd11.prod.outlook.com>
X-Debian-User: emfox
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Hi Even,

Thanks for reviewing v7.  I have sent v9 as a new version:

  https://lore.kernel.org/r/20261217130443.11-1-emfox@debian.org/

I sent a v8 earlier that incorrectly dropped the 2/2 patch; please ignore it.

> Could you use a reasonable name? Such as is_rx, need_prd_update ......
> to let code readable.

I renamed reads_ring to is_rx.

> Does these PRD update need protected?

Yes.  The PRD rebuilds added by this patch go through
thc_copy_sgls_to_prd(), which takes prd_lock.  The lock order remains
bus lock outside PRD lock.

> Here update all channels, any impact to TX channel?

No impact on TX.  The reset/unconfigure state loops only demote
THC_DMA_STARTED to THC_DMA_ENABLED; TxDMA never enters STARTED.  It stays
ENABLED until its buffers are released and never reads a ring.

> From above code change, I prefer to use an enum dma_state to replace
> is_enable instead of adding is_started.
>
> Such as:
> enum dma_state {
>     THC_DMA_NONE = 0,
>     THC_DMA_ENABLED,
>     THC_DMA_STARTED,
> };

Done.

> This patch fixes a corner case bug, just wondering do you meet this
> issue on real device?

Yes.  I retested on a Surface Pro 8 (045e:0c37, IPTS): after setting
RXDMA2 entry 0 to len=4/eop=1, the rebuild returned it to len=4096/eop=0
and GET_FEATURE(5) passed 5/5; without the rebuild, the entry stayed
invalid, the Invalid PRD Entry/reset loop repeated, and probe failed
with -110.

I used both of your commit messages and tuned the wording a bit.

Thanks,
Emfox
