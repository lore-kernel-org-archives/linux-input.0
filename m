Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913189;
	b=lsblAyx2AbuUgZxxrpjINM9nP/jxYtwehuXw2f6D+KKz7pGfU43O2nbiObUjYLXs6wAr
	 rX3DVNTFDPSOpGyQ+jC4bFfUECW5pi4gYFfk9iblpfeBbAxJvgFk/Mb1UB2xB2t+RYaNT
	 3GeBqZT7EOZLcjTh2uWAhIya0md1q8tElZrNdl09kvOj35/cCx/hCAQabE7P5h29PrJGX
	 B4EdeqyjE7kgDMGv7f/F9frrNZEgfcospMo4tgtGmgS/2X7Dzq/FJcbFPn0+9RMxaY234
	 eoFgBQUpilMJoJFBrW1w3CFoDfc9OzxZZXI9AvpwVTn6s17DvSiEPPjiLmcHtyJYR2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913189;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=dbRkdh1n0xatI9xMv5AdKbhCJakiOGOvY+16O/dH0wg=;
	b=ohm6HiF/RTWcJtHjE+gQGl1dWOiEH8DbZUgpGvX6QaKAxrATi9K7pyn+89zYW95kpobc
	 jC7jwLvPp1/F4P8T8bbQmvTvLILqTqTsEKg801LI8VV8VmYwPs+RBvSdutk6aUaLlGnf2
	 s77sinaZ7lZvX1BR1HeM3tk7Cc9UAb28MVvod9AUsEJRu8sXokyH4AhUTewF3iLteEZ0J
	 aG13LV2dOE7/N4muKDLTnsDMjsQa3+QdAeu63n9wafwccuF6CkAz+QFNwEr0AQ9r15CkG
	 gzWZn0OZGUOEfK0ft+t11oQGRFqplSdLB/85b1AgHC7HAsd3Zdp79G4RQgwl5sGvaXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.206
Received: from mail-oi1-f206.google.com (mail-oi1-f206.google.com [209.85.167.206])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6504606A681
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 04:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6504606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f206.google.com with SMTP id 5614622812f47-5804343488cso922848b6e.1
        for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 20:19:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797913188; x=1798517988;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dbRkdh1n0xatI9xMv5AdKbhCJakiOGOvY+16O/dH0wg=;
        b=RrPwkmqIa/Bi/OR0JSxkdyZ4Bh+lnqUe21EJ2/ou7bhr9ybVzK9cia3/oFWQgsqdHf
         5YPAmU8oILUCLNlYyWI0UjIPRT6DWWdr6RjKaxc+IgqqE1Jz5sH9SSUeTEM8aO3OB5Bq
         s9ZIwy7qsuCwrr8OfMChzsy0+S6SerDXARqi17GH5VpU0VYNkPYQSlonH1KiE4zZPt4w
         Tfhv5YEB30eeQPuZ9nze/2a7Wohv7WmviTmpLaO6UKhw0ZMnEcDNK4NYB5MFkao6T/Oo
         LS/C6FjBHHzBO46W96ppo9QsPejptQTpqvWy0c+ZE7mpn66bu07Sfp6+dvYPUqycFvou
         PHOg==
X-Forwarded-Encrypted: i=1; AL+hErFGdqfkidrdVl4p3LUeBzepKpXkFdGX8yrCBWRUBHhtAbvyl23y/t0qLFd+ykVzARLKoZ34hdSmLsVLYw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF2qB9oIADupPUVjhNt644LotKMDf0U4Wh+s1RgEiIOEo2VoAOb
	mbuPVkivfShWeHt/ezubGqLzWS1je5ZZyO8M6K8SER+0amlkzygy9+W07LrWKNSt2ZLbX1a4ERP
	I/uCXih7ernMCWwZ0Qa+HxwysNFYIeykEMygyxDyoI4n+Jty1qLQzjQJ1DuA=
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1903:b0:57f:dd4a:329a with SMTP id
 5614622812f47-5892d1904c9mr1617005b6e.24.1797913187924; Mon, 21 Dec 2026
 20:19:47 -0800 (PST)
Date: Mon, 21 Dec 2026 20:19:47 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b29fa63.eb87b31e.378437.0007.GAE@google.com>
Subject: [syzbot] [input?] WARNING in roccat_report_event
From: syzbot <syzbot+f9e658c7d32bcc47bd92@syzkaller.appspotmail.com>
To: bentiss@kernel.org, imv4bel@gmail.com, jikos@kernel.org, jkosina@suse.cz, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-usb@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    190437dbf86e usb: misc: onboard_usb_dev: Add Xiaomi Elish ..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git usb-testing
console output: https://syzkaller.appspot.com/x/log.txt?x=157881ff980000
kernel config:  https://syzkaller.appspot.com/x/.config?x=8b8bf5eb8036c84b
dashboard link: https://syzkaller.appspot.com/bug?extid=f9e658c7d32bcc47bd92
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=16849687580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=11d7c773580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/7bd8f5c44d0a/disk-190437db.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/371e38814ebb/vmlinux-190437db.xz
kernel image: https://storage.googleapis.com/syzbot-assets/f59e8f5985a3/bzImage-190437db.xz

The issue was bisected by AI to:

commit cacdb14b1c8d3804a3a7d31773bc7569837b71a4
Author: Hyunwoo Kim <imv4bel@gmail.com>
Date:   Sun Sep 4 19:31:15 2022 +0000

    HID: roccat: Fix use-after-free in roccat_read()

reasoning:      https://syzkaller.appspot.com/ai_job?id=0fda8b45-c5bd-47d7-ac7c-4519ab4565c1

AI-generated root cause summary:
roccat_report_event() in drivers/hid/hid-roccat.c is intended to be called from
interrupt context (allocating with GFP_ATOMIC) and is invoked from USB URB
completion handlers via HID raw_event callbacks such as savu_raw_event(), yet it
acquires sleeping mutexes via mutex_lock(&device->readers_lock) and
mutex_lock(&device->cbuf_lock). When a USB HID control or interrupt URB
completes in softirq/IRQ context while the interrupted task is in a
non-TASK_RUNNING state (such as TASK_UNINTERRUPTIBLE inside wait_event_timeout()
in usbhid_wait_io()), __might_sleep() triggers the "do not call blocking ops
when !TASK_RUNNING" warning. In general, acquiring a struct mutex from
interrupt/softirq context violates atomic-sleep rules and risks scheduling while
atomic, deadlock, and IRQ stack / wait-list corruption.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=f9e658c7d32bcc47bd92

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+f9e658c7d32bcc47bd92@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: cacdb14b1c8d ("HID: roccat: Fix use-after-free in roccat_read()")

------------[ cut here ]------------
do not call blocking ops when !TASK_RUNNING; state=2 set at [<ffffffff818fefbd>] prepare_to_wait_event+0x8d/0x770 kernel/sched/wait.c:312
WARNING: kernel/sched/core.c:9164 at __might_sleep+0x94/0xc0 kernel/sched/core.c:9164, CPU#1: syz.3.17/4065
Modules linked in:
CPU: 1 UID: 0 PID: 4065 Comm: syz.3.17 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
RIP: 0010:__might_sleep+0x97/0xc0 kernel/sched/core.c:9164
Code: 8b 94 24 c8 17 00 00 48 85 d2 75 14 48 83 c4 08 89 ee 48 89 df 31 d2 5b 5d 41 5c e9 33 fc ff ff 48 8d 3d 3c 74 b5 09 48 89 d1 <67> 48 0f b9 3a eb db e8 0d 45 a3 00 eb 9f 89 74 24 04 e8 32 45 a3
RSP: 0018:ffffc900001d8898 EFLAGS: 00010086
RAX: dffffc0000000000 RBX: ffffffff87ca44c0 RCX: ffffffff818fefbd
RDX: ffffffff818fefbd RSI: 0000000000000002 RDI: ffffffff8b3b5470
RBP: 000000000000026f R08: ffffffff861c7e92 R09: 00000000000000c0
R10: ffffc900001d8a48 R11: ffffffff8100148a R12: ffff88810fab0000
R13: 0000000000000000 R14: dffffc0000000000 R15: 0000000000000000
FS:  00007f3e288dd6c0(0000) GS:ffff888268216000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f3e288dcff8 CR3: 000000011a848000 CR4: 00000000003506f0
Call Trace:
 <IRQ>
 __mutex_lock_common kernel/locking/mutex.c:623 [inline]
 __mutex_lock+0x10e/0x1c10 kernel/locking/mutex.c:821
 roccat_report_event+0xc2/0x340 drivers/hid/hid-roccat.c:284
 savu_report_to_chrdev drivers/hid/hid-roccat-savu.c:168 [inline]
 savu_raw_event+0x2fc/0x340 drivers/hid/hid-roccat-savu.c:189
 __hid_input_report.constprop.0+0x319/0x470 drivers/hid/hid-core.c:2175
 hid_ctrl+0x4a4/0x560 drivers/hid/usbhid/hid-core.c:486
 __usb_hcd_giveback_urb+0x38e/0x610 drivers/usb/core/hcd.c:1658
 usb_hcd_giveback_urb+0x3ca/0x4a0 drivers/usb/core/hcd.c:1742
 dummy_timer+0xdb5/0x3840 drivers/usb/gadget/udc/dummy_hcd.c:2051
 __run_hrtimer kernel/time/hrtimer.c:2079 [inline]
 __hrtimer_run_queues+0x448/0x9a0 kernel/time/hrtimer.c:2136
 hrtimer_run_softirq+0x1ca/0x360 kernel/time/hrtimer.c:2153
 handle_softirqs+0x209/0xa00 kernel/softirq.c:669
 __do_softirq kernel/softirq.c:703 [inline]
 invoke_softirq kernel/softirq.c:542 [inline]
 __irq_exit_rcu+0x17a/0x220 kernel/softirq.c:786
 irq_exit_rcu+0x9/0x30 kernel/softirq.c:809
 instr_sysvec_apic_timer_interrupt arch/x86/kernel/apic/apic.c:1062 [inline]
 sysvec_apic_timer_interrupt+0x8f/0xb0 arch/x86/kernel/apic/apic.c:1062
 </IRQ>
 <TASK>
 asm_sysvec_apic_timer_interrupt+0x1a/0x20 arch/x86/include/asm/idtentry.h:674
RIP: 0010:__raw_spin_unlock_irqrestore include/linux/spinlock_api_smp.h:211 [inline]
RIP: 0010:_raw_spin_unlock_irqrestore+0x31/0x80 kernel/locking/spinlock.c:221
Code: f5 53 48 8b 74 24 10 48 89 fb 48 83 c7 18 e8 46 aa eb f9 48 89 df e8 ce 00 ec f9 f7 c5 00 02 00 00 75 23 9c 58 f6 c4 02 75 37 <bf> 01 00 00 00 e8 55 22 de f9 65 48 83 3d 84 36 a9 05 00 74 16 5b
RSP: 0018:ffffc900019ef9f0 EFLAGS: 00000246
RAX: 0000000000000006 RBX: ffff8881f5726340 RCX: 0000000000000040
RDX: 0000000000000001 RSI: ffffffff89522b8b RDI: ffffffff87f37e60
RBP: 0000000000000283 R08: 0000000000000001 R09: 0000000000000000
R10: 0000000000000001 R11: 0000000000000000 R12: ffff8881f5726340
R13: 0000000000000000 R14: 00000000ffffffff R15: ffff8881f5726388
 __mod_timer+0x409/0xca0 kernel/time/timer.c:1140
 add_timer+0x62/0x90 kernel/time/timer.c:1250
 schedule_timeout+0x122/0x280 kernel/time/sleep_timeout.c:98
 usbhid_wait_io+0x249/0x410 drivers/hid/usbhid/hid-core.c:648
 usbhid_init_reports+0x1a7/0x390 drivers/hid/usbhid/hid-core.c:794
 hiddev_ioctl+0xddb/0x15b0 drivers/hid/usbhid/hiddev.c:796
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:598 [inline]
 __se_sys_ioctl fs/ioctl.c:584 [inline]
 __x64_sys_ioctl+0x18e/0x210 fs/ioctl.c:584
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x119/0x730 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f3e28ac9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f3e288dd028 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 00007f3e28d56190 RCX: 00007f3e28ac9c99
RDX: 0000000000000000 RSI: 00000000c018480b RDI: 0000000000000004
RBP: 00007f3e28b5d203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f3e28d56228 R14: 00007f3e28d56190 R15: 00007fff683080d8
 </TASK>
----------------
Code disassembly (best guess):
   0:	8b 94 24 c8 17 00 00 	mov    0x17c8(%rsp),%edx
   7:	48 85 d2             	test   %rdx,%rdx
   a:	75 14                	jne    0x20
   c:	48 83 c4 08          	add    $0x8,%rsp
  10:	89 ee                	mov    %ebp,%esi
  12:	48 89 df             	mov    %rbx,%rdi
  15:	31 d2                	xor    %edx,%edx
  17:	5b                   	pop    %rbx
  18:	5d                   	pop    %rbp
  19:	41 5c                	pop    %r12
  1b:	e9 33 fc ff ff       	jmp    0xfffffc53
  20:	48 8d 3d 3c 74 b5 09 	lea    0x9b5743c(%rip),%rdi        # 0x9b57463
  27:	48 89 d1             	mov    %rdx,%rcx
* 2a:	67 48 0f b9 3a       	ud1    (%edx),%rdi <-- trapping instruction
  2f:	eb db                	jmp    0xc
  31:	e8 0d 45 a3 00       	call   0xa34543
  36:	eb 9f                	jmp    0xffffffd7
  38:	89 74 24 04          	mov    %esi,0x4(%rsp)
  3c:	e8                   	.byte 0xe8
  3d:	32 45 a3             	xor    -0x5d(%rbp),%al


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
