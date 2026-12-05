Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442223;
	b=PMZqrKVjxGUJdHU2RIkGhNAP9ynehmWhY49vc1FYYHB5Lgk2JrylKhgfYi26tsBOcel6
	 GK9RmWYH0rK9k0rmklIO2ZWu7SVfLEMeHqXFGCItkH0ncSeFSDA/qeRnbpU36gA6JKhxg
	 Hlr+h0hFbgoizEzyJ5EcQLK8HTYSPHJJHpUKq4JAHWaPcjHapEiMswn7SZnV6tHtpFMx6
	 tH0Ee1Ss/7XqUCUFjoyBQVHomD4lzhHk/kKuuRJlwlboyCosjfW8aWKmfHxPctTw56hWV
	 k8gAoGwAnUuWMvnOdbc8bYdaqrsZoPxbv5ZdTmdtf5fZ0JnE6mmVPe1wbtWe7LUF/xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BX0HFADOpa06Lj7cbuUJcjodoudMnlL/pnKF5CvCjNc=;
	b=FOPzcrM597GIdHkyjJhQ8jLgkO37CcXOl2z/hPNy50uG2ZBxJ9ierpcBxlmNC/hU1e9Z
	 P/0jePodwxm4TEoh/1ywkpLC/ufqdwCaR1ZJthe0slbB9ufFPFktrVGWcUiaHesGnnl0G
	 5U5C32P14pFVO7oM/r3dE3Hnj5J4Rvf5pybgVuP2o0th4on0jXqL2q6iAMprALvDvCVLE
	 FtNnMPbtS/M9XVr/XaXinlw+ccP+QtabkwPsA6dCGGYeyqwlFFxQTfn04Hw+9nieR2R2A
	 D4hinVZccLL9OoAePO9ntLqKzIRS8eIVJDrwyE5mvb2vABz0Vy6NaSIBsFMBAlxejVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JpIFKiZO;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB09606A322
	for <linux-input@vger.kernel.org>; Sat,  5 Dec 2026 03:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FB09606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JpIFKiZO
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so1134978eec.1
        for <linux-input@vger.kernel.org>; Fri, 04 Dec 2026 19:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442222; x=1797047022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BX0HFADOpa06Lj7cbuUJcjodoudMnlL/pnKF5CvCjNc=;
        b=JpIFKiZOZLHBxj2pR52TRFHhgb17zZguE6MGdnCYTZwmJYVVb4vJZNLK1YSjXtbGEj
         l0lHMNXcXdvRMG/jzSg8fZPbczzZCkay4zV6mRB2xsWrsmDEwZK7PKvwLuzVwID3Me8i
         sx6koM+Vn/DuMpFeXD5nHLRjTqWies8AdmO90mP0yCWD5DlFPerVzCtgkN8bgyEySRvb
         nQUDhI7kTrs7yvNDNVexygvvnC3lTj+txMUnWz5vpeDkjwYQKWIdBbMXKIg1wGlW2u6r
         bHZ4uESdTlRxC3u6y/l5jZf4UZiGGbERKyv7T1VHscFwrxk5lEAtlvTQUdGj6njYFE/n
         zb8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442222; x=1797047022;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BX0HFADOpa06Lj7cbuUJcjodoudMnlL/pnKF5CvCjNc=;
        b=gcgk3MzGdN7TkIxX3U3+zutB2E6JrYKety5EfTdDOzVDqtISApSFvqpkE/V1bnukeK
         fOdApgOPKRMYuOX0DCWQRWd5r7TN3mJylZA787Lvj56CPqFtLvZHYp06VQpPCS+6cB6C
         mVnAb651CM1dmbThGcUuLTrThfjSkQSbrd2NFrQFkhpCj7Sp2h9dDb1/b25MRXbiDnuZ
         dlzeUBov0tHcnXqkwMonNKLKSYVk+ZHE1b5IaqMiwTPTgcXeRdYCgy7uEtRAvvx57Sv0
         J6MzBmhmgdrkwbmojTdlZcqldgflXcy5/Z49enwXKY2cJCvkCbkg/zpR1hpuZKml77wZ
         o15A==
X-Forwarded-Encrypted: i=1; AL+hErGBxNVLNGqfFYPBb+V4ZwD7fYuoGZ3ntT3OSHdsJtsQFCJ8aeudMMYf+/1R4IbFIPqklocYBKFrnrS41Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGE+PxJ0nraHoCADm4zLM50dXeK5LhL+wusk6E5533L3G4ekAVs
	nywsWItQcX/HzZIr3YDyQy/hb33zKIV+Ex3cdyJD4us4lmPYN1TdV6gG
X-Gm-Gg: AZFdTZfqPlysAFvCfK5EfNIPriXHx+OTF+id0bIuWe8P0M2i9vg3wHdpqASaZVkCEJ/
	DwfvMshb5+I97KC9f8jpXhDjY5ewGzbt3RA7Mq1rmqRdlIKkc2XlFc1GAvzeYvOqEQYtm1RUexv
	ArTiIg5gbi1AoZqtHywRjGjOjf3NX6HDSDkoKLHnxy3A2jn+8tytrUuxMleD3HOzV5Vkw1icdzr
	GIfh9M8Yr4YnuPXSdrFO1WGYVqqOgj0hlwFxWYZ5mCnf1Yhv6owlMLBS1IynKinyDK58eedLjXR
	+oDk72G8Ie7x3g5AubFisYF5Hr28ZLqNL4eHe7My/vn4Z0EEKj158QzT9fENg5pNkH+NF7tXS0K
	7Vb6ig7saZ4acGzntpGt8ne+DlKlS+gdD060AEngPXbd1qlfRhjyf5Lv70zWzKg6rz4VqEa7rTo
	jqTNJAQEUiV7gMnYXtL1QujVwN+t47hlzOFXywuR3Xf5gUGd8mdn+M5Ysd5lvSXcZzh5i4uCize
	b0aMWnrmfXdGa/iEBefhRLs6Nls6upDPsQFA6P++bocWbNi3A0OhlS2HSdt5nyRLAN0AzJfoyBh
	BI19ofydd9OLOx8bRh0r9CBLMhFHyWB+S3hgo6mhiu5xQOZfKrOmrxjBCyiOK1VCXqOAa0t5JBA
	acjf3FtszTvkCOV7LkJtQXUzx74NlFpWn7untRa1k4ZtaZ7lff06mEVG1vYs=
X-Received: by 2002:a05:693c:8846:b0:387:48ee:d9e with SMTP id 5a478bee46e88-387520dbb31mr3469003eec.6.1796442221489;
        Fri, 04 Dec 2026 19:43:41 -0800 (PST)
Received: from ssslab.. (ssslab.skku.edu. [115.145.172.159])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm12602487eec.6.2026.12.04.19.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:43:41 -0800 (PST)
From: Jaegyun Lee <dreams200260@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Jaegyun Lee <dreams200260@gmail.com>,
	linux-input@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] HID: chicony: fix NULL dereference in ch_report_wireless
Date: Sat,  5 Dec 2026 12:43:36 +0900
Message-Id: <20261205034336.1300505-1-dreams200260@gmail.com>
X-Mailer: git-send-email 2.34.1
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

ch_report_wireless() loads report->field[0]->hidinput->input before testing
it, so the !input check never protects anything. ch_probe() sets
HID_QUIRK_INPUT_PER_APP, and hidinput_connect() drops a hid_input that has no
mapped usage, which makes hidinput_cleanup_hidinput() set field->hidinput
back to NULL. A device whose Wireless Radio Controls application has only
a constant input field therefore hits a NULL dereference on its first report
from IRQ context.

Reproduced with a raw-gadget device (04f2:1123) whose descriptor has such an
application with report id 0x11: send the report "11 00" via hidraw.

Log:

[   40.751093][    C1] Oops: general protection fault, probably for non-canonical address 0xdffffc0000000003: 0000 [#1] SMP KASAN NOPTI
[   40.752332][    C1] KASAN: null-ptr-deref in range [0x0000000000000018-0x000000000000001f]
[   40.753190][    C1] CPU: 1 UID: 0 PID: 25 Comm: kworker/1:0 Not tainted 7.4.0-rc5-g007722b8211f #1 PREEMPT(full) 
[   40.754222][    C1] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   40.755124][    C1] Workqueue: usb_hub_wq hub_event
[   40.755636][    C1] RIP: 0010:ch_raw_event+0x170/0x240
[   40.756177][    C1] Code: 48 89 fa 48 c1 ea 03 80 3c 02 00 0f 85 bf 00 00 00 48 b8 00 00 00 00 00 fc ff df 48 8b 5b 78 48 8d 7b 18 48 89 fa 48 c1 ea 03 <80> 3c 02 00 0f 85 92 00 00 00 48 8b 6b 18 48 85 ed 74 61 e8 b8 f0
[   40.758092][    C1] RSP: 0018:ffffc900001f8b08 EFLAGS: 00010016
[   40.758695][    C1] RAX: dffffc0000000000 RBX: 0000000000000000 RCX: 0000000000000101
[   40.759481][    C1] RDX: 0000000000000003 RSI: ffffffff8909b74c RDI: 0000000000000018
[   40.760265][    C1] RBP: 0000000000000001 R08: ffffffff8909b73e R09: 0000000000000001
[   40.761050][    C1] R10: ffff8880151c98e3 R11: 0000000000000001 R12: ffff8880151c8000
[   40.761833][    C1] R13: ffff88804f645680 R14: 0000000000000002 R15: ffff8880151c98e0
[   40.762616][    C1] FS:  0000000000000000(0000) GS:ffff8880e9481000(0000) knlGS:0000000000000000
[   40.763503][    C1] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[   40.764157][    C1] CR2: 00005636ecb1e5d8 CR3: 000000004ecbf000 CR4: 0000000000350ef0
[   40.764945][    C1] Call Trace:
[   40.765273][    C1]  <IRQ>
[   40.765559][    C1]  __hid_input_report.constprop.0+0x31e/0x480
[   40.766170][    C1]  ? __pfx_ch_raw_event+0x10/0x10
[   40.766678][    C1]  ? ktime_get_mono_fast_ns+0x1c2/0x330
[   40.767237][    C1]  hid_irq_in+0x38c/0x8b0
[   40.767675][    C1]  __usb_hcd_giveback_urb+0x2e6/0x610
[   40.768222][    C1]  usb_hcd_giveback_urb+0x39b/0x460
[   40.768746][    C1]  dummy_timer+0x144b/0x35c0
[   40.769218][    C1]  ? find_held_lock+0x2b/0x80
[   40.769700][    C1]  ? find_held_lock+0x2b/0x80
[   40.770176][    C1]  ? __pfx_dummy_timer+0x10/0x10
[   40.770679][    C1]  ? _raw_spin_unlock_irqrestore+0x5a/0x70
[   40.771267][    C1]  __hrtimer_run_queues+0x17f/0xa00
[   40.771791][    C1]  ? __pfx_dummy_timer+0x10/0x10
[   40.772285][    C1]  hrtimer_run_softirq+0x1c9/0x360
[   40.772734][    C1]  handle_softirqs+0x20e/0x9e0
[   40.773166][    C1]  __irq_exit_rcu+0x184/0x240
[   40.773583][    C1]  irq_exit_rcu+0x9/0x30
[   40.773967][    C1]  sysvec_apic_timer_interrupt+0xa8/0xc0
[   40.774463][    C1]  </IRQ>
[   40.774722][    C1]  <TASK>
[   40.774987][    C1]  asm_sysvec_apic_timer_interrupt+0x1a/0x20
[   40.775512][    C1] RIP: 0010:finish_task_switch.isra.0+0x366/0x1100
[   40.776090][    C1] Code: 0a 00 00 41 c7 87 20 0e 00 00 00 00 00 00 0f 1f 44 00 00 49 8d 7f 48 e8 28 61 4e 0a e8 33 1b 3e 00 fb 65 48 8b 1d 92 e4 0b 14 <48> 8d bb 18 17 00 00 48 b8 00 00 00 00 00 fc ff df 48 89 fa 48 c1
[   40.777757][    C1] RSP: 0018:ffffc900004cf420 EFLAGS: 00000202
[   40.778291][    C1] RAX: 000000000003e761 RBX: ffff888040a98000 RCX: 0000000000000040
[   40.778979][    C1] RDX: 0000000000000000 RSI: 0000000000000001 RDI: 0000000000000000
[   40.779662][    C1] RBP: ffffc900004cf470 R08: 0000000000000001 R09: 0000000000000001
[   40.780351][    C1] R10: ffffffff924c939f R11: 0000000000000001 R12: ffff888047c55dc0
[   40.781041][    C1] R13: 0000000000000000 R14: ffff888047c55dc0 R15: ffff88807ee3cc80
[   40.781734][    C1]  ? __switch_to+0x7a7/0x10d0
[   40.782156][    C1]  __schedule+0x13bb/0x75a0
[   40.782561][    C1]  ? try_to_wake_up+0x161/0x18f0
[   40.783002][    C1]  ? __pfx___schedule+0x10/0x10
[   40.783436][    C1]  ? lock_acquire+0x1bf/0x370
[   40.783853][    C1]  ? preempt_schedule_thunk+0x16/0x40
[   40.784326][    C1]  preempt_schedule+0x5d/0xd0
[   40.784741][    C1]  preempt_schedule_thunk+0x16/0x40
[   40.785206][    C1]  __mutex_unlock_slowpath+0x6bf/0x910
[   40.785687][    C1]  ? find_held_lock+0x2b/0x80
[   40.786106][    C1]  ? __pfx___mutex_unlock_slowpath+0x10/0x10
[   40.786641][    C1]  ? _raw_spin_unlock_irqrestore+0x5a/0x70
[   40.787158][    C1]  ? lockdep_hardirqs_on+0x7d/0x110
[   40.787618][    C1]  ? _raw_spin_unlock_irqrestore+0x41/0x70
[   40.788136][    C1]  __device_attach+0x26d/0x4e0
[   40.788557][    C1]  ? __pfx___device_attach+0x10/0x10
[   40.789026][    C1]  ? do_raw_spin_unlock+0x147/0x1f0
[   40.789485][    C1]  device_initial_probe+0xaa/0xe0
[   40.789931][    C1]  __bus_probe_device+0x60/0x150
[   40.790370][    C1]  device_add+0x1179/0x1950
[   40.790771][    C1]  ? __pfx_device_add+0x10/0x10
[   40.791204][    C1]  ? add_device_randomness+0xc9/0x110
[   40.791681][    C1]  usb_new_device+0xd30/0x1ac0
[   40.792111][    C1]  ? __pfx_usb_new_device+0x10/0x10
[   40.792572][    C1]  ? _raw_spin_unlock_irq+0x23/0x50
[   40.793037][    C1]  hub_event+0x2ed1/0x5000
[   40.793438][    C1]  ? __pfx_hub_event+0x10/0x10
[   40.793869][    C1]  ? process_one_work+0x90a/0x1dd0
[   40.794322][    C1]  ? _raw_spin_unlock_irq+0x23/0x50
[   40.794781][    C1]  process_one_work+0xabf/0x1dd0
[   40.795224][    C1]  ? __pfx_hcd_resume_work+0x10/0x10
[   40.795692][    C1]  ? __pfx_process_one_work+0x10/0x10
[   40.796167][    C1]  ? __pfx_hub_event+0x10/0x10
[   40.796597][    C1]  worker_thread+0x693/0xeb0
[   40.797011][    C1]  ? __pfx_worker_thread+0x10/0x10
[   40.797466][    C1]  kthread+0x390/0x4a0
[   40.797831][    C1]  ? __pfx_kthread+0x10/0x10
[   40.798238][    C1]  ret_from_fork+0xb0c/0xdb0
[   40.798649][    C1]  ? __pfx_ret_from_fork+0x10/0x10
[   40.799102][    C1]  ? __pfx_kthread+0x10/0x10
[   40.799513][    C1]  ? kthread_affine_node+0x180/0x230
[   40.799981][    C1]  ? __switch_to+0x7a7/0x10d0
[   40.800394][    C1]  ? __pfx_kthread+0x10/0x10
[   40.800800][    C1]  ret_from_fork_asm+0x1a/0x30
[   40.801230][    C1]  </TASK>
[   40.801498][    C1] Modules linked in:
[   40.801845][    C1] ---[ end trace 0000000000000000 ]---
[   40.802316][    C1] RIP: 0010:ch_raw_event+0x170/0x240
[   40.802333][    C1] Code: 48 89 fa 48 c1 ea 03 80 3c 02 00 0f 85 bf 00 00 00 48 b8 00 00 00 00 00 fc ff df 48 8b 5b 78 48 8d 7b 18 48 89 fa 48 c1 ea 03 <80> 3c 02 00 0f 85 92 00 00 00 48 8b 6b 18 48 85 ed 74 61 e8 b8 f0
[   40.802343][    C1] RSP: 0018:ffffc900001f8b08 EFLAGS: 00010016
[   40.802351][    C1] RAX: dffffc0000000000 RBX: 0000000000000000 RCX: 0000000000000101
[   40.802358][    C1] RDX: 0000000000000003 RSI: ffffffff8909b74c RDI: 0000000000000018
[   40.802365][    C1] RBP: 0000000000000001 R08: ffffffff8909b73e R09: 0000000000000001
[   40.802371][    C1] R10: ffff8880151c98e3 R11: 0000000000000001 R12: ffff8880151c8000
[   40.802378][    C1] R13: ffff88804f645680 R14: 0000000000000002 R15: ffff8880151c98e0
[   40.802386][    C1] FS:  0000000000000000(0000) GS:ffff8880e9481000(0000) knlGS:0000000000000000
[   40.802396][    C1] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[   40.802403][    C1] CR2: 00005636ecb1e5d8 CR3: 000000004ecbf000 CR4: 0000000000350ef0
[   40.802411][    C1] Kernel panic - not syncing: Fatal exception in interrupt
[   40.811135][    C1] Kernel Offset: disabled
[   40.811512][    C1] Rebooting in 86400 seconds..

Report NULL hidinput instead of dereferencing it, and ratelimit the warning.

Fixes: 859b510bb7fa5797 ("HID: chicony: Add Wireless Radio Control feature for Chicony devices")
Cc: stable@vger.kernel.org
Assisted-by: ZCode:GLM-5.4
Signed-off-by: Jaegyun Lee <dreams200260@gmail.com>
---
v1: https://lore.kernel.org/all/20261205032508.1267520-1-dreams200260@gmail.com/

 drivers/hid/hid-chicony.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-chicony.c b/drivers/hid/hid-chicony.c
index 5776ec2..236e795 100644
--- a/drivers/hid/hid-chicony.c
+++ b/drivers/hid/hid-chicony.c
@@ -26,14 +26,17 @@
 static int ch_report_wireless(struct hid_report *report, u8 *data, int size)
 {
 	struct hid_device *hdev = report->device;
+	struct hid_input *hidinput;
 	struct input_dev *input;
 
 	if (report->id != CH_WIRELESS_CTL_REPORT_ID || report->maxfield != 1)
 		return 0;
 
-	input = report->field[0]->hidinput->input;
+	hidinput = report->field[0]->hidinput;
+	input = hidinput ? hidinput->input : NULL;
 	if (!input) {
-		hid_warn(hdev, "can't find wireless radio control's input");
+		hid_warn_ratelimited(hdev,
+				     "can't find wireless radio control's input\n");
 		return 0;
 	}
 
