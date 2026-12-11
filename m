Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007010;
	b=SvJFdlj/LASx+jVawZQjEth90bsUOVuZmfkNvL3teGLbDDEPy2hNYY5CtfckDpuUHC6v
	 j3l+vkXZ7f6RR+a9lEFr9O4Al+qcMBAYLwXJ36Z40aQU0xrPLTxbtd2yR1vHEq2MlXcph
	 +6bjT6cMbPTxQzMjmzJICgUiZN9W0CSiPEmQmzHRetTHzYk+4ST4K/0IBh82NkMYd/wEu
	 91sqo8l8dEwv2N2s6s51FnlnjzSHbW/rWFtuRSadlNdg9+FuqVcBJxk0CzZnYH2KPjYoN
	 SJN9fg7ygE5HwGOUM9ji5fZcnw+ROZd0puR7Gifmv//YGxlsda9+XEYukKP/ew9fAWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007010;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=okX/2WOpJLt9baQTEJqMgKi+RBviqyH4EKusGAqppxg=;
	b=2mX/KJcsFTwT12hdKHeCHdoxAfwSPjNFPNtHl2QF27oOTGOlOjsJ5zWMGEp+NDUB9ppx
	 w+BP4a25TO6Fb46pSy4A3TioFIj7Sl8cX+jOI+48ywADG8UGJqPE5KpeaKKbkAqobk9WL
	 yGgwoNv31uFtFEChJ8AgJen7BBL118FgvRcBygupIB9UKe9GSt3B9GFHetZIqXLvQDzvX
	 XIFUvyG/s2jj0Uewk6fGkdsT7MCRgZ9lo1Q6Kzdtqb02DR33F04OJjANlEh4+OBkReIqP
	 coylnz9Jx7r3YrfP2hGzqy/wZgNeiKkjwLiGQaekwaoa5ZdxSSqBZ5UTVd6+EpEPTFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRImMTPg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9169606A31A;
	Fri, 11 Dec 2026 16:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRImMTPg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEA991F01562;
	Fri, 11 Dec 2026 16:36:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007010;
	bh=okX/2WOpJLt9baQTEJqMgKi+RBviqyH4EKusGAqppxg=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=TRImMTPg8y8XEzZg1PyQK+G2c3PzNphoFOKWEe8W3OwF5hGcZBSaeW4oY2Wj4ITPb
	 lAAK1na6dt6CnFb06lzyja5udkvwVrS2CpehigmYgyQLfLK+PDjM/eFL/8tAE2s9ff
	 Qmx2QfwvYBrkerEquiHhHJ6oUNCL6JO5gvR8XzYS9Nz8SBltkS73MgqnOFltNRS9rA
	 vcqKjsrNCS+/zVH1y/mjVA1O4Jl2UUUSFBewY4F34XwaIa6jA9gt1MraeFpn9IYdcy
	 x1Zwov76ILRP7vWactHw2oZGJwFLSx0IkEMrClV+AhD2ugB9gq4Dot51BtOG3sftXx
	 gvTGVip/GNdNw==
Date: Fri, 11 Dec 2026 17:36:47 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
cc: Sasha Levin <sashal@kernel.org>, Mark Brown <broonie@kernel.org>, 
    Benjamin Tissoires <bentiss@kernel.org>, 
    Joshua Leivenzon <hacker1024@users.sourceforge.net>, 
    linux-input@vger.kernel.org, linux-pm@vger.kernel.org, 
    Linux Next Mailing List <linux-next@vger.kernel.org>, 
    Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: Re: linux-next: semantic conflict between the hid and pm trees
In-Reply-To: <CAJZ5v0iup0grrQ56mpAWPW35HP-a7mVhhqJC5WnOk-YRa7ha-A@mail.gmail.com>
Message-ID: <rn04po9o-4rr2-o647-841r-34rp4oo2q05n@xreary.bet>
References: <20261120194507.593601-1-sashal@kernel.org> <20261123212630.1203859-1-sashal@kernel.org> <CAJZ5v0gAwqHNkLGkoKx=mSxeC4UuHdpY=71O3UDxBK99WshULQ@mail.gmail.com> <20261124135909.3358923-1-sashal@kernel.org>
 <CAJZ5v0iup0grrQ56mpAWPW35HP-a7mVhhqJC5WnOk-YRa7ha-A@mail.gmail.com>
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

On Tue, 24 Nov 2026, Rafael J. Wysocki (Intel) wrote:

> > >I think I'll create an immutable branch with platform profile changes,
> > >so that the hid-asus can be rebased on it.
> > >
> > >Will that work?
> >
> > Yes. Once the hid tree is on top of that branch, the two
> > CONFIG_ACPI_PLATFORM_PROFILE checks in hid-asus.c can become
> > CONFIG_PLATFORM_PROFILE there, and linux-next won't need a fixup.
> 
> Done.
> 
> Jiri,
> 
> git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm.git \
> acpi-platform-profile
> 
> which is an immutable branch, can be pulled into the hid tree which
> will allow the conflict to be resolved locally via a follow-up patch.

Now rebased and pushed out, so the conflict in -next should be gone.

Thanks,

-- 
Jiri Kosina
SUSE Labs

