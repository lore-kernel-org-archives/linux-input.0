Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717346;
	b=o4PcnHE6EkE+k5719FSCtigrweeYcIL/pWekMOEHm1pPUma1kUU2WgpwrGhjyhGQuwJF
	 aCg7+LNOflK3s985X6qL3HaHAju2LLz3AWiyRyeYfKozORxTRmRQeh6qiN8bXFm/6PuTw
	 4h57LjpivIzU7ZI2dEeRFC5nJ1lo63LKX5MNQwcP+n2KV9FbTgVhm+TItWL96EZ6puhil
	 ndHKBSo2eRpfgKOsNOzZbdqRE66Kr98BFTnGaE/FcXZ/aqqrW0V7FShl7UtrNjQFWr+ox
	 hbt3j3GI/o8OAf/JRvBSI6bKE6/HM7eaN32mB4ewI+n+H9t2hPcZeaDdCeHv7JchKTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717346;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=H6LlcmpWVS+S/9X4erwTT6orJhcTqTBpNT/9vk/UXsQ=;
	b=F4hWNGnIEkNOrvEZ5iNAdAVMxKkhZTUB4WE2L5aFN6AuCD1z7kTMMv+3i211hsO1UQEi
	 MQeieFJtuP+nsFgVUWcmnArzOhnuuxRF7GvWqwMiHOXvIjUDAkqvjST3Ul2bUz9y0l0ai
	 GhXR5G4VLqqO0geZMw8WWFRXQ9C5RXAxRrYBrUfmcNRNsOk5C/3EY8no4mkupIsaXO50E
	 g8Q0iBw4B1qlnfcMta05gcTkmY5VZQ7YkfXF/Dmdfg3nMjo2RuuECGZo7eXDQc7kWwbK+
	 +vvn2MJDJPMv5phhJL2RWNYfwjJR3qvgouiNE90OblNkuhRDwcf0JIlT8T0729Dzuzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pgr1Dia2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC872606A32D;
	Tue,  8 Dec 2026 08:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pgr1Dia2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED9C81F0092B;
	Tue,  8 Dec 2026 08:09:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796717345;
	bh=H6LlcmpWVS+S/9X4erwTT6orJhcTqTBpNT/9vk/UXsQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Pgr1Dia2B9LI6L3fq1j6i6plZ/rlWDPWffq6LSGNbrPppRYd9oj5Ko0yOiGTSZsfw
	 hAbjZs2rG5R34fYyHjbRx7qEf2UQ3k32qzzDuZFCzQSNAx7PRAeTEvUlIMZhm1/XfT
	 KMuvAwWhLJ5pb8jcmZPmQWPBKjS1xewmSBx2AUiw=
Date: Tue, 8 Dec 2026 17:09:03 +0900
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
Message-ID: <2026120815-think-grumpily-3d79@gregkh>
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <2026120809-stubble-disloyal-f8c7@gregkh>
 <CADvTj4odCeG-yxyxJahkLQ6wR0BjjE8RaZF8We1XuwHTRopOUw@mail.gmail.com>
 <2026120814-veggie-reactor-9c49@gregkh>
 <CADvTj4ohVR6ZLnJobKhv8uCP7b18o2oPVN+RF5FveaDG=4veqg@mail.gmail.com>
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
In-Reply-To: <CADvTj4ohVR6ZLnJobKhv8uCP7b18o2oPVN+RF5FveaDG=4veqg@mail.gmail.com>

On Tue, Dec 08, 2026 at 12:03:26AM -0700, James Hilliard wrote:
> On Mon, Dec 7, 2026 at 11:43 PM Greg Kroah-Hartman
> <gregkh@linuxfoundation.org> wrote:
> >
> > On Mon, Dec 07, 2026 at 11:30:35PM -0700, James Hilliard wrote:
> > > On Mon, Dec 7, 2026 at 11:13 PM Greg Kroah-Hartman
> > > <gregkh@linuxfoundation.org> wrote:
> > > >
> > > > On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> > > > > Hi,
> > > > >
> > > > > ttys have no way of being told that a single read or write shouldn't
> > > > > block. IOCB_NOWAIT is never looked at, and the files don't set
> > > > > FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
> > > > > io-wq or issues it inline once poll says the tty is ready, where it can
> > > > > then sleep in io_uring_enter().
> > > > >
> > > > > Patches 1-2 are prep. The line discipline read and write ops get the
> > > > > kiocb rather than the file, and the read op becomes an iov_iter based
> > > > > one, which gets rid of the 64 byte bounce loop and the cookie
> > > > > continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
> > > > > and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> > > > > FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
> > > > > failing a nowait write with -EINTR because io_uring task work is
> > > > > pending, and patch 6 adds a selftest for the io_uring case.
> > > > >
> > > > > One behavior change to note from patch 2: with VMIN above 64, a
> > > > > non-canonical read no longer returns after the first 64 bytes.
> > > >
> > > > So the goal here is to use io_uring for tty connections?  While that is
> > > > cool, who actually needs this?  Are people doing lots of tty connections
> > > > that they care about the overhead of a normal read/write?
> > >
> > > We run systems with configurations such as 3 uarts running at 12M baud.
> > >
> > > Would this help with that sort of use case?
> >
> > Are you seeing latencies or problems running at that rate today?  That
> > doesn't seem very "high speed" compared to storage i/o rates these days.
> 
> I'm not sure about latency since our use case is not particularly latency
> sensitive in general, however we have seen a lot of issues with RX buffer
> overruns that are non-trivial to handle due to the relatively high RX rates.
> 
> We're trying to move to DMA driven RX but I haven't come up with a
> reliable way to do that since the DMA engine on our SoC appears to
> require dynamic descriptor resizing to handle more than 1 UART at
> 12M baud.
> 
> This is tricky since our sunxi h616's dmaengine can stall with DMA
> descriptors above size 1 if say there's only 1 byte received over uart
> before a response is expected. The issue is that the dmaengine's speed
> limits are tied more with descriptor count than bytes being transferred
> so we need to dynamically scale the descriptor size up when the FIFO's
> have a substantial backlog. I've prototyped something along these lines
> but have not managed to make it fully reliable.
> 
> Not to mention it's way too easy to run into interrupt storms as well so
> a hybrid irq poll strategy also seems to be needed to deal with that.
> 
> I'm not sure if this is the best way of handling this but I've essentially
> tried using FIFO threshold triggered interrupts to dynamically resize
> dma descriptors, this kind of works but the logic is super complicated.
> 
> I did find a ton of UART bugs in the process of trying to make this work
> reliably so I've been sending in patches fixing those initially.

If you are having overrun problems like this with the hardware, then I
doubt the ability for userspace to send _more_ data to the hardware
faster is going to help out anymore :)

But hey, try the patches out and see!

thanks,

greg k-h
