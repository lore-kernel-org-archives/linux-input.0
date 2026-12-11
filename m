Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007972;
	b=UcmVw9Y2sB/sG3GGWSV8xZu0XedpKQKR92pdeL+DcPg9v3ufkQDeAp9MljP++ilDBPus
	 NkR2g/d3NLlmf50COkdechaKzOBQEAy1pBomNSbdwt/TqmZNFdCm1w1xVQONAbPH37haG
	 xzz6lvYdsk44yzWZbSfXC+WzOb4oN4aMpLLTpUuvzomrtY+H4fraw4fmcTBJn5Db88CBf
	 nNqRXeh5gHaklF5e01LBtN7RMJLLTMc7z8abm76QpKVO9GyuM2ozz4+ryzhJoWrwbrYUT
	 G77GVX6IixYxmSJZqElSJuQq21aR4Ib3bbQM/U8UqecEjrrDlYSn/uGW6xUlNZHrxSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007972;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=TolesaQobVfDgIiqtl+e+ruu16YfUUZL/eExHGMtclc=;
	b=uAzqkzeBwuCX1CPf2p/Xz5qoqP40trhjfefWHHekXCkOlpMPocD5XFraPoxzEezHM3MH
	 ImbWdaSotktwYM7jIxzaQmC8yHMcQX5wOLb83EpmC27uvqS8/UwQ6b91XlbKFM4D0abeO
	 TITMZJX9QoFuuABI2fs58NYKMqpbZ0ZD2AEK3sEDzfvtjoiCkUmcCIzxCKDxRNL7GTsnL
	 xWrkweqaPJ+khG9tP/Vte/UnTuB68xUrfWHA9ZvWS667plfeQW4dsYSQuKj71crX27VwK
	 JlcdRJYi182osSEWBsTMdP4wp+dOgI97Dd85jlNzAj0Udyg90XmxvhMQi+23z4bBj+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsWIkTXm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B31AF606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 16:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsWIkTXm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD1681F01563;
	Fri, 11 Dec 2026 16:52:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007972;
	bh=TolesaQobVfDgIiqtl+e+ruu16YfUUZL/eExHGMtclc=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=fsWIkTXms8iQ1FrY/CAD1R7vRD8B159j1l8rFwRNq1zWMiGTGMytUsyQyCS5VlFLY
	 CNCp12+qkHocPsm1eApLkK7yvfgyJd3+x9r5oiQANwFSpUXUWl9s0/SaNMnOgO1qm4
	 HjU14xBwFZTmezbD6hxIfSwWSRHDodZDGJqT5C/PAWjIJZ3sRDbHCXhANstK2E5B5B
	 09AZ2pWYM6qNPbN12UgUYerTglURaR0QVkYWWy27vOKryNHjCJE4mN+gXqVcX3SKEG
	 CsM1Xkno06if+UYUYH8T2OZZpWCvB3O1AsE/0ZwvopgMF0xPoWcy7YEkr6SW6Zr7Ft
	 b/3hoQ4ia8B9w==
Date: Fri, 11 Dec 2026 17:52:49 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
cc: =?GB2312?Q?=D0=BB=D6=C2=B0=EE_=28XIE_Zhibang=29?= <Yeking@Red54.com>, 
    linux-input@vger.kernel.org, Benjamin Tissoires <bentiss@kernel.org>, 
    Hans de Goede <hansg@kernel.org>
Subject: Re: [PATCH v1 1/1] i2c-hid: acpi-prp0001: Fix the OF ID table handling
 and related
In-Reply-To: <20261207092912.3667738-1-andriy.shevchenko@linux.intel.com>
Message-ID: <71p33ops-o39p-ss68-8n5n-548so4rnq556@xreary.bet>
References: <20261207092912.3667738-1-andriy.shevchenko@linux.intel.com>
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

On Mon, 7 Dec 2026, Andy Shevchenko wrote:

> The driver has a messy approach on how to handle enumeration on
> ACPI based platforms via OF ID table. First of all, the of_match_ptr()
> is a cargo cult which is not needed. Sashiko was even right in the
> assumption to drop it completely but the author went with a comment
> to shut Sashiko up with unclear reason why. Moreover, the header
> inclusion section is a mess, which needs to be fixed in order to
> have ACPI and device property APIs available. Fix all this here.

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

