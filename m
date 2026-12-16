Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418250;
	b=w9/B5I4avPwIMet3SiqsOMM1DvtvN+E9NVP4h6s4McYBu0ORoiNEVWE1vnO4F9kZ1mVM
	 Df12SbytVOLwIxgSgjaI4RlHGqFOYmTuhVn6uwf0GI0BhWTj6gZiak8NslyUOsRff3Rzq
	 NyDgy4GN9Tsd8WgV9U2g1yxkt7uHIT8L6u9RbxS54xd8fi9EKAWTDJSdWERVnS81csQJn
	 /w+Vw8COkZY9GMGu9dkrMnM/ESHsbTogY9ZLf+NiC27oLOaLjWAX6wyYAIwsf5JsftGc6
	 Gjqcwa5sBk0tIreb8vXJIEasHo4PimXnt+nV6vW2aqXVpIah7AjdlqfAbHXcdoERGpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418250;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=YZnJfs0Mt4/kTrtTCDpZHB5LkXkR6wTnS3Lrr9hde/o=;
	b=RSoIrA5lBS2cY38+OQ+4Bg4NeHRppr2pPn/tGA21lECRg9Sv6gES13zpIAIrCwqT4wwM
	 EAaF64vWZ2tgycJ3K94H9hFvGx2r+7nEDO7EKunOyBAwL6HwnR+r1gLuncQS+1wS6En6p
	 mkMoUoqJYWHGkLskANmTVaUbnNx9hm5xoJBdOR3jp7e7XVmQvMjwfaQQ1bGE5P01v2uOg
	 ZTEQJE6gltQGszZwuBxcb+6/dfiFc8AtPC5FR7boKmcihXU2GxVdmYGDPhto/wH7kMfLb
	 xAofSMC9blii66FAiiPFKm1NuUxGU+18Bf95jbGGbmas7kgUoUVlZA02tE5Jp45WdEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=o8F+OkJs;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OojmmTcb;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C36606A32E
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 10:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8C36606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=o8F+OkJs;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OojmmTcb
Date: Wed, 16 Dec 2026 11:50:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797418248;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YZnJfs0Mt4/kTrtTCDpZHB5LkXkR6wTnS3Lrr9hde/o=;
	b=o8F+OkJs/9Yw1MwKvZUSLV4STisUD4zNt2eOgqe2awP8qBrI5qo0b4/fJhfa/oPfhGI6Vm
	TBsbNS3oERVbjt4F1lEl5aik5dQruzV96oL/ipOXzuNI4aXrIO3EGYX1PdX9PRWnH4Fa6+
	Q7t3eBkrZ8sSSrCjrlnW2W2dWnQZ/d5pH2lVg0oJ2BEn4GALRkNLcEO4Tti8zpsvBDk58R
	4iMHtWweoM4h88uQwiRs8DmBlF8PgqBv0p2DgAo1DdhjWsX1YN3jrKsTEZS0HcDD2fAma9
	+nI6/J11i8npAFz0uGwyMXKr6OyxRXOxV5WahimmEbm8WhZ8/NaGvaIcjFyYJw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797418248;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YZnJfs0Mt4/kTrtTCDpZHB5LkXkR6wTnS3Lrr9hde/o=;
	b=OojmmTcbTuZP1FuMu9fMT7oXEmnN12Rsj6zthOQvXSyQv773WeyBGJdRI98RV5tstSZrbL
	rqNVlmrbhMGCRtCw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Kees Cook <kees+treewide@kernel.org>,
	Danilo Krummrich <danilokrummrich@dk-develop.de>,
	Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
	linux-input@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH] Input: ps2-gpio - Defer serio interrupt delivery
Message-ID: <20261216105046.QKt48ym3@linutronix.de>
References: <20261212110917.99844-1-shanshanzhang711@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212110917.99844-1-shanshanzhang711@gmail.com>

On 2026-12-12 19:09:17 [+0800], ShanShanZhang wrote:
> The PS/2 GPIO bit-banging driver requests its IRQ with IRQF_NO_THREAD to
> keep sampling the clock and data lines in hardirq context.  After a
> complete RX byte, ps2_gpio_irq_rx() immediately calls serio_interrupt().
> That helper takes serio->lock, which is a sleeping spinlock_t on
> PREEMPT_RT, and invokes the bound serio driver callback while holding
> it.  Such a callback can continue into the input core; for example, an
> AT keyboard reaches ps2_interrupt() -> atkbd_receive_byte() ->
> input_event(), and input_event() takes input_dev->event_lock, which is
> also a sleeping spinlock_t on PREEMPT_RT.  Therefore converting
> serio->lock to a raw spinlock is not a safe driver-local fix.
> 
> Store completed RX byte/flag pairs in a small FIFO protected by a short
> raw_spinlock_t critical section, and schedule the serio delivery into a
> workqueue.  The workqueue drains events in order and calls
> serio_interrupt() from task context.  GPIO sampling and protocol timing
> remain in the hardirq handler, while only downstream serio delivery is
> deferred.  ps2_gpio_close() waits for queued delivery after disabling
> the IRQ so a port cannot unregister while the worker is running.
> 
> Fixes: 9ee0a0558819 ("Input: PS/2 gpio bit banging driver for serio bus")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

How about dropping that IRQF_NO_THREAD instead?
It does not look time sensitive to me. If there is a delay in
PS2_ACK_BIT between write and the timestamp then we already have a delay
and don't redo things due to PS2_CLK_MIN_INTERVAL_US.
Also not sure why t_irq_now is not a local variable.

That disable_irq_nosync() from outside of the IRQ handler does not look
right.

Sebastian
