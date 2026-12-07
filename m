Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679162;
	b=M7O42E6fIYei0CIpMDI65c9dQHdvGPvw1DecefMILo9GliY36RrwP4WiWnagdO21OKc4
	 z/g/UahTL9eRSC8/X40CqEJsKrr752IVSS6j0YuyZ+tY1OeKAMhy3TcuqKtmo2uecQU+O
	 gDXI0bGjnoU0CJ+hSJGUw60OlMUzLvRxcRzrrMKKzYTS8BFnft08DHMSgrMocDJfmkqnV
	 JMKvhn2nwg5bCMet+kIYox2nxs7zmMl/1idtDuaPumRPHBJ+XntiYAT4P0q4Mc7IrTqZl
	 /5cI/c7Jajc+eijSO39qbqA6Y7dKh9XcVOaL2P52hE4M09PIogjR4cv1ondHTTYlN3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=klKmX9oRhio4iC1irGzRG5IvZHtU7TBbDSUlK03tJzk=;
	b=PCi7bkCTvobWwROhqAVmrtuXQh/kpuG+cckpa2goLpwnNwvkJh308ZOb5doME9f+5Emu
	 z4xOK6YgS8sDIZWXiKfBsW7Rfcx64J6nyhDMOZbSD6JqF8tU23JgNzXox1xhhnrn5Y24q
	 AQPtg99+V1cXr0dgxMuCtcP1F7HlCHqpj77taBjCXSJNFJEuuV70gd/6HHa7ufxNCHlg5
	 gPVi95f8920mNeGuyWQxqWo/vthKLD5TVysjXcaVZQnuFhB894ke3Agim2iwlgw3mlqxo
	 lczfnozECodkpoudipZt/dSlrwikr2341jIZZCLIMniPxbJ679LAvdBA5RTrgSBsvGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SRZ1D7U7;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAB7606A31D
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 21:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DAB7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SRZ1D7U7
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f9938cso4432545c88.1
        for <linux-input@vger.kernel.org>; Mon, 07 Dec 2026 13:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679161; x=1797283961; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=klKmX9oRhio4iC1irGzRG5IvZHtU7TBbDSUlK03tJzk=;
        b=SRZ1D7U7eB700qg/8eWQyj5uMAxpqiLt7GjqS8Him9xc7HeUzAVKqcuhOxxqQXAQWh
         H+91JtafhwbcGU3boxrPByD+lkVRJNt0aTkaLfaYODQHjlBGay04M19COBZ6gvLQPLsC
         O5UBqLcrxjHcjcyFsBQzzYgMQjhUPxBx5Au1fdFr/JDNEbLCdfMIBx6gHuIGYzeBnILQ
         eHTxoo/fgla/hqQgMJBKYZAo7zKgT6EmG80u4pH1V5Z8hkTtVm7mIqNMgp7TX+7NCbIs
         tkn8K+MfUH8uxBkcGchXjuvlL1waXumTAWEvJYem70CaVtiushaEg2c1vPNOwnpRResb
         NDCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679161; x=1797283961;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=klKmX9oRhio4iC1irGzRG5IvZHtU7TBbDSUlK03tJzk=;
        b=ji60ZNcKs/Gr2Ei+2++azN405tlP9NFfPzyEKE+knJyYS8d4nEBqjumGU3tAiDf4Fb
         x2kNxt1hTxd9MN0DwDYOkXsTrtSqGuRhSeh2CSXTtu+d7dyWY6z2p5DdWp3ubX21JMsz
         LZ8OTMm19MOE+PSmPw9czN36rShu6EagM/bhJ11Y4P8tMboUp8VnJr7koyPVqo64waOG
         avdCV6uWVp9yRoPwXaLWfX7N703uByJ6LzaQgI657qi/XklsvAZaIf7+z/3XFkSf0w9Y
         uDowUcmkuPcq/oOeKBexkp7xFC5fxkR7b7QsFazSkLLe5oFVJlMwk4/P3HaD9/nYH7zm
         YI9Q==
X-Forwarded-Encrypted: i=1; AL+hErFXsM+Tio7k1TSMdt+ZEvVJIhz7T1+hCLyUK54fu9k3zkcQqkp4bKnsBi0SbzwQzeZVzsHCDycxy0kfbQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG8g6On4rFD4yAgP6nqejmINkxbjkir1T8/QSEJUP4eOKDZV6bd
	6QlNJrHh661GJETA8K0uBSZkTEfkwxnWfQ7vHE3JPTtb+6eF7FKWqVJfM5C0AMkD4FU=
X-Gm-Gg: AZFdTZfHnXDl/5Cptu9qlKl6izcl7/uRkw3OXtUsNCZ1uLLaU72KOArDlRJW60tR9qV
	r/WPI3QKfNz6V9tSXbfDAYlCMfSGnSUPSXKpkvGy8UQ56tzUjBJsHz6AwiQ9yUj9OJYlTJ0ee7I
	EN0A47XcwgANewjNserXkGyJvnyAs0qNT8UiYs0Y4p82a2wKdy5WU1BTMil75qiw0wJ/8GLThHJ
	6nr3Gz/1bD/RMIHHBeTV1EDeZ0ZrCblUqYyJe9NIlnQj5lzfbIUzYPUpjQuq0kJkZGNwVOTXknH
	erTp/lINhhHqYL5Rms2bQg3IUwmz65OFbBvzxcJjnWGx3D740N4hg+tvlNuzX8d41aBRtmHNlvR
	jQErWvH/UfoCQMCGBhUk9EvBDT+JdPy200e7Mxxax8/Apmy2ztFcUSitUnEfRdTv0W2YtQXn+1G
	WGTrSQMZYPZ0pdfLuDCiTmCs8TlPLO5SJPvpqDPBb0CLgPQfksz7aadIpCJDHCNMLG8GJfUprvV
	xWhuNFfmoOygCnpV3maZ0uL6cMHnoGbx+svrPzuBXyHn/CeOICPOsH0oEpm8lDIueVG7dWDyepK
	1hLefeLeLcFXBkvnBVd876KO7xBumLW2LUB5nmuOah4BcdZ1cwhFTVn9YI2SPKJD0aEW72KYPbw
	/Rg/PwHrUbfF6HTg2HAM2T7A6AeNqgJzxGKD9tv42BXy0jcc72Q==
X-Received: by 2002:a05:7300:d10a:b0:386:b896:319c with SMTP id 5a478bee46e88-387522101a7mr12443900eec.35.1796679160841;
        Mon, 07 Dec 2026 13:32:40 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm46056721eec.5.2026.12.07.13.32.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:32:40 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
Date: Mon, 07 Dec 2026 14:32:38 -0700
Message-Id: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMOw6AIBAA0auYrSUBCki8irEAXHUt0AD+Qry7q
 OUrZjJEDIQRmipDwJ0iLb5A1BW4yfgRGfXFILlUQnLN/HIYSiyli9nBKW2V0MZxKMEacKDzm7X
 d77jZGV16D3DfD7norsduAAAA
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
 drivers/tty/n_hdlc.c                            |  60 ++----
 drivers/tty/n_null.c                            |   6 +-
 drivers/tty/n_tty.c                             | 195 ++++++++++--------
 drivers/tty/pty.c                               |   1 +
 drivers/tty/tty_io.c                            | 112 ++++------
 include/linux/tty.h                             |   8 +-
 include/linux/tty_ldisc.h                       |  16 +-
 net/nfc/nci/uart.c                              |   7 +-
 tools/testing/selftests/tty/.gitignore          |   1 +
 tools/testing/selftests/tty/Makefile            |   2 +-
 tools/testing/selftests/tty/config              |   1 +
 tools/testing/selftests/tty/tty_io_uring_test.c | 258 ++++++++++++++++++++++++
 17 files changed, 466 insertions(+), 244 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-tty-bfc67b617ac0

Best regards,
--  
Jens Axboe

