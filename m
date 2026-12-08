Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710379;
	b=hz+c0nYs6M5RoitLLNEr76iGz/fBOxwDPQkrcqLSys2DhMvh/3C1TH+ItY0QIx9yilgy
	 DgH3VfuXh8/a72nqGP+U7HB2H+V3qVirB49N0wFuSM4kjBgTDrVMaLS3EcBpq7a24/qeR
	 CwM1B9XXvHVhd8d3Jwd5pEACiAHSV8qCwzno7pTIKDQilVB1C2Mz4B4wQaNQUWR/wttHL
	 XQEY9XU87FdfZ7SyxI0tnhYH7+lQGcKMPeMaK9dm+pFveOiZ5EIrS3ZSNGFd60mT9jQyd
	 XLnpzeltU5PNeQpltb/O+ae0WkEq6OpH2BPHUSIfUxlalAGBuPWyVJfl2CfRsldnkkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710379;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PfVlKXsIBkXmuBFbMBsBtdOCZ/C4mY8trExO1ILsRuk=;
	b=26n45sWjF17fmAGd5OqlZgC7HCYcrUlvUP1VFb4qJzL5Yq4Z1eM7jXgyjss3mTOHNMBe
	 bQudfavWqqWcw+byc1JQejOAELchWwxz6Gcd/3ruDj2zoYkaSisCFDRzg34/pGnON1O9M
	 TboyQGtxBjxqYyXXFfkQtAmXKzYHbkugMaa/JonPncxlboLYlvD/zwvLHzsYxv/AK2+hA
	 Jm92GlWMQ7GZomu4S402kKB50M7YnZyfqrA0/aUEKHC72CK1Fy07wuLdw/ykajB+WPBqh
	 Sq7FtnfOwyf4/RfdZIayoO/DLqjfEHXYzLVOLLOgt10zsh8ma4TUBjoZMUHmEOxzB/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bGuNbgSa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33AA0606A32D;
	Tue,  8 Dec 2026 06:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bGuNbgSa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EFD81F0092B;
	Tue,  8 Dec 2026 06:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796710378;
	bh=PfVlKXsIBkXmuBFbMBsBtdOCZ/C4mY8trExO1ILsRuk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bGuNbgSaD+rV96a1Ty1rtUf3T2bPrX7/lNq6HYBM29H0vT+hLZsvio/NfIIM/mBm2
	 /I+0iQ5LGOdep6LcyRQVc04D/SB16u4UInY7QDJA2kF438D1OvCjh3NQBMAFK4Jah7
	 DzCNGMwJQCkt2Qe3M8XSZMOyH06D8zoe4xKhcGDc=
Date: Tue, 8 Dec 2026 15:12:53 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Daan De Meyer <daan@amutable.com>,
	Christian Brauner <brauner@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	linux-bluetooth@vger.kernel.org, linux-input@vger.kernel.org,
	linux-ppp@vger.kernel.org, netdev@vger.kernel.org,
	linux-serial@vger.kernel.org, oe-linux-nfc@lists.linux.dev,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
Message-ID: <2026120809-stubble-disloyal-f8c7@gregkh>
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>

On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> Hi,
> 
> ttys have no way of being told that a single read or write shouldn't
> block. IOCB_NOWAIT is never looked at, and the files don't set
> FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
> io-wq or issues it inline once poll says the tty is ready, where it can
> then sleep in io_uring_enter().
> 
> Patches 1-2 are prep. The line discipline read and write ops get the
> kiocb rather than the file, and the read op becomes an iov_iter based
> one, which gets rid of the 64 byte bounce loop and the cookie
> continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
> and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
> failing a nowait write with -EINTR because io_uring task work is
> pending, and patch 6 adds a selftest for the io_uring case.
> 
> One behavior change to note from patch 2: with VMIN above 64, a
> non-canonical read no longer returns after the first 64 bytes.

So the goal here is to use io_uring for tty connections?  While that is
cool, who actually needs this?  Are people doing lots of tty connections
that they care about the overhead of a normal read/write?

Ok, as I write this, I guess cell modems would care as that's how cpus
are tied to them for network data, but even then, the overall speeds
seem quite low to require io_uring.

Anyway, sashiko turned up a few issues, if you want to address them?

thanks,

greg k-h
