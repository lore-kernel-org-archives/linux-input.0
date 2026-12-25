Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185186;
	b=KAFGVnIcfMHZOh/M8axtgLPhwsMM5LgvejiHpTDy9QK43i7XtFr56W0+63S20XsdJe6V
	 2dZAfrrbKgQrOP4Q5iZDKpfOkn+zzCnctCOswP++R/V1HajnFqVyic53PJlodWccRsDS5
	 bGUAStu8Lr+cVoSWVzfjKZJnpFHDD2ddgaTClZk77G6HEYm4AVA4B4cBxOT1Ut+hvpJSt
	 sVZ9aAacef7JRXNI8SwAwpv767z4ue+cc9X7nJe1DFdzRI+1oykXb/9/dlyQIOst4tnDD
	 y8sKZfVRkqzZJn36o8cdBGU+B0i7Gn32cbj5eFLxM8wjKABTQsb/N/2KGXjOMPqWs6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185186;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=oxvJpCbI7/s3J12wH5XeFmTjjqdHaPuYByGlrNKVPfs=;
	b=NCrrf40JSvETfhRhssnKgcjt5++i6tILuB3WQmrlLvhU88v5Kmmsz96KsdoR+i0G+kCD
	 x1Z1wJRLpNSt5K4ZS6oFtmXgTqf6rFqrb8rEELwnxeN958T2vG0uxgy5hoMZeIv/oS+iB
	 Q6/qzVAkUxdncgEokfQat9c/GzzCBXNnuokGbZX4dJb+YVNpSJhE/cV3ynr0GdOjv9vr1
	 u+7PislsOMtEiCDyvC1Y4b5lU1kyaL64khOl9vZobI7D7gUEvrhDYpIeeBJycDA+kteN0
	 gSuE5uHDdhSmuaAtXpEM6HptVCnl3fZ1B5HsXOyqeSrpkxTK675Fp3Rvy/eINgLxriw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=INOk69f2;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF9F4606A31F
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 07:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF9F4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=INOk69f2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1798185178; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=oxvJpCbI7/s3J12wH5XeFmTjjqdHaPuYByGlrNKVPfs=;
 b=INOk69f2L9YZ9y71kR9zI7Xw0ZIvLUFYlaQsPVDSwSZ+p8BgFgrupnRIYvU40ybD7XGXT
 3fYmBoT31MZhbr9VY9/p98L3r7z4DiSQp98WRQajCbsv15/WlsAiwa1S/6DnNsIlsZK9JEu
 LXfSKYaIzd1AwNmNlDdJZSRYpYeLWPIwBNQPMP40bFhZACGZJ8XIlB4npdjwuUhMsq8f3uo
 GblG57cL/HvdOtvcMsiWe9XTAwPMCz3rctaNF0BneowNor1b9zZDFAfsnmJJIzl7WJxaHvB
 lPhHTO0wHVMBxg+KmPQsQLSDZpTjmNgI2AFIiqDcNELvFVRFEfW14GWhcI5w==
Received: from [10.47.251.38] (helo=localhost)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xh06e-FnQW0hPvLrG-mxem;
	Fri, 25 Dec 2026 07:52:52 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 25 Dec 2026 04:52:49 -0300
Message-Id: <DNTNFYK9YAQR.1EIVDINKTMU1A@schn.dev>
Cc: <brian@bmak.me>, <linux-input@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] HID: hp: Do not report a battery level before the
 headset sends one
From: "Sofia Schneider" <sofia@schn.dev>
To: <stefan.ghetu@nxp.com>, <jikos@kernel.org>, <bentiss@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261224161627.2452003-1-stefan.ghetu@nxp.com>
In-Reply-To: <20261224161627.2452003-1-stefan.ghetu@nxp.com>
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540s2DwT6HdiC
X-smtpcorp-track: m3MPjQZhJVGo.5MAeC4oPLfim.eLNi7gXdt5a

Tested on the HyperX Cloud III Wireless. Looks good to me, thanks!

Reviewed-by: Sofia Schneider <sofia@schn.dev>
Tested-by: Sofia Schneider <sofia@schn.dev>
