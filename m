Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331264;
	b=JJ6pJ6FMLEmd7lFKllpL/KUs3EuJ8uAIj+raeoCskPY4YCyEyas2+GFbU7XxhCdvqVBx
	 deb11EEGCAdzvlh2jU0YDkWgFaxqPjbBWSCAxbCx2SLya+ldPz1LeS2/HRL9KAg1ud7Nz
	 tKi1myRioEaC0T5Y+OjC3w/7lOl4CR6+PrjtZ1y7VPVuRFhiehir3EX9kuGGRCFQ58ZZu
	 MDrrnq9CCeOIiWleobV/9Tk9eKy0PMMUWr/iRuGpJatjH82pMZPeuzWx1GJl6GOChOztX
	 KgerT4oxbRSEZx++1z2evKHLlP0Vq4jePxMDsJgaacIF7pqm3gchM10LEJAz2+uVOmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331264;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Hg/ciDg+AzudM+Q+AH/FzCmz1zAWs1/oievzN3fjBTs=;
	b=1Io3ABMUTNHt0eyLKKEybPCUB05rDoircUPl04Q/HYhNy7m4Ocf+gh9sYsYzPIwxpzRl
	 tL/WxBxusgbzhYoIDAUy9jC/Kas4LjE7PuHcQJay/Xj/Nz7lYDoREbETTtR+9f+9v60Po
	 lRaIFZGUBibf4W63Aj/4dyJeWK/6jzIQ/DKBZXg6L51cui9Acm5T/ripCy8vwNxiIpcNZ
	 ydyfZu/EoRJm3dAJUMjiU6UdDzdqOZfsBY8VZMbiUfZx+UpbMsoLADkF2zgdevd/uiK15
	 GOPkH303ZKCDbdDFC98hJhyAlGcrWia/9x6mLFtdT4g1BL0R4MOirAktWgbP+TuQtZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZmXy7Kxk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91913606A31D;
	Tue, 15 Dec 2026 10:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZmXy7Kxk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D8B51F01567;
	Tue, 15 Dec 2026 10:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797331264;
	bh=Hg/ciDg+AzudM+Q+AH/FzCmz1zAWs1/oievzN3fjBTs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZmXy7Kxk1u2Yb3KtEMfOE9vyYJB6GEo1gGkU6W1FpjpYDecxgl14IkLMHIukVXo/w
	 zGaHWg/7cXAXF3/bqwCh4qR/K+MWytD4LZ0v1QGh5eNL+Td47PS8Y4nx9AUg1OMy+X
	 wIu8lJtV1RxT8U3caZW3pijHwSfVG5M02lcHJugc=
Date: Tue, 15 Dec 2026 11:39:53 +0100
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
Subject: Re: [PATCH v3 0/6] tty: support IOCB_NOWAIT for reads and writes
Message-ID: <2026121550-glowworm-masculine-b9d5@gregkh>
References: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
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
In-Reply-To: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>

On Mon, Dec 14, 2026 at 04:56:24PM -0700, Jens Axboe wrote:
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
> 
> Signed-off-by: Jens Axboe <axboe@kernel.dk>

I've applied these now, thanks!  Let's see if testing has any problems,
and if you want to address the sashiko comments, feel free to send
follow-on patches.

greg k-h
