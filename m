Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899580;
	b=ZoOxflELyTBmr6NCoOtjh2kUzGih7IjYSq4pt9qE3tIXCy/3WgMq4H2VqDfnBjchuRVn
	 Y/s6pxecoIp+KcrJ4/BIvqXtoYd/diQLzsBkYnY3B1hP1LtPcoGM4C2kbaJfRxb0dbk7x
	 eGoQIe8JYnAJZiCLgVDWUh86iMlE9kmjvsOKp2//oE6ObIO+Dfo48fnDCtxOlZEGFP7u+
	 LVEmBMZAE8XUABYJn6FIgCXOtjHPf0HBHfV6Noxauuj2RICThvEpLvd6fD3OaaexPxnPT
	 G5UBmR03LVIlvqILMVXSL1DpKBl2ximeAuL74h84Ip76KlTjej50QgjOzhxnCPlQ/Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899580;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UjnS7Zr07nqmfUlpQfAXsARRY6MHmpEk/mJ0k5CXFzs=;
	b=bcFlXXvnRqUcDI1Xe6fXVBUYD5pMGxTb2ypO4N6ybO/R3noBCC2SBcS/1IEjLiVSMpPq
	 Pb9vOhchVr2Im3a2jOYsXAueFcPpCpAU1ATBe8ECSdJ5SjyLoFkhngLjEvKpjOcMY9MCI
	 thFxigi+Z8yK31wLRw/Zk5HEtANuU8YDMXoSqW8J7zSkTgiGT9tFniE6svLMd8rzi5x8U
	 PDzVKPDP8aZHHqvyG4xwBEBbv3TR8jpRIsyWcDBD9hPVV05Ejlv/YRL5ocgYj/mJaN6QK
	 pe0/oIbzK7fv7IQLJziR75qhzA2ozwqbusvUeFh1qqa/y/Ycftjz7JNYYMoM97brXPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kxW/YuZG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D702606A684
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 14:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxW/YuZG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1CD71F000C4;
	Sat,  2 Jan 2027 14:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798899580;
	bh=UjnS7Zr07nqmfUlpQfAXsARRY6MHmpEk/mJ0k5CXFzs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kxW/YuZGn3HD0NbcIKjWreRMnJ6ZGzQeWstfBGwEaUi8AvvaqJQllEc7XPL47/R5r
	 /y7jMBIGYp2B0KE4Q1RiDU5Od4AOnAtG6/1mAwCs5rOz18+GYJJp6acLTcPHKHAGgr
	 OsvbT4ME+/USQKkt6ZUjitCLSt/9435SqIraEu2tXl5vrL8zAWhuNB01uF92VLLXuY
	 ADgu3w/9cNKLoF4OcPHl/BkEFKDM4pcuop7gxSToZU531nrCGfgiCXupM7O4AklPbi
	 dnTylZCUtfedIN42LFcF8Mmf73ag4QjozSl+0WcfDho05esKwd7POVy+U9BjTbQkSZ
	 FF3jSmQf7LkvQ==
Message-ID: <sashiko-outbox-295524@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] HID: add Lenovo Legion M600s battery driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brahmajit Das" <listout@listout.xyz>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270102141019.129591-1-listout@listout.xyz>
References: <20270102141019.129591-1-listout@listout.xyz>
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
Date: Sat, 02 Jan 2027 14:19:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] HID: 32-bit signed overflow in LEGION_CACHE_TIME_NS freezes
  battery updates
--

commit e662e02bd3a3d930bee41eece7c3eb75a8f864ee
Author: Brahmajit Das <listout@listout.xyz>

HID: add Lenovo Legion M600s battery driver

This commit adds a HID driver for the Lenovo Legion M600s 2.4 GHz receiver
that exposes the mouse's battery level, voltage, and charging state through
the power_supply framework.

Link: https://github.com/krisgfx9/Wireless-Device-Battery-Monitor/issues/45=
48

> diff --git a/drivers/hid/hid-lenovo-legion-mouse.c b/drivers/hid/hid-leno=
vo-legion-mouse.c
> new file mode 100644
> index 0000000000000..54586d8f58e4b
> --- /dev/null
> +++ b/drivers/hid/hid-lenovo-legion-mouse.c
> @@ -0,0 +1,394 @@

[ ... ]

> +#define LEGION_CMD_TIMEOUT_MS		500
> +#define LEGION_CACHE_TIME_NS		(30 * NSEC_PER_SEC)

[Severity: High]
Can LEGION_CACHE_TIME_NS overflow on 32-bit architectures?

NSEC_PER_SEC is 1000000000L, so 30 * NSEC_PER_SEC overflows 32-bit signed
long to -64771072L and triggers -Woverflow, breaking CONFIG_WERROR=3Dy buil=
ds.

In legion_mouse_update_battery(), comparing the u64 delta against this
negative constant sign-extends it to 0xfffffffffc23ac00ULL (~585 years),
permanently stopping battery updates after the first query.  Using
30ULL * NSEC_PER_SEC avoids the overflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102141019.1295=
91-1-listout@listout.xyz?part=3D1
