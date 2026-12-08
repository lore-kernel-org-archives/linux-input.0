Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754699;
	b=DUwqUnbojzbDxoVEHO4ySnbqXcG+ZG0eHVhqHcIBcmNAzBDXgGOV4n0aM07/irQ+eWai
	 JvJonEpgPwqRAwuf1Hw7rDyRDbzd7nFs+XvdY8d3NzJKMlVcme97Oi9QDVv8s5RqOXZn2
	 3OoycJd38Sc4wZqckriU/hMGX7/yY0yv49S9thB9F7E3gqBOiWfAiInKZ+F3Xqe/mX/vj
	 35xTvSnpG0wAWPdzolKf1fZNCHhlNQsGcqQIUkTilxALri9m83BAMVw4pYPiJgFzAUkyc
	 JI+yWJZ+XpGegj+YAz7EH+5lU5h97rKZgoZPtoE2qwZMinrSVWV4ytmXGvhARm6b/PQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
	b=YHy8IpANYT8+Bwj5zizymOMSgFJ4Yp5rGfYbMTEwJGlfm9UYuOvXiw1lKtGk5+fq79Xc
	 84alZ48hOGtn7QrTfLPbO7TrvAdnXiSNms31s0B91yFPhpLrPWu4bwr/N7SfVnHwDo4HX
	 6i2/UZnxoh+bv+kY5KPA2/YlH1Wrt9B2FEQqRIxJIQshfrj1Q/B+fNF9xyJRTtBsNE35r
	 w+vKWufWKG/e0TVKBPwuROmFeOVrMOzfMNqNo1tH4WZAL2FJh2oYMAVvJSctJfPNHfvCt
	 qLDVwTOkl/jWQL6yvxG3yaYCE9z9qujO+0A8L8QRBtajeKz0Mv58QEdYQeVBBoUkikg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMhnRgW+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B561606A335
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 18:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B561606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMhnRgW+
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7d65662077cso33501137.3
        for <linux-input@vger.kernel.org>; Tue, 08 Dec 2026 10:31:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754698; cv=none;
        d=google.com; s=arc-20260327;
        b=PU3kK7RL9i9ZfnDhPqH83OHEl1Q4fpyMmtX8hRDs6nZ0PQSmpzA5NxYHDutg05DGTG
         02fXgWaqV+XOllZj6yFa+mMfqqcep2Oi4unv/MUDK1/enIpfORznXjFLBjgPz48Osm9b
         lU4oWl+x5+gE6E6xZbHOLrShBFImiDcPsCQyotmgJ10OZEVYvmMJ8Myep83rM3GMloiH
         cTmdMu9tCXr/C7Q5PUmjzk/9oV3/i4rsVBOTUBSTWNalUvr4ORq3NGrihV0uAhXJycHY
         QN0Wv1L2rfUgNWF/Tu5T2towe8HwT7klwbM8qTtrlGLxJ+WYiFioURkwCfsB2Pjcolfp
         7vKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
        fh=ASgoHFFpFQGhQk6ggYFHZE7ywKHKclSe/Z9EYd9x68c=;
        b=OYMkXaMdPHYiLTkO3+VluB+1D14spDjLHysAIPtStvU8j9LQoC4QtvyeX9ajIt1Wt7
         cxTgEj7BPyv3REtVGMFr19bto1dg1cGJCTPSGBNZl2eoUMbNS3OU2q6pces36lsxGGHV
         f/LYqxxtqlVFzw3qEX9P0R4hBB4yD0wWA+eYnci3bgxEYFaW9fJAGwEF7DUJRp+0u267
         vPiFNth9VDHD3H3MwSjxFmOHcdurQXObHzIeVi7ixcIlXKZaqu8msThuFq6HkuBSNS6w
         zCWH6t+TTBTD0RUNSdNX43HEBgdw+AZixVQgehqwTzi4XMHP6e059HO1gN5fh65DBDtH
         TULw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796754698; x=1797359498; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
        b=hMhnRgW+cVT3SOMgOTZp73cy+dNeRkFKHluxwA608euM6gfkM8GDYbDV4o9XDeQAyc
         lI76xclnaWJdbDN+9dwIbRffW6o/bVqJCJ1x+7220sTZX4Z3b8u27QNPK3yDuRToeEio
         NesAn8U14n/qpLygxszHJWEDgxaZbZectaCz5qpgpUHEf2ZR+Cwj+TSEboQAmskc1+xt
         l87J5fDmINgsKLP+QrCZOGWbrX+D2Qn+PSpr5FUkRMCtWBGN285LIA91IG0cAWbQhjE6
         ecUyyc8dZPHrFTiJ9uwrz1L3AzDGnH9v3hbuZ2lKaVboChEqWCOna5unPxUCf4mdEFjW
         cVMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754698; x=1797359498;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
        b=nZSbUdejaBlcv5pKOpfq/R+hPYFQNl2Lrt8er5I7XAs3LB04T8Dpf9yL3KTarw7INK
         KlON6ugIv1p6pLkI9jXMCNAkwWZXbJhcK/V0um6C3Bdlszghht2mFEQvMOD0CZ3Kdae+
         UrmzuhL2y3PO7mHtD/L09q2tlDK8xmwiSdsKN5x6Sw5MyVCm3houu1Xfkq2JS3iGvlUv
         slCdzmtSc1tNoYaF2P/4hZiDdwFgi/xBI3PQKfYMxxOYwEIW/0g7LtoqU0mbOjcH5/Fn
         eDud6HM9gVLPX0kvSnp9VlsUiJy35bV6ufIde1PPjBOaKmrdu3YrM6IdjtQ0fGJyHDWK
         yJog==
X-Forwarded-Encrypted: i=1; AL+hErHm9R1yAq3KNMt1mIzVfnw4gjgFBhIURK3Mvd64E4+fowrFbFCdzxt5EIDAev+Ohmaza2zWBl92jwE7LA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFGRJC7mH1+4OCJSKTsJ+opEeyXnhOIFdQLa+cLYHeruDXHxU64
	wpVbInPwd1CpX2sw+jiQqYWe/enyA1zsYg5QtgPcJRwOQ18t7iFf7r4BA80oCmsUCfI4zUXuTNk
	3JaYLLMhnsbGrbPRlYq+nEIHRGEEk040=
X-Gm-Gg: AZFdTZd8NuNmLpf9hz2gCF3N0zkp1cVX3KwtXRzdj5DWLm4WlHNtHgrFxiFdrg+B1wT
	30BLsEMRxA8WgIVUkNoKzATDSxjh7qeAQ60SKlz7GdlYkwURzjwtvaj0HD/vnSnTjt0yI3S7SUQ
	oBQqnFLzkMLOwTRzc6YLTwGHY63zqLdIbuwQrNPNejDt9XXfjk2eAypLQznc/rMvM6ClGoeZxrs
	pmO3mmiwO2p9XOpjrU6wb5ydktY2SOPigqz637A3PUAATuY/yBeHE9Ff68sBFRzZoL7jFeWO2nn
	FfiY/uQp3TAqaMOp0B/MiFlsVCj6J8xD4RMQgOucCc2H65xq1s0EnCLtLUSTF4kDkjuYct3KhJH
	I8s0ljJVnpMTFnaZoIAeUd38EY2LcDctEe4+3U4MW8zEdq47PgzbP+6uboRCMidZ+B6uQP+P7Fu
	boHU/caWObCB5NbDx6r+Ovh+Ka+OXc0/G1PpPMHjcN+kZlNd/c0Zlg1kGqWr/aACrW8XKFFywWn
	qPs2kiw/e2nlMVySNfA0PV0DqnCClI=
X-Received: by 2002:a05:6102:6cf:b0:7d8:7198:9ff with SMTP id
 ada2fe7eead31-7db48ac8f3cmr61428137.5.1796754697899; Tue, 08 Dec 2026
 10:31:37 -0800 (PST)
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
 <2026120809-stubble-disloyal-f8c7@gregkh> <fa3f5de7-e13a-4b49-ad0f-c3fc0bdcd645@kernel.dk>
In-Reply-To: <fa3f5de7-e13a-4b49-ad0f-c3fc0bdcd645@kernel.dk>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 8 Dec 2026 11:31:26 -0700
X-Gm-Features: Aa3M54pwP_ChFYes77yYFEyJHk8oNUU3pSOo_jtcQSuOnecEE-Cx7FAOnOjtRnQ
Message-ID: <CADvTj4o=rWqqEg4Kn8muLfXRkX4ECsNqRgRczunuG0NvhAUF6g@mail.gmail.com>
Subject: Re: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Jens Axboe <axboe@kernel.dk>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Shuah Khan <shuah@kernel.org>, Daan De Meyer <daan@amutable.com>, 
	Christian Brauner <brauner@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, 
	linux-bluetooth@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-ppp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-serial@vger.kernel.org, oe-linux-nfc@lists.linux.dev, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 6:29=E2=80=AFAM Jens Axboe <axboe@kernel.dk> wrote:
>
> On 12/7/26 11:12 PM, Greg Kroah-Hartman wrote:
> > On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> >> Hi,
> >>
> >> ttys have no way of being told that a single read or write shouldn't
> >> block. IOCB_NOWAIT is never looked at, and the files don't set
> >> FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
> >> io-wq or issues it inline once poll says the tty is ready, where it ca=
n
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
> > cool, who actually needs this?  Are people doing lots of tty connection=
s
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
>
> And while tty and model speeds are obviously low, there's no need to
> equate io_uring usage with only being for the fastest and lowest of
> lateancies. While it does do that, it's also just a generic async
> interface that you should be able to use across any file type,
> predictably.

One rather common issue I've run into is that uart TX doesn't have
a good way to provide frame separation, we can kind of hack around
this issue in userspace but it's not ideal so I had prototyped using
io_uring to allow submission of multiple opaque frames:
https://lore.kernel.org/all/20261208-submit-serial-framed-tx-v1-v1-0-07c775=
4dbdee@gmail.com/T/

>
> I sent out 11 short series for this, with the hopes of closing all of
> these gaps once and for all.
>
> > Anyway, sashiko turned up a few issues, if you want to address them?
>
> For sure, I'll take a look at them.
>
> --
> Jens Axboe
>
