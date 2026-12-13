Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171528;
	b=ga2uN4dvMw/SBsZMMvD8yhiWupZebxxEydfoHUVoiAOs89a/g8iDmXfp/luOQV9G+Ayg
	 sDXamuQNZlt2psqOEevl1BalFeJEAn53ByleU/cNz4VVCrLksuqknlHDZl1Y0dWPAyx4T
	 IHC9v7zrhoGcAVSHH13tniICuBSZZCfCqqmLMSZS+wUTocoifa8BAl3SpRBQQyEOfT/x9
	 4c2gy1HALwL1oITgZZSh9yer5Fc3j+5XVWVE/1q4E80QnQrc7G0XxEXnh+OHaU4Y4hHO/
	 ykoo8/p/Ny6y45ss9hnw1ILHyj8VpMaKWvzdmcWv9N1DH6dlKoWylZEFMWaSXl4vPlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171528;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=pJHW1bhb+ZrpxECHPoCvwbs3kfH2rzecIPkd9WIrtw0=;
	b=fDOoSC0vcaEe88DFC4X87uySopdGOoW1XsYzOl8BqM077bTSW6rkNxCl27zg5q4k2LTD
	 Mb+19p9NeTVX+VZceWW8a/GZ2qXtIVTdN0/AkPgkahYxq0O8eUoKZwJJoJmD9jZhUhONo
	 skHiuxTKt0ZAGxbYlce6kvudDy8yGXS+OhJg98WQTsa196dUl+JyhZlP1ifMB31GZlKaO
	 Vz5kKwG/g6Oy1eJuH9MSI7pEH3dfpEodFuJFILndBANQQVJqTDBvfKw5Zc6s/DZDLDn0J
	 idZPMRqdwFoKc0V2nqndg9ZOgRM0CP6sQmAQmNTMHtyAkXFY8B5OHR8rLpHA1K3vqKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=ggPIYySS;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B22606A31D;
	Sun, 13 Dec 2026 14:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2B22606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=ggPIYySS
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70bb1d941;
	Sun, 13 Dec 2026 22:18:41 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH v2] Input: max8997-haptic: cancel work before releasing resources
Date: Sun, 13 Dec 2026 22:18:39 +0800
Message-Id: <20261213141840.3543679-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212093039.2754117-1-haojiang@stu.pku.edu.cn>
References: <20261212093039.2754117-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26fc5277403a1kunm13d0712c15c88d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGB9PVk1KSU0fSU1OQ0hNTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=ggPIYySSf6m2wcC1iFRxCDDFKq6p45xlBymqllKJHMs4lLe5liv2XaKTECQrDTaY7ajMTtaneq9Q1G6MrXR+VxOHyLHVM+ZwIBMk88m88tBb4CdOYdYvjTcB1HDE7+J7T4e/BAVcz5gsH6MMNkk5bWohgDIum4MogdEZ8wGkX8A=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=pJHW1bhb+ZrpxECHPoCvwbs3kfH2rzecIPkd9WIrtw0=;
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

The same path also leaves the regulator enabled, and the PWM running in
external mode: max8997_haptic_close() is the only caller of
max8997_haptic_disable(), so when close() is skipped the enable count taken
by the work item above is never dropped and regulator_put() triggers the
regulator core's WARN_ON(regulator->enable_count).  Disable the chip after
cancelling the work, before the regulator and the PWM are released.
max8997_haptic_disable() checks chip->enabled first and is therefore
idempotent; on the normal close path it is a no-op.

Fixes: 104594b01ce7 ("Input: add driver support for MAX8997-haptic")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Changes in v2:
- Also call max8997_haptic_disable() after the cancel, so that the
  inhibited-unbind path stops the device and balances the regulator enable
  count before the resources are released.  v1 only cancelled the work, and
  regulator_put() still warned with WARN_ON(regulator->enable_count).

Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa, CONFIG_KASAN=y,
CONFIG_DEBUG_OBJECTS=y, CONFIG_DEBUG_SHIRQ=y) with a synthetic MAX8997 MFD
device model.  Without any fix the use-after-free reproduces 3/3 times.  With
v1 the use-after-free is gone, but _regulator_put() warns with
WARN_ON(regulator->enable_count) in 3/3 runs:

[   36.395195] WARNING: drivers/regulator/core.c:2678 at _regulator_put.part.0+0x96/0xa0
...
[   36.439383]  max8997_haptic_remove+0x48/0x90 [max8997_haptic]

With v2 the same sequence produces no KASAN report, no debugobjects warning
and no regulator warning in 2/2 runs.  A normal unbind run, where dev->close()
does run and already disables the device, is also clean (1/1, a single
disable, no warning).  The module under test was built from the same tree with
only this patch applied; the test environment modules are unchanged.
A reproducer is available privately on request.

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

 drivers/input/misc/max8997_haptic.c |    2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/input/misc/max8997_haptic.c b/drivers/input/misc/max8997_haptic.c
index 975c3ba02..8d81c4789 100644
--- a/drivers/input/misc/max8997_haptic.c
+++ b/drivers/input/misc/max8997_haptic.c
@@ -349,6 +349,8 @@ static void max8997_haptic_remove(struct platform_device *pdev)
 	struct max8997_haptic *chip = platform_get_drvdata(pdev);
 
 	input_unregister_device(chip->input_dev);
+	cancel_work_sync(&chip->work);
+	max8997_haptic_disable(chip);
 	regulator_put(chip->regulator);
 
 	if (chip->mode == MAX8997_EXTERNAL_MODE)
-- 
2.34.1
