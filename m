Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007318;
	b=ytiK7upO3cnNTKhJfn4gr1FklRkbYRJ3sXAcAYexbFHV+AbZS1ItuyPEZjPtDFhv6a4L
	 Rfs7Z8fKHE6KEX6zLBGyHiovtpahK9p6GXcVblReN1f2lOUHGT+kR5PT7Ch7lusNCKRHR
	 sVTxKUgKw9nz00+QeJlXI0lhWReyFBdKZ5UHcMsuVc9TShHKk3ot5AynZ1OVU6b+lhw63
	 ojnsFM1h5frBbLjEYb9wK2nYD0D8a+wo8wPwJu430PobdjCwnbnnEAuHqEKHkQqxw7SVx
	 iA+5/lJc+DmbjbeTyhOBfTrgLIqJ9zDKo9wKo/+e7vloecUkH+cp/vTTvKWptqo3d4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007318;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=D5VpQjaKZONHvAQFSTCb8eK7CQ1Hmbbp+NYTwYoRihE=;
	b=VWcuPlHI8PfY1NPkzoAUIhFrk/gg1/ksPrRTxdMRIAf8/OVfG3LYSRo1PpwGs1I+YOAE
	 5tJ91kABXG0LLAvXzxYTWDaQihYqeR8ykhZf7sg8TePQ6e1qjGt5MR/XeZtEBORvkIBRX
	 dDHPFuPHyNQ5DBB4HIrlo1ylgnP6+K/BuS9FV0AeTE10d8ocJ7ktY/+8FOIZuU8Qelm6e
	 7d8mxvfEztoFNez5ac7EeB+Rot8FlpVkMu793olytHOnr+eC9dsROS68JIsL8R/cjQ5WP
	 aX/xp1ZyFOC99r4Bh5buLqEx8a/T8pOr7DgBCB6czSBDQMeqGhn0bYuo8uJCFHO4ljQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVceDUDA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2369606A31D;
	Fri, 11 Dec 2026 16:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVceDUDA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EABF31F01562;
	Fri, 11 Dec 2026 16:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007317;
	bh=D5VpQjaKZONHvAQFSTCb8eK7CQ1Hmbbp+NYTwYoRihE=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=VVceDUDAuYe8kj7V7Bu124xpHo4Rr37EUXB12lu3mFF8MfAZRq51MscmQYtZ8nYru
	 V5BJlzxLab27nnt144f749ojaf29AeVgQG+rLlr5A3oZCu87exE+ME2yGpjTFG/5O7
	 VzgfbPSVZroCwq9Nd+rG81y4vqlcYcZuClBvbf70h4wxaewomYo4Af5RJsNBLxCLTf
	 NhtyqUYXgU7X5bSOC+GCxdUMrtSuHe8QwG2J/6qAKhMp+8uzhcitJs0TyqSlinOL8b
	 ONmEiQeAOMijoOVC8Uv3WgC5yBKajSAuN1df9dX6pTbVIiW0kNUY7+774mUNKJ6kIh
	 JVYAZMIlr5sJg==
Date: Fri, 11 Dec 2026 17:41:54 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Sanjay Govind <sanjay.govind9@gmail.com>
cc: Benjamin Tissoires <bentiss@kernel.org>, 
    Rosalie Wanders <rosalie@mailbox.org>, 
    Brenton Simpson <appsforartists@google.com>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: sony: fix RB3 Pro full report poke timer on
 32-bit
In-Reply-To: <20261115030505.633497-2-sanjay.govind9@gmail.com>
Message-ID: <n9qsn414-75n1-78o3-976o-12q706259nqq@xreary.bet>
References: <20261115030505.633497-2-sanjay.govind9@gmail.com>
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

On Sun, 15 Nov 2026, Sanjay Govind wrote:

> Rock Band 3 Pro instruments need a feature request before they send full
> reports, and rb3_pro_instrument_raw_event() rate limits that request
> with time_after(jiffies, sc->rb3_pro_poke_jiffies). sony_probe()
> initialises rb3_pro_poke_jiffies to 0 so that the first navigation
> report triggers the request.
> 
> jiffies starts at INITIAL_JIFFIES, which on 32-bit kernels is
> -300 * HZ. time_after(jiffies, 0) is therefore false until jiffies
> wraps five minutes after boot, so an instrument connected during that
> time stays in navigation-only mode until then. 64-bit kernels are not
> affected, as INITIAL_JIFFIES is positive there.
> 
> Initialise rb3_pro_poke_jiffies to the current jiffies instead, so the
> request is sent as soon as navigation reports arrive after probe,
> regardless of the jiffies value.
> 
> Fixes: 7245b0017d12 ("HID: sony: add support for more instruments")
> Signed-off-by: Sanjay Govind <sanjay.govind9@gmail.com>

Wow, what a corner-case. Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

