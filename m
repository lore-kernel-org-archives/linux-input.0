Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958625;
	b=SDcU8pwLruYIeM9jtDh1WohsxTgvivfjaVWrVrZQPUrngaqlcfylIsyDR55d7yxlpnoh
	 tDjt1KYl9930bwrk5bOuV2EO2/HgEHVhARLh6r97p+Vv+rB2nkavM+At/nyz8fEy8hda8
	 +m55keG3Ee3uEckydiatORu/OGmI5L5RQEpziYTpuSg00RfknvegdzLFBeEKYfIW1DAX5
	 bfBPd+cNmdeUV1L3aTspfXihf5Sogd0Ghm83aDBHce2BV1tznwXLiyX5y5oGTohxmeCd4
	 vftcXzbv3t89wD41tmZKdwanXXTql0SUvKj0sTNJQXQSjz9rQVX0bDi7JnSlKay2smQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958625;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5baOuZvrwG31EfVh4J/d2AGY+p02klffaryTHj2Paag=;
	b=ObxmT7cHdAIwYZqtsRXvzqG0pgFLmPnQ4icCzflagN80yT/cbTqjP73SrLF/RtW/KYBS
	 +qTQ+MgGagEl/itok6NxsJa7J6DkQ2drWf+Fo8w8ORWentsvlJubiRKZv8mOIkudJJ4iG
	 7VUQ6ZcPijrmZKabQQLde76TnAZSotvKPmiyx7YznS/5Btj9tr8xOSyDvyizGMXHk639Z
	 EXtgGJAD0bpxlJwGCSbur9UIlWUbgxhOVW9t3MXCqnkvn9JfHrcJKv+XK6KB+cFGRj4s1
	 zYxc6u4maIWInYWW2tTG46AFPPPjjBDHPJJ5n/xpTHecdoj8Z2CLJLcB8YoWBLLDFrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFElNGKZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672A4606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFElNGKZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2E881F0092B;
	Fri, 11 Dec 2026 03:10:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796958625;
	bh=5baOuZvrwG31EfVh4J/d2AGY+p02klffaryTHj2Paag=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EFElNGKZXLWqqoo4MuH1aAbfr6pfahR9sdFGK0fKRIvW5pdIRUMFVL3gVVqFfQwo/
	 kWFJfT3gbmyJOjTvd/ogaAqifXXseO+u8OQaEG7ZHExQhF7+39abq3kLB3CSZ0gYQz
	 NEGKowAcN805diSYlJ3DeNcgHJbfe9Zpr+JJXXSMN7C6B7mwXlbseaSmWz18xcQIJS
	 N9VmFPBBAVVybDDQmpn2oVvXvvzjcweT9GhqaOf3wzVLvAtvHPTxUTdwqry7bHxbU5
	 r+DDttW0DNVwSkr5VA+wTH6aHPRzoWQinQcXVGjKzBAbDAlQyqGRErbIwyfw6MoK32
	 m83K6Xq3Ut5Wg==
Message-ID: <sashiko-outbox-262425@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/44] HID: universal-pidff: Completely remove fuzz/flat
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tYXN6IFBha3XFgmE=?= <tomasz.pakula.oficjalny@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211025917.2662277-9-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
 <20261211025917.2662277-9-tomasz.pakula.oficjalny@gmail.com>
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
Date: Fri, 11 Dec 2026 03:10:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: universal-pidff: missing Fixes trailer for fuzz removal
--

commit cf913c2db8928a04d691cc3f9fe45568d7d49b9a
Author: Tomasz Paku=C5=82a <tomasz.pakula.oficjalny@gmail.com>

> HID: universal-pidff: Completely remove fuzz/flat
>
> Sim racing/flight hardware is usually accurate enough for "jitter" to be
> actual, important data. Fuzz (jitter) and flat (deadzone) are better
> handled by games/configuration software.
>
> We encountered hardware where
> any fuzz added by the kernel stopped axis from reporting 0 and thus
> a game was not allowing certain operations that require completely
> letting off throttle/brake/handbrake.
>
> Closes: https://github.com/JacKeTUs/universal-pidff/issues/130
> Signed-off-by: Tomasz Paku=C5=82a <tomasz.pakula.oficjalny@gmail.com>

[Severity: Low]
This fixes a bug where the hardcoded fuzz value of 8 in
universal_pidff_input_configured() prevented axes other than ABS_X from
reporting 0.  Should this include:

  Fixes: f06bf8d94fff ("HID: Add hid-universal-pidff driver and supported d=
evice ids")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211025917.2662=
277-1-tomasz.pakula.oficjalny@gmail.com?part=3D8
