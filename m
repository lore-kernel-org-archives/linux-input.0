Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797493511;
	b=OX3463aDQFthh2Jnp9pdf7XBYpam9Wat+iHk54DP4AChwbXNuzgLXskGptOwRCzAWc0j
	 d6Wb0cDUR9dAj5z6P8sPnTJdXCIsr2+CSgtSB+ufwIPKukfMlP3JZmECCIvaZmdtXLBXI
	 GprYwpogPj4j2VooNYROLI4X6J0L2o29oTa+G3uvVB7vB4Xr/4LlC4OoPozOqwMVko93f
	 eZMJV0ealtvtFHFFKd9Ir2akQcg2Lr3bm5/nvrOIE0uK0GPMvXduoKvAKZZV4IduHsS4A
	 JKgIv9NJMk+D6RDpQ59I0iObUA68RCZ1Gqz9yh0SS1LJdXr2xo0G1Jr5GmmT4ri73eA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493511;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 Content-Type:MIME-Version:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=dUbqUPjP5mK9sbe4UVfXgKrSFbJ2M5/+5u9Ftx5RL8s=;
	b=f1W1S0r/Co8KXJ3QhErLE8OQ3t4okURvIsb7hKJ9/AD9BTG1osealTQgYFP1ddwwcSht
	 ZWd3ms5pHVYRS7zBaaVrb3M5c1cNr5eKVmP1hbnq9nx3ECoKehCgkkL6x477XT0kwRsrS
	 eQ0F9pR7MMaWG2c+aq4eGVyT4PCITAUI/IUyh8pgOJncvfOVdYCzWGFbX76W3I3SsYHVn
	 XO/P18OrdMiKsKMMJwH+IxR9DhseukdSei7NsrYElNTy+fmqV37R6XSTwZA2R+xzqizRr
	 5omx+iOxf+s0VZpl8sJR8+Rs9BvUdiba0REr3EgISvEDVhPaFFEuY80GhxscNICIOSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJWLemvT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86EB7606A32D
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 07:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJWLemvT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797493511;
	b=18Fyv6o7IqpOnkRVj6Q/DyiwPQNrF8nZkPfpau6Mp/dBdeU9sI2Ld3i/pijCuSpwWI93
	 6SOqKIsemLNF0EakSbvo+928zeKQWbDycL0kyY7BhS1W2KzTLVr5rHw85kVxfLpLgmCAR
	 UcgP4Pj3hFfMQE0jDT1Dtfgswcg3xpMdGwEX2rXqEz6fpF1+0RR6AG0pVgE1Pq0e7Bs/J
	 eiq1pvCSJ2yzR4YZKY3BRL/FA0wj3pFoYQJK0Z7Db+sA/rbP8s34f3+oagcw0WWgJs5ry
	 FbuM5bWBsllisxaFKxISK0N3GAhh+1ofARMQ1ArZxbrWOM6Gn2YzTdFASXNB4u5BefA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797493511;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 Content-Type:MIME-Version:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=dUbqUPjP5mK9sbe4UVfXgKrSFbJ2M5/+5u9Ftx5RL8s=;
	b=IScJpESAQ1vhk3E5+ygWoSM9WiiPKqKQJxVffeQbnzQzRN7tNtsW81TPWJwcbkClqr7k
	 2if9VK/O+jsoLWr4ig21ZeWoiRkgiwaNnrXnbZ26JyhjlCXD5iA/hT8UXwsO1eHx2uFL1
	 MAvQ7uCqzeEqEZYL9hp+bHTf8O6NAMHdBxto52yAtIg9K5nx0NyQZsRWRPmwjYKlD6FO0
	 UadJdtP4x+SZRzsyxFSTAXwbGK6khqA0eiyymDdKDCMQRkicmRq+J0CuikNn5e5lOx16h
	 Fhi7xYYl5/Wu2fygQfWyDw2p2++1UgMiF5vCTPOgUXxK7u2yeWLLaNp62ixd54ik31w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BAB541F01564;
	Thu, 17 Dec 2026 07:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493511;
	bh=dUbqUPjP5mK9sbe4UVfXgKrSFbJ2M5/+5u9Ftx5RL8s=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=ZJWLemvT6dj8PbmmkQfKwdAO8/52DMxjMOf50tN2E3B/HG0xnY6tndgaqTedIbfMx
	 CZE5wRavlVV+rN0W4BlChkkyvgVqqtthMCatz10lyqZyyVGduZKnjJI8WmxXHir8B6
	 7CJP8jQxvXgbbuKLNr4CSEwOEdM0BbOb+yi1BhwmwWdVh7wSgaoLOEEzcHgMx58FWx
	 zqYu5lhRjzRKXVz4EoLaX3voXYDAa9INQrm1MIFbhDCj/JGLAcauUNQwyizuCLaqt4
	 QKb62Z6hAG1ZhsgElArj7/hHK4dUBELfW6QTZNj4zT/pDTSQcygRGisXfFCagKLmdW
	 GbOjKJ8NZ71gw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4B03754ADE;
	Thu, 17 Dec 2026 07:45:10 +0000 (UTC)
From: Qianyou Wu via B4 Relay <devnull+qianywu.gmail.com@kernel.org>
To: Even Xu <even.xu@intel.com>, Xinpeng Sun <xinpeng.sun@intel.com>, 
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, Qianyou Wu <qianywu@gmail.com>
Subject: [PATCH RESEND] HID: intel-thc-hid: Fix runtime PM usage count
 underflow
Date: Thu, 17 Dec 2026 15:45:00 +0800
Message-Id: <20261217-hid-intel-thc-pm-resend-1-1797493497@gmail.com>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797493510; l=3077;
 i=qianywu@gmail.com; s=20261217; h=from:subject:message-id;
 bh=oqdFtNGFk8DYsS/NAcwtglpe9YkaJ4RR3khm4ZWJJwk=;
 b=Lfz5bpnZf4i834mJIPdqgHxtKD55bs3pefKoSlzuL5k1JEpjwm5jSxQXGGL2lx54fTwe7M5iu
 TXcHwtWzfiWDgqXc770E+I4pp3COpMghoW3ElxsQ5WosFpo8he7NAdG
X-Developer-Key: i=qianywu@gmail.com; a=ed25519;
 pk=Nthg+JDZMJ66YGVlWLzIr5xCrxmmrALxLFo1e+2MFcg=
X-Endpoint-Received: by B4 Relay for qianywu@gmail.com/20261217 with
 auth_id=1905
X-Original-From: Qianyou Wu <qianywu@gmail.com>
Reply-To: qianywu@gmail.com
Content-Transfer-Encoding: 7bit

From: Qianyou Wu <qianywu@gmail.com>

During PCI initialization, pci_pm_init() calls pm_runtime_forbid(),
which sets runtime_auto = false and increments power.usage_count to 1.
local_pci_probe() then calls pm_runtime_get_sync(), bringing usage_count
to 2 before invoking the driver probe routine.

Both quicki2c_probe() and quickspi_probe() currently call both
pm_runtime_put_noidle() and pm_runtime_put_autosuspend() at the end of
probe, decrementing usage_count twice (2 -> 1 -> 0) while runtime_auto
is still false. When userspace later enables runtime PM by writing
"auto" to power/control, pm_runtime_allow() decrements usage_count
again (0 -> -1), triggering:

  intel_quicki2c 0000:00:10.0: Runtime PM usage count underflow!

This also leaves usage_count unbalanced against quicki2c_remove() and
quickspi_remove(), which only call pm_runtime_get_noresume() once.

Remove the redundant pm_runtime_put_noidle() calls in quicki2c_probe()
and quickspi_probe(), leaving pm_runtime_put_autosuspend() (which
already calls pm_runtime_mark_last_busy() and drops the single probe
reference).

Fixes: 5f420e8215c6 ("HID: intel-thc-hid: intel-quicki2c: Add PM implementation")
Fixes: 6912aaf3fd24 ("HID: intel-thc-hid: intel-quickspi: Add PM implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Qianyou Wu <qianywu@gmail.com>
Reviewed-by: Even Xu <even.xu@intel.com>
---

Resending cleanly via b4 web submission (the previous copy sent via Gmail API
hard-wrapped long diff header lines, breaking git am), carrying over Even Xu's
Reviewed-by tag. No code changes.

 drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c | 1 -
 drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c | 1 -
 2 files changed, 2 deletions(-)

diff --git a/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c b/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
index 29319b6..2f57214 100644
--- a/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
+++ b/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
@@ -756,7 +756,6 @@ static int quicki2c_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	/* Enable runtime power management */
 	pm_runtime_use_autosuspend(qcdev->dev);
 	pm_runtime_set_autosuspend_delay(qcdev->dev, DEFAULT_AUTO_SUSPEND_DELAY_MS);
-	pm_runtime_put_noidle(qcdev->dev);
 	pm_runtime_put_autosuspend(qcdev->dev);
 
 	dev_dbg(&pdev->dev, "QuickI2C probe success\n");
diff --git a/drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c b/drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c
index ec974d5..52398a9 100644
--- a/drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c
+++ b/drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c
@@ -688,7 +688,6 @@ static int quickspi_probe(struct pci_dev *pdev,
 	/* Enable runtime power management */
 	pm_runtime_use_autosuspend(qsdev->dev);
 	pm_runtime_set_autosuspend_delay(qsdev->dev, DEFAULT_AUTO_SUSPEND_DELAY_MS);
-	pm_runtime_put_noidle(qsdev->dev);
 	pm_runtime_put_autosuspend(qsdev->dev);
 
 	dev_dbg(&pdev->dev, "QuickSPI probe success\n");
-- 
2.56.1



