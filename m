Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830450;
	b=3RZL4QfQmbSRj8+5MZv+Tbeevc6mKZF2TBvCzpvt7NKxbgnV3ymnByGPWkdNRTUB7Lwf
	 wmIb4A4mNnRHHX30rwOaHkqanE1mZ596B0OV3IN4ITy6JxkdUtbnpKZIjxQKrAsumwqHe
	 6c/FN0MCJny+uZlS74M7VlvPIj03RtnChA9sqBWgNlPBcHQNoqET3n7OdvyfzWiniE7rx
	 ra0N0ChDZAC/SFV+l4NzoNHXn+BQlnqpDev4nm1mWDqh9uHj1wYQVJqkRdjDIJ/C0AWyY
	 7gRnWg2nDPcSBZkMl5IDS2In2BeAUy2DNYvUzBTXvhLIrxnZ7py+RjghQKoRY48QxPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KqZ/3s47mKnEJYvB57EdKfP9XujGWhP3W2Adis+2K+8=;
	b=nOvzNyiyJiZbUd9FwsRsoVN1lf22jIcqR0C9ejUYs3DpNI4q25JKC1qFQwLpvvDg/90U
	 jW3wO2r1Z9PCLE4Pvr+QWf2zO+ynvBj6eBhuWHLfyxtYAnXbHQIxdE0O0L4eFm5uNE+qN
	 9WfjRgPeWU2VIPjUnMgvYmo/gurAmNwkSmLyTm8gLdJWM3H7+Mbe7Zs/NzNLxV/BQBkzB
	 G7OEtzyobdKx5JXUX7jX/fOKyQLjs1kz80i0ZoBl9uzZsQT0qFNb2rbg1nqNTD8k+1opV
	 QcLGELsJbIVI/NSlJq5AtDOgFfYc3kJCNY+QMIWE/6PkFfMTwcHZlO+0oDwroX4H3wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diCKmUEp;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6904D606A334
	for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 05:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6904D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diCKmUEp
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so8201819eec.1
        for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 21:20:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797830449; x=1798435249; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KqZ/3s47mKnEJYvB57EdKfP9XujGWhP3W2Adis+2K+8=;
        b=diCKmUEpN/Tq7IKq5HebJjdPS2H+Kwgp0EuHF7+sfLB4Nh6H1nQtycKaiYNOC2u0ni
         dvMoB+W/fSzAGydKPh2rlCKQWCdnn2CGCmiYlnotqaAOUdxy4E5//NvSAc7zwu6ttF23
         DJg9dmL+Q44etPOZXNXoA4MRj4OEdH3u7I+iiRYJ/+N4YEFfC0Sr2AEdPCSwFZ2lesFH
         b8x31BaUK2MiMPhZ8bI49glcN/XvWxTy2MxSj0KiGWWOSN4zNJ21r/6041yqOUUnidJX
         pxtohkWQ9JuBiQIacLmRBZW490Hqih9pbGpuW6nG4OwRcL0QrKznNTa1Lye/pyovDd9P
         tiwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797830449; x=1798435249;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KqZ/3s47mKnEJYvB57EdKfP9XujGWhP3W2Adis+2K+8=;
        b=bekrfT3B/5IafCJmo5j7LOekIZZlim4l6wpy4ndIl88/b7G98pbTotChCKvWWxxOyY
         /H3EVlYCyzNwNx4yEh5WnQCN7G6JTHd2eA+9d3gnToPgh3JXNGp94+QJMDI7iQMgdgMM
         li5Pq5WkET55US1gIwCnS1tWLUJrVRxTxBOY2ytl//hU+hE6ShUAkNID3EfMW6uZkkyd
         Er2dFfvswAVyQaCFXLlvP3zPkJh6Obz2VPQsUyuTonLNrvUShGACrriqRoYiqUIN3+1p
         NYi+wD2EAO6G4Kvyoi+ZQNbiEptd3SuarKJFITZFqXzDxejSaYnxvwmOivTVWYw0GvcY
         5t1w==
X-Forwarded-Encrypted: i=1; AL+hErE74zGNP1ZqgJMSpzrji92LQfsdvr76gvAwuOkHwcMDtR1ULQhlDT1CJ3liWlURoi+jNkSidhxGLp69JA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGCkf1MIClZpPvVXTI+Rh2r3U7Ip43KyMhj1+/HJWeET/r6OAC6
	yYkzthxNYzCi7L8cMPKBDkodHySGnLb1ow/b5zY+UlY6BEofk4abNwm0
X-Gm-Gg: AZFdTZcD/e/AR9MaD3gM4GStv3724Js2YB23sRKjcQUkewwPteNpyFUc1tyA2kvCQ3a
	l0a43VDv3zQig0ga3XH6oNjGZsYUHuc6c482t1YoTD6jBz0/CtqN4b2pGBmcU/7Hn7EB8dJyK31
	B7KR0Xmkjb6SNe5qvLoBwolInTFG1zHOm5nSElWg+iZ85P9HPHYTvnkYipQPD6u8DwdS0oXylyk
	2cBJjWlscQhv7yg1MtyU+6RkNhDYGefaQq0mb7wI5ZNerrN6RWO6Wrn5QM7m2ip5TzkBDKKO4Uu
	vWNCLkkR7uDeiLyHV5xeBFO4LgXj33IyjvAzehODIeLsmRCAJKURXLQt2eotDQJirUuI7EFmz8l
	LoFQAz63rKaQGze9kHYekuX8pEIA0yeTYOBNBC6svb1HmR6ftg4fcFeRtfIZ83nWoyqWb2w1Bem
	gOjsmedfH+pZcT9jHbiZXdWWcZHMYBFTl27jx5VTJFIU9R6FlPKq15ZHviD9dGLKOcsga8sqeuK
	nnMHjLus8RHhm+ju139Y0ZDoCRUnejzYtCMQ97tRSWXqK82fTebF8dw5lMUHIN94usfZe7psn9j
	Ufdqgl3ateO47mytpoR1vvrMDOee2fW7ozex8JiLBVD45MonS2g2pEzxdCFAsad8/7349hB341q
	St94EVawD5/rjccVQ
X-Received: by 2002:a05:7300:578d:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38a9cfd8ff9mr9049966eec.31.1797830449390;
        Sun, 20 Dec 2026 21:20:49 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm20968186eec.3.2026.12.20.21.20.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 21:20:48 -0800 (PST)
Date: Sun, 20 Dec 2026 21:20:46 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: jiangtianyou189@gmail.com
Cc: conor+dt@kernel.org, stephan@gerhold.net, krzk+dt@kernel.org, 
	robh@kernel.org, devicetree@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] Input: tm2-touchkey - add Samsung Galaxy S6
 (zeroflte) support
Message-ID: <ayi3Hisa8TIbLTO6@google.com>
References: <20261220-input-tm2-touchkey-zeroflte-v3-0-bffffa0a47f3@gmail.com>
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
In-Reply-To: <20261220-input-tm2-touchkey-zeroflte-v3-0-bffffa0a47f3@gmail.com>

On Sun, Dec 20, 2026 at 09:05:03AM +0000, Jiang Tianyou via B4 Relay wrote:
> The Galaxy S6 touchkey controller reports two-bit events per key in
> register 0x03. It shares the TM2 power sequence but has no TM2 LED
> command interface.
> 
> Changes in v3
> - Drop the private key state and suspend-time release loop as suggested
>   by Dmitry Torokhov. The input core takes care of both.
> - Keep the binding unchanged and carry Conor Dooley's Acked-by.
> - Rebase on v7.4-rc7.
> 
> Previous revision
> https://lore.kernel.org/r/20261218-input-tm2-touchkey-zeroflte-v2-0-3fd597b5c092@gmail.com
> 
> Changes in v2
> - Ignore the reserved two-bit value 0b11 and emit a sync event only
>   when the controller reported a valid press or release.
> 
> OpenAI Codex assisted with the v3 revision and local validation.
> This revision has not been tested on hardware.
> 
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>

Applied the lot, thank you.

-- 
Dmitry
