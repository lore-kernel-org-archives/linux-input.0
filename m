Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739124;
	b=se2Ahd4h/+5nxmfV+q9eW4IujyUPSZX1/xdH+PieuB9/yrLa9oV7KV8AjQ+YR6fUZgvK
	 777e/S1EsJ/86wYf6SYDZSt4TpTNQPWCauhlCQgzOGNBdPUzNIbcIP5cFPZZO+uk6CLjk
	 4tAtVCsZXXmo82fRHImq+5gmemftLraTV4pawBwinaZ6aypFS1Yxrnx5urJWGGts1pCHY
	 LDJic12dQ+Y8uO7Tcx5xr3W49YEghKoecUnnEkCInVkPbFKrUhWPFcWaY3fIa2wB+TMQD
	 HRBA6kRR60/wpqLZ+7gfjkbEvG/O3Y9C8miYywIdrKWhujMsU47xXuaMll8Vtalc1Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=da/2rdOafg+6qVg9uDBHetDGrBB8Zp2t7pKL7wRldoM=;
	b=sdIQLZ/YA7TFc00YYQov/httraIK2XGjWRm5ssBgLGHmKSICrOo0EvR1nakZnxwVkH4d
	 NhvXgBR2PwZGw480fl6CSBr/uVT91TXYY//Mewr72jqojpXnr0B08X+P2bA2M4t0tppYn
	 nMQJB2NMK4CGom3WB2u65/6vXG0+2p/hIih2Wo2imik4XVhVdDvkemLLOUElyJ5Rleq7+
	 JMyliIimb7oBjWdjoSDMtEr8LVFo/Z6sm300CdLOvuEiyk2JKkWKj0bg2DIOIelslDzuw
	 yhnsKTPllRTGFbFGJwOqnLXIJV1Q0UG9YzgyY9zR+YUoZmS24dLq3zjgj/jEuhJ0tlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yOdui9G7;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9AD606A680
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 14:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C9AD606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yOdui9G7
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387486ad5abso8242217eec.0
        for <linux-input@vger.kernel.org>; Tue, 08 Dec 2026 06:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796739123; x=1797343923; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=da/2rdOafg+6qVg9uDBHetDGrBB8Zp2t7pKL7wRldoM=;
        b=yOdui9G7xBc//o+psmuy4NHCW0Ul8jDRao7oomu5O2p7e+yLnvtdKZx3vvyjSohy/3
         ewO3xTdsowITgn5Idh8GYA6XeiTU/iu3NsJvr37S34HeAoIi5Twadl5gzCzpxdNsog7s
         6k/Cu92fXzqm4M2vmT4YsgtLsmTxMXr9pWvsxAuDMvqi6Zoobhy/rpV0v1ujypHF+Kbd
         AqwDMbmEgAYhL2Tx+affdAfAhphpkbX95kcOmAxKpbAPqCuA+tDJtd60Glhf2+aeTIq4
         iq0KhQ7ZIuEwASpjSOyINkupLDRQpp9xPs+q/COrLNHBkIxUpTgfnzr0OWDh5Fotuned
         xd5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739123; x=1797343923;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=da/2rdOafg+6qVg9uDBHetDGrBB8Zp2t7pKL7wRldoM=;
        b=DcZz1jjTT66tylByRDVve7SOAPVJSUgyaelhiW/aO9Q9zahL52ayf8BeE6zDsaZGHV
         G89cUxt69K4dotjPEYxT44uq0pXs3wEefOmUsqwgMrmFFC1fcPiTNfMFo+gwtgX6wlfx
         nSX3HOGmykSv3Oi0F0tAzksbyR0pfT1GpaNaFn0ixkTmRiBbk7S44OFcgWuD19eBMjHh
         oarM9WOC/pRGe+edg+N2tBDWAcP+sHFUtWKu84rO3Nt+Scck0UpOZHE+2Mn/u64/uKhd
         eWclcUqQOr8vgOlMKZC915oUIIQoWG35ciDJRy3rsZ/6lP3W/b4Fap4T3U3h+K5Hx88z
         aekQ==
X-Gm-Message-State: AB4q+uGkIgi2/EaiWZBZx04yBQkp/E/fqJ4XOyURjSV4QpxHT1yVrlML
	6f5IAXqIGI1aUHn7V8cniHK7GpLX0bGmqG7ax8wBXwrhqHzN48Hv8/8KZcoHkTJ4gfo=
X-Gm-Gg: AZFdTZcnLBeVamwCmTykeIZMLvG4cZRoUh3ywGiG2pMWWIGNoNoGoY8RZsh6v1zs9V+
	E9fbaDSWy784fVe6NsdFK9PMFoOJDGMt8espFYUN0YZ4lcf3/p5e3uHur3bmK3oSaDc3cuEBpLZ
	ixAsI1O4qysK876oR9dgUhfReilX5MBWMAhzsYxs7veSfjQPIc8jbryDQ064g8IidHWI5/BNvhd
	OOb2gJPyc3uOpVWzpKbVQ8KDuZPYgMFGXH/xBbnrdTQRRouX9LM4rgcHdZngP40ng97uX60Pxsy
	mJoUSha04dCCuI8c2EtoVmb5V7zH5X9z+TiBAxQhanungvdHH/TmBkcRJDa/1s24sKNxSBAQ9fV
	2dpehsH36utDZ7Q8TTUqLou/D64B3cdze92cUVbOEbBzHcwVmFGcjR6Zg4A8klQtgNK/r9rUsbA
	Amaw9uuNz/dcgHHSlmlKKsqe4jQlWcuAzofaEBGnagHUTURWDqkKql+gDvRMb2IduviJo38U+VR
	+SHEX/S02jFPrDTwZ9RtPWkZhHr14kLt/NJvmtdQT/zUS+1jUAiqOa0hF2fr2fDdEfDFQUAgjQL
	ml91CfZedOOmNOtrIicXfhXcp3j7mKSM+N+gq0FElcKkqcsJhIbDkn+sZ8tTKYXNQd9GunAT0tk
	ywoYygzOH00+DsZjCOEaP5ZUgZ7fm3UkFfbyZyKJCGmtPbcpQLODqqyOGTqmYjBvPnBzP
X-Received: by 2002:a05:7300:10c:b0:36c:a42d:9bc9 with SMTP id 5a478bee46e88-387521c5cb1mr13140405eec.25.1796739123458;
        Tue, 08 Dec 2026 06:12:03 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm9809548eec.10.2026.12.08.06.12.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:12:02 -0800 (PST)
Message-ID: <1f41ab13-23da-45a7-9779-f5de04f5abb2@kernel.dk>
Date: Tue, 8 Dec 2026 07:12:02 -0700
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/6] tty: honor IOCB_NOWAIT like O_NONBLOCK on read and
 write
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org,
 dmitry.torokhov@gmail.com
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <20261207-nowait-tty-v1-3-ecbf614149f9@kernel.dk>
 <sashiko-outbox-255841@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-255841@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 11:03 PM, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can skipping the flip-buffer flush here cause spurious 0-byte reads on
> non-canonical VMIN=0, VTIME=0 ttys?

[...]

> [Severity: Medium]
> Can a race on TTY_OTHER_CLOSED between this check and
> n_tty_wait_for_input() still drop trailing pty output?

I've dropped the flush skip for v2, so that IOCB_NOWAIT flushes just
like O_NONBLOCK does. That should fix both of these.

> [Severity: Medium]
> Can a blocking n_tty_read() of more than 64 bytes block indefinitely here
> after already copying data to the caller?

[...]

> [Severity: High]
> Does n_tty_read() skip n_tty_check_unthrottle(tty) when a read fills
> count while data remains in read_buf?

These two are the same that were reported for patch 2, fixed for v2.

-- 
Jens Axboe
