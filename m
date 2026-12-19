Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.108.3.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662123;
	b=p10wS/xGLYXbuAOuOCbDpBVzPsZUcmYmMVWEGSOqa/KB0ytNAVRX655A1rxBhBL+pIly
	 5BKX134akfwbdQsSKq1XViCBwYRfOLyAy+fmPxvDxLs8IEEfjpLTi8AJ67GAI3QgRKMca
	 SciiyV56gbrPOL0bXJOO7tLaDsvRnEV0F37xKAyDxzzhuXUx2JYwoRgRskMMO2PW+L4OB
	 jO91qDh0/qrNx0pqj3sVVdRbV4y+cQb+oGhhzCEwpZkvlvwVKwQmcDdWaHQj2g4jjypv7
	 pyHB89eol5GvW1/muc9BnkY2R7cpb2EQbF7LiFIjC7M84wopEw8twPNmVlccIUE3jZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662123;
	h=DMARC-Filter:DKIM-Signature:X-SMAIL-HELO:Received:X-Sender:X-Auth-ID:
	 X-SMAIL-MID:X-SMAIL-UIID:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=c+zHGb9tdh/wDf9sFzds1NNokHH1vUquZ7uuxatEqUQ=;
	b=sXIArbb22r/CIyfXYwikQXgJSzKwfSfgp1Nr2HjPaes+7DWAlWq23JkS1wGSHfMaKmLW
	 U6lhpe4x2kBab9/PYSmphvrDsEt/y5jaOkh2nUD89iPNWSZDBstP4zBKj3vd26HqLLKcJ
	 azxH1sOFl8Kd/hbVnCGYw+A6SpLp2nTF3VxxNhd9TMZbEYwH4g3f2jsiFm+NSbfJV0bre
	 5H5tnBpT8Q24Jlc9WzmcrINIZiWWvLlNiT9pwblFaTlwkiCWG9E9dV7PiCoeq63Pg+IVH
	 h8xeuQg65YQQqBwWDeHlcq+5KS7sG2qvT7003jSqzduzGRtel5NsdvQ8p5WZg5EfYKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sina.com;
	spf=pass smtp.mailfrom=sina.com;
	dkim=pass header.d=sina.com header.i=@sina.com header.a=rsa-sha256 header.s=201208 header.b=lSvNLuo4;
	arc=none smtp.remote-ip=202.108.3.164
Received: from mail3-164.sinamail.sina.com.cn (mail3-164.sinamail.sina.com.cn [202.108.3.164])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D24F606A331
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 06:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D24F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sina.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sina.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=sina.com header.i=@sina.com header.a=rsa-sha256 header.s=201208 header.b=lSvNLuo4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sina.com; s=201208; t=1797662121;
	bh=c+zHGb9tdh/wDf9sFzds1NNokHH1vUquZ7uuxatEqUQ=;
	h=From:Subject:Date:Message-ID;
	b=lSvNLuo4mzW//5SCf6SNZUK2F80mmwpBWo0bg4SYsGACRi3WILeHXrE3Qu+1tvqGQ
	 tmRd/r68mkvjr6G2lSW9NYS7IjZplr9xzNyfGLAcPcWT5ft6I9faXxFw6llDXUzjpj
	 a2ol1bSOEo0HnDYsKZCdWU6yem7K7/3BN44t6rc8=
X-SMAIL-HELO: localhost.localdomain
Received: from unknown (HELO localhost.localdomain)([114.254.1.204])
	by sina.com (10.54.253.32) with ESMTP
	id 6B26259B000076E1; Sat, 19 Dec 2026 14:35:10 +0800 (CST)
X-Sender: hdanton@sina.com
X-Auth-ID: hdanton@sina.com
Authentication-Results: sina.com;
	 spf=none smtp.mailfrom=hdanton@sina.com;
	 dkim=none header.i=none;
	 dmarc=none action=none header.from=hdanton@sina.com
X-SMAIL-MID: 8965714456740
X-SMAIL-UIID: 3ECA56246BD04519B0E027693266EFE6-20261219-143510-1
From: Hillf Danton <hdanton@sina.com>
To: syzbot <syzbot+96b008441cedac4f8fb4@syzkaller.appspotmail.com>
Cc: edumazet@google.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	dmitry.torokhov@gmail.com,
	Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>,
	netdev@vger.kernel.org,
	syzkaller-bugs@googlegroups.com
Subject: Re: [syzbot] [net?] possible deadlock in tasklet_action_common (3)
Date: Sat, 19 Dec 2026 14:35:02 +0800
Message-ID: <20261219063504.613-1-hdanton@sina.com>
In-Reply-To: <6b259cc5.630be696.1b3e02.005b.GAE@google.com>
References: 
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Date: Fri, 18 Dec 2026 12:51:17 -0800	[thread overview]
> Hello,
> 
> syzbot found the following issue on:
> 
> HEAD commit:    d74658b96e25 Merge tag 'drm-fixes-2026-12-16' of https://g..
> git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
> console output: https://syzkaller.appspot.com/x/log.txt?x=10b317d9580000
> kernel config:  https://syzkaller.appspot.com/x/.config?x=60a43c1395495820
> dashboard link: https://syzkaller.appspot.com/bug?extid=96b008441cedac4f8fb4
> compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=15644b6d580000
> 
> The issue was bisected by AI to:
> 
> commit 21664814b89e1268bc48e9f641b813746a7dbaae
> Author: Eric Dumazet <edumazet@google.com>
> Date:   Sun Nov 16 20:27:17 2025 +0000
> 
>     net: use napi_skb_cache even in process context
> 
> reasoning:      https://syzkaller.appspot.com/ai_job?id=3161a2bb-5612-4462-8ef4-b5ea819da3a6
> 
> AI-generated root cause summary:
> On CONFIG_PREEMPT_RT kernels, spin_lock_irqsave() maps to an rt_spin_lock that
> does not disable hardware interrupts, preemption, or bottom halves. When
> input_inject_event() holds &dev->event_lock via spin_lock_irqsave() and calls
> hidp_input_event() -> hidp_send_message() -> alloc_skb(..., GFP_ATOMIC),
> __alloc_skb() checks `if (!in_hardirq() && !irqs_disabled())`
> (net/core/skbuff.c:697), which unexpectedly evaluates to true on PREEMPT_RT and
> invokes local_bh_disable() / local_bh_enable() around napi_skb_cache_get(false).
> Because preemption and BH were not disabled by &dev->event_lock,
> local_bh_enable() (__local_bh_enable_ip) runs __do_softirq() inline while
> &dev->event_lock is held, acquiring tasklet_sync_callback.cb_lock in
> tasklet_action_common() and creating a circular locking dependency (and real
> deadlock) with kbd_bh -> input_inject_event(), which acquires those locks in the
> opposite order.
> 
> full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=96b008441cedac4f8fb4
> 
> IMPORTANT: if you fix the issue, please add the following tag to the commit:
> Reported-by: syzbot+96b008441cedac4f8fb4@syzkaller.appspotmail.com
> 
> The bisection result may be wrong.
> If you agree with it, please also add:
> Fixes: 21664814b89e ("net: use napi_skb_cache even in process context")
> 
> ======================================================
> WARNING: possible circular locking dependency detected
> syzkaller #0 Not tainted
> ------------------------------------------------------
> syz-executor289/6035 is trying to acquire lock:
> ffff8880b8424460 (tasklet_sync_callback.cb_lock){+...}-{3:3}, at: spin_lock include/linux/spinlock_rt.h:45 [inline]
> ffff8880b8424460 (tasklet_sync_callback.cb_lock){+...}-{3:3}, at: tasklet_lock_callback kernel/softirq.c:934 [inline]
> ffff8880b8424460 (tasklet_sync_callback.cb_lock){+...}-{3:3}, at: tasklet_action_common+0xc5/0x600 kernel/softirq.c:984
> 
> but task is already holding lock:
> ffff8880336b0270 (&dev->event_lock){+.+.}-{3:3}, at: spin_lock include/linux/spinlock_rt.h:45 [inline]
> ffff8880336b0270 (&dev->event_lock){+.+.}-{3:3}, at: class_spinlock_irqsave_constructor include/linux/spinlock.h:643 [inline]
> ffff8880336b0270 (&dev->event_lock){+.+.}-{3:3}, at: input_inject_event+0xcb/0x320 drivers/input/input.c:419
> 
> which lock already depends on the new lock.
> 
> 
> the existing dependency chain (in reverse order) is:
> 
> -> #1 (&dev->event_lock){+.+.}-{3:3}:
>        rt_spin_lock+0x83/0x400 kernel/locking/spinlock_rt.c:56
>        spin_lock include/linux/spinlock_rt.h:45 [inline]
>        class_spinlock_irqsave_constructor include/linux/spinlock.h:643 [inline]
>        input_inject_event+0xcb/0x320 drivers/input/input.c:419
>        led_trigger_event+0x13b/0x220 drivers/leds/led-triggers.c:577
>        kbd_propagate_led_state drivers/tty/vt/keyboard.c:1130 [inline]
>        kbd_bh+0x1b4/0x2c0 drivers/tty/vt/keyboard.c:1309
>        tasklet_action_common+0x31c/0x600 kernel/softirq.c:995
>        handle_softirqs+0x1d4/0x6c0 kernel/softirq.c:669
>        __do_softirq kernel/softirq.c:703 [inline]
>        __local_bh_enable_ip+0x16f/0x2b0 kernel/softirq.c:325
>        local_bh_enable include/linux/bottom_half.h:33 [inline]
>        irq_forced_thread_fn+0xe9/0x120 kernel/irq/manage.c:1170
>        irq_thread+0x460/0x6d0 kernel/irq/manage.c:1278
>        kthread+0x38b/0x470 kernel/kthread.c:436
>        ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
>        ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
> 
> -> #0 (tasklet_sync_callback.cb_lock){+...}-{3:3}:
>        check_prev_add kernel/locking/lockdep.c:3209 [inline]
>        check_prevs_add kernel/locking/lockdep.c:3328 [inline]
>        validate_chain kernel/locking/lockdep.c:3952 [inline]
>        __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5288
>        lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
>        rt_spin_lock+0x83/0x400 kernel/locking/spinlock_rt.c:56
>        spin_lock include/linux/spinlock_rt.h:45 [inline]
>        tasklet_lock_callback kernel/softirq.c:934 [inline]
>        tasklet_action_common+0xc5/0x600 kernel/softirq.c:984
>        handle_softirqs+0x1d4/0x6c0 kernel/softirq.c:669
>        __do_softirq kernel/softirq.c:703 [inline]
>        __local_bh_enable_ip+0x16f/0x2b0 kernel/softirq.c:325
>        local_bh_enable include/linux/bottom_half.h:33 [inline]
>        __alloc_skb+0x1b1/0x7a0 net/core/skbuff.c:700
>        alloc_skb include/linux/skbuff.h:1391 [inline]
>        hidp_send_message+0xb5/0x230 net/bluetooth/hidp/core.c:108
>        hidp_send_intr_message net/bluetooth/hidp/core.c:140 [inline]
>        hidp_input_event+0x2a4/0x380 net/bluetooth/hidp/core.c:172
>        input_event_dispose+0xad/0x700 drivers/input/input.c:322
>        input_inject_event+0x216/0x320 drivers/input/input.c:424
>        evdev_write+0x328/0x4c0 drivers/input/evdev.c:533
>        vfs_write+0x29f/0xbb0 fs/read_write.c:665
>        ksys_write+0x156/0x270 fs/read_write.c:719
>        do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>        do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
>        entry_SYSCALL_64_after_hwframe+0x77/0x7f
> 
> other info that might help us debug this:
> 
>  Possible unsafe locking scenario:
> 
>        CPU0                    CPU1
>        ----                    ----
>   lock(&dev->event_lock);
>                                lock(tasklet_sync_callback.cb_lock);
>                                lock(&dev->event_lock);
>   lock(tasklet_sync_callback.cb_lock);
> 
>  *** DEADLOCK ***

A known issue [11]

[11] Subject: Re: [syzbot] [input?] possible deadlock in tasklet_action_common (2)
https://lore.kernel.org/lkml/20260522073508.VfBubDl8@linutronix.de/

But Eric looks innocent if irq thread is preempted.

	irq_thread
	lock(tasklet_sync_callback.cb_lock);
	
	preempted
		lock(&foo->lock);
		__do_softirq
		lock(tasklet_sync_callback.cb_lock);

	lock(&foo->lock);
