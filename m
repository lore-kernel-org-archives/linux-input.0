Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712232;
	b=xnSTNQRskmaHdvFJ5A0mIZJPrgi6tXpcfNG3WN5G/+cYi0YPD3aGYcQ/3/7+kOn+dTCB
	 ejZFuCoFQzaItay4Hqwaf03XoSaMdlKmGF0ihIMZB2aLVM/6tUMiGBCOlHgHcMQJu1aWu
	 1/UNOSc9arl6WPjf3HFyLW9/nUTG6KGrDtsj4hddvbrlSdmgtCcDnPy1ePuQCrfKxu39s
	 ywmebweuIKbOxV1B4TXBTD5NwH9OgWRxYXj/IaehA9bTSHppfqoNZGj/wIUCl2fn1wECt
	 CvGvb9lxAjkh9dOzRbHPbpPk5bcMI4TMtUXN2KVjRl3df9+3f2W8T74jWdJXswQ4CmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712232;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=rXfM+Z6Zl+OU8npe3zNce+5yjWxqn5TJPNSNLpPjHyI=;
	b=1mUEp99I1nKGNBsNiBRE+6J5jteKXnUsXbhd5gv0PbbnGMDfjmSf5LjIs6nRcwxW9pmI
	 Iydc4Qg/IOhpTw4FZNBl3HwdAr2IPdJKJJ8RpZcfoXxozHXohJEm56JlQrkrkgfq4QniH
	 YhOg9nSvu4uBOHHmE9K0bSK6tcc6O7E9zoL5efn8epE7Vut4BfCI6mdio6hX810sI5C87
	 yG5FI2y7xghzijOXc/r2OmCW2H/78cCsDnLgN7ys9trOB4QQb83SqQtqZnkenZCJcRj2I
	 p/jHt4/+3qxn2kmKKAsqdohTpRjcGD6/I5jXbx4eNn1Xu+TRa96Dn1zX8rFEjIn1y+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="SoxiYP3/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A637606A31D;
	Tue,  8 Dec 2026 06:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SoxiYP3/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 806B41F00936;
	Tue,  8 Dec 2026 06:43:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796712231;
	bh=rXfM+Z6Zl+OU8npe3zNce+5yjWxqn5TJPNSNLpPjHyI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SoxiYP3/HlwS9tDPxTaMHEeurrEnn6aRsjzZjUmJ0KCWjoBfzoJHCdYfoh+JUrfLW
	 JmNr5aOZOr64uGjy6ssxxPAyhj9PMCRf/wQ0ZQ4KD0PMBj2eiJE0yGPBrpVJwJZKO8
	 nSZgMCOanzLFOf95gysa56UqQ/MC0+srt9io/Gu0=
Date: Tue, 8 Dec 2026 15:43:46 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Jiri Slaby <jirislaby@kernel.org>,
	Shuah Khan <shuah@kernel.org>, Daan De Meyer <daan@amutable.com>,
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
Message-ID: <2026120814-veggie-reactor-9c49@gregkh>
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <2026120809-stubble-disloyal-f8c7@gregkh>
 <CADvTj4odCeG-yxyxJahkLQ6wR0BjjE8RaZF8We1XuwHTRopOUw@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CADvTj4odCeG-yxyxJahkLQ6wR0BjjE8RaZF8We1XuwHTRopOUw@mail.gmail.com>

On Mon, Dec 07, 2026 at 11:30:35PM -0700, James Hilliard wrote:
> On Mon, Dec 7, 2026 at 11:13 PM Greg Kroah-Hartman
> <gregkh@linuxfoundation.org> wrote:
> >
> > On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> > > Hi,
> > >
> > > ttys have no way of being told that a single read or write shouldn't
> > > block. IOCB_NOWAIT is never looked at, and the files don't set
> > > FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
> > > io-wq or issues it inline once poll says the tty is ready, where it can
> > > then sleep in io_uring_enter().
> > >
> > > Patches 1-2 are prep. The line discipline read and write ops get the
> > > kiocb rather than the file, and the read op becomes an iov_iter based
> > > one, which gets rid of the 64 byte bounce loop and the cookie
> > > continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
> > > and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> > > FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
> > > failing a nowait write with -EINTR because io_uring task work is
> > > pending, and patch 6 adds a selftest for the io_uring case.
> > >
> > > One behavior change to note from patch 2: with VMIN above 64, a
> > > non-canonical read no longer returns after the first 64 bytes.
> >
> > So the goal here is to use io_uring for tty connections?  While that is
> > cool, who actually needs this?  Are people doing lots of tty connections
> > that they care about the overhead of a normal read/write?
> 
> We run systems with configurations such as 3 uarts running at 12M baud.
> 
> Would this help with that sort of use case?

Are you seeing latencies or problems running at that rate today?  That
doesn't seem very "high speed" compared to storage i/o rates these days.

thanks,

greg k-h
