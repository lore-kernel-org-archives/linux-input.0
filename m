Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796711448;
	b=TMQtFuG79tQKa16c3Tyl6VnawqtdSUWl2Q+Ry+lA5HJDAt0JRacHuwsoy6KnFCm+MtNj
	 MGTyQn8U3PSDG6Ja0lkUCMLrJTwNDkJO8VMzIaHC9xZ6+WhVWAbOW6gHzGsjhUeuQigJR
	 p/CAPlqB6/TslAace5s+GW5Lslju2mfbgbpNHYYbnk4k2pqsQz1/a9juQiCpVSxm413X0
	 ZuWYKY+0xk8ULivifovP4B9tkO6bmypxdbWencPadlreG3fg24DYhitH6PTMiKhuw2GcE
	 jRxU8TijmaedK8GZD6WwZgsTIY5iwolRdI/CGE1ctLVPevTscijSuRFXnyuFK8/9+KA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
	b=uvsHXDV8JQcA1c1eq10H2WFR2yFZdxKhuJvh+jDHiW3iTz0dkDgZ02AzZeX98+TaTzeT
	 KY4xmxApVHQZW+FCh4R1tBJO4lVOU8t0ifR0yoHN7iIzE+9NZIJIIgxebgVB7dJyQEY0T
	 dbjlwFk9sU/Sqd11wYa6W0O9xAUxIApMK5J4JQjdgC42cNFbQ3uuBypf6sPd1TJyYWikY
	 GyTTCAmOc7Wz+1A+ALiUzgN8NiybURkx5Ajkr71eQtr38V7ynkCneU+tZn4FElQMlv1eq
	 rDf7ptNwwR7vV5HaCl4bOx0sVCHVYhXwbZzXKJvv00xzoqn6d8e5Ms/hMrKqCQQHREA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuFABrtt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C05C606A32F
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 06:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C05C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuFABrtt
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f02470d653so987960e0c.3
        for <linux-input@vger.kernel.org>; Mon, 07 Dec 2026 22:30:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796711447; cv=none;
        d=google.com; s=arc-20260327;
        b=BRS1hheoA7fYhv/o7RZwpf93z6+1l4VfW49m6OjjY8UKpKQwlV47cNa4FDPnP0MnJb
         mYlc/3y5sxDqt/sCMa55KBCdfCT3Pz/v60Djhs1gJwNAD3pkQDhQwZHFZ+0JJDy5craj
         vRgV0AwlvjcEnGg75CzkpwzfXRF1qiOVw4a0AmhaPJYS7PGkWU0XRtyJ406cWZnmp781
         4/fNP5g6jzZPOe579l7lI5pM8Clk33/28nB8ZZGVlFIKIpLpzX0hucmSI/vKx74zRRge
         Rhe0wR3dElVcyE8aKd+BdIGD/tLow5AdaRmdTUeyYUuuq5jpcU4R7kKMMcApVvlLjq1o
         /4YQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
        fh=GWPm0QmXPkYfYoUJ4L3jTPmQRms8HFXrgRuYf4gynPw=;
        b=BouydBKtBgmKjt2gfaplN+BIBXv5drPTxljjy+M9Vm1T5vqed1VVazcz5Ali9fsmI1
         7mMk6gvzOKrbLS3nIiJLcgVrzXVn1MYSBMn53QmA+Sng6bxSUARCVJNB5wQdX7HwN+/P
         Aurw1ogziZz/fTQ7FXYeUvriKRmclkQAf9yDwI9+z/a8t4VGjIOrptyD7Jqvzx57Q2dF
         qGDBxEQ2gb3e5RwElGkLan0q+cb/KNUSeTkdP5JITJpHfuN2VrgW+aazXshani6WRDU6
         9lRFrNAq86GfKd5VJWWaJH9SQAURmx0qnRkUJWKYW2YEhSKuiQ1UX3Jr5INOQpi5VQnN
         KMsQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711447; x=1797316247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
        b=QuFABrttpbDnmCN0+weQ5KKalgC+jX9n/qT3NZcyRI1fjTtd3uDzEOXSI+zv+6eRlt
         MErv9KczJlCs9PIdmJXb2+aDAsh8XTXA937ncsdnxrZFtxC2FkgQsxbgvFebOBSLTGpv
         aBJS5qBHetiPd4O7YOoa4j4hceg08Ua4Af9XHV/8+M5Mtzzi/BimskiHikUiRfhR1JpO
         U3J1FXIhR2GQBbrI7yHkdXVi2N1Aw0HXiAa/7N4982JO4tboS7MV/Znb4VDAPRetOoks
         W8H4rDB+t0qlmMiZtPa6siT0onRboxqbmgqSi53pGYC7asRPT7SeB9EbFr793VtW58KU
         hukg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711447; x=1797316247;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
        b=qAGvXcZZir3D+qUBLqSULumdim7fRUXN1PAl5dxdrCceAP9QbJPPcE2IwyVkcruQLE
         gDarh2FMFzw4MZSB5W1RINjLTI7YCRVy1Hkkd583Svx20HpuPkHDxEByUtx40x2BrXV+
         SWYL9z13F7CN20uldHtfikRL/FpgZ+jfWsW1UKV1Wx3efFqJp40f3+DR/xIbskJ1Qkoq
         Vxtcfu00XNK61iId9PX7iGlmTsaQ8emzi7B53eb9VIw/xA+zeIaBPrTYupi77N1X/u9i
         jKqw7X2dn6df9NKZS85PvVmTCTWCb6robx94OIk4wZxrzyR+flVTlHMAR2akGclS3FSF
         SOew==
X-Forwarded-Encrypted: i=1; AL+hErGF7gOK05Gvzz8oVTmkVRqM14SPyb9MARKajLiufBwP0ATxr35zjZG09fgREEqla0GLTc6B5oGRqFDrpQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHN2rNQH7INSYXvLn5wF7ilWRWl7+o++v5hbMhKGz0cCMOPbOUQ
	5oJfImIcau2rBo1w3Z9lx7GLZrzEG/Ib5QAS9X6lJWNIGYTRx+T6uIZm0DlbAIJmmtuQot9nNZO
	zcSCFWKbzjXNk57NT23u3mEC7+15Hikw=
X-Gm-Gg: AZFdTZc3QIcP4i0i6LzboymTR4OA9+CadvVroHsOxnAXj1jFobfAXWvq5qNPujlM97K
	S0bEKnVw3g5mT7zT2JdGWDva1ZqedWvZgTggJu5VusTdonFwg5dq6hqItMmYClUUVt5whooDLzE
	Xmqmagl4Si4IrZgeI83gPDpSHFVsWfx1OSXGjewRfJhoeLcQkvraJg2MpJMicqHTyvEILf36apz
	YKba8natf/sBKeRoc7WEktyst1IYwNVUu2FkBQHRWVebFmN+L/oYtfTmyDU2B4vZBhC6Mu/04ja
	s58JQSzs7BE8g8H49VSZJGBMBnOtfsrKyL1JqQN9qavcqMofQVd086YA+rDjyQnj6yAKdas8fDY
	o8od/JOyh8/hvmJpjzIbtFhJ1B5tuUG0yxAqKie/OnkSj+89rSNyJPmeL+JgRNseG3NGS0F2I9p
	3HT5zFKpadzikZJSaZLO2RHT7Vfr0TYZcW7zsalMHDBFux1oOlc8IlxL27nfjQvY+p4eBDv85OA
	vSSUfhYXpTm5j3r5jEntP7mD8KN/wQ=
X-Received: by 2002:a05:6122:c9c:b0:5f0:452a:7a1d with SMTP id
 71dfb90a1353d-5f0452a7ebbmr2426918e0c.14.1796711446432; Mon, 07 Dec 2026
 22:30:46 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk> <2026120809-stubble-disloyal-f8c7@gregkh>
In-Reply-To: <2026120809-stubble-disloyal-f8c7@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 7 Dec 2026 23:30:35 -0700
X-Gm-Features: Aa3M54ogFNg04RELarvMFds4n8o15eY4qxNSdKRLr5VmeH1q-mSoboPSuLYzlTg
Message-ID: <CADvTj4odCeG-yxyxJahkLQ6wR0BjjE8RaZF8We1XuwHTRopOUw@mail.gmail.com>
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

On Mon, Dec 7, 2026 at 11:13=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> > Hi,
> >
> > ttys have no way of being told that a single read or write shouldn't
> > block. IOCB_NOWAIT is never looked at, and the files don't set
> > FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
> > io-wq or issues it inline once poll says the tty is ready, where it can
> > then sleep in io_uring_enter().
> >
> > Patches 1-2 are prep. The line discipline read and write ops get the
> > kiocb rather than the file, and the read op becomes an iov_iter based
> > one, which gets rid of the 64 byte bounce loop and the cookie
> > continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
> > and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> > FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
> > failing a nowait write with -EINTR because io_uring task work is
> > pending, and patch 6 adds a selftest for the io_uring case.
> >
> > One behavior change to note from patch 2: with VMIN above 64, a
> > non-canonical read no longer returns after the first 64 bytes.
>
> So the goal here is to use io_uring for tty connections?  While that is
> cool, who actually needs this?  Are people doing lots of tty connections
> that they care about the overhead of a normal read/write?

We run systems with configurations such as 3 uarts running at 12M baud.

Would this help with that sort of use case?

> Ok, as I write this, I guess cell modems would care as that's how cpus
> are tied to them for network data, but even then, the overall speeds
> seem quite low to require io_uring.
>
> Anyway, sashiko turned up a few issues, if you want to address them?
>
> thanks,
>
> greg k-h
>
