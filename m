Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128674;
	b=sWnztMcQQ85S7pdYuRQajwtJxD5jpXzIB1aRd0MMgsR3qlO4+G42IFNeGRCiZaCIKMY7
	 UG6fUWVprcquMuLLfIMJaemLz6bnmbOG2UZ4+hnT1sog7tqdRrWyAJ8sBFzaRRTwQuAv9
	 94Znh3PNpmLCCuAg3JkRb4edoKxbJljk9v+Xv8joR2sPV/uG4jzCFNbxBD8JoQhJ2s1lO
	 vGvFoW1m2/0uSuMOR5Y586dKsMDTXmBlqQMHNjl1SaZnJcC5YJoOKxxA0mW7XAZ6Vok/z
	 dDoy0lqYTx9Buy4EOdvzWMqLDP/CbYGhs/BxGB3tM9PPDV/Iz64P+4EqPJLYE8RiRlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128674;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=DDZKYC1B14XUx+CAV6cYTvmPa+ROycU0EFLiA9YUdDU=;
	b=ZUYo4OwCTg+3kmIGTdfZ9hI4CGhoRzrmFY54DQp5fVcXr+80oWuHdt2dwuhJZe6T0nbL
	 LOXbuxYtgYR9PXWYT7/FOC8Yzj68yV1HzzlS607MlejG1vUwuo3C4tIGAW/KHTZ/N1yaJ
	 u1Elug/JK0Crh12PDgcvz0JuRs30unf6nTaWG6uTKKTPskWIY8dL2aaqq3P+i9F9RQ3Pv
	 7x72y2OML59MZ1OI5IEuznc1L/viFslH2BcvMpIDXEmSCLRW6onhj8JqivnRGRNBJWVtV
	 aiX5M+XRP/U9rU/przNLvLjEXWCUvK0tsCD1WBg/s8VKJpNsqnGLfnyJPGn7+ljhF8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IryLF/Zk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7686F606A335;
	Tue,  1 Dec 2026 12:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IryLF/Zk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 836721F00897;
	Tue,  1 Dec 2026 12:37:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128674;
	bh=DDZKYC1B14XUx+CAV6cYTvmPa+ROycU0EFLiA9YUdDU=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=IryLF/ZkQB6DdXiD7+lkkuuPcjubMo24uhKWy5AfzrwleqL0w/bVf3QUeE76fCl+y
	 FJHosqlT0H58UhrYUQi5jnje2rahMpVijL7f5TyTCD1T5K8b7PdJ5Jtfs1O8bKQeCh
	 OTBBazV6nR9miRdgWM6pQisdbDDPRNrZ6oGdncJ/6ADinabkoWm52+NsXihBWAOl50
	 6A31Vmj+1T5Qeoqz18JKTf7vueIFPMqGbFQ6hmZ7J++h00y02pm0MT2XXsDmhhjz6c
	 s8+p7d/vGB6F/GGqSV3ma5LCge6TRwm2Xt1brBqTuo42r1aqF1xjvRKUI/lGD+nMMv
	 MRfCFhTyHJLdA==
Date: Tue, 1 Dec 2026 13:37:51 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Sander Ventrup <sander.ventrup@gmail.com>
cc: bentiss@kernel.org, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org, Sander Ventrup <svp@uxvtechnologies.com>
Subject: Re: [PATCH] HID: quirks: Add HID_QUIRK_MULTI_INPUT for UXV Technologies
 SROC X1
In-Reply-To: <20261130073613.2706-1-svp@uxvtechnologies.com>
Message-ID: <sr00qo4r-8n23-43pq-505s-3017o2307077@xreary.bet>
References: <20261130073613.2706-1-svp@uxvtechnologies.com>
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

On Mon, 30 Nov 2026, Sander Ventrup wrote:

> The UXV Technologies SROC X1 exposes both a touchscreen and an ambient
> light sensor on the same USB HID endpoint. Without HID_QUIRK_MULTI_INPUT,
> their report collections are merged into a single input device, preventing
> proper separation and handling of the touch and sensor interfaces.
> 
> Add HID_QUIRK_MULTI_INPUT so each collection is registered independently.

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

