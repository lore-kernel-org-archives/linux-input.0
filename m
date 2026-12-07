Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650890;
	b=CFMKt6KgzFVAduUOA3AtuSU+CK7T0lWA103sE0DgmoxACYSTEcXSSA9GvHdnikArwhsi
	 Gd/+JI5d1VfJ3Nk/MObwxj9Smn2S05HdrRTwGP1UkJH4inUqR/ok83yF3hrfkfPbWfZV0
	 fuXvjxadV7lP31u4kJZgSa4c2f3ptEoHjzH4ANF8dbih/7dodTJ893P4v/x14NR7EngGK
	 rA/dZCOrS+JjWfuxWU7lIZqxehJrYl7LcM0sHPuLvPOkJXkTne3jvpgBGD+QBKsXkiN81
	 D034iu7o2CZJYxMlIykNachCbWN6ebv0Da2d49I3PtVMHDu/pm0E/LXS9/YlZVlz1XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650890;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=5psADPRP+Lr4YEvtqdocgv/LyPnsPhhW2bTxqV4Pqxo=;
	b=xfy3I8piRN98IEPuuaxjBDeZaQgYYaUNAIwQU6YUs8bQaj/RZW/SHQDiHBNyzD7qOzHl
	 iB2R3glTeCJ56xALva6n5+Y1V56e9u38Q2HLPUIkQnfBTCYVMkzdHXvmpA3hBPiSz1Hsn
	 C2A9tPCHYl4cF0IVja6bt+aSVxw7H50ohjOkwkt2SZOh0bcmqLSRfZVK5BuYUg6s/pZmu
	 08f6zFk2nq6yuRjk3rg37QjxQBdBgsac22oegavQBQVmVx3n+EUctYtANPC8CnZIR6aH9
	 VdUPT/NC4kq6NGVcrESQz4++73fIVFpoEgtFkjnjh/JCj4XGgd+WIHRidi1TjHVYkEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CALcnNwi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D84EE606A334;
	Mon,  7 Dec 2026 13:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CALcnNwi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B4FC1F00A11;
	Mon,  7 Dec 2026 13:41:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650890;
	bh=5psADPRP+Lr4YEvtqdocgv/LyPnsPhhW2bTxqV4Pqxo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CALcnNwirFU4G5MP39enK8pmsEHf3odmDlwbIFZCHe3lkpb46ATgw6w6NFR17hUVy
	 0R+mjJr6zHln8yFIwefBB3a11fGpEKqdY2KK3TI7qYf8h+EjbiaecBIG3NbefZoS5J
	 lNPbXZubhNErnlMgrsLpERBeyiAo/ilZm0nO2zX38wn6bRZgeVVV6cfFoVt4chNmIK
	 wRft/QcLNPplzqn+bXsUWCsXJm6lLD0bDcllNegc1Pa4epWv/Tja+Uxe772YxuQ5lR
	 DhwZZ/bNBzwtgdAPeD+AULhtNJdmGtES6tlblC/Yg2lqYQ7pIf8GiQvSncLusC36m0
	 LoaxFUsc57WdQ==
Message-ID: <sashiko-outbox-254160@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/8] mailbox: apple: Add DockChannel FIFO controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Reeves" <michael.reeves077@gmail.com>
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261207-b4-apple-mtp-keyboard-v6-4-5981a5a9700d@gmail.com>
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-4-5981a5a9700d@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:41:29 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mailbox: apple: unbounded RX loop in
  apple_dockchannel_irq_thread()
- [Medium] mailbox: apple: premature TX completion race in
  apple_dockchannel_irq_thread()
--

commit e4b989252a84954e84222b6f7f6b4fcd3c7db364
Author: Michael Reeves <michael.reeves077@gmail.com>

mailbox: apple: Add DockChannel FIFO controller

This commit adds a mailbox controller driver for the Apple DockChannel
hardware FIFO, using PIO transfers and a threaded interrupt handler for
TX-empty completion and RX delivery.

> diff --git a/drivers/mailbox/apple-dockchannel.c b/drivers/mailbox/apple-=
dockchannel.c
> new file mode 100644
> index 0000000000000..f6e666435a6cb
> --- /dev/null
> +++ b/drivers/mailbox/apple-dockchannel.c
> @@ -0,0 +1,367 @@

[ ... ]

> +	if (pending & dc->irq_tx) {
> +		writel(dc->irq_tx, dc->irq_base + IRQ_FLAG);
> +		if (apple_dockchannel_tx_empty(dc)) {
> +			apple_dockchannel_irq_disable(dc, dc->irq_tx);
> +			tx_done =3D dc->tx_active;
> +			dc->tx_active =3D false;
> +		}
> +	}
> +
> +	rx_pending =3D !!(pending & dc->irq_rx);
> +
> +	spin_unlock_irqrestore(&dc->lock, irqflags);
> +
> +	if (tx_done)
> +		mbox_chan_txdone(&dc->chan, 0);

[Severity: Medium]
Can releasing dc->lock and clearing dc->tx_active before calling
mbox_chan_txdone() prematurely complete a newly submitted message?

When the TX FIFO is not empty, apple_dockchannel_send_data() enables
dc->irq_tx, sets dc->tx_active =3D true, and returns -EBUSY, so msg_submit()
leaves chan->active_req as MBOX_NO_MSG.  Once the prior FIFO contents
drain, a concurrent send can race into the gap before mbox_chan_txdone():

CPU0                                  CPU1
apple_dockchannel_irq_thread()
  spin_lock_irqsave(&dc->lock)
  tx_done =3D dc->tx_active  (true)
  dc->tx_active =3D false
  spin_unlock_irqrestore(&dc->lock)
                                      mbox_send_message(new_msg)
                                        msg_submit()
                                          apple_dockchannel_send_data()
                                            dc->tx_active =3D true
                                            apple_dockchannel_write(...)
                                            return 0
                                          chan->active_req =3D new_msg
  mbox_chan_txdone(&dc->chan, 0)
    tx_tick()
      mssg =3D chan->active_req
      chan->active_req =3D MBOX_NO_MSG
      tx_done(cl, new_msg, 0)         <-- premature TX completion

This reports new_msg as complete while its bytes are still in the TX FIFO
and leaves chan->active_req as MBOX_NO_MSG while dc->tx_active is true.

> +	if (rx_pending) {
> +		for (;;) {
> +			struct apple_dockchannel_msg msg;
> +			size_t avail;
> +
> +			avail =3D readl_relaxed(dc->data_base + DATA_RX_COUNT);
> +			if (!avail) {
> +				writel(dc->irq_rx, dc->irq_base + IRQ_FLAG);
> +				avail =3D readl_relaxed(dc->data_base + DATA_RX_COUNT);
> +				if (!avail)
> +					break;
> +			}
> +
> +			avail =3D min_t(size_t, avail, APPLE_DOCKCHANNEL_FIFO_SIZE);
> +
> +			apple_dockchannel_read(dc, dc->rx_buf, avail);
> +
> +			msg.data =3D dc->rx_buf;
> +			msg.len =3D avail;
> +			mbox_chan_received_data(&dc->chan, &msg);
> +		}
> +	}

[Severity: Medium]
Can this unbounded RX drain loop starve TX completions and stall shutdown?

apple_dockchannel_irq_thread() is registered with IRQF_ONESHOT, so dc->irq
stays masked until the thread returns.  Under sustained RX traffic, the
loop never exits to service dc->irq_tx or let the SCHED_FIFO IRQ thread
yield.

This can cause mbox_send_message() timeouts and block
apple_dockchannel_shutdown() indefinitely in disable_irq(dc->irq).
Bounding the loop to a fixed byte or iteration budget per invocation and
leaving dc->irq_rx set in IRQ_FLAG when data remains would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-b4-apple-m=
tp-keyboard-v6-0-5981a5a9700d@gmail.com?part=3D4
