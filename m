Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284597;
	b=K/+cVIRNEgtX1d2BZxoTM9BI+zdla50J+7a/xqiqhN8Snwg0l0w0+m9hgH4WZRpmtWy+
	 oM/CDWt+gVKF77tez66EhVULk/wXPyGPf8RGbTzXoCZ7K5stic+4gG0gUSPxl8lt0S3xh
	 oHDGL9qQ3XgtaVtK1qmt71vaUCalxXPbekT+WbuARs3W063DPgDN1AUyTnns3iduwZY1l
	 OASWdOgL72qhLY1ORsauVqUfJ6XDVDnRAgr6Yh46xLi2ZifkXuP1vJEIgXreHQ0eX5coB
	 F9yXglZOFkO2vaqNH561TwHV28soWE4nTMqBTjMsearpaQQzZ9dxF7aOlo7iemBHkLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284597;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=Wsvjp1bmNw5KkNR5Fa5zTxwuq7Vh7sHyjx6Xuca+w6w=;
	b=HzRb9IQN/lA0J4h2s7GnK5ZVHR3ZsV+uV0Zx2GnpWxoln8vcYefzdd/nrtf3NYTv9H5t
	 lyHmA7fFfZOHuWbIj+O1+Sht4YgKy7C7kCq+tecqDVw/H6px1jlqLasr5EPzmQQA56/Eu
	 +rsb9e0WXK7bGKpO1KW+xb1bnH011nV8q8Tlpv52IIkdgo2+8cwPEShn3502caOGKmXFl
	 jy2HlByrTD+CbQVgQanXysVQTif5pX84Z7oST776nkHY8A9MYdwCV5DdStcgQiiYETrOY
	 gtCzinaq0jKORzsT5KeroqU8Df+xK+hCk29nxdtSX/bZaAGtXwzQrih+mnpcBT7RdgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbpWaXbH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202B7606A331;
	Mon, 14 Dec 2026 21:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbpWaXbH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 291941F00936;
	Mon, 14 Dec 2026 21:43:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284596;
	bh=Wsvjp1bmNw5KkNR5Fa5zTxwuq7Vh7sHyjx6Xuca+w6w=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=gbpWaXbHD97I3bIDemqXXVD5/r4sL92j1belSOjrTUHVWWKtMIQhLvQ8j+CkbQ/vc
	 /ZUNPK6NKAs10JzIEP7GYGQl0MJX/lmld9icz7sOtE4nbG3wnfyDwvDB2YCgMULdSU
	 sPJC6Iuo5FG5PsNTM51THsWWb35qEYwgrC5BM5HsZW74t3Y5Ro+GasP9R4hJL9dWdg
	 XET6211WzpkIe+1YMgIgb5ApRSv3Lf8UTLvi9TdAIoJMTJp7m1Zu4d6p+1vlTDODrR
	 bQ2vff8sZaxmxCYZrqkJolD6b85OnNcENI8Xsoy/bv32T/3OszS2x5hs5JI/I6XYFF
	 xPVofXXR7FvgA==
Date: Mon, 14 Dec 2026 22:43:13 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Felix Plamper <felix@plamper.org>
cc: linux-input@vger.kernel.org, regressions@leemhuis.info, bentiss@kernel.org, 
    edouglas7358@gmail.com, hadess@hadess.net, regressions@lists.linux.dev, 
    bluearch@t-online.de, erikhakan@gmail.com, stable@vger.kernel.org
Subject: Re: [PATCH] HID: logitech-hidpp: map Signature M650 side buttons to
 BTN_SIDE/BTN_EXTRA
In-Reply-To: <010201a25a0e840e-04673503-7183-48df-b9dd-cdef0c557843-000000@eu-west-1.amazonses.com>
Message-ID: <pq6p1883-rq3r-8rr3-3q2q-6snn3r866607@xreary.bet>
References: <80698ae4-fc25-4813-9bd7-ad423a2ddcf8@leemhuis.info> <010201a25a0e840e-04673503-7183-48df-b9dd-cdef0c557843-000000@eu-west-1.amazonses.com>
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

On Wed, 9 Dec 2026, Felix Plamper wrote:

> Diverting the Signature M650 side buttons via HID++ 2.0 mapped controls
> 0x0053 and 0x0056 to BTN_BACK and BTN_FORWARD instead of BTN_SIDE and
> BTN_EXTRA, breaking standard Back/Forward navigation in Wayland
> compositors, GTK, and browsers.
> 
> Map them to BTN_SIDE and BTN_EXTRA to =
> match standard mouse button
> behavior and USB dongle behavior while =
> preserving press/release timing.
> 
> Fixes: 81a2f7801c11 ("HID: =
> logitech-hidpp: enable reprogrammable buttons on Signature M650")
> Reported-by: Felix Plamper <felix@plamper.org>
> Closes: https://lore.kernel.=
> org/r/74ce70a8-8faf-4bf0-8967-e5b4a4418ced@plamper.com
> Cc: stable@vger.kernel.org
> Signed-off-by: Felix Plamper <felix@plamper.org>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

