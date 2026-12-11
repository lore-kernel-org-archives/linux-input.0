Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008711;
	b=OREKe7oIT+IvLvBUHnsjqPmNthO/Sp/JdZXkMEs5QMKDTp5kD2/C7SbfbMu0SCC6EMu9
	 L+9H0hFiIaXwyiNcFStjYeluJy4qUaPTtlqyItmM0P/y7cutwszlp7RZRBjPGLvi6Qvup
	 leoOxiego4Ax65bUnFxQUzH+/E5sKeanAMDIDz8ZyuW3NIkwh0f3tcEPsO2yajk6i4PpX
	 SMbDuH4E2+ULmGtft3bxSBnIyPHBG2dHW9aDqrY42mTjlSFSBOOYl0VWzwfeS0tkHzO3f
	 tyeDhUxSbgCSpF0zpU46EzBwN4vD8OhBsH1/Dn470Y5nmm5vFwkYqVONBZjbsGAObVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008711;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Bd+GaoLnXg7PdR5BzQ8SfJDYM9y2I8nDne+usI7HEDI=;
	b=5pKTe9JuAvRH+sPY0LQayk2RpXb4O8h3VnQd/Hthhwn2zfkgRClMiAihZ2i9DmfkRP5U
	 eIB+/RdzgNBEiQ3VJcWT5t6k1/vN8RBOLOZR/6pa1KzZaijHaytEWtwOTcc9JlB3Y1KiC
	 3recidAxq2drhqA2OwRObF8mC4vVis9icIMI4WQIPbe8hmzXvZielNych0czed2KRTR8f
	 mXsitfuY6NTm+g1gO+uLjp8tz26i/PyOoSZ7IvAFxBd6lS3nNv9Ip8Sy51QB4J+gO4uo2
	 Q9jSc9W8+Z+8puAaGZ+DA0OOsmb3F7fCNTFstNAc7BUMjQvg7VjWFOlUe6epqL+T5Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HqNk7Ra+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77835606A327;
	Fri, 11 Dec 2026 17:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HqNk7Ra+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D3161F01562;
	Fri, 11 Dec 2026 17:05:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008711;
	bh=Bd+GaoLnXg7PdR5BzQ8SfJDYM9y2I8nDne+usI7HEDI=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=HqNk7Ra+Wz0RlelWj5S29/bVmoi2swo+jRma6oApBPCXe5wvWilN/ZunZ6BHvuj4k
	 7IVgXOZKJ61wCCMkF2QzQFhK2a6EIs/5xka5pGNWRQBV1iH1Ou5nGeK1yPnTa+LC+c
	 vdtEv5/F6OypPoN5Mh4rQbsiP06aSQL/gRpOPJrXsfb0sfWXgdf9Xp4MFK6XKrq8yf
	 aLdnd1i+jTnGp9iU4RxlDTtHFtk7/Da+v1T++FvdMPFlkvoIWgGUWJxgmKx0zW9h+p
	 j6QPM1zE3/JJp5DS+MhhpfXz5a411sWKHYJBrg7pYiu0BQBUwdzku+1M3qbtb/0KY3
	 DJtc6Mebq/SQw==
Date: Fri, 11 Dec 2026 18:05:08 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: =?ISO-8859-2?Q?Tomasz_Paku=B3a?= <tomasz.pakula.oficjalny@gmail.com>
cc: oleg@makarenk.ooo, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org, yfzhang23@stu.pku.edu.cn, me@cherr.cc, 
    info@w-valzelli.dev, alessandroturnaturi@libero.it, lemon.xah@gmail.com
Subject: Re: [PATCH 00/44] hid-pidff fixes, new devices and refactor
In-Reply-To: <f14e3330c941a78ca5046bb91977a038446a9196.camel@gmail.com>
Message-ID: <r39qs9qq-5q13-2rr7-6n2s-8s8r953s54o6@xreary.bet>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com> <289n8p77-n648-3988-0s7n-01n3749sr2p7@xreary.bet> <f14e3330c941a78ca5046bb91977a038446a9196.camel@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Fri, 11 Dec 2026, Tomasz Paku=C5=82a wrote:

> > > Let me first apologize for the size of the series, but half of it is =
just
> > > code refactoring without changes to logic. I split code refactors int=
o
> > > separate function-by-function commits so it's easier to follow and sp=
ot any
> > > possible issues, though after testing, there shouldn't be any.
> >=20
> > It'd indeed make it easier if this wasn't such a huge code dump, but in=
=20
> > this case specifically, you are the maintainer of this, so I could have=
=20
> > just pulled this via your (potential) tree, and also, given all the=20
> > incoming LLM-generated patchfloods left and right, this is a drop in th=
e=20
> > ocean.
> >=20
> > Applied, thanks.
>=20
> Thank you, but I'm a bit surprised. Sashiko discovered quite a few
> issues which I'll have to address. I honestly got a bit carried away
> with reordering the patches and created some uncompilable commits (at
> least not with -Werror).

Ah, I merged the patches before having received the Sashiko responses.

> I'm now looking at running sashiko locally to catch these mistakes
> earlier. Sorry for the trouble (like always).

Thanks for the heads-up. I will just drop the branch for now.

--=20
Jiri Kosina
SUSE Labs

