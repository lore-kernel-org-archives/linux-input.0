Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007147;
	b=o/gSJPJ7eKOG8KsRgxQpV/n7u1f027ZOeU0AxNUCgZmuJ9YrcPKhN7OMJLqYV3xGP+ht
	 5NNieeLR70hyg+zzmRpKHHzviAhPyvSIsUUMcUVN0k9lPUhc61AqEVBbpQBwolfvQJKM0
	 NQMIrCg1cD8wPIdFg48OZ0xWCxkiEq3p66+uVxuheqlfXFM8NQsxXnSd1HNRz7/kZ1o1C
	 5Z9aXnxDSsx1HPiyBmlVw87nrliIo51Ih9xUUwwBjgrhHtfwjg+w4kmrTTIxNv95ygqG+
	 kQvK52g9o7FdWw2f66Aj8QSogn01U37vpzfNLhQdey4/QIlOZ8xqVoTbbeIObF1WXxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007147;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=d7MOS8UwqrsAVqVY5IZ7qgp6Tm8dS2I19RoVxsbzLJE=;
	b=hVNJQg+2x6EMQZbWHwcI0RyjIGRtMq61nr+2KqxxQFVW5jF7UAX9or18XS6XnKRzh/kk
	 R6/OPiBDgXyge4KFxlEa/EffkknXe/N5jgjni/W4X0TBw/2iNXXqKJAqbwdfvFwtppmuw
	 zWh0W7X8Pmmi6xVThz0bVGc7Bq2144dZvmsFwSXKx8HfIpS/4trCj/GcedXMGkTOjhiPd
	 /pdrQ0LmhHFUXXpnNnlzRhHfUL/KS5puO7GkkK3wPwA1GR3xTC6t12ksV4Ved9yu8YVR5
	 nrNoVJbnswsPPKQ8kc+e5DAZtgWN96wXeZO9Eko9kIHVyS79XOopSFjTyibt8q6XNEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GjquMLvc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97FA8606A325;
	Fri, 11 Dec 2026 16:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GjquMLvc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99AF41F0156E;
	Fri, 11 Dec 2026 16:39:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007147;
	bh=d7MOS8UwqrsAVqVY5IZ7qgp6Tm8dS2I19RoVxsbzLJE=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=GjquMLvcl59dUg63slLLNpUMFez5odaRgTWkKieVUIzk0+aFm0oVOkfSB+NArB10V
	 7PyrJLH4Frw4D16AJQEpFhUMvxkc6tcsAX5YBMLf9+4Wm/t7PnlvGQ1dbRP7f55TIR
	 Nn21W7TlrNJ1PRrxSEbM1bYjWdCjlIOtrNSQWduDUAySybcapCMvppNG3WTVYxOMeU
	 ao0A3eQq+UcsHRXpLIrEHIt7RV/TFkEgE2tKXTNP/T1TiTRY11M5i8merGb5yOjehR
	 nuS5Jrw+gVbQjzHf9PLo9oY1DROMT0KH6f/hjKc/CWtWAZ9GxYgqXb2YSFZusYjy4C
	 ao9WM9Iu6dXGg==
Date: Fri, 11 Dec 2026 17:39:04 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Haowen Tu <tuhaowen@uniontech.com>
cc: gupt21@gmail.com, bentiss@kernel.org, linux-i2c@vger.kernel.org, 
    linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: mcp2221: Use the direction field for high GPIO
 outputs
In-Reply-To: <0122335B0140275C+20261113065723.1514843-1-tuhaowen@uniontech.com>
Message-ID: <12771608-21r0-851p-rp77-s223r46s2119@xreary.bet>
References: <0122335B0140275C+20261113065723.1514843-1-tuhaowen@uniontech.com>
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

> The GPIO_GET response handler stores the pin value in mcp->status and the
> pin direction in mcp->gpio_dir. Consequently,
> mcp_send_data_req_status() returns either zero or one on a successful
> GPIO_GET request.
> 
> mcp_gpio_get_direction() treats any nonzero return as an error and returns
> it directly. For a high output this returns one, which means
> GPIO_LINE_DIRECTION_IN, instead of checking the output direction reported
> by the device.
> 
> Only return early for negative errors so both pin levels use gpio_dir to
> determine the direction.
> 
> Fixes: ca6961d8a851 ("HID: mcp2221: fix get and get_direction for gpio")
> Signed-off-by: Haowen Tu <tuhaowen@uniontech.com>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

