Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239274;
	b=mXk6VYkfql0yxa766zxAby/mlPvOevu0yab5FCT4rw1dCxqKM51uROwz8zQ+Me0FAwOw
	 fuYM+HrtIzLytd1Qm/rYGRYiYQ1x/FWmau/Swn2nvx1SQq1FN3gi5MbJp8fxFk+IwUHox
	 M7jt/o+aI5yIj0l9/Pol2pWqKQZMdY9rqjrSeand3pHRJgVbG+9zoFxnnuJ5pQtU1/yzz
	 4E8Jn+LSAJnb0Ga4A9h0K/GujI97QHJbH0BOxgXs+uNIcXBZdBygGCcikvaRohQpEAAcA
	 KnQXSiK2yFqtR/bPlyUv/nNBIGLawnWOHb6JTwxDf8xoirHUtfPrPdHX4k5DLVS0gRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239274;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6Xr/mlaYEVnuEb9mgQfm3DK4Fl0dd17cKV/FvJCADEI=;
	b=uPd2cAoU5CxPCrlESLhYGyrJqVEdOP+sY0A/Ft7gggnerho4lOx+s9gRA23u/a3bKlpf
	 LjXvz0e/Hb6d3/0t2YAEtAB0aoMLdBLnwCmZnmygrvU9sy0yzVExGPoEURardXQAk7a0h
	 fBiwD2RxKLsOE6/S3xuT8VyXR0bIdQQRNYSD6555phEBZ4PVTv7QOODNpNzqFsmWSu0E4
	 ItGhdejMPlC8ubQkHJQn5QgCFz6ACTj7Z7UAa31onX/eaJi15kjh8xqJnFsblZQVog410
	 rekKCWyq/qUSXKaNw1k5OQh2fgZIG9EI6+QLi/yvc0ctN/NY5OKMkM1UmudI09P9GHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z25VExte;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C86E2606DF07;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z25VExte
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E1191F01D63;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239274;
	bh=6Xr/mlaYEVnuEb9mgQfm3DK4Fl0dd17cKV/FvJCADEI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z25VExteg8hosdfPk9okVYGRorV/N9JPQGOkF8QKZZh2tINSYrzEmVPY6RUvuOczf
	 C28T7waURuYugeioNt4DvwL5/fPym2KJMW5p336p1+ZwkYZjRyfZaZHQrhSQTZZZUL
	 KfIKTXFJlKkUDXZyKQEDCEIwdVSgJqlbbwhZfryoxvCru4DWUltLXVKtE69Nt6T06A
	 yMN2hOlYqDY9ax0zTM95OW4ue+W2p9gZM43O7Doe6KThH3sT1i5WiM84uaFLqt7yyb
	 ovkfWCOmp6dFYltlrQ/CWXSON4wK+aZsHcWr5WHGrdG4oJWVsQ4OgpziP3unywTml6
	 1woMapUMrQq+w==
Date: Mon, 14 Dec 2026 10:07:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] Input: appletouch: cancel work after
 input_unregister_device
Message-ID: <20261214-valiant-smoky-lorikeet-05f61f@quoll>
References: <20261212093045.2754188-1-haojiang@stu.pku.edu.cn>
 <20261213141845.3543691-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261213141845.3543691-1-haojiang@stu.pku.edu.cn>


On Sun, 13 Dec 2026 22:18:45 +0800, Hao Jiang wrote:
> atp_disconnect() kills the URB, unregisters the input device and then
> frees the coherent buffer, the URB and struct atp without cancelling
> dev->work. atp_complete_geyser_3_4() queues that work item after ten
> consecutive idle packets; atp_reinit() runs atp_geyser_init(), which sends
> two class control requests with a 5 s timeout each, and then re-submits
> the URB. If the interface is unbound while the work item is still inside
> one of those control transfers, the teardown frees struct atp underneath
> it; when the transfer finally times out, atp_geyser_init() dereferences
> dev->intf for its error message and atp_reinit() re-submits the already
> freed dev->urb.
> 
> atp_close() is called through input_unregister_device() when the input
> device was open and not inhibited, and its usb_kill_urb() +
> cancel_work_sync() pair keeps struct atp alive until the work item
> returns; that is why the use-after-free is only seen when dev->inhibited
> is set and the close callback is skipped. atp_close() is not a complete
> barrier either - usb_kill_urb() runs before cancel_work_sync(), so a
> running atp_reinit() can re-submit the URB after the kill - but that is a
> pre-existing issue in the close path and does not free the object under
> the work item.
> 
> Call cancel_work_sync() after input_unregister_device() and before struct
> atp is freed. usb_unbind_interface() disables the interface endpoints
> before calling ->disconnect(), so the re-submission attempted by
> atp_reinit() fails with -ENOENT and cannot leave an active URB behind.
> input_unregister_device() only unregisters the input device: dev->intf,
> dev->urb and struct atp stay valid until atp_disconnect() returns, and
> atp_reinit() does not use dev->input, so waiting for the work item after
> the input device is gone is safe. Unregistering first also sets
> dev->going_away before the wait, which makes a concurrent atp_open() fail
> instead of submitting the URB while atp_reinit() is still running;
> cancelling before input_unregister_device() would leave that window open
> for the whole length of the 5 s control transfer.
> 
> The added call cannot deadlock: atp_disconnect() does not hold the input
> device mutex, and atp_reinit() takes neither that mutex nor any lock held
> by atp_disconnect().
> 
> Fixes: 5a6eb676d3bc ("Input: appletouch - improve powersaving for Geyser3 devices")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Changes in v2:
>  - Move cancel_work_sync() after input_unregister_device().  While waiting
>    for a running atp_reinit(), the input device was still registered and
>    dev->going_away was still clear, so a concurrent atp_open() could submit
>    dev->urb at the same time atp_reinit() re-submitted it.  Unregistering
>    first closes that window.
>  - Describe the normal close path accurately: atp_close() itself uses the
>    same usb_kill_urb()/cancel_work_sync() order and can race with a running
>    atp_reinit(); it only guarantees that struct atp is not freed under the
>    work item.
>  - Point Fixes: at 5a6eb676d3bc, which introduced dev->work and atp_reinit();
>    f7214ff4e824 (the original driver) has no work item.
> 
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa, CONFIG_KASAN=y,
> CONFIG_DEBUG_OBJECTS=y, CONFIG_DEBUG_OBJECTS_WORK=y, CONFIG_DEBUG_SHIRQ=y)
> with a synthetic USB device model (dummy_hcd plus raw-gadget, Geyser 3 IDs)
> and the patched module built out of tree.  Without the change the
> use-after-free reproduces 3/3 times.  With this version the same sequence
> produces no KASAN report and no WARN in 2/2 runs; the log shows the unbind
> blocking in cancel_work_sync() until the running atp_reinit() returns from
> the stalled control transfer and fails its re-submission with -ENOENT, which
> is the expected new ordering.  The concurrent atp_open() window that the
> reordering closes is not sampled dynamically; it is reviewed only.  A
> reproducer is available privately on request.
> 
> [   16.767847] BUG: KASAN: slab-use-after-free in atp_geyser_init+0xe7/0x230 [appletouch]
> [   16.767940] Workqueue: events atp_reinit [appletouch]
> [   16.768094]  atp_reinit+0x23/0x90 [appletouch]
> [   16.768655] Freed by task 73:
> [   16.768704]  atp_disconnect+0xdf/0x100 [appletouch]
> [   16.769382] URB 00000000b1a370d9 submitted while active
> [   16.865644] usb 1-1:1.0: atp_reinit: usb_submit_urb failed with error -16
> 
> drivers/input/mouse/appletouch.c |    1 +
>  1 file changed, 1 insertion(+)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




