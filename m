Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007752;
	b=Yrbuznt5C0W8w8QZNTLUS8FANECRfE9i11IyqYT3z+hj7CiAS9wRoXSrt2pG8NTscFru
	 QsRmJpiENdeamslOn+sDeEkb/OPjqqhcpVObVYDHfIp7wJLgYWRNR7mC2zbaOQp2XENje
	 1+C33p5ffheuNp0CC3AZI6Fb5Dmt45+9YEa6mh1mkBRPpSABy8HsluR+o3Px9mk18UtN9
	 tB05FB2SpsuaUrbP7TblO/1ON1YkaNdagNrmdU3P1tkF0gCz3psO725HWNBioMZ0wmIqv
	 m8OUqy5B+ySGO7AZ9FrceoFLZZ2lglEIbeO9DJ66n9dZaZWHzscd5GX4lcUqedxZaBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007752;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cmrLjX7C2wjxPDpFIe2qhfg0/96TD7VgoJ5lvjo1F9U=;
	b=I8wC8/eI03Ved5xkc2ninaxeHbjuckwywnpuBw75PxMtLWCRL200ZSJU5HVnNje8o3h4
	 LRYEDsOb6G2YJ/PQdSdPGgPIRZs4jcrWByI/z42Zrkf8v9q10TcSR0KiwB0WiubMB527K
	 QLO57Oe2NeAaFX32JWSHOBuPt9+gkW0hQrc+ZTyVgH0WPihWnf/81+cGfzQLKt4xvBttJ
	 SjjmcLoVgQdmirNAYBf0DSHCnSTy3xl502/AkoYTg6GUbhIa7E/pSrJZF1Y7T/NSjKuXd
	 5WuBtAyqz8Zcwv3k93+WH2d6oKmnVEpJOIXOqLIn39NyNyWFCAbfODBCU73zB0jmUuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZuDgHq+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D34606A31A;
	Fri, 11 Dec 2026 16:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZuDgHq+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BE091F01563;
	Fri, 11 Dec 2026 16:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007751;
	bh=cmrLjX7C2wjxPDpFIe2qhfg0/96TD7VgoJ5lvjo1F9U=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=LZuDgHq+3OH/L7NOg9YlypwF7VnXO+ntNXyvmA6iOBwP7k87WqTEYDPYNE7nEUSeb
	 ircqEpoHWFf9J4k7FG5fHbi8JMvukoFRe+kqAW9toy0ptPtiNSPI2OJRbe9zh+wq94
	 7a1oNflOGKeeioH9D5su1JcKpiV4JY3j544RIX92JJ5SM1vDnbeBQZ6WVNc+QrFOtI
	 c6Srm0PS5oHIdsJmJRhqtgvk81UEjKICngEFTtqeQdF4nYQ1NkTnSrisYob+txAF5y
	 /KKDMpSKd375xQOdEIRX6Tc3BFTj3zOf3dzBcRdeGYOPWi8KzXxAcX2TQ4TC8VXyzt
	 EzFkmw8XXlxHg==
Date: Fri, 11 Dec 2026 17:49:09 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: =?ISO-8859-2?Q?Tomasz_Paku=B3a?= <tomasz.pakula.oficjalny@gmail.com>
cc: oleg@makarenk.ooo, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org, yfzhang23@stu.pku.edu.cn, me@cherr.cc, 
    info@w-valzelli.dev, alessandroturnaturi@libero.it, lemon.xah@gmail.com
Subject: Re: [PATCH 00/44] hid-pidff fixes, new devices and refactor
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
Message-ID: <289n8p77-n648-3988-0s7n-01n3749sr2p7@xreary.bet>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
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

> Let me first apologize for the size of the series, but half of it is just
> code refactoring without changes to logic. I split code refactors into
> separate function-by-function commits so it's easier to follow and spot a=
ny
> possible issues, though after testing, there shouldn't be any.

It'd indeed make it easier if this wasn't such a huge code dump, but in=20
this case specifically, you are the maintainer of this, so I could have=20
just pulled this via your (potential) tree, and also, given all the=20
incoming LLM-generated patchfloods left and right, this is a drop in the=20
ocean.

Applied, thanks.

--=20
Jiri Kosina
SUSE Labs

