Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009330;
	b=ZdhzUsDWXoo+7ed2FHaRW70K3xwARvyyn1CJKc7qPoLj6hbKBSwipdvO8+R/J75gLoTM
	 VWrqHH99eBXKlCxAm3bwI8HvWNdE7iOBFpB28qL194kw38w06m/jatMO6wF5l97ovdueO
	 Ld1+lq0QL7U/gXtIn6QYUeU1ATuvrCw/pRrB7bkXBLmNTzuxZnKMVI/MTukTVEc2XYkq1
	 g+IWmTKd1KhM+64hVhSroZualGQh0DD6haTd1KF9il7dzumlhOx4qPZY9FTlDdcAKzA8p
	 RoYt03jpjE6m0bhoXvLzJLvAKnJRCasKqkED4X3SU5JkkkqWhZKK+gOjR8eOEawUWuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009330;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=n6bYd81C/Rvni94wLW8AdjW/Adjklnew0ZVWPeh2CEQ=;
	b=bl24Q45pNk1ZEiOGMsWgMPSKcpRUE627GsJ7iP6ssWfTUiUFf236mfx+pi90KRl+mr11
	 f5k4oxtYh8uZ1ueTyPOotdbIo62vmlSxe/Ri3Gx+x3WFxF2T45ZlK/v7+5DQgJea9v39s
	 lw8H+daORQXaLBAOl3fk2Foear2wu9GTkP+WtjDXr0l7MyUIS9thVJkD2DWEDQSQftkRX
	 gVrDvLDxQBYxCv9SPh9REqTSQW8lrAbv78Qrtpe5WL4vk6ZQ6hzZqMXrRqkMop97nzVWd
	 lT1q3H0qf0u0JJfshpLQYcIhKgeffIbOCRuVfSVkO9lvUUoctgsj+hQMd7SD5gzXEfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuVlVo7M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B7E606A31D
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 17:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuVlVo7M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6F7F1F01569;
	Fri, 11 Dec 2026 17:15:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009330;
	bh=n6bYd81C/Rvni94wLW8AdjW/Adjklnew0ZVWPeh2CEQ=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ZuVlVo7MzPshKHk9Ds4FAkl2cho3/N5f+7iKdmGT2p3KXZnjWWRcTeqHutRorvJVb
	 bkod7za5NKXU+LQkUn1jsAC7rMbHlxwZtyXFitH739CX0KmQBvSHJKVjPXXaIR1xrh
	 HGVUd9Tz0v1tUt9QKP0s7Sy7KRBnW5DhPtCM3G0KpY5TfLfVFKcyTj83EbDVVPnFno
	 OpIUqd5Eh+a120kMFh9QY1uN9PQ4Smi6nW/0s1S8IXldzUWF6IqfNQesjtJnTVlvI1
	 DBTOowR4LKyn7VpEo9XaTlWFkCCG/Y0/f7GfRTMEnliCG1Uy/oCwZoYIcUhEWJVY7/
	 8aHZj1pZSNy0w==
Date: Fri, 11 Dec 2026 18:15:27 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Jens Axboe <axboe@kernel.dk>
cc: Benjamin Tissoires <bentiss@kernel.org>, 
    David Rheinsberg <david@readahead.eu>, linux-input@vger.kernel.org
Subject: Re: [PATCH 0/2] HID: uhid, hidraw: convert to iter based
 read/write
In-Reply-To: <20261207-nowait-hid-v1-0-78bec4a8b6c2@kernel.dk>
Message-ID: <98s04n7o-95o8-n55q-s39r-4oorq87np9n5@xreary.bet>
References: <20261207-nowait-hid-v1-0-78bec4a8b6c2@kernel.dk>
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

On Mon, 7 Dec 2026, Jens Axboe wrote:

> Hi,
> 
> uhid and hidraw use ->read and ->write, which can't be told about
> IOCB_NOWAIT, so io_uring has to hand IO on them to io-wq. Convert uhid
> reads and writes and hidraw reads to iter based ops, treat IOCB_NOWAIT
> like O_NONBLOCK when waiting, and set FMODE_NOWAIT on open.
> 
> UHID_DESTROY waits for device teardown and fails with -EAGAIN for
> IOCB_NOWAIT. hidraw writes are synchronous to the device and stay on
> ->write.

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

