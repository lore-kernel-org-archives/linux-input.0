Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965747;
	b=IYXhojUTxqtXwcN28Tz1VKvzMklyI0xpSUid6RQ55W3WxUTU1h+P/b1GW/e9FxrRcgEr
	 aoHON9CR6B77qSRYAXVQtzk0Tm6bb4BerUck4QtTPN5feWuTK2gZefUFchdpeOhDNMoBe
	 0aoSIOra/WFF3f0aQsSs24ZzIGczmgLOXPPYUzDvZSHesWehI09dGvS+jaM5XZMp2Osde
	 KQP171HOMdPKB1tw9R/9e4Yu7mDvRGtq3LayW5qHStj5qjduz5rnU7O3u8IUVClCUnnaa
	 4ub4vY/xDKdKRecw1/KtyjIK6EFM++ZhB592l0VAecZnL1PuJ3RJoPZ5JpgnU+6T0+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965747;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rWTYWcUUQjOfdelsts0GoSdcyhhLJ1h4pIHW8erIFgk=;
	b=VByDpv4f2qRWyi5pRpFpw3n6+O2TBJQkLa0OqLM39RTgjSZvekUG7a2NnLO2Q50DsW26
	 D8+dwWBf4N20C14vuZDYUoHneqPYsoAUnibwYUdR5p+eS73V3UhPw+IWFF0aQcfsBuTC/
	 njXqplqSRGQpVKlxe2Ofvi6DPF+KFThXDbjXTmdiNazFor/v7jjpBcJ7ax8pt9ukp+tBW
	 pxmE/l90mZaddhfgsc0+sh86ydOgzTYUVxj9a+9O3mqtaEbsDHI8AnS3nW0xqphgBBAn3
	 RKb/Ch67P2+dlVVbimOmoZTVDRj9P2Ws0HR/yeNI2IhBlarG0zhWJq4KCK+MOv0vKSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WoT0XTUE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA248606A339
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 05:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WoT0XTUE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71C271F00A06;
	Fri, 11 Dec 2026 05:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796965746;
	bh=rWTYWcUUQjOfdelsts0GoSdcyhhLJ1h4pIHW8erIFgk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WoT0XTUENP6HzM1fyBH+iD0+01WpYQApCLbWkjvVpXCr9bi76rvYSOumIjJ+Y2on/
	 AFVjRVhwawGYfmbKFJKeD0T/ECtMwV2JFtVqE1DW3U7LheNEo14WteovTPNGeuLl5G
	 bOVv8b+4ErUNV0mUSdaM73nNFcLMuiMmY2auY7bOSvsj7qcbDT6sNB/J1L78ZJUs/W
	 BW1VYlRzDx1gIjBjACyQ8aa5OkpeIW+Wn3diOiQmXeZX6gxTLwgLCssipY7C7TuXGX
	 H2AshoXSulqxQY9iSHu+gGAVJOj4c4HzPlVj+QPZTZzrfmRib6c+IiqUh7yTK5jcYD
	 ilEgm39gHQi/w==
Message-ID: <sashiko-outbox-262595@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 1/2] Input: introduce MSC_UNICODE character events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cryolitia PukNgae" <cryolitia.pukngae@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211-input-v1-1-f241b15db982@linux.dev>
References: <20261211-input-v1-0-f241b15db982@linux.dev>
 <20261211-input-v1-1-f241b15db982@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 05:09:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] Input: missing mandatory Signed-off-by trailer in commit
  message
--

commit b78f7d032462eb99d5212fbe312d39a8f0b6c57b
Author: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>

> Input: introduce MSC_UNICODE character events
>
> A programmable input device can already have a resolved character,
> rather than a physical key. Translating it to a keycode would depend
> on the receiving system's keymap and modifier state.
>
> Introduce an input-only EV_MSC event carrying a Unicode scalar value.
> Validate the range in the input core, drop invalid values, preserve
> duplicate events and bypass the device's output event callback.
>
> Document the event semantics, including the distinction between the
> input event packet boundary and string submission.
>
> Suggested-by: Qingyan Li <soragoto@soragoto.io>

[Severity: High]
This commit is missing the mandatory Signed-off-by trailer certifying
the Developer's Certificate of Origin, so it cannot be merged as-is.
Should this include:

  Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-input-v1-0=
-f241b15db982@linux.dev?part=3D1
