Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002597;
	b=yXGmUqfF7bTKdj+ZEeVRKvcLrZSnG8GxdVIdQ3gJK3c0VKFCMnp9XuyAv/bv/hfC3GJG
	 a1QuElTXrvcr7QivHKTSA+AeBVJOokRfvKXiub9F8bIBnBX4iT68P21+IecOEHgDvAMjd
	 ee3u0UKqRMhF3ymha9OOdKXzxrN0AFf7nScME3AvNs+eCtTAJ0SrcPMIu64Qc24+lOZ+1
	 NjoKAhKoptzOVPS0+ILFYVVKNTSoeATTZEjjtupLln6CkpgwOynhQTZrIZ9bw/Ipr0xFn
	 2l+1lPx5II1Sv1wm7vhfOzdz/h8GpPK8O5rcdjNVNgNpNPSz4alz/Pqb0d+172RBymg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002597;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=/UoCIbLkbVe5s4HLHdsyAOht5kuNbb+ZSxvs4FMm8gY=;
	b=K4FLCYO8ESHjR6dfK4bWyJEHiG8URNWDEsiKHOq2rTCnbtzT+xhri2s85OUochskhIx/
	 /HbwEaeZS69CDZT9r168lv6ihHBEozjkhUIeF3C3s0+uIMxHnryFeYLKskHrufruoTLpO
	 LB9GkKuYU1+WE4RVInHNHTPTkccAfuu+GgV9Z7c5eNQWPpo4TyvNuUuLgQldhvws60jFu
	 VcewU7izJMSTcRS8LuuN9Ke+HtpFI8AfaJJvryC9FzX6L4FMkfKV+GLwJ3q7xkhV6qk3E
	 sBUiwzvnEMF6HsVw59S6yKdRBoe72a4K8B/wMWEjY37m9L5aSBm9MDoyVH7MAyo0jUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="VQZ/nW0j";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D701606A327;
	Fri, 11 Dec 2026 15:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D701606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=VQZ/nW0j
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709f1f9f0;
	Fri, 11 Dec 2026 23:23:13 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] Input: arc_ps2 - create both ports before requesting the interrupt
Date: Fri, 11 Dec 2026 23:23:09 +0800
Message-ID: <20261211152311.1715663-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa265b3833b03a1kunm3d946864e3d7d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaS0tPVhkdH0MYHk8ZGEsdHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=VQZ/nW0jjQWMc9FumEfy0jAbOEAFs2djz3Ac0ZK8rOeBOZKUu2coH7kJVyorFT1o72jHc1A0Pjtq3RqNEziY0+k/CnZhnpwCEiGN2BBuOaerlJmgRN2p2FfEgokhBYGyN4FiwAxZAIsVnt8nTPBOD6lL75IQCEwW2dnhw4Kf+jw=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=/UoCIbLkbVe5s4HLHdsyAOht5kuNbb+ZSxvs4FMm8gY=;
	h=date:mime-version:subject:message-id:from;

arc_ps2_probe() installs the interrupt handler before it creates the two
serio ports. The IRQ line is enabled when devm_request_irq() returns;
after the first port is registered, kseriod can bind a serio driver and
arc_ps2_open() unmasks the controller's RX interrupt. An interrupt then
makes arc_ps2_interrupt() walk both ports, including the one that has not
been initialized yet, and dereferences port[1].status_addr and
port[1].io, both NULL.

A short trace from the instrumented run:

 WARNING: lib/iomap.c:45 at ioread32+0x51/0x70
 Bad IO access at port 0x0 (return inl(port))
 Call Trace:
  <IRQ>
  arc_ps2_interrupt+0x89/0x130 [arc_ps2]
  __handle_irq_event_percpu
  handle_irq_event
  handle_simple_irq
  irq_sim_handle_irq
  irq_work_single
  irq_work_run
  sysvec_irq_work
  </IRQ>
 BUG: KASAN: null-ptr-deref in range [0x00000000000000e8-0x00000000000000ef]
 general protection fault ... arc_ps2_interrupt+0x71/0x130 [arc_ps2]

Request the interrupt only after both ports have been created, and
unregister the ports if the request fails.

Fixes: a4d6983c7a16 ("Input: arc_ps2 - switch to using managed resources")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/input/serio/arc_ps2.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

Tested on v7.3 (x86_64, KASAN + lockdep): with a stand-in platform device
and an interrupt injected between the registration of the first serio port
and the creation of the second one, the unmodified module warns on
ioread32() at port 0x0 and then faults on the NULL port[1].io (3/3); with
this change the interrupt is requested only after both ports exist and the
same injection produces no warning or oops (1/1). Builds with default
options and with W=1: no new warnings; checkpatch --strict is clean. On
master only git am and checkpatch were run.

diff --git a/drivers/input/serio/arc_ps2.c b/drivers/input/serio/arc_ps2.c
index a19a4ab723bd..2c723d34c3a6 100644
--- a/drivers/input/serio/arc_ps2.c
+++ b/drivers/input/serio/arc_ps2.c
@@ -210,13 +210,6 @@ static int arc_ps2_probe(struct platform_device *pdev)
 
 	arc_ps2_inhibit_ports(arc_ps2);
 
-	error = devm_request_irq(&pdev->dev, irq, arc_ps2_interrupt,
-				 0, "arc_ps2", arc_ps2);
-	if (error) {
-		dev_err(&pdev->dev, "Could not allocate IRQ\n");
-		return error;
-	}
-
 	for (i = 0; i < ARC_PS2_PORTS; i++) {
 		error = arc_ps2_create_port(pdev, arc_ps2, i);
 		if (error) {
@@ -226,6 +219,15 @@ static int arc_ps2_probe(struct platform_device *pdev)
 		}
 	}
 
+	error = devm_request_irq(&pdev->dev, irq, arc_ps2_interrupt,
+				 0, "arc_ps2", arc_ps2);
+	if (error) {
+		dev_err(&pdev->dev, "Could not allocate IRQ\n");
+		for (i = 0; i < ARC_PS2_PORTS; i++)
+			serio_unregister_port(arc_ps2->port[i].io);
+		return error;
+	}
+
 	platform_set_drvdata(pdev, arc_ps2);
 
 	return 0;
-- 
2.43.0

