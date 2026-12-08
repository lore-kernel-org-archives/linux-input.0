Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796713419;
	b=cHu+ifZc+EWQ54eYHVb3mlCAkJw/pYJtFfjwaFYV5YWDs00Ic+dBmT3QLNDFOlAH0net
	 UCitODOUIT+6g/Wbs1irMsBhHCdk/Q865koOCn4AzNc0n1/sidV0AtRB8DIIJOz96JXIb
	 WXbdjtZza35zyofGVd3LdvL+eGNjTecEsdRMl1RvwtIw25aFP13OQbDZLOUDv0dWwXQ5w
	 6CmwCWihYbPkl06uydjCZehphsGyVEVeaD0a/cIiFrmgCHkIfa+Fhf41JLoZj/jGNYN5H
	 M/Rj9iIVMOjrYSokEonc2hXa6iLpLGLywsZXIW7a8ETS9G5mE0FQqdyjdRlWblN5f+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
	b=JZUA/UR/RLi/GY56V30YH+yoBASIyyMF5PqqWNzRTxiiUiFqtu0QD8iPy7RZBDsqQBzz
	 lma8klQf5alLfUt3sWt9SpigcguzmnwXhaCR2ha+PE+zxY4rhK+006eunlP20tE42hAD3
	 mff8ZFaMbWpHo4xX2bzq7Z0L7z2rJ93ZbvaY7k/BFVOuUuyPBBy6baQaGfsP4I6dKC3mp
	 Q3ln2oeulDS8EWiUCjjiBNMhCaVVzjnP9iosDwuz7r18Rjz0o7GLQl8FwOkQSSlsov3T+
	 ZB61JvpHV+3kUQ+aA5WlC9awUYGYsnGvAc3TrA5s18S8KtNUEX68ngaBtt+MkQecpEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbefjB+S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E05606A32D
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 07:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4E05606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbefjB+S
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-990fbae94f5so2345289241.3
        for <linux-input@vger.kernel.org>; Mon, 07 Dec 2026 23:03:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796713418; cv=none;
        d=google.com; s=arc-20260327;
        b=iukCmtBAGYMQjhVKjDVbOH5vKT9KvewV2S6iw+o2KX7HBrRpIvm/QFveIaJZR8evWR
         Rfz67L6OyGcLUKTRIZxnh3VnHHTHHyEa0S9O/8QBjhGF2m8OOdbWsiZ5VnqpjKW2FSRu
         PQ7dJ5l07mw3Wiv2/MzjQo96Y0ZEe17JdTOhTZCHTOK2vzUsDxmJGt8fWQP9w1eYQG0e
         lqQDLNES10HLgXBRo9nG5st6PO3hDp+TvhVDYMmApcS/tPPMOhFKrz62axzMbD3gZFya
         Re3nvCylonZ/bg11AOl321WSAmc9LBwtCztLjPjMgn077HDV/EBppgoZLkZzmp4dlGL9
         PZ0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
        fh=SgAHlWyZ1vcGOUWzTN4pVQIDUqZviab3647k5HOTtk8=;
        b=Sk0V3+NYDpLAte2eGidZ5h3UpcDdUlsiqiASkEIAHuleZ3x1qeD1enJM32BmUhmCr0
         lyrosNOyryvaf9LMjUeK3XnnVz/MgC2gxVGJahjU1o2I/ZBH2KXCp8eL+AoB6Va9qvVW
         p9PCS+7VhwVZzQo/OUCc8H2zY8Mr7i+lp3VFXLNHexlen1mtRnSNFDqzbs6q9G4omd5k
         MQJJ/fKh6mIbrrDP4/tX7c20GKj0XWCy1u+lD3/xIkESHkwpTM5muRXG7+IseoKCaHJI
         AaVoT6jIndbMYmqpHRpruiiEK9Ko0Qb0RTxuW6ZMl6oOyZohRh32+KpE44MM9Uid8E39
         meTg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796713418; x=1797318218; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
        b=nbefjB+SbDOT1GAmfYL2m7oGMDrGdJGistV88WO1ImrTKFDxnMkt1nZKhPTIdyjZ0P
         V312djjVarGUHXCZSvRG1CALPVCCMAZ8sbJ/2p8cu+LPxI6ewKiAnW+wMUcWQ4lrPOTp
         UYFBwYVYLR1jq6A6yIyE+wZA8oxbAjd7jNC3kVQjjrtec8OZQPeyi+rUn6XVJOyLxDk+
         DMjrhIaMO2yGVDecL3zvuko993n+VEAymGzRFkwtRAR+mOVins3bMZD+Cg/tjGeZcAcg
         g0Gq4tnG118TJUMb7h4u+kmXqxv8JkYqP6FJ7KyJSgBZ4fvx3ugAqzg7IWxsMMJKI+dD
         yKgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713418; x=1797318218;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
        b=2MCsbsS2EPwO4Q7UJlwDjXY0M4ltidDFvSx+olvaNvevRlxvwDI8I5NQCVyvcScOqS
         idiMxbNJ5ttAysxq8OfQxbiNUHXAmyWaCQraib/S2Hox8b1Ntz3xkyg+QSYRlPdCMSYg
         TmPjg9n1rR00lSfJjOczYci3vaF5+1abQ66QR9yxrroF3WTiCz9rajeB117dn0Z4Ks7c
         DPklxLTEmA79f2n+jiK/dvSi8hpY0Ho8muNymyE5mDzuB4LjWZIKfpf3QitCgnrGaVd/
         e1VDotA7a6SYacKdWt5y9kyjL16xgp2LfAIqy5IR/RMvaOEPE55q29RlJD8r8PCqrZ3Z
         cScQ==
X-Forwarded-Encrypted: i=1; AL+hErF9XULeQqJeosygnwPWPO7Ni24q4vPvGGGs2KHyZX+JnzsznWVXrB0FSDq4Usqaowhn344dsAvT7iUjBw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFjXGg1HsmZkm/wbXRLUNso8w526UHN7WSIKy8+XVn2T7thcMcQ
	JJt6WKUuW58ql49kZULNYJ2XHSNt7Rl152xeEwWyz0Kt12bYb3VzprzZK75lh7y3wYGZ6BXfJwy
	QmdxnnYQE/5OWscwqHbWMNAEGyo0R/D0=
X-Gm-Gg: AZFdTZfgOCovj19kFvcSr6O8wzlrVL57tBHaE6EbndsVrSKY+64BA5qpWq5dL5potFL
	bxFkVE9JHDYom/LfQLuXk/0HzspXYKZiw4HfOuU+TVJbVh/PbRacMGJT9Yl+Lqq8b0dgZ6RXNu0
	nX8eW+gwKuNKI3RZknSJMnUCiLMtboU/89/kJFXLDEwaAuULFcZEMkeUBoOp3otfIFcIzToF5ue
	CdZJLo1L3aSc5ENgH+6oW2DyNUqFGPliX5nX6xOZlsOydRD3JIxF4c4Hf4bJ0G0TmcsMy8xEbC7
	CfUaxsICny32Fsk6vCSD2Jt3O93MEpM8PGbTLp6ySxAT8bVuozr65sIg0rNzLciyZbSZvKBXDgg
	md0Q4gBHmkEwehkRremcP7/GpB7yTOZjbmBRv6NxLlRErjRsHrKObcgJL32YY7oS6yFuCKzBuRE
	J78WH2C99g90D3HrNIfR5d2aKKALqb7p/wY4e1KbWX3uj7yZL3JiyFruZ2cQ96l+oGm7IKrstXW
	XqUh7aCrHkz8u8CkTbtuehVEBnQ7Ng=
X-Received: by 2002:a05:6102:54a4:b0:7db:385e:c68 with SMTP id
 ada2fe7eead31-7db385e1d2cmr822749137.14.1796713417681; Mon, 07 Dec 2026
 23:03:37 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <2026120809-stubble-disloyal-f8c7@gregkh> <CADvTj4odCeG-yxyxJahkLQ6wR0BjjE8RaZF8We1XuwHTRopOUw@mail.gmail.com>
 <2026120814-veggie-reactor-9c49@gregkh>
In-Reply-To: <2026120814-veggie-reactor-9c49@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 8 Dec 2026 00:03:26 -0700
X-Gm-Features: Aa3M54oUYgZuaYtmj9qcZXZtHJA4XHDmDNx8eNd_8LyK-IfozMxlaP01DjuNB3E
Message-ID: <CADvTj4ohVR6ZLnJobKhv8uCP7b18o2oPVN+RF5FveaDG=4veqg@mail.gmail.com>
Subject: Re: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jens Axboe <axboe@kernel.dk>, Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, David Heidelberg <david@ixit.cz>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, linux-bluetooth@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-ppp@vger.kernel.org, 
	netdev@vger.kernel.org, linux-serial@vger.kernel.org, 
	oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:43=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Mon, Dec 07, 2026 at 11:30:35PM -0700, James Hilliard wrote:
> > On Mon, Dec 7, 2026 at 11:13=E2=80=AFPM Greg Kroah-Hartman
> > <gregkh@linuxfoundation.org> wrote:
> > >
> > > On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> > > > Hi,
> > > >
> > > > ttys have no way of being told that a single read or write shouldn'=
t
> > > > block. IOCB_NOWAIT is never looked at, and the files don't set
> > > > FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO =
to
> > > > io-wq or issues it inline once poll says the tty is ready, where it=
 can
> > > > then sleep in io_uring_enter().
> > > >
> > > > Patches 1-2 are prep. The line discipline read and write ops get th=
e
> > > > kiocb rather than the file, and the read op becomes an iov_iter bas=
ed
> > > > one, which gets rid of the 64 byte bounce loop and the cookie
> > > > continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hd=
lc
> > > > and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> > > > FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() fro=
m
> > > > failing a nowait write with -EINTR because io_uring task work is
> > > > pending, and patch 6 adds a selftest for the io_uring case.
> > > >
> > > > One behavior change to note from patch 2: with VMIN above 64, a
> > > > non-canonical read no longer returns after the first 64 bytes.
> > >
> > > So the goal here is to use io_uring for tty connections?  While that =
is
> > > cool, who actually needs this?  Are people doing lots of tty connecti=
ons
> > > that they care about the overhead of a normal read/write?
> >
> > We run systems with configurations such as 3 uarts running at 12M baud.
> >
> > Would this help with that sort of use case?
>
> Are you seeing latencies or problems running at that rate today?  That
> doesn't seem very "high speed" compared to storage i/o rates these days.

I'm not sure about latency since our use case is not particularly latency
sensitive in general, however we have seen a lot of issues with RX buffer
overruns that are non-trivial to handle due to the relatively high RX rates=
.

We're trying to move to DMA driven RX but I haven't come up with a
reliable way to do that since the DMA engine on our SoC appears to
require dynamic descriptor resizing to handle more than 1 UART at
12M baud.

This is tricky since our sunxi h616's dmaengine can stall with DMA
descriptors above size 1 if say there's only 1 byte received over uart
before a response is expected. The issue is that the dmaengine's speed
limits are tied more with descriptor count than bytes being transferred
so we need to dynamically scale the descriptor size up when the FIFO's
have a substantial backlog. I've prototyped something along these lines
but have not managed to make it fully reliable.

Not to mention it's way too easy to run into interrupt storms as well so
a hybrid irq poll strategy also seems to be needed to deal with that.

I'm not sure if this is the best way of handling this but I've essentially
tried using FIFO threshold triggered interrupts to dynamically resize
dma descriptors, this kind of works but the logic is super complicated.

I did find a ton of UART bugs in the process of trying to make this work
reliably so I've been sending in patches fixing those initially.

>
> thanks,
>
> greg k-h
