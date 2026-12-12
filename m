Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067844;
	b=sEUxcYlgM8Vm9hYZraRxD40jFpirl2ghbr0d71PsfqPpE10on0i67rozdSXj3o0/SBH5
	 oWCBfmDOLc31DptIBYHGdSkYguvPoHEn3KFQ80FeC/DNfyEOcCwkrFXagHn4BZdR6vsXn
	 fwt4SMHaYbeXGon17/ADQI1mjA1bO0cTb+bXX4BhreMCyajrB0/iiHNh7hSFyWxJOl+MZ
	 qTOAWWV0CDIbggL/+o6KNSOC2Vmb1JxzqDv6+MZOh3s37E8h3InqMYB6Q1rhJU09MOemD
	 Zar/iB2TkaaI4LEPgxToOyrDRpB6vEdy5QpYy7i3Xe3kDy1Akjvp4XW6LEP7bEP0npQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067844;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=/cTKggOan0c/4NcFL58fFnKjNBIf7tn5QTayYoB3We4=;
	b=Vpp+LWrNzWWWYP+vv8MiRMefVrd6SbfCs+7coTCkK/tiuOBdxzhkaDONmhi7UmVYVQ/p
	 lA0wWNqQy3xz1LF6N3G8at6hzQsVyRMg8j9OOmGk+fmnIOcszoT3/HPi2tlZXVGPzch9s
	 WoqO3UoLx5nvsmY8Q+tzynIaXzJHSAFa9mMqdPreqjjLGk3lTYdTrpSEpDfSW0GBSO7yh
	 x90sT001C22B8lM/bSswGE4vM4EgW1sSmUSgYyZYbTOKcqstccWkYvlkjfHY6aXzzjZZF
	 DDWes6uTsW/0pgqUnDxYvVnzNSK/REgVg+XxYJDMHwakoHsTUDq3WTtSzjMPqkWcDig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=HUZFSgaZ;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A9A606A31A;
	Sat, 12 Dec 2026 09:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85A9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=HUZFSgaZ
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad9835f;
	Sat, 12 Dec 2026 17:30:40 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Input: max8997-haptic: cancel work before releasing resources
Date: Sat, 12 Dec 2026 17:30:39 +0800
Message-Id: <20261212093039.2754117-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa269971b8a03a1kunmfd7e920a1112b4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSx5KVktCTk9PQ0wZTkwZT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=HUZFSgaZ0Oz1LkYTu5x/5QJ8evXZG1wR7mIjkItdhw0oRv9guJkiK4c0qzRV2siSHc1K24UpGSbcWaSxAE1vBnLvlBUN7e5VY51ga6WUbL2HNkwfHGZ7VZBUsA0+p4k7iCJ+FkU8xj8AhHgKl2SOVAKnOTKBbTpxbzlnYeoE9I8=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=/cTKggOan0c/4NcFL58fFnKjNBIf7tn5QTayYoB3We4=;
	h=date:mime-version:subject:message-id:from;

max8997_haptic_remove() unregisters the input device, puts the regulator and
frees the chip without cancelling chip->work first.  chip->work is normally
cancelled by max8997_haptic_close(), which the input core calls when the last
user closes the device.  If the input device was inhibited before the platform
device is unbound, input_close_device() skips dev->close() entirely, so that
cancel_work_sync() never runs.  A work item queued earlier by the ff-memless
timer can still be running inside max8997_write_reg() when the chip and the
regulator reference are released; when it resumes, it calls
max8997_haptic_enable() and uses the freed regulator, which is a
use-after-free.

The report below was captured on 7.4-rc6 with a synthetic MAX8997 MFD device
model.  debugobjects reports that the work_struct was freed while active, and
the KASAN stack names max8997_haptic_play_effect_work as the user of the freed
regulator and max8997_haptic_remove() as the free path.

Call cancel_work_sync(&chip->work) after input_unregister_device() and before
regulator_put() and kfree(chip).  input_unregister_device() removes the only
source of new work items: evdev_cleanup() flushes the force-feedback effects
through input_flush_device(), and input_ff_destroy() shuts the ff-memless
timer down synchronously, so the cancel only has to wait for work queued
before the unregistration.  The call cannot deadlock: the remove path does
not hold chip->mutex, and the work item never re-queues itself.  On the
normal close path the extra cancel is a no-op.

Fixes: 104594b01ce7 ("Input: add driver support for MAX8997-haptic")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa, CONFIG_KASAN=y,
CONFIG_DEBUG_OBJECTS=y, CONFIG_DEBUG_SHIRQ=y) with a synthetic MAX8997 MFD
device model: without this change the use-after-free reproduces 3/3 times;
with it the same sequence produces no KASAN report and no debugobjects
warning (2/2 runs).  The same test makes a pre-existing teardown gap visible:
because dev->close() is skipped, max8997_haptic_disable() never runs and
regulator_put() warns with enable_count != 0 (drivers/regulator/core.c:2678).
That is a separate issue on the inhibited-unbind path, not something this
minimal change can address.  A reproducer is available privately on request.

[   15.981804] ODEBUG: free active (active state 0) object: 00000000ae7829de object type: work_struct hint: max8997_haptic_play_effect_work+0x0/0x360 [max8997_haptic]
[   16.960344] BUG: KASAN: slab-use-after-free in regulator_enable+0x82/0xf0
[   16.960365] Read of size 8 at addr ffff88800b883b90 by task kworker/1:1/42
[   16.960423] Workqueue: events max8997_haptic_play_effect_work [max8997_haptic]
...
[   16.960601]  regulator_enable+0x82/0xf0
[   16.960691]  max8997_haptic_play_effect_work+0x2b5/0x360 [max8997_haptic]
[   16.960774]  process_one_work+0x5a2/0xcf0
...
[   16.961049] Allocated by task 82:
[   16.961109]  create_regulator+0x82/0x250
[   16.961135]  max8997_haptic_probe+0x28e/0x4a0 [max8997_haptic]
...
[   16.961332] Freed by task 107:
[   16.961396]  _regulator_put.part.0+0x46/0xa0
[   16.961409]  regulator_put+0x2c/0x40
[   16.961420]  max8997_haptic_remove+0x3f/0x80 [max8997_haptic]
[   16.961446]  unbind_store+0xac/0xb0

 drivers/input/misc/max8997_haptic.c |    1 +
 1 file changed, 1 insertion(+)
diff --git a/drivers/input/misc/max8997_haptic.c b/drivers/input/misc/max8997_haptic.c
--- a/drivers/input/misc/max8997_haptic.c
+++ b/drivers/input/misc/max8997_haptic.c
@@ -349,6 +349,7 @@
 	struct max8997_haptic *chip = platform_get_drvdata(pdev);
 
 	input_unregister_device(chip->input_dev);
+	cancel_work_sync(&chip->work);
 	regulator_put(chip->regulator);
 
 	if (chip->mode == MAX8997_EXTERNAL_MODE)
-- 
2.34.1
