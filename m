Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239275;
	b=rnAmZMcqNscVvUcu4g7ot9V2QEGCQKXVcS2rTVlzeWJRpFz3cZBSQpGetbLFHKf36BRu
	 go46W8KLCSKTzPB9KeKArNGqPDH1/R/6+pUVTe+adx1UMWEVlxzRVipVzzhg7OSbKQCHn
	 U2x17dG5g7azS3w1H6przW3kH4ZOmOPYlELI5pxO5eaFjb/quYoQ19jmG/QTLUFYzvVE6
	 g9Cx/rdry41YfIXYDmoWPeiVABC3usyMQhA0ETGo8RjrxryDEdvTdStmexbX43FQfFxcn
	 1Bap0EBVN68P4N5lboJ3pidBSYTihVqB9BkmQSOzBDXa+BGlcGMdAr0rLK5QNOQ8zFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239275;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/dTM8BoSsXTQwD+B0N/pX8G5GtGlBt1LPEVrMUA7pWo=;
	b=JxCoyOAzAPSPtMSkdpSY4K9ze9L09z+a7Pw3WXAselQYW8UzPK++3Yy3HweC2/PwUgR6
	 t7TyFNPNAht22C5u+78R2exW8UJgBwvsfC4jHJG92WnjBuQ6Epb28VPFMN2v8G9/FtWTW
	 j3k5BJ6fnseUVyDORCikZr5xvr3K/eqnyt8mc4QPKuVitG/2SQ7zgeS4UK+vrZsqneINt
	 mgTcBKmeu8r+DsuVsnZayHXZEP/Y6bgIPBJo3IyJurR+Iuwv9lEw00GQp3BnLDgqGAeD7
	 ptJhxzVjc+xAlxkrl9bDB9Km5Qkofn09ZhpAK0u5Z9E38K0rrSRMr3PmHrqGACcU9yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWOn8ya2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB420606DF1A;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWOn8ya2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B54A1F01566;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239274;
	bh=/dTM8BoSsXTQwD+B0N/pX8G5GtGlBt1LPEVrMUA7pWo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YWOn8ya2EvCyZCa7mfkFeeWxkjqJNpPHZtxS+Z9mdzT6+qSKBw61o2YLgMK4WF3qu
	 CzUaIQPppj8POCNSWQNrOPTDEqgM2E6v7eb0JENmgxGsYaigvBOdaqZ/HW9nzfFKgD
	 Q1NmZ1W39jcNd4fFDRzh4jlE4b9LOoay+BDaEtBf4bCJt+SwGiA0T9JWuaYbKhRlzW
	 BOVRdeZsvW1NjJfJ0/pPIZ9+v5TnvEvuxjHBPz2OcHRjYtaQoYXN8T996X1uvmBzTZ
	 bnZusv3bOTt+HzD2R8g8wThpnRykrhgYF0ecPO8TLIcUbTMjJPUZ7ywA0P61ygZ9re
	 T/iT6HbynAmzg==
Date: Mon, 14 Dec 2026 10:07:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: linux-input@vger.kernel.org, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-kernel@vger.kernel.org, 
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: Re: [PATCH] Input: appletouch: cancel work before disconnecting the
 device
Message-ID: <20261214-devious-aloof-fossa-b12ed1@quoll>
References: <20261212093045.2754188-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212093045.2754188-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:30:45 +0800, Hao Jiang wrote:
> atp_disconnect() kills the URB, unregisters the input device, frees the
> coherent buffer and the URB, and then kfree()s struct atp without cancelling
> dev->work first.  atp_complete_geyser_3_4() queues that work item after ten
> consecutive idle packets; atp_reinit() runs atp_geyser_init(), which sends two
> class control requests with a 5 s timeout each, and then re-submits the URB.
> If the interface is unbound while the work item is still inside one of those
> control transfers, the teardown frees struct atp underneath it; when the
> transfer finally times out, atp_geyser_init() dereferences dev->intf for its
> error message and atp_reinit() re-submits the already freed dev->urb.
> 
> On the normal close path this cannot happen: input_unregister_device() makes
> the input core call atp_close() through input_close_device(), and atp_close()
> does usb_kill_urb() followed by cancel_work_sync().  That call is skipped when
> the input device is inhibited, so with dev->inhibited set the teardown frees
> struct atp while the work item is still active.
> 
> The report below was captured on 7.4-rc6 with a synthetic USB device model
> (dummy_hcd plus raw-gadget, Geyser 3 IDs) and an unmodified appletouch module.
> KASAN names the read of the freed dev->intf in atp_geyser_init(); the work
> item was queued by atp_complete_geyser_3_4() and freed by atp_disconnect().
> A moment later the work item also re-submits the freed dev->urb and trips the
> "URB submitted while active" warning.
> 
> Call cancel_work_sync(&dev->work) after usb_kill_urb() and before struct atp
> is freed.  This is the order atp_close() already uses.  usb_kill_urb() removes
> the only source of new work items: the work is queued only from the URB
> completion callback, and the work item never re-queues itself.
> cancel_work_sync() then waits for a work item that is already running, so
> atp_geyser_init() finishes while dev, dev->intf and dev->urb are still valid.
> usb_unbind_interface() disables the interface endpoints before calling
> disconnect(), so the re-submission attempted by atp_reinit() fails with
> -ENOENT and cannot leave an active URB behind.  The added call cannot
> deadlock: atp_disconnect() does not hold the input device mutex.
> 
> Fixes: f7214ff4e824 ("[PATCH] USB: add apple usb touchpad driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa, CONFIG_KASAN=y,
> CONFIG_DEBUG_OBJECTS=y, CONFIG_DEBUG_OBJECTS_WORK=y, CONFIG_DEBUG_SHIRQ=y)
> with a synthetic USB device model: without this change the use-after-free
> reproduces 3/3 times; with it the same sequence produces no KASAN report in
> the fixed-group run (1/1) and in two additional runs of the same patch built
> out of tree (2/2).  The freeing path is reachable when the input device is
> inhibited before the USB interface is unbound; the test writes the input
> device's "inhibited" attribute first.  With CONFIG_DEBUG_OBJECTS_WORK,
> debugobjects cancels a pending work_struct when its containing object is
> freed, so the report below is the running-work form, with the work item
> blocked in usb_control_msg().  A reproducer is available privately on request.
> 
> [   16.767847] BUG: KASAN: slab-use-after-free in atp_geyser_init+0xe7/0x230 [appletouch]
> [   16.767870] Read of size 8 at addr ffff888008bfb048 by task kworker/0:1/12
> [   16.767940] Workqueue: events atp_reinit [appletouch]
> ...
> [   16.768079]  atp_geyser_init+0xe7/0x230 [appletouch]
> [   16.768094]  atp_reinit+0x23/0x90 [appletouch]
> [   16.768108]  process_one_work+0x5a2/0xcf0
> ...
> [   16.768335] Allocated by task 32:
> [   16.768379]  atp_probe+0xdf/0x840 [appletouch]
> ...
> [   16.768655] Freed by task 73:
> [   16.768704]  atp_disconnect+0xdf/0x100 [appletouch]
> [   16.768716]  usb_unbind_interface+0xf8/0x420
> [   16.768737]  unbind_store+0xac/0xb0
> ...
> [   16.768797] Last potentially related work creation:
> [   16.768848]  atp_complete_geyser_3_4+0x8b3/0x8d0 [appletouch]
> ...
> [   16.769382] URB 00000000b1a370d9 submitted while active
> [   16.769388] WARNING: drivers/usb/core/urb.c:387 at usb_submit_urb+0x889/0x8c0, CPU#0: kworker/0:1/12
> ...
> [   16.865644] usb 1-1:1.0: atp_reinit: usb_submit_urb failed with error -16
> 
>  drivers/input/mouse/appletouch.c |    1 +
>  1 file changed, 1 insertion(+)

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




