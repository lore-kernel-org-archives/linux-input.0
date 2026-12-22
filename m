Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972632;
	b=WyASTjsb8UhBPxYxFw33cQ24NOLplXvsvi4T/2uFbtCsJPQRrwV/PEejoeYDgpqSwMhe
	 7k53EFHdSLNrVIKu/1M9lnDgraUNvgZ37VTfPt4+Bv3HomiiygapXHx/dymtO0tMGLEwC
	 cmGwPNGF4bJDLbBe2xiT+k7501S0+Nmcr4WvvsmEnUSCVOVucMUyv8r4hGHserYXYAWZL
	 z5iY0sO9FsEBtfDBvOz5+QEP34h+w1hRmmRVCwTxnANIJ7oFXdTXy+eswirrPGusQ+j4d
	 vJCZQAUzFtwdb5U9fHy1FGSsFenSWguth4At04AxaoAB+L9wqpV59x5lyoVAFBCkptQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xyKmu+q9KBx3OZRmt/cBNMICapmDYQ60ACpHKA1apTY=;
	b=Uj7i0jluUb/Hb3Ln93ALKAi3bzqM9Hze3KOMHKhTbm1kMGkHTb+j6+Gvs6Nd6L6RtEGA
	 q4sO4pSvfQ3xxc0igKMzJQnWktevZxlRZYfEIk4/6PpHIAZxXH6IW19ey6XQEeLu/d41r
	 17Pl4tlpXOhijTQAQvvVtT5f761Dh5YIG7ONGZ/ZgiiGBSpNsEDdNbWEe1XmyQ8FLCqxk
	 4z6UJ1Yeb9kub3CtlUBKJTzqBko5CCerNbAcNRAXLKD/7qLwra3tjfVCkg8jkRDJF5WCo
	 OlXmRIp+CO5y6jAbZsjI9G9DHcwhX7dKYtDzTAf5l9lFsIMMxO70WNReCoCGVDGQ1SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jiHXMHTr;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E9E606A333
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 20:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03E9E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jiHXMHTr
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f076c2b102so110035f8f.1
        for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 12:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972630; x=1798577430; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xyKmu+q9KBx3OZRmt/cBNMICapmDYQ60ACpHKA1apTY=;
        b=jiHXMHTrjStZIcpMpvCAjdZsqjUxlm4t8bfpo3jP5k7S/paS9EjaXw1v3TS64M54kb
         DOauHIHLqZsi1wj2qs5tJhoUhnYix6+U4WtUoR28n7pTqawJbsXnH7uvB7UICgINesbz
         lg9xP5Vz6DHsPIOmc6N7awg5hqbm/T1s6D1c28OhSLEqGI/1ZHDiVZRYkJF+cCN6wVSp
         TvjgBBFoRgAdYi6cHmjl/rWS8Ib9W7q7YE3/TMNH1TZ9A7Bu52gwWNBKCkVPatPGlvNf
         CNEXkm+gPfI6xApYdxWjyfsqOF+FEu4m3ESaxAeS6h41U2B5MNWIedGxJIVECMw+Qdby
         K8rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972630; x=1798577430;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xyKmu+q9KBx3OZRmt/cBNMICapmDYQ60ACpHKA1apTY=;
        b=X54xIQ8c+r7v1aio+iiupC+EseakwDtfYlsC+2SZlNtywz45A51XGPxu/u318w4+8y
         tZnXl61+ZcvJhcW/7hQhhQGBQotgejRgRGoKCZaULnWN2d3rLwyng4NlC8YRaBPbPTip
         9Tx53IZzvFJyV+JdPn71CBY3n3n34jJ5Fz0xyxsBVElgDzua4XMtRd2uYT/N72Jl+htL
         Zje6jk54Z7wmEhw40YVERvfmXljvNU9Wg2TAsproRVmEq8y4uoTCHGOIGAkxOeDYHEIb
         V2MY9yje70T8ON3gwSTK1TfyClBPd2bWENNG5A09bLPwHB/NoyV+PmjN2q32CYGQ3HQK
         HDrg==
X-Gm-Message-State: AB4q+uF6cehKcQ3gO1UODmMxAFj7jaft8F/PqANTnSNy8a/q9OGFAxOx
	g7umRW0DdAAzj3tXCt+sAbPS17Mx+QED3lHQ6cXxHH+6WaCl7qs1xEwJ
X-Gm-Gg: AZFdTZeTLYUdWTrvKVekwEygQ5PmS1mbi9Lz99LGywbC3HNMi4ZA1maWqfQDelfDCeN
	n64K7u6stWTCKLff7MAiDpMhFFcOwqgPtqgxitouepF5WwSqAaSfSzb8F96zVF/+C84Rg/Mjnry
	U79gn5vcqcMALyMzGlkxBpBxIvd/jxqaaZSsaAoTN01Qj9A8Vq9iwvdBcojW0F2h2D/pGhEonvP
	UMMM7PRfy/GsitlC+tQm7ZW97Nz6Ucr9F1r1yKvq3DVguTtS/hMaXAAk3SmJq4gETGi6mTIvvep
	KwE3RVabQ1YHYJneY6981yjBvZZIiTY2H8lC4M0sT69J/hsjWuR6oOcqAq8+UKCKOgqi0TM0Tcn
	BbxiAeBQM4TvpAdZ4PxEfkjXCB6QbD24Q402qjsL4VtWGjt0UvS4BjnPA1cXGF3CQDZdBQSYzqJ
	Unw+CcK9JXL4UEEjJFLirARMYvDpkWiE9fZJSb7NnLBi4QO0FIkIFO2J1RQ+yZlR/NaOOaVACbw
	zAvbaBfGg8KLXPClWrS7zubnWJqiBa3aFjuuwy5JZQQKW2egirMbSuP/uktWp3QVTUxsMDVBsyB
	O1eL2z3Qzjq4vEV9aT/BLJigIVzi4D/ttk+9X6Zb7cCFyGhaV60GkKKkve37QydpJ5rdYJZUogt
	9WUoQdUFoA8ZR4LJXr+ro94SS+U/Fa7453R4=
X-Received: by 2002:a05:600c:859a:b0:4bd:8f6a:97ed with SMTP id 5b1f17b1804b1-4bdcf808602mr51939965e9.0.1797972630173;
        Tue, 22 Dec 2026 12:50:30 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm207041975e9.1.2026.12.22.12.50.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 12:50:29 -0800 (PST)
Message-ID: <3fd8b506-2dfb-4974-9ddd-3b93d9cef4df@gmail.com>
Date: Tue, 22 Dec 2026 22:50:28 +0200
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 RESEND 2/3] Input: aw86224 - add driver for Awinic
 AW86224
To: Gergo Koteles <soyer@irl.hu>, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht
References: <cover.1797256849.git.soyer@irl.hu>
 <376da0046854828608e85c15b19d003629b57a7c.1797256849.git.soyer@irl.hu>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <376da0046854828608e85c15b19d003629b57a7c.1797256849.git.soyer@irl.hu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550) with this driver on top of
v7.4-rc5 (SM7550 support is not upstream yet). The AW86224 is at 0x58,
with the reset line on a TLMM GPIO.

The chip ID check passes and the input device registers. A 1 s
FF_RUMBLE effect at full magnitude takes GLBRD5 (0x3f) from 0x00 to
0x07 while it plays and back to 0x00 afterwards, and the motor runs.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
