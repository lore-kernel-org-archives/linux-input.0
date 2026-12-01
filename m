Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126793;
	b=z1YbezcthSXvYdDFLDaPAFavxPYL1RpynPkoEm69ZkmFmcSBMbQ4iqcXxZQM/zZF+F9k
	 EbVqPW6TIjqZ7TPW+6Df7t2a2VHcomL+tTiLy+JnSAw2u2E/C2m2bfPKAIxPRqfw415+M
	 f/FBGN6sDXtWbWuAx+ykHTSjhXkjCx2/oQVNxwXbMzFvk62CzVdn0xpI78yvqXLJJPw33
	 udu4E1Zqu4FPtL6pP5Cb8LPzHJk0NgLeGKpj1ymaPsWURL3rW4tW/P2B6Dl6d8J9emWcf
	 yOJ4SW5B+34fdi+2gUGQz7fH9b/6cBOyVL99LrXyMPTKujlxkaOKf09XJ55jngwRuTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126793;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=tnoM0FNEyrjBFhE6zde4uOf3B6UheckWfViuenq62u8=;
	b=RzpKtG8ORCRThh67dJycJOyeJWTzGlaPPDu/NV9qzw3+dcSF3IG0Z8QbBouaOEp3L1bt
	 N0kLb8WA3zSTBzsVIu3mZbAC37lsMxskOy/80iZlRTeGlrPXDn2rssqHMzp9XJZZdxeU3
	 k7cl3/4zrhVEJvl3cGH5LpmbeAq2tRwHlDcOxg42ocTb7XZmtuT6a3Z0beEeSI2xQRqeX
	 5c+iXFp6kzX2nKjWnPCT3mhyX+DhvCsdgrDfPQnyut/H9DWXIgJNL99LDgIE/spk8nHE/
	 90nePof6b4dcfIsD8kDlz9ISSyfcoZ/r/+ICIPOpGf7cDncdwnUZbqCMNmDQHTTX8IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJguysfG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72EB606A32A;
	Tue,  1 Dec 2026 12:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJguysfG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D513D1F00923;
	Tue,  1 Dec 2026 12:06:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126793;
	bh=tnoM0FNEyrjBFhE6zde4uOf3B6UheckWfViuenq62u8=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=PJguysfGgQ6ij9bCTTqD0Dv2/rX/dWhOCB8TasPwTlFbZutvMaYRzVw6p/67/jZfY
	 G9q4274vgPwM9GzI6Yn7eoZDfYHP4oNDakiUNUq3VI4xfeuWgh8NRLILdNxcYv7n5K
	 y3mU73MYqFp2NF3TqvAPOXJQkMVdIurA6+iCIeW4owUtyokDLuziHyv9wG7N1gnDex
	 ADYIY/FWFpTd1XMwdYS9iW5Sp5QTyfr4f8cDoQIJ5KA5MUbLWKEmnwb3CcSf54oL/q
	 LynJb70bDahtvLVADB/T7lk0DYOhM/mCizC2kaiZlnQnumpy1N9+3yNXPLcnXbh7TP
	 wkZ9tzNf2BxUQ==
Date: Tue, 1 Dec 2026 13:06:30 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Martin Oberleiter <martin.oberleiter@netixx.it>
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] HID: steelseries: Add Rival 3 Wireless battery
 reporting
In-Reply-To: <20261030-rival3-battery-v1-2-6b1feeaf1f52@netixx.it>
Message-ID: <1r941rr7-s7nr-o1sr-n5s8-8o8ro4q8pr15@xreary.bet>
References: <20261030-rival3-battery-v1-0-6b1feeaf1f52@netixx.it> <20261030-rival3-battery-v1-2-6b1feeaf1f52@netixx.it>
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

On Fri, 30 Oct 2026, Martin Oberleiter via B4 Relay wrote:

> From: Martin Oberleiter <martin.oberleiter@netixx.it>
> 
> The Rival 3 Wireless mouse in 2.4 GHz mode (receiver 1038:1830) reports
> its battery level on request: an output report AA 01 on the vendor
> interface (interface 3) is answered through the receiver about 80 ms
> later by an input report holding the level in percent in the first
> byte and a charging flag in the third, followed by zero padding. While
> the mouse is off or asleep, the receiver does not answer. This is the
> protocol rivalcfg uses.
> 
> Register a power supply on that interface and poll it from a delayed
> work: every 10 minutes while the mouse answers, every minute while it
> does not, and right after resume. As the reply carries no command echo,
> it is only accepted while one is awaited and if it has the expected
> shape. If the mouse does not answer within 500 ms, the status becomes
> unknown and the last level is kept. Until the first reply, report 100%
> with an unknown status, as the Arctis headset support does, to avoid a
> spurious low battery warning. The mouse's other interfaces are left
> closed until userspace opens them, as with hid-generic.
> 
> The status polling in hid-steelseries-arctis is not reused: it is built
> around headsets with sync and async interfaces and a connection status,
> while the mouse needs a single request with a reply timeout.
> 
> Userspace talking to interface 3 through hidraw at the same time (e.g.
> rivalcfg) can see the driver's replies, and a reply to its own command
> with the same shape would be taken as a battery reply.
> 
> Tested on a Rival 3 Wireless with its 2.4 GHz receiver: the battery
> shows up with the level the mouse reports, the status becomes unknown
> while the mouse is off, and the level is back within a minute of
> switching it on. Mouse input is unaffected.
> 
> The protocol was verified on the device and the driver and this
> changelog were written with the help of an AI coding assistant (Claude
> Code).
> 
> Signed-off-by: Martin Oberleiter <martin.oberleiter@netixx.it>

Applied, thank you.

-- 
Jiri Kosina
SUSE Labs

