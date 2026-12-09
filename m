Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841327;
	b=dq/RASXULQOLh+vZsWVh1950SiGsBW/3WIkCT/JdjZvkNuUI0UGZilIcgv2UZAaT0H8y
	 lC+gnWvu2gvv8YvcXLFrAW9bWS96i2j+VMOwl96BlqRIDvw2jv2JriNSCu+7nxT4QQZQP
	 AqFYlkRdbCJlJ2yhPumK/19WZAaz5tQ/P8Rd2lCk7wqVUbSCVTEhUGrZ8nTJR7/jwQ3Np
	 HDCqcXzQxnnnD/VYRIvvG+ugXy7CXk6Ark6M7cb0m3CAHV5fIjKJcNynKWWbk8rIOCI7B
	 0hlyBzi5jrQ3ka5zNHR/52tkq4OHoBnvOeCoxga7Zv+x3/7xlTLLQFIyOhFYL6YxzfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=V4zSYoeFqyBFiPlp4RxiQHgzwn3JO/9fuzUtyULO0eY=;
	b=NmsQGcgsFGjky4Kptt5cYZ+M9WfhS2aFFziKOMVYYgUZHt+VmYcmcW6rUzKVqwBaVhOL
	 0E4kLsMOfCES8fe1axelhS5lZftbVdy8v3waMsthujpdsSAnEe9hurRlDAObqpJPC9USI
	 qcoGhY4hDHnllinKXRDz+OxiYUTMZyagHx6Gn+bHTDFRZeRecRvYzkKfqjgMu/XRq6UFe
	 Emn7/ut/C3qHfBiaeuoNiTga9bdyNY2OMDtwQZItHqmCt6pLVCYgmgJaRwleWhQxXVScE
	 SPdgbgPrKSFBbNftLS4tOU5Qn5Wu8mNCoOtJE1v7JPDXyswukb6Edv3NmJGPtQT2NrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DrDaNubL;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1483606A33E
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 18:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1483606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DrDaNubL
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71ad5f20016so764809eaf.1
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 10:35:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841325; x=1797446125; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=V4zSYoeFqyBFiPlp4RxiQHgzwn3JO/9fuzUtyULO0eY=;
        b=DrDaNubLjchtFQ/Q44EKYp402+aAIMPrhKsr1/yrdMp6c5lhnI4bKdOoEnKJYE8/Nw
         KGPtWPI75N4ww+jjRnGC9AlaIfPSLn7zJQ/52bhINuReljSm5ajV87vYEewN4+wAMuf1
         /WpUlU/1uk/1HDlJRBPX5RmY/4137VNeWXnGsC5kAkBltSiN+o8Qmsqbsscf9cmNNyaF
         FsDTEq2Cb4hGWBv3dsPdrX/1fMESGTHeDoc9TLoFLA0uDILT6OAsCKFvWiG2XNT7UZRm
         X8Wse5xpDLsG/4pMmpbNzLjlAPMxInd41bsAxK5zCXT4JbhsqXfPdVkQitmJFR9kupdu
         esnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841325; x=1797446125;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=V4zSYoeFqyBFiPlp4RxiQHgzwn3JO/9fuzUtyULO0eY=;
        b=nzFKm8j+w3giq1xKgMzVBYA8hyQ2msLjDWqAOLGcNg4TshIMmUByCJJEbnjTbIbG0o
         uGW7WpIQ3F3446wVD3m7JIrov6+gFHqxoQIFe5pAX3wd+B9f6Pw+KyVaDmUrvWoFoqMX
         oNwWbY0Ssu59tRwvrph/Nj+vG7h9HqqAlQ6JyqyWJk8U79d9wn6YEic2mWPajMlHW9Uq
         eQRZv1RXiYoqQAeCTWiR2vLl2U58zCq01TkRGillGTPvcjd3V+3S2vlSYHCr20mHAoaq
         7lVAifPW7qVdmSYQnNtdW8SGqCqWryDquuK5XftRFY+Oxhb1GziTR21LHihaWu58YN9e
         logA==
X-Forwarded-Encrypted: i=1; AL+hErEajWempkeAx8FKZNqKOTY1HfSHKmr10m4DYz4wqShsV5qYSUKu/Zb7czMtRnc1f1S5XlQptkNhp9jOEQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/8EXlGWQnL0e07TBNmXpnb/+pQqLQldVHYepDgnh2kOv0hQDYO
	163vC7vZ+Vybok7rQnXED7FY7FlxaesbtL2sfJ/2aHQSyA+Q3gy1xemkGHZzEW7ZajQ=
X-Gm-Gg: AZFdTZe/V91/UAepSDY89v0+OoST/5f+8GdKipyJVAGzJlU1rAzaeXvpKsw79sgdPL7
	Q5qT0dwrgev3qXu2cVpYFElSzvZUSEkktz53Gma802ySYs3m5Z5/WUJ046/dirvgMPVpsUsPEg6
	OKWs61/s293JigimOlSK/ztgx8WDdW2l0C3dBA5+dKY6U1ggVNBFX0ZcDa1XRiTuXAZnBMO4K2d
	cNX0UST2LxSSphR4stmA+stFMqoBKDdlJZlGpTsJPF3FL/9uk1xxh1Io1msjgk7yWPZNRak2U9U
	Pi+XcmuUuWg/Csp+PxnfGV20pyXBXXDZYfyvJyDiCUnCu+0aEEOkZcyM0ZDJ0xYPz2uqoM1uXkA
	GZwKh3SuBtOC70tcAQGx0UPI5cH+I5Vr6xCrkKQA922oEbkEtw25BNj8AXgLhhPfjTGEls2n8+D
	36vxowh6I1GLaOQeQnWSNVLMEJV2XgaONhsR56VPhrvT/CccuZbhKBDUuBF8mNJBlZM8YKYNuG3
	Qy/7zKK1X8HKqd3VnBjB1L3CDcKrfcrvHLl4yDuGojCC8ZsOnZeExs0jY6Nx55VTr3UgqOTvncp
	Ks5lpTq9RLSL0SnKL/ybICCWUINLRwzWmhRojFBdxPoyTuvhW4L8pxkUvYozSu0MaX+/GwXwADc
	Qtzv0OrwTb9KoiWarKMbzZTqOaBehWhNPWqDOetUD15iZXr0=
X-Received: by 2002:a05:6820:3398:20b0:71a:e6e4:553d with SMTP id 006d021491bc7-71c29b84c9dmr1992558eaf.69.1796841325224;
        Wed, 09 Dec 2026 10:35:25 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac68b6esm2974259eaf.4.2026.12.09.10.35.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:24 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH v2 0/6] tty: support IOCB_NOWAIT for reads and writes
Date: Wed, 09 Dec 2026 11:35:22 -0700
Message-Id: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NwQ6DIBAFf8XsuTRADMae+h+NB8Clbm2wAaQ1h
 n+v2muPk8ybt0LEQBjhUq0QMFOkyW8gTxXYQfs7Muo3BsmlEpI3zE9vTYmltDDjrGqMEo22HLb
 BK6CjzxG7dT+Os3mgTXthNwaKaQrL8ZbF7v0NZ8E4Q2ucErWoW9deRwwen+d+hK6U8gUHLJm2t
 gAAAA==
X-Change-ID: 20261207-nowait-tty-bfc67b617ac0
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>, 
 Willem de Bruijn <willemb@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-bluetooth@vger.kernel.org, 
 linux-input@vger.kernel.org, linux-ppp@vger.kernel.org, 
 netdev@vger.kernel.org, linux-serial@vger.kernel.org, 
 oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
X-Mailer: b4 0.15.2

Hi,

ttys have no way of being told that a single read or write shouldn't
block. IOCB_NOWAIT is never looked at, and the files don't set
FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
io-wq or issues it inline once poll says the tty is ready, where it can
then sleep in io_uring_enter().

Patches 1-2 are prep. The line discipline read and write ops get the
kiocb rather than the file, and the read op becomes an iov_iter based
one, which gets rid of the 64 byte bounce loop and the cookie
continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
failing a nowait write with -EINTR because io_uring task work is
pending, and patch 6 adds a selftest for the io_uring case.

One behavior change to note from patch 2: with VMIN above 64, a
non-canonical read no longer returns after the first 64 bytes.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
Changes in v2:
- n_tty: call n_tty_check_unthrottle() when the read is done, the loop
  doesn't get there if the read filled up (Sashiko)
- n_tty: return what was read if the input is flushed while
  termios_rwsem is dropped for a copy, rather than wait (Sashiko)
- n_tty: don't skip the pending input flush for IOCB_NOWAIT. poll does
  it anyway, and skipping it could return 0 with VMIN and VTIME both 0
  or lose the last pty output on close (Sashiko)
- n_tty: IOCB_NOWAIT on a file that isn't O_NONBLOCK doesn't return
  less than VMIN when VTIME is 0 (Sashiko)
- n_tty: wake waiters if input is left when atomic_read_lock is
  dropped (Sashiko)
- Reword the FMODE_NOWAIT commit message (Sashiko)
- selftest: add read_with_vmin, don't rely on a sleep in
  write_without_room, skip on -EACCES, use KHDR_INCLUDES (Sashiko)
- Link to v1: https://patch.msgid.link/20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk

---
Daan De Meyer (2):
      tty: n_tty: don't fail IOCB_NOWAIT writes on signals
      selftests/tty: test that io_uring doesn't sleep on a pty

Jens Axboe (4):
      tty: pass the kiocb to the line discipline read and write ops
      tty: turn the line discipline read op into a read_iter
      tty: honor IOCB_NOWAIT like O_NONBLOCK on read and write
      tty: set FMODE_NOWAIT on tty files

 drivers/bluetooth/hci_ldisc.c                   |   7 +-
 drivers/input/serio/serport.c                   |  10 +-
 drivers/net/ppp/ppp_async.c                     |   6 +-
 drivers/net/ppp/ppp_synctty.c                   |   5 +-
 drivers/tty/n_gsm.c                             |  15 +-
 drivers/tty/n_hdlc.c                            |  60 ++---
 drivers/tty/n_null.c                            |   6 +-
 drivers/tty/n_tty.c                             | 226 +++++++++++-------
 drivers/tty/pty.c                               |   1 +
 drivers/tty/tty_io.c                            | 112 +++------
 include/linux/tty.h                             |   8 +-
 include/linux/tty_ldisc.h                       |  16 +-
 net/nfc/nci/uart.c                              |   7 +-
 tools/testing/selftests/tty/.gitignore          |   1 +
 tools/testing/selftests/tty/Makefile            |   4 +-
 tools/testing/selftests/tty/config              |   1 +
 tools/testing/selftests/tty/tty_io_uring_test.c | 296 ++++++++++++++++++++++++
 17 files changed, 538 insertions(+), 243 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-tty-bfc67b617ac0

Best regards,
--  
Jens Axboe

