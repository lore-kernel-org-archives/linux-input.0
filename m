Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135891;
	b=4eNnxoBFYCkxzrklGgCsnS6g63oR1FLpDvleAm6kgJiy0CLyrU79jjy1zgLZfoOULO9n
	 G79ey2IS3ISA0ga7svVnQCQUk1ZamwrDrpUfcnl03VXWOtv9A8s2m8Wp0cA7k9KhTNu4v
	 m4WC8hVlCHwnwcnJ9EX/kqmq7zsTLdxHMzEK0Vy2N4KCezF2+8jTIyNHZ2TCrcSg5I1Kh
	 thmoHBbDN1TZzcxLnYxTRUSKKCITAy33SxIQSLrY4hIkYIcBDfqtg3NCX65QMTcoft+et
	 Ac1Fl7eQ2cU500d6KmqSrYcRY76z795fMms3isNISIkL0tNHqgWeXnlOnrtSF8dtAsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135891;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Zt1vuKoOPM7di++UOtTVveiVXmKE6t6WX+MHWM+VWgM=;
	b=Z5IzyWvLvFmlgMRJ07l6Kz5OgJRQ6/a7N7kpVWTSKLEV4ltYaxKEK1v2K7IuUTjNDq90
	 EHNh2xzyxRu4HDoSmHM2KphkxX+pp0Nvs1HairkPutupfbK1CLBrQbMb8ArQFFWUn2d3U
	 jyFbA4pLBz9RILCs0HU4l1uNUrGWNrdmvoTmOyVa9cMdnG5NSbXtntdfK6Sl84a9VADMB
	 CYYZWyzg1gwZQIIksOHoTmqEJJ/XNdnhdx9fvgGVvdllqUwLTSNagg2NKtsdYXWvKfRQx
	 BzdEpOoxt18ms3ZmOdC47QKFRpVN5Q9rFK+UZVQb7pvKnOZ+wrfzvTEwX/QCPpcI2vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mX+4d/YI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BCC4606A320;
	Tue,  1 Dec 2026 14:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mX+4d/YI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81F031F00899;
	Tue,  1 Dec 2026 14:38:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135890;
	bh=Zt1vuKoOPM7di++UOtTVveiVXmKE6t6WX+MHWM+VWgM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mX+4d/YIw/TKBRZwKpJMWo6J4Baeso/sVo5WO46vdRvKjcDw0dmM0LbSkEmMLkhAV
	 DOUe0KUFixCeu3OKuQtMZvxJf8ozsrCjssO9qTWrcfSTzRka3gl7KLt5Ue2dtiunqy
	 Q/8aCX3XfmZvHG2NBiHmTR37KFWVlY36y/QKS86BVhZSZ5tY2i34DDSGFvmgefvPtW
	 3ZTpSlWfmc1uDJowX/IUXZJMDaIV1Xt+KU3zfg5Fx9/Yxv9paDOtqqfZ3Azf27XcAL
	 /PDSguo1mBCKCHfWVFX3ntFJwsqbt59Fkhwzn3BSzxpOeBPGUso+z6FL/7qlmJ08fv
	 D8OJ9mU9nzqNQ==
Date: Tue, 1 Dec 2026 15:38:05 +0100
From: Benjamin Tissoires <bentiss@kernel.org>
To: Jiri Kosina <jikos@kernel.org>
Cc: Aaron Erhardt <aer@tuxedocomputers.com>, 
	Cristian Mazzotta <cmmazzo@icloud.com>, Armin Wolf <W_Armin@gmx.de>, linux-kernel@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-leds@vger.kernel.org, 
	Tim Guttzeit <tgu@tuxedocomputers.com>, Werner Sembach <wse@tuxedocomputers.com>, 
	Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>, Hans de Goede <hansg@kernel.org>, Pavel Machek <pavel@ucw.cz>
Subject: Re: [PATCH v7 0/3] HID: generic: add LampArray support via
 hid-lamparray helper
Message-ID: <aw7aOP1a0Q5x9l-N@beelink>
References: <20261020-hid-lamparray-v7-0-47418b667b47@tuxedocomputers.com>
 <a718cd15-8206-443f-bb4b-798f54cafb04@tuxedocomputers.com>
 <n4r1s38r-r33s-10ns-23r2-s32qo4n6700o@xreary.bet>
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
In-Reply-To: <n4r1s38r-r33s-10ns-23r2-s32qo4n6700o@xreary.bet>

Hi Aaron,

On Dec 01 2026, Jiri Kosina wrote:
> On Tue, 1 Dec 2026, Aaron Erhardt wrote:
> 
> > > Add a new hid-lamparray helper module and integrate it with the
> > > hid-generic driver.
> > 
> > Since this has been sitting around for a while without any feedback by a
> > maintainer I think it's valid to raise the question whether this will ever be
> > merged or what changes would be required to get it merged.
> 
> Because maintainers are swamped by all the LLM-assisted patch submissions 
> that we're being constantly bombarded by. Please be patient, thanks for 
> understanding.
> 

There's that, but also sashiko expressed some Critical and High warnings
in its replies. I don't think we should fix all of Sashiko's remarks,
but we better tackle the potential leaks with a second pair of eyes,
because otherwise there will be more CVEs coming your way :(.

Some of Sashiko remarks are easy enough to respin (uninitialed buf[0],
memset to 0 or reset in error path) and allow to have a much better
driver. And again, we don't require all of Sashiko's comments to be
fixed. Some can be just explained that they are unlikely to happen.

This greatly reduce the work we have to do on each patch series if we
(maintainers) don't need to understand every Sashiko complain and
analyse the validity of each of them.

Cheers,
Benjamin
