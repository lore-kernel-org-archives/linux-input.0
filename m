Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797102683;
	b=XWjIvG6ccX+Pijb5CpRu4WIB38kmhGV91r91IX22gxe4R3hftxuo6/C740Ei9VfTsVaY
	 LRQRX7F28jo7d8367qjeCyuk2KUvLssnuVT4GRxOmOrcXQxvubURM8ZzKWCjT0cXSWdRc
	 1p0Ta41gCJ5OVWvruTPaZIQZdjP7f2VkWUGZomOB2bDag3Xx4MvtJi84lw34hs9FijM1I
	 KcKXUJz0xT2HrARQgm/waGzghNr7MSHtPTD108d+cJ7UAW9qDRqHFvC58Y/QDsS8JEnGM
	 uNCest+9+vf1I8ciAb9vGdfowyA0srHbBCo7sK/wQilltrFdhgGkKT7WcGUAOWqiu/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102683;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=qhxyWpRg1sYsdw2SKtNpWkYjbt0QQr8tamkZBENBfns=;
	b=UgVlCLwSWcL7Rzoj0+LssaCcivR6V57vnCxjWE4bE2hmJprpBcjIkCpiMuZNkWylSZ+X
	 15YqWFGBBTtq6WMjBl/KUJg03N7n/fbKxUhudvteFlLL2KtpKcnn4gmOeu1OZ7xjbemzT
	 6uOvL7tGeGuyi9hh+sbTW/XNeVoRFUyJxYTSFg6143g9JmcZQc3CRdxblKFOPQhnoZERb
	 AJGYGH95f0Op9NCPxlb3VF/+Wb+xjRQqdtWwFuLz15NcuAyKcv7Iku+ubwhWYpEqDXnr5
	 +zOuuAKWyyG+tXtuZGgaDBvc4tkHHoc/WBgycX/RkOURUUuZzPlprmOobC+6AeEU6Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=VRKDYdUE;
	arc=none smtp.remote-ip=79.135.106.30
Received: from mail-10630.protonmail.ch (mail-10630.protonmail.ch [79.135.106.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2485606A325
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 19:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2485606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=VRKDYdUE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797102679; x=1797361879;
	bh=qhxyWpRg1sYsdw2SKtNpWkYjbt0QQr8tamkZBENBfns=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=VRKDYdUEHvqi64NiMnH3NYRzgMSwHc9RiJ0QpN+qblcOSw733Z1ekb+xsXztfx8xe
	 jc1CkkhfkzVogL3iv2vBtWO4sl1Yal7P+viMVX9h2P395azr+9T7ITAX39f59SDyrd
	 E051cBp+xO7SkqOgRFAOK6PqVJZuiDVGLwxdT6ycse02VC7WtdLhZn+Jkg82ZUgtcg
	 3RUgQ7v5ixiS0qagmU9C389mXB/AK5hvMBPTZd2M6pLXb0XUj91Vmos6LNfBYRvIKa
	 g5y62IgGmA8dN4vQjd6q7rmjOkASb4DXmR2oFkbCR/J/aeekJMt4kahDyy4s6vHeIe
	 HVPAMzbKHUvlQ==
Date: Sat, 12 Dec 2026 19:11:13 +0000
To: jikos@kernel.org
From: Benedek Faludi <faludibenedek@proton.me>
Cc: faludibenedek@proton.me, bentiss@kernel.org, linux-input@vger.kernel.org, srimanachanta@gmail.com
Subject: Re: [PATCH v2] HID: steelseries: Fix battery reading on Arctis Nova 5X
Message-ID: <20261212191108.1516442-1-faludibenedek@proton.me>
In-Reply-To: <20261208195633.186345-1-faludibenedek@proton.me>
References: <20261208195633.186345-1-faludibenedek@proton.me>
Feedback-ID: 192294384:user:proton
X-Pm-Message-ID: 5928a2c5f33b3cfa410b036fd167e6c6f657ee17
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Jiri,

If you end up applying v2, could you please add

=09Suggested-by: Sriman Achanta <srimanachanta@gmail.com>

to the commit message?

Sriman, if the new parser looks good to you, a Reviewed-by
would be much appreciated.

Thanks,
Benedek

