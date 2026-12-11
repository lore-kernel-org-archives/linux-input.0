Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007240;
	b=D+bHX96y7VMOlpQzD+gA0Pfs+GRAPajNtcN5bHL0/BXOnhX02VpIidKwCLxEccscW0/k
	 qjDPPJtBNIazeogWui7Znc9y/4+VkCK4ZYD91ppY55tBjrVDnWY79Zs/u2Kopg9WL7ek/
	 unLApQj3vMKh9LLzI3/BEvN2vFmGmcfdRxZbrFLjV53Sg75yPfFyaXZTq61DwSYfM0OBu
	 eA/srLBBvoWZ4U+COkcjKhD0YuCvrNnC/66Hq1y1RTMmcMaZwqtQpU2/g+USWu3ZhVjaS
	 DN5ka1kviur02BADMWgtLYAo92D1FcP7L0zl+Qge25cNbmKUGQRWxfmWs7H3+NoiaCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007240;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=mUKuh/PqlfczYKxcnxMQ4RsKpsbkPxwBqynfGXdkjTs=;
	b=3Q328/aMA4d2cBTwThv/+BbVziHZOnMdDJusrCzxyFDk7abH+DNHSeEU1PnJDKXeAYjN
	 gZ/xq9ktu4PUih6TFthhbtWy5jkiwIxy5Xv9uxB/kgUKkiCr9TgKbL2HLv+W4eyZorJzn
	 5c7XNxsYvbgvnvir8WefcWdBpjv5dhYckWGNXyKPB6o9kswihDzrjEkL1UtXn9Fa9WIPk
	 pexrghrm8tehC2cV+YrfZv5cYlNcK11vBLO0hHCPT7B9bVeNaqHUU90EgmOgISeoLj/Hs
	 41mjWskBtJjg+R3GZIMjxYrV0l6XQIyng0Mr3VrQZyWFYsB3wbLSSNkjiEgyd7IdDQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTldjc96;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F98606A329;
	Fri, 11 Dec 2026 16:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTldjc96
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4DFB1F01563;
	Fri, 11 Dec 2026 16:40:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007240;
	bh=mUKuh/PqlfczYKxcnxMQ4RsKpsbkPxwBqynfGXdkjTs=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=YTldjc96zqphk1+iHFE5eig4rfC3uvvXHagfOeZ0Nwgx4olR+LU00msIJLPscrGZW
	 +O9c/Kwq0IEVBTDRy8swVy/uSUw20J78HhBeqKQGnXdQCZ34IMMh3I9aOE9R0g62/t
	 DZN+e3Zt+Rs+iGoJCex8Lc8y9YOtiKUVTE5+WZt5yDkClfzY7IP5OKOGfPjhpnsSpw
	 SBHpJH40yWXpiQWjToZqMT1nv3Heveowo3oCVWprOgVeHtgruCzVCvGx+yEAmJq2u9
	 icSZUbmibcMGNwwC5fd/5ZhGqgNF1H1jbu+v7vmTdxsRLCwROf1NxbXAbX3mJOYHCe
	 jDBzvx8Ey2fPA==
Date: Fri, 11 Dec 2026 17:40:37 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Emfox Zhou <emfox@debian.org>
cc: Even Xu <even.xu@intel.com>, Xinpeng Sun <xinpeng.sun@intel.com>, 
    Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: intel-thc-hid: intel-thc: rewrite PRD tables on
 reset
In-Reply-To: <20261114231733.3916070-1-emfox@debian.org>
Message-ID: <3rs6s25s-3s9o-13p3-q64p-n5877n06p712@xreary.bet>
References: <20261114231733.3916070-1-emfox@debian.org>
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

On Sun, 15 Nov 2026, Emfox Zhou wrote:

> RxDMA reset takes the DMA configuration down and puts it back, but leaves
> the PRD entries as the controller wrote them. A frame that was queued and
> not read keeps its shortened length, so the next frame runs past the end of
> the table: the controller reports a buffer overrun, which is a transfer
> error and leads back into the same reset, with the tables still untouched.
> 
> Write the receive tables again while both engines are paused, before the
> configuration starts them. The configuration is the wrong place for it: on
> resume it runs with a frame that arrived before the suspend still queued.
> 
> Signed-off-by: Emfox Zhou <emfox@debian.org>

Even, could you please (n)ack this patch? Thanks,

-- 
Jiri Kosina
SUSE Labs

