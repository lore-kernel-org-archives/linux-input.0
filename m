Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789552;
	b=hUp6/YbYlfbK3LtfCannb5rcwEEJ6h5BV3PlhRO/R3CMR71tuvxI+kxds45hTGB01M1T
	 nz5MJ2Eyu8dxKqhoqEKApBpKE1sj5Geoyly9GSVTkIpe+7N7HOjm40Qcr5H5LNXCk67V6
	 9BJzkOG4o2msyKw4KmUYsdH6MRzU20jwEKbgnwEbebgzhdvlgS41gw67QF5KYiZz42a13
	 uO46zpqdK8QBklqnA/hBlLuj9trG3orrgBMzWJj9hlbvOl+YNT53QuXudFlAncbSY3cb7
	 e+ODpE30pLGnOWEP0+P/LG6xkfymRTigf2R9WlQmPieEmuhWEpyDP2E6+ffI4d56zCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789552;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=95fmICGiuUs/9DstVpH7DeAHdE+WBDA2VBfr3hZYu3M=;
	b=lwhFlY8D3Qoit+Np/Orf71wQH0wJVRa2ytwjSZRVmQ6xvi++DuhjzHK3oK9I69z4fI+K
	 cPuweMn0LHNEEFa92dG6MTp8aTmC8hbnffiD7UZReBxuuw9T7HzT50v/3LX4drZEUGkAm
	 sN1MsYKMAIbydkp3rO1xfi63/oar0Ky8xqSyw9RPm+20tRT0+DmvK3QE3c7qXCCzmQGPg
	 UzQ1lugIv3Nquyp51GOqfvApgRm3nAW9UmoRlTLxfGpXnnn9vSUcI4x+D1Wtv/S+39T7X
	 uuyRPPvXEgwwf4apclBUVV6IJFsXv67hqD5EyLl4DZOTr0+LE4t5YlB070gpOFP6Osg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UyuT0XNq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2EB606A31D;
	Wed,  9 Dec 2026 04:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UyuT0XNq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B50CA1F0092B;
	Wed,  9 Dec 2026 04:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796789551;
	bh=95fmICGiuUs/9DstVpH7DeAHdE+WBDA2VBfr3hZYu3M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UyuT0XNq1X2HAf3aUscsupXfaxEoWWIESRc7FUKD7zLKvboh+cYeJFeXTmeQkFP0e
	 0KfvCcvmBQqbgKL2u1P6+ZEikQZ03Xxr/4ecP2sff67Ny2ewpyAZGaBkp1yQ13qLc6
	 i0JeTWWwxpksheqglBYjDFSdviaZchvDh9EWByvo=
Date: Wed, 9 Dec 2026 13:12:19 +0900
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
Message-ID: <2026120953-twitch-sleet-e5ed@gregkh>
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <2026120809-stubble-disloyal-f8c7@gregkh>
 <fa3f5de7-e13a-4b49-ad0f-c3fc0bdcd645@kernel.dk>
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
In-Reply-To: <fa3f5de7-e13a-4b49-ad0f-c3fc0bdcd645@kernel.dk>

On Tue, Dec 08, 2026 at 06:28:32AM -0700, Jens Axboe wrote:
> On 12/7/26 11:12 PM, Greg Kroah-Hartman wrote:
> > On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> >> Hi,
> >>
> >> ttys have no way of being told that a single read or write shouldn't
> >> block. IOCB_NOWAIT is never looked at, and the files don't set
> >> FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
> >> io-wq or issues it inline once poll says the tty is ready, where it can
> >> then sleep in io_uring_enter().
> >>
> >> Patches 1-2 are prep. The line discipline read and write ops get the
> >> kiocb rather than the file, and the read op becomes an iov_iter based
> >> one, which gets rid of the 64 byte bounce loop and the cookie
> >> continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
> >> and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> >> FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
> >> failing a nowait write with -EINTR because io_uring task work is
> >> pending, and patch 6 adds a selftest for the io_uring case.
> >>
> >> One behavior change to note from patch 2: with VMIN above 64, a
> >> non-canonical read no longer returns after the first 64 bytes.
> > 
> > So the goal here is to use io_uring for tty connections?  While that is
> > cool, who actually needs this?  Are people doing lots of tty connections
> > that they care about the overhead of a normal read/write?
> > 
> > Ok, as I write this, I guess cell modems would care as that's how cpus
> > are tied to them for network data, but even then, the overall speeds
> > seem quite low to require io_uring.
> 
> The goal is not specifically to use io_uring for tty connections, it's
> to ensure that the kernel drivers are sane and predictable and allow the
> use of proper nonblocking IO for any device type, really. We have a long
> history of shitty and unreliable nonblock semantics, and let's not get
> into the historical mistake that is O_NONBLOCK!

Agreed!

> And while tty and model speeds are obviously low, there's no need to
> equate io_uring usage with only being for the fastest and lowest of
> lateancies. While it does do that, it's also just a generic async
> interface that you should be able to use across any file type,
> predictably.

Ok, makes sense, thanks for doing this cleanup work.

greg k-h
