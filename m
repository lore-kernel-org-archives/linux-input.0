Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007852;
	b=czzrlp06mAnVefa1avJCRSLzzuYdBy2hY1aRT12xHT6jBwpnPAPii8A3QcfJMqYhcqfj
	 FiNxCuJBrdveygktTFqHtzErlCZroX/1vgHXV9iDkCSZUWtbSAW9Qqxxpuzm/rII9iZYU
	 xLfEx2R++bY3xJbWQe5VIGMuLje8/iwHIUf98PhgLUc3wd/KnNymbM8Grj+wIEEK9AA8d
	 G/2cckl2khrB9VFoimyu3HrNtpfZx9lv1qYVUtI9GxAqr5pQ8naKz4rzCIw0gDiAaZo7L
	 o85gD9+Yn0xAWrjpKOM9UYW4hNMNMueaJlZCezqpnOjHjmxLojKnPhj/uoIFQX90ajw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007852;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=bjub5WArEhdGAkPlTlymFsib4QkRJUnuCmQjA2RGZ8s=;
	b=TQ38Ku4GQSh8M4oT0G6UlGEyA8slPEE0GlxbzBiAWVVPQ6kMRBkBLfdGSnQjanaJh0bt
	 vnQ3oglalZMhspvbOCMVVDtlNrC30v2pJ2pJTuYvNGcwtPG4gCAcmWEU2VxEn0M9zL0Hi
	 45E1l2M469Rw1/c8KOBgEYSMQW6g5RmPuBf0hYlNntDmngXF1n8s6r1OOU+zWsXL8wNgq
	 xOI8EiF+C1LUaLT9/kLwSjb/QmIDWairbOBBFc44ddCvBLVKZYeXpMVI1n4UcmK9AIbqs
	 994gnjAR4bGjtXPR2tCqgR/KPZ40a+Iw1UpA+Xd0TDhyfhKtMJQKHZheGDjwyDQvd9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ffNidWf/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F30606A31A;
	Fri, 11 Dec 2026 16:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ffNidWf/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BE491F01562;
	Fri, 11 Dec 2026 16:50:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007852;
	bh=bjub5WArEhdGAkPlTlymFsib4QkRJUnuCmQjA2RGZ8s=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ffNidWf/PiyQlN6ASsHIlEwn1lsU2vatDTR0Ipq0wZ7npZ8lI8ZA85cAoWSVeWdVA
	 kutq4pF11XK94Oa8FpfaJPhB+Mvk3Q7GwUnYSRn18IrhxOkT4Y4L6QijXnW5D4Lo2/
	 yOvJ5WXb906tJV+HSXCDuSoWKtd889KaO8Iy+nH6sGmd9XtRyK1CwTHaa/kGqdoLu0
	 03L+75Vh2HMHNOXDmP0CjPaMM+erTXnC3rvm3/qmfnpLSkhmSmX7Io9MGXSpl12EUZ
	 z3/rVuU2A21ANGlJX1QrUogtVcfXOI1+ksT4jgh6SsJFJrurQyD16O15UCAX7h8YLc
	 NaD8ym1NtanVA==
Date: Fri, 11 Dec 2026 17:50:49 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: MareDevi <me@maredevi.moe>
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] HID: quirks: add ALWAYS_POLL quirk for Beiying 8K Wireless
 Receiver
In-Reply-To: <20261208151726.146069-1-me@maredevi.moe>
Message-ID: <pp1srs95-86rr-3r07-97r3-o0qo14q1p58q@xreary.bet>
References: <20261208151726.146069-1-me@maredevi.moe>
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

On Tue, 8 Dec 2026, MareDevi wrote:

> The Beiying Tech 8K Wireless Receiver (372e:106c, used by the AULA
> HERO 68 XS and related wireless keyboards) exposes a vendor-defined HID
> configuration interface (interface 2, usage page 0xff60, EP 0x83 IN,
> wMaxPacketSize=20).
> 
> Without HID_QUIRK_ALWAYS_POLL, usbhid stops polling EP 0x83 while the
> hidraw node is closed. Unsolicited receiver events accumulate in the
> endpoint FIFO and subsequent configuration requests fail with repeated
> "input irq status -75 received" (-EOVERFLOW) errors, causing hidraw /
> WebHID clients to time out without receiving ACKs.
> 
> Adding HID_QUIRK_ALWAYS_POLL keeps EP 0x83 continuously polled,
> eliminating the -EOVERFLOW errors and restoring reliable hidraw
> communication.
> 
> Cc: stable@vger.kernel.org
> Signed-off-by: MareDevi <me@maredevi.moe>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

