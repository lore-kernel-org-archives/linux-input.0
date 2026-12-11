Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007102;
	b=wCRUvwQ5i/suX4K4ioboMIf7AHNS/94aZUN4ec/HtOYfNGdVV9FdQfen4pO9VdQ7JJG5
	 dEgecp+KmKh/RIaAyPXYd4AJ80Llqt8uYIBtrCgXPo0mhEhj1J21UGFyy2xerjX3XHd2d
	 CVrFnhbLjjBjGBaZTN50jY1zFHtslLN1BqoKk91xdkh1sFYPFl7Zk/1Ztpnm0cZC5t+7o
	 WN6O5ByWOwcuMJna7AFXluZJRkbHiaZeYSJ+TveNOWJf9Aq82ReW6fSNPM/tuqiZ3Gsjr
	 g5F6K13XWwrYcJ93SMNBf2A0Hvbeb4lKgxFK8TLT5vrTEGbB8+DLLTzPol7JwhCe0QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007102;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=rCHNF6BHPa9wj2c5BHP7ZN2AdYcgNs+mgCeuU+lc66Y=;
	b=4u2/92h3vh5+KMu2kXul7UQH4CJqtmvRDlZujuPbWpQo0hrzmnA7KgwjhELNxZFEwWZd
	 8loEoTbFtp0HV5epwq5v+p+vS32uGTFtMU9vM1ku8GOh9qEX9dMWvsclM2b643L8bTV3L
	 QnzZmFKBcMedp6+c2avtxvvbFNPOyk+kNI045x5HcfgsiNTUnH2pP55WyOU40Fm36uy6j
	 s0fEUUVrZE8jAWT6QIKwH+qcShpBc7hzfouULlmMaw+JX1lal3qCqQ6jrCOMAag0RTcxK
	 7MDOoFNSBuV5WBI82ACXS07VDaA7HC1TrUDTENkG6N85IZMb7wr4+wE4tJ5VMfA1Bbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="buc/k71q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42AB0606A684;
	Fri, 11 Dec 2026 16:38:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buc/k71q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C7811F01569;
	Fri, 11 Dec 2026 16:38:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007102;
	bh=rCHNF6BHPa9wj2c5BHP7ZN2AdYcgNs+mgCeuU+lc66Y=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=buc/k71qQXvZFiNZZ4vCveVO7K7e4nSO9B8f2ZSoHzmuL/48Xb0tuznUbqd9Cn0i0
	 VyjiE+h6EN7jsfMm6CebPWnlrqUGA9eAKW+09zMCHd7j4W5sasCdkaJWVMVnrU6lHr
	 FKcHRnHUSw+wW+MBG425gc4aHF2WB3wo850WN+w5mclbxTSxO0Uyi+YDJ7knawYlVl
	 fGbpD0jEnPWwA2v2tZfpi5hrt7vx9UsdVsXVv3GRW5IWRzB4PaC7POzHN7bU5O8JRe
	 4H+pP7whhwiwuqB4irb5QZINQbEEoivs+CQuBVN9uh/jsV6hAGd4XabBT+iOkZPyBd
	 jK4n8U6WpUcSQ==
Date: Fri, 11 Dec 2026 17:38:19 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Haowen Tu <tuhaowen@uniontech.com>
cc: gupt21@gmail.com, bentiss@kernel.org, linux-i2c@vger.kernel.org, 
    linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: mcp2221: Lock GPIO request preparation
In-Reply-To: <A2AB87D20090642D+20261113015643.1435503-1-tuhaowen@uniontech.com>
Message-ID: <028oo6s5-nnpn-7qsn-0os2-q6376p7qsr35@xreary.bet>
References: <A2AB87D20090642D+20261113015643.1435503-1-tuhaowen@uniontech.com>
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

On Fri, 13 Nov 2026, Haowen Tu wrote:

> GPIO requests share txbuf and gp_idx with other GPIO operations and with
> I2C/SMBus transfers. However, several GPIO paths modify these fields
> before acquiring mcp->lock. A GPIO callback waiting for an ongoing
> transfer can therefore overwrite its command buffer or change the index
> used to interpret the response, despite the transfer holding the mutex.
> 
> Acquire the mutex before preparing GPIO get, set, direction and SRAM
> requests, and hold it through the response wait. Also snapshot the GPIO
> direction before releasing the mutex so another request cannot replace
> the result before it is returned to the caller.
> 
> Fixes: 328de1c519c5 ("HID: mcp2221: add GPIO functionality support")
> Signed-off-by: Haowen Tu <tuhaowen@uniontech.com>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

