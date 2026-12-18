Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797627078;
	b=dH6FKdbASJYsIZoYyxgu54aagtZ5qDcNfgK/qNgQXtizjfhCfPjkVEXVavZ8Da1JeLIx
	 dnoFMA/1Qrj84ET4Dwh8AdmeC0Gl5mymRUu5bvAomJg8Xm8h5w7dLvnw+6JotmoFhDaEz
	 4ddze9qDUsUnT4mAjVXNlOQ3oXNxbiJ1ofGeCpHC1+6KfETTX0pu7uv/O05efnCLBhqTl
	 u5fujZEgiFTl+uXFzzopBSbhq42uz/+cmj4lem5SAcmFYYeM4KeZFsys2pbYIAAB71LPk
	 0S13nRdTUG9YYkcTTkP0067OIrIAwJrsg7SEPRysirhy46UjlagNcqrMJScw1XFQ29Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627078;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=5vBgR2I4MLFSAujgLzTrbzn3YD0xav5Kk6Eu/nPIHaM=;
	b=YW4bXzvIUkhGP1chiA+YpBsqtU2Je9rZzYu1vi6dQ1XoSoD3yb3JZzdjmeqKCvD0wWl0
	 GDCs9NmWf8+WkuiGCkpCN0qDji6eOFJ25bmb5kjBcyDfqvf38eU06S1RRQ9SyvJNHViDg
	 zKmn/+XLzf96zCxjqCu0hCFxvuSalgAFUmJ2IT8l4ufE0avJpnWIyR+I03je/uv+VM473
	 rKcfqZ4aSe9xsFiosbS9beB/fhtpvooSjHt7beAHKvyhXNmC7q0I2ccAkZBgP/ps1e4zy
	 Du9EmiOMXwkMJoybCsLJFbjj9t9YO3/LBSFj4iGj8qFpFQAVOWdmKL+TRq7OAj70+Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E338606A32D
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 20:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E338606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-5804fb82ddeso3109730b6e.2
        for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 12:51:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797627077; x=1798231877;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5vBgR2I4MLFSAujgLzTrbzn3YD0xav5Kk6Eu/nPIHaM=;
        b=E3fQ6uw56KwFFYmxGw/6NlMZ3aPFAVYOJXnLfY8rACjdNoPkwWfYaumgCU4qLVoXUT
         54ZHCRjNo9sRWW1DQ0p7rdld8hWwtNuEWEwPTD7ckxx9iQdr8UW59XxNqlC4mkxhK4XP
         38Nefh4HFJ63grubJCr6VFnSczjTReY7Qw9brxNnlYXqIIQBxLcrnLRezTosWmDICoAW
         ek48tT3olDGpGl+QUzhbGi/IJd472geIP19MC3a2GxJauPv//z5m3SJBFldMN/XjJvMN
         oPM5zJy7kaS6K2Sz47AjnJvaRykCFQbnjdgRkuzfpZxFoY05/1JIzKbhTh7XwWqbF4nZ
         l1AQ==
X-Forwarded-Encrypted: i=1; AL+hErEt7mLQxDWZfF44Zaz6AKNF3Rw+ghKXqC27HlexOcJWloqg06t8ASlogPkWheB0KqJ8gbEGo64A/Isl9Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uENVChdtnYMleKoglTdMzfNn0CW6I65/2Jp+hVgf+VslJgw+I15
	p3ZYtgVU14ZBqCTFvN+T9xQHqt/0o0WdcNc+F9VxdCUmnwNOkuiQetHggx3UZHPxfSCvBvyyU/b
	DlnnFKmAVZoFT0aifLjm7FhXJcaruitA9kq9iJWHkdjR/QeFnORWQdPVW9og=
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:199f:b0:4e9:3412:14ac with SMTP id
 5614622812f47-58272b9c843mr5451535b6e.33.1797627077264; Fri, 18 Dec 2026
 12:51:17 -0800 (PST)
Date: Fri, 18 Dec 2026 12:51:17 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b259cc5.630be696.1b3e02.005b.GAE@google.com>
Subject: [syzbot] [net?] possible deadlock in tasklet_action_common (3)
From: syzbot <syzbot+96b008441cedac4f8fb4@syzkaller.appspotmail.com>
To: dmitry.torokhov@gmail.com, edumazet@google.com, kerneljasonxing@gmail.com, 
	kuba@kernel.org, kuniyu@google.com, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    d74658b96e25 Merge tag 'drm-fixes-2026-12-16' of https://g..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=10b317d9580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=60a43c1395495820
dashboard link: https://syzkaller.appspot.com/bug?extid=96b008441cedac4f8fb4
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=15644b6d580000

The issue was bisected by AI to:

commit 21664814b89e1268bc48e9f641b813746a7dbaae
Author: Eric Dumazet <edumazet@google.com>
Date:   Sun Nov 16 20:27:17 2025 +0000

    net: use napi_skb_cache even in process context

reasoning:      https://syzkaller.appspot.com/ai_job?id=3161a2bb-5612-4462-8ef4-b5ea819da3a6

AI-generated root cause summary:
On CONFIG_PREEMPT_RT kernels, spin_lock_irqsave() maps to an rt_spin_lock that
does not disable hardware interrupts, preemption, or bottom halves. When
input_inject_event() holds &dev->event_lock via spin_lock_irqsave() and calls
hidp_input_event() -> hidp_send_message() -> alloc_skb(..., GFP_ATOMIC),
__alloc_skb() checks `if (!in_hardirq() && !irqs_disabled())`
(net/core/skbuff.c:697), which unexpectedly evaluates to true on PREEMPT_RT and
invokes local_bh_disable() / local_bh_enable() around napi_skb_cache_get(false).
Because preemption and BH were not disabled by &dev->event_lock,
local_bh_enable() (__local_bh_enable_ip) runs __do_softirq() inline while
&dev->event_lock is held, acquiring tasklet_sync_callback.cb_lock in
tasklet_action_common() and creating a circular locking dependency (and real
deadlock) with kbd_bh -> input_inject_event(), which acquires those locks in the
opposite order.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=96b008441cedac4f8fb4

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+96b008441cedac4f8fb4@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 21664814b89e ("net: use napi_skb_cache even in process context")

======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Not tainted
------------------------------------------------------
syz-executor289/6035 is trying to acquire lock:
ffff8880b8424460 (tasklet_sync_callback.cb_lock){+...}-{3:3}, at: spin_lock include/linux/spinlock_rt.h:45 [inline]
ffff8880b8424460 (tasklet_sync_callback.cb_lock){+...}-{3:3}, at: tasklet_lock_callback kernel/softirq.c:934 [inline]
ffff8880b8424460 (tasklet_sync_callback.cb_lock){+...}-{3:3}, at: tasklet_action_common+0xc5/0x600 kernel/softirq.c:984

but task is already holding lock:
ffff8880336b0270 (&dev->event_lock){+.+.}-{3:3}, at: spin_lock include/linux/spinlock_rt.h:45 [inline]
ffff8880336b0270 (&dev->event_lock){+.+.}-{3:3}, at: class_spinlock_irqsave_constructor include/linux/spinlock.h:643 [inline]
ffff8880336b0270 (&dev->event_lock){+.+.}-{3:3}, at: input_inject_event+0xcb/0x320 drivers/input/input.c:419

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #1 (&dev->event_lock){+.+.}-{3:3}:
       rt_spin_lock+0x83/0x400 kernel/locking/spinlock_rt.c:56
       spin_lock include/linux/spinlock_rt.h:45 [inline]
       class_spinlock_irqsave_constructor include/linux/spinlock.h:643 [inline]
       input_inject_event+0xcb/0x320 drivers/input/input.c:419
       led_trigger_event+0x13b/0x220 drivers/leds/led-triggers.c:577
       kbd_propagate_led_state drivers/tty/vt/keyboard.c:1130 [inline]
       kbd_bh+0x1b4/0x2c0 drivers/tty/vt/keyboard.c:1309
       tasklet_action_common+0x31c/0x600 kernel/softirq.c:995
       handle_softirqs+0x1d4/0x6c0 kernel/softirq.c:669
       __do_softirq kernel/softirq.c:703 [inline]
       __local_bh_enable_ip+0x16f/0x2b0 kernel/softirq.c:325
       local_bh_enable include/linux/bottom_half.h:33 [inline]
       irq_forced_thread_fn+0xe9/0x120 kernel/irq/manage.c:1170
       irq_thread+0x460/0x6d0 kernel/irq/manage.c:1278
       kthread+0x38b/0x470 kernel/kthread.c:436
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #0 (tasklet_sync_callback.cb_lock){+...}-{3:3}:
       check_prev_add kernel/locking/lockdep.c:3209 [inline]
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5288
       lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
       rt_spin_lock+0x83/0x400 kernel/locking/spinlock_rt.c:56
       spin_lock include/linux/spinlock_rt.h:45 [inline]
       tasklet_lock_callback kernel/softirq.c:934 [inline]
       tasklet_action_common+0xc5/0x600 kernel/softirq.c:984
       handle_softirqs+0x1d4/0x6c0 kernel/softirq.c:669
       __do_softirq kernel/softirq.c:703 [inline]
       __local_bh_enable_ip+0x16f/0x2b0 kernel/softirq.c:325
       local_bh_enable include/linux/bottom_half.h:33 [inline]
       __alloc_skb+0x1b1/0x7a0 net/core/skbuff.c:700
       alloc_skb include/linux/skbuff.h:1391 [inline]
       hidp_send_message+0xb5/0x230 net/bluetooth/hidp/core.c:108
       hidp_send_intr_message net/bluetooth/hidp/core.c:140 [inline]
       hidp_input_event+0x2a4/0x380 net/bluetooth/hidp/core.c:172
       input_event_dispose+0xad/0x700 drivers/input/input.c:322
       input_inject_event+0x216/0x320 drivers/input/input.c:424
       evdev_write+0x328/0x4c0 drivers/input/evdev.c:533
       vfs_write+0x29f/0xbb0 fs/read_write.c:665
       ksys_write+0x156/0x270 fs/read_write.c:719
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

other info that might help us debug this:

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  lock(&dev->event_lock);
                               lock(tasklet_sync_callback.cb_lock);
                               lock(&dev->event_lock);
  lock(tasklet_sync_callback.cb_lock);

 *** DEADLOCK ***

locks held by syz-executor289/6035: 5, on CPU#0:
 #0: ffff8880293a4148 (&evdev->mutex){+.+.}-{4:4}, at: evdev_write+0x1b1/0x4c0 drivers/input/evdev.c:516
 #1: ffff8880336b0270 (&dev->event_lock){+.+.}-{3:3}, at: spin_lock include/linux/spinlock_rt.h:45 [inline]
 #1: ffff8880336b0270 (&dev->event_lock){+.+.}-{3:3}, at: class_spinlock_irqsave_constructor include/linux/spinlock.h:643 [inline]
 #1: ffff8880336b0270 (&dev->event_lock){+.+.}-{3:3}, at: input_inject_event+0xcb/0x320 drivers/input/input.c:419
 #2: ffffffff8f5c1740 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #2: ffffffff8f5c1740 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #2: ffffffff8f5c1740 (rcu_read_lock){....}-{1:3}, at: __rt_spin_lock kernel/locking/spinlock_rt.c:50 [inline]
 #2: ffffffff8f5c1740 (rcu_read_lock){....}-{1:3}, at: rt_spin_lock+0x1e2/0x400 kernel/locking/spinlock_rt.c:57
 #3: ffffffff8f5c1740 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #3: ffffffff8f5c1740 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #3: ffffffff8f5c1740 (rcu_read_lock){....}-{1:3}, at: class_rcu_constructor include/linux/rcupdate.h:1216 [inline]
 #3: ffffffff8f5c1740 (rcu_read_lock){....}-{1:3}, at: input_inject_event+0xd7/0x320 drivers/input/input.c:420
 #4: ffffffff8f5c1740 (rcu_read_lock){....}-{1:3}, at: __local_bh_disable_ip+0x3d/0x420 kernel/softirq.c:186

stack backtrace:
CPU: 0 UID: 0 PID: 6035 Comm: syz-executor289 Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_circular_bug+0x2e2/0x300 kernel/locking/lockdep.c:2087
 check_noncircular+0x12f/0x150 kernel/locking/lockdep.c:2219
 check_prev_add kernel/locking/lockdep.c:3209 [inline]
 check_prevs_add kernel/locking/lockdep.c:3328 [inline]
 validate_chain kernel/locking/lockdep.c:3952 [inline]
 __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5288
 lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
 rt_spin_lock+0x83/0x400 kernel/locking/spinlock_rt.c:56
 spin_lock include/linux/spinlock_rt.h:45 [inline]
 tasklet_lock_callback kernel/softirq.c:934 [inline]
 tasklet_action_common+0xc5/0x600 kernel/softirq.c:984
 handle_softirqs+0x1d4/0x6c0 kernel/softirq.c:669
 __do_softirq kernel/softirq.c:703 [inline]
 __local_bh_enable_ip+0x16f/0x2b0 kernel/softirq.c:325
 local_bh_enable include/linux/bottom_half.h:33 [inline]
 __alloc_skb+0x1b1/0x7a0 net/core/skbuff.c:700
 alloc_skb include/linux/skbuff.h:1391 [inline]
 hidp_send_message+0xb5/0x230 net/bluetooth/hidp/core.c:108
 hidp_send_intr_message net/bluetooth/hidp/core.c:140 [inline]
 hidp_input_event+0x2a4/0x380 net/bluetooth/hidp/core.c:172
 input_event_dispose+0xad/0x700 drivers/input/input.c:322
 input_inject_event+0x216/0x320 drivers/input/input.c:424
 evdev_write+0x328/0x4c0 drivers/input/evdev.c:533
 vfs_write+0x29f/0xbb0 fs/read_write.c:665
 ksys_write+0x156/0x270 fs/read_write.c:719
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f1c365c504e
Code: 08 0f 85 05 e3 ff ff 49 89 fb 48 89 f0 48 89 d7 48 89 ce 4c 89 c2 4d 89 ca 4c 8b 44 24 08 4c 8b 4c 24 10 4c 89 5c 24 08 0f 05 <c3> 90 41 57 41 56 4d 89 c6 41 55 4d 89 cd 41 54 55 53 48 83 ec 08
RSP: 002b:00007ffcccd350f8 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 000055557e2ab400 RCX: 00007f1c365c504e
RDX: 0000000000000030 RSI: 00007ffcccd351e0 RDI: 0000000000000009
RBP: 00000000fffffffe R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 00007ffcccd351e0
R13: 00007ffcccd35188 R14: 00007f1c366148e6 R15: 0000000080804506
 </TASK>


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
