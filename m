Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290901;
	b=DAN3Vgbac4+cbV0w9HDdnGWj3jAtn96fR4NDyUY2ohFO1D+S28CMBotNl5vtj1/6xllR
	 dD0VGbbvL10qa/EgWjwrVoj/Td1/W+f2gV2BFwUfmVNP9t/Wur5vraWEhJcyrpgyQq2bY
	 Vu00ZjXqV8fD5N7j3ZxkAklTaFXxSXMMqk+AJFM5GHX7yhArhprDUbz6/9w6N9EsQLSZN
	 bg5G0MTcN9zGkMYXq2RtTRqOOb5caYFEDE6sliY1x/VtB6NGX6W5u9AN0Dv6k5TjWrU3S
	 NDDW1xeK4D4kKNp5AKvdHxlWmSD3Qh0PFez1ZBeu6Q4RqvbxAGDLS6j/FcUjsadRqMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290901;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=prteqSh7x7mXk04gajOl5JJqCAu6I8Wk6CgrcyniAV0=;
	b=SuDWHA19d4CICGT1tndw1y/qSr3JEBGTYUGsDbUVDEeaUUyjbbFCG+eTxz48wmzEbPXF
	 jxta/QujVjAjjtvBX1rLawE1TOQI2UEZEpGPdU7hVUGTWtXMQbEH8hV3QYE2UqVhy8Ba4
	 Q2sehSoPjC0MdvahtHD+bX+tuFvLT33yQZjSPxZLg/Nw1ZYFWVCu3KJ9RLfAYU96dvTZC
	 QtW5lfo9aWcRV75ZnjNe8equOnsP3m3X6l2MepWwd6JFs6F4gdKZySmb1BRu3Keo5ajjU
	 0Uj8FyzoJTRkBXFdxS3MZyTp4YcioY0fuaQbn7DU0XMa9uwXFUbXpCV6IjxaNs1UJgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdnxxeUQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE45D606A31D;
	Mon, 14 Dec 2026 23:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdnxxeUQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFD7E1F01564;
	Mon, 14 Dec 2026 23:28:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797290901;
	bh=prteqSh7x7mXk04gajOl5JJqCAu6I8Wk6CgrcyniAV0=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=hdnxxeUQyh52MON5uAMiZ8lMJ1z6rLE1A3tFd+uYshai1PvMHCedaNNBVt1gOG5bE
	 AoywqXzxbwFAgcO6VTIhlagKWIuuMV5DFeVSFzsWfBdIMFsmWhn/FDVVM0eh781kmL
	 XMjqoFXGWjmECadfAQ3QB267ybwYaoARRFvGSjQeH2EMven6Hg2Vhr0/uoZhqqegz5
	 kl6L080nnvFwpaNas0D9zh4xOihBOm3CGOkjYDcjr8L/V8B2eXejWohSKeoPq+Zh53
	 XkDcdrJNu6o5wpXjP07Nf5jgs8MHF+Yw3iHPDoD+bKPjVEow9YS5VE9o+ZS1nYdNwQ
	 phfoltTAVO7ww==
Date: Tue, 15 Dec 2026 00:28:18 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Jens Axboe <axboe@kernel.dk>
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-kernel@vger.kernel.org, 
    linux-input@vger.kernel.org
Subject: Re: [PATCH RFC] HID: hidraw: don't block on later segments in
 readv()
In-Reply-To: <a3ab8ee7-8b9a-4145-9acc-9baa804f3990@kernel.dk>
Message-ID: <34noq418-5os1-oop0-3011-736o56q64r1o@xreary.bet>
References: <1n6n4093-15rn-r4ns-1pn3-653s56o33n45@xreary.bet> <a3ab8ee7-8b9a-4145-9acc-9baa804f3990@kernel.dk>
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

On Mon, 14 Dec 2026, Jens Axboe wrote:

> > Since cdda2ee22fa5 ("HID: hidraw: convert read to read_iter"),
> > hidraw_read() loops over the iovec segments and calls hidraw_read_report()
> > for each.
> >
> > After a segment has been filled, the next call could potentially sleep
> > waiting for another report, so a blocking readv() with several segments
> > does not return the data it has already consumed until either more input
> > arrives, the device is removed or a signal is delivered, which breaks
> > userspace expectation.
> 
> I don't think that's new. 

And I think you are right :)

> Before the conversion hidraw only had
> ->read(), so readv() went through do_loop_readv_writev(), which calls
> ->read() once per segment and only stops early on a short read. Each of
> those calls is a blocking read that waits for a report, so a readv()
> with several segments waited for one report per segment then too. The
> loop in hidraw_read() was added to keep that, it does the same thing
> do_loop_readv_writev() did.
> 
> Hence I think this is a change to how readv() on hidraw has always
> behaved, and not really a fix. Whether you want that change is of course
> up to you, just listing what I think it does!

Yup, I agree. This behavior only occured to me when I was taking a second 
look at the read_iter conversion.

I'll give it a little bit more thought (Benjamin, any comments?), but in 
case I'll be merging it, I totally agree that the Fixes: tag should go, 
and it would.

Thanks,

-- 
Jiri Kosina
SUSE Labs

