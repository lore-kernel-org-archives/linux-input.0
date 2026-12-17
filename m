Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519044;
	b=T2RPEgIONIJ5ou0NocVrKwiG1DyVbM4yQ+i6VRxo6Ny8ZKPp7m09MlBrFSs3SBHpEE1o
	 GMD4vxOmI6lwa8fSohOaBetWfDeMrGnCaAgZGfa/qeSeTaXx0MIkYXA17plWO9xSMJglk
	 Xq1u9IeVg8tLE50+c+Wh2eGGpsxAQJOpZwK9HUUM40crKScXPlUq1LHz9gsdi0WZqDCOy
	 TfGfNkO0Kk4kxkw9weHSGZt+2tH5ol/JreuluLR6+7e77MDW+PaSkZmLqJm+FG3IcjpZ5
	 yDf/xOL/RcP6XuoJFOVVYaiAIlhC26jHALXF57/SJhGhlAsqkGMOXt6UFLmAuZjkvFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519044;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=sn68WLha9MoNouPktbRBfjRReVihbD5wb5vLjXWmDVs=;
	b=dN7bJ+u/bAdnorDp5WtWFtJ2NDF6vZZqCHSlA4y6i9cBIhstvROFwNciZGVIu/mRimrW
	 cxBsg3DwBvE79O8UfxQgn57Z6yNLj+9jbSPCgokXbzQG5/6kTeMDhEOVRtXJEJr82QI+N
	 fUKJJW9rJJwRdYc/TQ+5fdqHS9qY4SHyTv3ztO6UurNkL4Yoi6hPst7XjXFZzLGuw+uOa
	 43nyC4xN17/2XmPWnT+Q8+Jvk5eI+pyO8eRHcDmwxT0clpdOp9b9lyLr1rmvHAiWLilST
	 vqG7d5DZFS+9GLHXXd9IYaaKeEfI0OzRdFViRbMCIM/vK2HwV1WLoJ5DJo3/tzXa2hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aKv7h7XA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3EF606A31D
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 14:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aKv7h7XA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0DC01F00936;
	Thu, 17 Dec 2026 14:50:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519044;
	bh=sn68WLha9MoNouPktbRBfjRReVihbD5wb5vLjXWmDVs=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=aKv7h7XAvhntVnIViiDP+520HgiRZj/HJASsHzrStkDgY/9RAfyLJKX2dnhQsCLZS
	 iP+L5mO0y1kEz8z9EoBWza8GfBT2ZWtKqOgZ+mwkHnWJxOdIl2bs2oW1ukLmkxwtlH
	 uFTTBpMimnD/4UJ9L0czfudKIMDGlb+KKng25IVurpReU7JGlsdZMUMnxAth2GNZ85
	 /p1iDmSS5OF3XZP4669nX7dXBAlqZH2+FbpbkL61WPy80huk2kHw/y2+nRftocv64y
	 3D7++WpM94j6ut8Ec7xPCDu53fobi+F7jHJYIkg9NpU/JBjNsg4/LOm1D7AgC5/XIE
	 VeqwW3jwXZ/PA==
Date: Thu, 17 Dec 2026 15:50:41 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Hamza Ali <git@hamza.sh>
cc: bentiss@kernel.org, hansg@kernel.org, lains@riseup.net, 
    linux-input@vger.kernel.org
Subject: Re: [PATCH] HID: logitech-dj: Always re-enable notifications when
 retrying the query
In-Reply-To: <20261217064058.718508-1-git@hamza.sh>
Message-ID: <044nq9r8-1o1p-55rs-700q-o64o44s0q7r7@xreary.bet>
References: <20261217064058.718508-1-git@hamza.sh>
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

On Thu, 17 Dec 2026, Hamza Ali wrote:

> dj_mode only means the request to enable notifications did not fail, not
> that the receiver acted on it. Behind a KVM the receiver can accept it
> and still keep its notification flags cleared. The query done by the
> unknown report retry then gets no "device connected" answer and the
> paired mouse is never announced.
> 
> Always enable the notifications again before querying.
> 
> On a Lightspeed receiver (046d:c539) in that state, HID++ register 0x00
> read 00 00 00 while register 0x02 reported one connected device, and
> writing 00 09 00 to register 0x00 made it announce the mouse right away.
> 
> Signed-off-by: Hamza Ali <git@hamza.sh>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

