Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818521;
	b=Jstr7W5JSz+uJeiZn2clTOB6qWTMDOhWFPK+TJ20TJr/HpTCiLiT0TczjXLkQOyhI35O
	 7LX6BijLYyWjpvWLFLKqvYL9cf7/9ZgkX4+u/kkm9fIODLsWpLpEapn5qCVM/D8+ItgJl
	 H9xG7VHBN/U77tbrRZzaiKcrVUoXRW/ttDW36EIgA31ezZLOLa/WPGogxR531vAaWYW6t
	 Vqh0SoBA6BXH/4h7Yz0XVs8QWN9yVN6gp7Fl+5eMv1MYt6tb75XlSWk1ID/ERTwPjOh11
	 gcI7nVgDnYSe/SIUsYuGKuERYQjO05/RxiqnLhOXJkJct3uK1R/s557/Uj6g3vfsQaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818521;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=aH5XxqeWLZt8SWwXDa0gBeQqSKHL92eGW8d5c1W5UeI=;
	b=5jeezl9fSp3Dytn+k6wlIrzGRpZHEElMKf39cDxowcPBbGYM3P+GmAygnf3zU3bvxjAs
	 pU3VXx2yQ256yaxH184rQyIyknUiN8+giH3fnn1Vh4zf7myLnXiRgwl0FpLTvbpVBzbSw
	 ULfMvRXeg9GP7V8ji4Gfs7e8/l9qayMjmzEFJDBYjdNuiFO89rBL//bv2dGJpQGMZ8djY
	 peEjDsTfndQJ4PW6A7iljoswplA8Mkc7kskaQr0zR1xc7dZsuPYt7MU2H+Vx//FBPQdGg
	 NsQbCMT1S9qPHpAY7NwqcrVK+kTslmFuCgETVIsuhF9pnRamj/qQAGA82Y+IcAoCgEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=G9mZ7Cuv;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E77E3606A685;
	Fri,  1 Jan 2027 15:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E77E3606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=G9mZ7Cuv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=aH5XxqeWLZt8SWwXDa0gBeQqSKHL92eGW8
	d5c1W5UeI=; b=G9mZ7Cuv4HKapnckVYrcKtq8ei5ImFjEfgwqmDAxHs1UgzyBN8
	cyNCYQsNNDWaBxLpGVDEC2oqi0zfyBw6CVp3DPHkM818b03y/p4fVRWjupq4RB5j
	w/KpJArZlnakwuvU04gVcvkHTB99yxZQ7Cwue4VE+rmToVKMf5EndFNGA=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web2 (Coremail) with UTF8SMTPA id yQQGZQD3ULbTyjdrGj41AA--.14185S2;
	Fri, 01 Jan 2027 23:48:35 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Zhang Lixu <lixu.zhang@intel.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] HID: intel-ish-hid: device_lock deadlock between _ish_hw_reset() and PCI unbind
Date: Fri,  1 Jan 2027 23:48:35 +0800
Message-ID: <20270101154835.6150-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:yQQGZQD3ULbTyjdrGj41AA--.14185S2
X-Coremail-Antispam: 1UD129KBjvJXoW7WrWrXryxWw1ftrW3Zr1UWrg_yoW8Kw1fpa
	9agFWakr4UWF18K3yqga18AFyrua10ka45Gr1rGryfKFW5A3WSyw40qF18JrWUK3s3Aan8
	Wr42qw109F4jya7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUAVWUtw
	Av7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW5WwCF04k20xvY0x0EwIxGrwCFx2IqxV
	CFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r10
	6r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxV
	WUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r
	4UJbIYCTnIWIevJa73UjIFyTuYvjxUIQzVUUUUU
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAQETCWs204CAWQAAsN

Hi maintainers,

A static concurrency/deadlock analysis tool flagged a potential deadlock
in drivers/hid/intel-ish-hid/ on mainline commit ec4bfec84a86, which we
confirmed by manual code inspection and reproduced in a controlled QEMU
environment. Because changing the reset retry timing and teardown policy
affects hardware/firmware recovery behavior that we cannot validate on
real ISH hardware, we are reporting the issue first for your guidance.

Root Cause & Locking Cycle
--------------------------
Since commit 0d30dae38fe0 ("HID: intel-ish-hid: Use dedicated unbound
workqueues to prevent resume blocking"), PCI unbind holds
device_lock(&pdev->dev) across ish_remove() and devres_release_all(),
destroying dev->unbound_wq and waiting for active work items on that
workqueue to finish.

Concurrently, an HBM worker running on dev->unbound_wq (for example,
bh_hbm_work_fn() handling HOST_STOP_RES_CMD) can call _ish_hw_reset()
-> pci_reset_function(pdev), which attempts to acquire
device_lock(&pdev->dev) (and the upstream bridge device lock if a bus
reset is needed):

  PCI unbind [holds device_lock(&pdev->dev)]
    -> ish_remove() / devres_release_all()
      -> destroy_workqueue(dev->unbound_wq) [waits for HBM worker]

  bh_hbm_work_fn() [on dev->unbound_wq]
    -> _ish_hw_reset()
      -> pci_reset_function(pdev)
        -> device_lock(&pdev->dev) [blocks]

Controlled QEMU Observation
---------------------------
In a 5-vCPU x86_64 SMP QEMU VM (CONFIG_PROVE_LOCKING=y) on ec4bfec84a86,
an out-of-tree module simulating a PCI device and a HOST_STOP_RES_CMD
response raced bh_hbm_work_fn() on dev->unbound_wq against
devres_release_all() under device_lock(&pdev->dev). Both tasks blocked
in mutual wait across our 4.5s watchdog window and triggered the kernel
hung-task / blocked-task trace. No physical Intel ISH hardware or real
firmware was tested.

Design Question
---------------
Could the maintainers advise on the preferred fix strategy? For example:
1. Using non-blocking PCI reset trylocks in _ish_hw_reset() with a
   delayed retry work on system_dfl_wq (cancelled via
   disable_delayed_work_sync() in ish_device_disable(), ish_shutdown(),
   and devres before dev->unbound_wq); or
2. Skipping or aborting hardware reset once device teardown/unbind has
   started.

Best regards,
Pei Wang

