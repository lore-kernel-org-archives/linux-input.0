Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518790;
	b=NhwUeRl7nLkFvuhevfP8z++Ly1FEHhnjiUnKDkZjpw5VZVOOFg3ocdTtM0grqHNY2ort
	 Ok6WO6oSpdaA7v70lbIoE2ejagZevL1QsmORNG5BJGhofJ3Bdj6oeIJBm+qJiOWRhHQ53
	 ueWpt/blF03hINMKQgdDvGzmGHaWObPvwtnGb3dSTlsMqS55wwk56jvYI9yZf0zpQjLqh
	 nJQbF6a3IJlnDjKW6YRRAgQqM7pLfZ5QfEjRCxJLUXQvGQJ0MptHgVuiIu4TpNUHDv1W3
	 tJmKnjkE/Rg9bmsXRs5mWoRUtVi9Ezwg+FPXJu4UflKkc+REGyR6i2rwuy9UOzxWy4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518790;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=/P2s7Z6z3MFIAmmRQL/jtIDovAH3waQXgiM/nXqCosI=;
	b=0qlopTSKbDEFiK8bAflVyOkyICnBGDfP3bfH1fw5QdWLZnpjM3Eq7dBrvBrdUolpUxFc
	 O/Lzgzffww9bNZ1XTok3sbnX5I2vnj86mSMBLV1m2yW3O2mCA989rPsuWBMy4Vz+x1np8
	 gjAaWb50XxP5Zlkzg9+D/Ri6KkvQ8HBHm8fcymALVBcfcRx2xgb5dQK/Szeps6+h9JC7e
	 If9uv0i5/WdwYgJaVruP/3SWCEY0t5VHcb0sLHwXBo4HDX2lVLfAfFE49inzfDlTHEHiE
	 Yzr0v1LAa0RHgxXzOn0UzRxFYGXXHUAjoKhxKqyBh/6IardUwqFDzALyqCFaWa2Kw5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lTibxVJc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 862E0606A32C;
	Thu, 17 Dec 2026 14:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lTibxVJc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 849021F00936;
	Thu, 17 Dec 2026 14:46:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518790;
	bh=/P2s7Z6z3MFIAmmRQL/jtIDovAH3waQXgiM/nXqCosI=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=lTibxVJcfJR4PTpZ4s2t4YGXHm2E+F14b6EmkZvjB548JwKWSPBZBWL63EHxxZzUu
	 GTWzH+uaU8Dr7ZJtE+IlQFP94/T3pZukMn8ia/wSgcHkudluDfWUiUee7ms71BLZTz
	 PDcgTjpA832vGpGwYJ5ODhIzjXJwmucqmWTRgl1tQZvuq/MswrrbIQuija91xO3QsU
	 xZFKzHi/1fefSsPSQdyZNBvK+b+ogzIiou3OtOgv7uNerfPQeo9u818wB+/FvDPYJc
	 jWnepxVh9XNrmoREcaT+fOatAQH1anQMPeaybfWTR2PCjaomWgZ3m5UMfhZOpZSUNf
	 MhjLEMPTG67vQ==
Date: Thu, 17 Dec 2026 15:46:27 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Even Xu <even.xu@intel.com>
cc: bentiss@kernel.org, srinivas.pandruvada@linux.intel.com, 
    linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
    Rui Zhang <rui1.zhang@intel.com>
Subject: Re: [PATCH] HID: Intel-thc-hid: Intel-quicki2c: Fix non-functional
 touch after S3/S4 resume
In-Reply-To: <20261217025048.1432963-1-even.xu@intel.com>
Message-ID: <42pn76r4-q143-6qq4-54o7-p7qn373n8pn2@xreary.bet>
References: <20261217025048.1432963-1-even.xu@intel.com>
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

On Thu, 17 Dec 2026, Even Xu wrote:

> Explicitly call the _RST ACPI method to reset the touch device after
> S3/S4 resume. This ensures the touch device is properly reinitialized
> and restores touch functionality.
> 
> Signed-off-by: Even Xu <even.xu@intel.com>
> Tested-by: Rui Zhang <rui1.zhang@intel.com>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

