Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126615;
	b=EJkc5NFKgSC50jQRpOlpakY4rqzIu5cfSjtZZgMMtuZUni0uRI01bM0kouRS90NDSuOp
	 M8O4/WCbclv9YcKDfzufwts5MG+lfn8qb/n1uKbbNUJRZYMWBt3eLlRH/fNkabhMAq1sC
	 kH8ff14W7bJ6R7Rq57km2o37b6s10XKUWuEsS92VFbIsLb6DOgONWDn43jMjtJjp8UJIf
	 phnoQknlUsjlYm2MK7YsXp2ggKlazlaqhhKdHMFrQwBuwGq+UVa7XcpV2vOgHQLWu0Zt6
	 DkKjs4DHZ9i7f2TBYEUAzuO51cwjRLFjEr8qYCczW/+twM8hTLajt/Z2FGcHsPuILOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126615;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=frIlgdQMcPAX1WIPL8FLPq2fnDFUNvhhLCffKdJsEJA=;
	b=W+VMBZwtXavIFPRhRs+1HjSOi+Fq2HxVhWwfTClnHaxzMkipLZyfEYyjVii3XnGzEE1/
	 +8ozUhcku3Oj98yEEv/6zohoheTR7VA9ppouhXe7bOKSOLYKfgKingwH9l/1HVjyUMFy6
	 F25CWtXGlVS6VWeKQ3w1xHDmoFfLpOPbr2UlISSNon/Tj2NtCHHxIF2CLkfAYkjk+HT8a
	 fLGRBENz67BE5nsorhO6bRdPbR96wfRjmQ7Nk4tQZQ5gz5UCBvr8YKeyJixn9FP+oRjFT
	 e+50TFYOKmfbcFf5DDmDmsACHiIw62kiWwtW++uMYxfJjyPgsl3x6Q7mGt+foU3cLLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CnCRDtSi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B685606A320;
	Tue,  1 Dec 2026 12:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CnCRDtSi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8527D1F000C1;
	Tue,  1 Dec 2026 12:03:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126615;
	bh=frIlgdQMcPAX1WIPL8FLPq2fnDFUNvhhLCffKdJsEJA=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=CnCRDtSiW0tCm6A8FiRyqRcs3NfPo6n2/C5M3jsverxEKoSU9jMLoZBb0hxEsXvFk
	 pwPgF+qg4zd21Yhdohb6tK3JU29CtU4KVFaJWmg/AMbjUAADTU27ZCFLHoZ/Db7LG1
	 fkVkVTT/gqJiNlnGVeq4CLNkhaTTlbu/PMmN6ji7Tsib4fIc2fSe3alqW4SGV+po8p
	 7bK1Wet7bZwkzmoeUYovODH1Yu1bT9viwn369mxODz5CXSGryTsUIRxVL9czELTnWH
	 jfQhD72RwoTL5EfBDOZn1RqDnmczD8kGczp3rxKsn2j3qZrHM5rXlSwXcYY75OZhM9
	 mIaqU4Y0Ct8mw==
Date: Tue, 1 Dec 2026 13:03:32 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: George Karagounis <taterraster@gmail.com>
cc: Benjamin Tissoires <bentiss@kernel.org>, 
    =?ISO-8859-15?Q?Filipe_La=EDns?= <lains@riseup.net>, 
    Bastien Nocera <hadess@hadess.net>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org, mail@taterr.org
Subject: Re: [PATCH v2 0/3] HID: Replace deprecated
 create_singlethread_workqueue
In-Reply-To: <20261028200839.202670-1-mail@taterr.org>
Message-ID: <6o0q3q43-sq59-11o4-6r36-q874qq358869@xreary.bet>
References: <20261028200839.202670-1-mail@taterr.org>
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

On Wed, 28 Oct 2026, George Karagounis wrote:

> Hi maintainers,
> 
> This patch series replaces the deprecated create_singlethread_workqueue()
> with the more efficient alloc_ordered_workqueue() in three HID drivers.
> 
> Changes in v2:
> - Addressed Sashiko bot review regarding WQ_MEM_RECLAIM misuse. Changed
>   flags to 0 since these queues do not participate in memory reclaim.
> - Fixed a critical format string vulnerability in hid-haptic.c by passing
>   the format string directly to alloc_ordered_workqueue() and removing
>   the unnecessary kmalloc/sprintf.
> - Verified runtime behavior by compiling a minimal kernel and booting in
>   QEMU. Confirmed successful initialization and safe HID descriptor parsing
>   via a uhid fuzzer. But needs testing on real hardware.
> 
> Best regards,
> George
> 
> George Karagounis (3):

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

