Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343687;
	b=xFCRhJUTa7gmNNS37AVW/Jam+VyjrWH7vh7GwDciXnfct26d6futlfkwOCa2F/NHNYeo
	 2KC234f6MRifJmOq73a7tg4VUk3rN10ABJtj4CqXOqv4iPvYKlMv+YkOMkYOSeOyfvXIz
	 skp+IRAXBGgaHtrLfLw9aJsJZwg5ijen3FiD5RW/2GAT9in7789mTdzqV9KGkrUuh5J02
	 sVYOWfEsuU/zQe0zq5DhiK71AESpJqgVioSgo12TaWsN7S4OfceecMX280lMUrusa8RCG
	 bA0VK/t5Gl84Kqhfbaw8bG/hHEfgwYmM8r7MxLIbivlHRZ40Kj6fosiXTwTggG5E5/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343687;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=b90shDpskC07zquF6NicWFgQZ9Zk0nsA0T7qHi6HfNg=;
	b=kv/WPUGiinH29NMlKlXq2r8mX3u8kDkFCjiG3xxDeQSCQgqEj7IFcU+PDWliVGbsO7g1
	 3fBMumNHwMqvmWo/37t3zrgU2zKREQmWG5Mk2kQo4O7q93M/j02LShyMbXHNAqGVsNVul
	 hzQHVHkQ8MTzOZR9fQKNQwQtPgBObbm4JXBjeIpZ5udt+tXvUa60BqJsNgATFoWGQ3u1K
	 65CprxPa6WGt7JovVcwErbcIrfdMchCtgF6VkOOaWCR7sy29R106TcmA66ZfeMl8QMaGe
	 NXB2TIsy/onxkoSV8cjkxdtv7WTbIF64pB75UaJdQwLA1KXZg0FwM2JR8ljiL7IsxGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nzbh35iM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A3D606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 14:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nzbh35iM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B5731F00936;
	Tue, 15 Dec 2026 14:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343686;
	bh=b90shDpskC07zquF6NicWFgQZ9Zk0nsA0T7qHi6HfNg=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Nzbh35iMl9WfozYvPw7rR9S0lN4jYly5YKZSDddFgBPiYFCXUg0v2Mp2iafE7bITI
	 w5x2/ED40Ga2ZhPCYx/gNN4r74WjZAdgs4gerbQ2DyOrWg6qcdcXztFj8MPeAB7dEw
	 h49ej2Mnu1bfWy476dNTJhnZ9umYTcG6jVkOw+VkE09amN7wXeINaTOn3hL78x4pja
	 mtQwTSZf1Bw7S4eh4mI7acLl2O9bGzRzmL+GL+b2KvPyhG3H+B1vjdE4atY6pxQfKw
	 jzFrvqSzvQtKm6mwHGgXhOyjn9QRkmUVoiPtngV4eRlHlgSXNQkCcLR+Q6/4GqreuE
	 V0p0aYJuG7O0w==
Date: Tue, 15 Dec 2026 15:08:04 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Jens Axboe <axboe@kernel.dk>
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org
Subject: Re: [PATCH 0/4] HID: hidraw, uhid: fixes for the iter based read
 and write
In-Reply-To: <20261214-nowait-hid-fixes-v1-0-a27ed949ab58@kernel.dk>
Message-ID: <pronps5q-10q1-qoo6-2ns1-s5n272464733@xreary.bet>
References: <20261214-nowait-hid-fixes-v1-0-a27ed949ab58@kernel.dk>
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

> Hi,
> 
> Fixes for the hidraw and uhid iter conversions in for-7.5/core, which
> were part of what would have been v3 of that series.
> 
> Patch 1 fixes an old hidraw bug where an empty read drops all queued
> reports. Patch 2 only splits per segment for an iovec, as an io_uring
> registered buffer is split at page boundaries. Patches 3 and 4 make
> IOCB_NOWAIT not wait for hidraw's read_mutex, and wake readers that
> failed to get the uhid or hidraw lock.
> 
> Signed-off-by: Jens Axboe <axboe@kernel.dk>
> ---
> Jens Axboe (4):
>       HID: hidraw: don't drop reports for an empty read
>       HID: hidraw, uhid: only split a read or write by segment for an iovec
>       HID: uhid: wake readers when devlock is dropped with events left
>       HID: hidraw: don't wait for read_mutex for IOCB_NOWAIT

I have taken 1/4 and 2/4 into hid.git#for-7.5/core. Sashiko had some input 
on 3/4 and 4/4, and especially in the case of 4/4 I believe it has a 
point.

Can you please look into that review, and potentially resubmit 3/4 and 
4/4?

Thanks!

-- 
Jiri Kosina
SUSE Labs

