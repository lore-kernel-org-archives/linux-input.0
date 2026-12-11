Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980685;
	b=kRBv50O1ZlURrsFOHpY4qJczUdI2kEO289HCSGAu+/DYrs1StzBtuwiOcMU8IUS4uNwm
	 cJvMjbmQP1nsdf78zVBRU5GbSJZ1qk7LtyAEYwekt6jup5UKhRytaYJkxYeGHVzcwvQL3
	 B+OBexYTDeEhw8Mxh2KWLbURbCOlZ9/B5IG9tR1XDMuXWUgqiTSgVrwEzEZlGqkvgaUxN
	 9kN+V4zO8taUh3kbzydQxiG7thd5tKl6A2hGgKJhyOxC0amMVpAPnD5gkFwPls78AgXEH
	 tc46orV2aJpw8VpYad9J3wYt/GfSgChN5a01LVLHUethTejeQgeWTtibgu701+fWx5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980685;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=Igo7u12n4p7tQKlmoeIs3G+ufDWlw5LoZ6VbDBfbYbc=;
	b=R6esn/JSCChZ65b0M8eawcWBVAZLVK1denJyXAAi6Y59ji9IT5/T74MAA9QM9nBM4fHi
	 Ssu5u8iuWxz3bUwCuc0GjwgXdLunVM9x29fqEmvrnMn695waxeROdFBPnygAES4uy/nFY
	 cdmm8lyRjafAmgDEi9duiXS1ZoVAAn2dJNuPeCuSD7c+e4lV0HqR4SG/qqerDDDGkmfYH
	 N5m7nlH7j4pBUunXktN5KKiKHh6FjKUiGxPMmRi+ZGFpb9NExqYpouVRERQ+MByluKcE3
	 bQMoK7mF1vXrFgjD5oBee9sETEZ2Arywh/llfq0cReuLiBE/b7B+S5sHzyYK+eaV6BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=L5qRWzxG;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2F8606A31A;
	Fri, 11 Dec 2026 09:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA2F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=L5qRWzxG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=Igo7u12n4p7tQKlmoeIs3G+ufDWlw5LoZ6VbDBfbYbc=; b=L5qRWzxGjsMBdq+AHB3PEXhp4L
	LUVcZuJIddn0HKzdVcxbJgZs6vnb42i9h2lrg4hVR8PWLGAzr58Z+xVTsL35s7ANycE7DnssOn0QA
	QyFVC2sI4n1Xr/QdsDo5azCCSdqHNbb/paGfJPfJlWtArmRxwxcGhhtV52GP5ERxuWQvLT4+qkPqZ
	8qpsPzh+YqU4abP26odgHYOFkbtgp3MCqYJnXxGsvrVv88ulj6dgvlzGH4CixJS/mE59WdEThL7Cm
	GKaTi+m3tzWAHQKq8tf9v5a2/dLCSMTm6nn37VZ/Bzfz7jEyti05JJ1d+SANyWmnYjtNhkTIWu7jR
	PmJAKjEg==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbwlM-001DBG-0s;
	Fri, 11 Dec 2026 09:18:00 +0000
From: Emfox Zhou <emfox@debian.org>
To: Even Xu <even.xu@intel.com>,
	Xinpeng Sun <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH v12 5/6] HID: intel-thc-hid: intel-ipts: Handle system sleep
Date: Fri, 11 Dec 2026 17:17:11 +0800
Message-ID: <20261211091726.724817-5-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796968819.git.emfox@debian.org>
References: <cover.1796968819.git.emfox@debian.org>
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
X-Debian-User: emfox

Take the port down before system sleep and bring it back up after resume,
with the HID device still registered: the hidraw node survives, so a daemon
keeps its file descriptor. resume_noirq masks the interrupt early.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 .../hid/intel-thc-hid/intel-ipts/pci-ipts.c   | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
index 271b12bbb..5f4e9f384 100644
--- a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
+++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
@@ -499,6 +499,61 @@ static void thc_ipts_remove(struct pci_dev *pci)
 	pci_clear_master(pci);
 }
 
+static int thc_ipts_suspend(struct device *dev)
+{
+	struct thc_ipts *idev = dev_get_drvdata(dev);
+
+	/*
+	 * Only the port goes down; the HID device stays registered, so the
+	 * hidraw node survives.
+	 */
+	thc_ipts_stop(idev);
+
+	return 0;
+}
+
+static int thc_ipts_resume(struct device *dev)
+{
+	struct thc_ipts *idev = dev_get_drvdata(dev);
+	int ret;
+
+	/*
+	 * A restore brings the global enable back while the port is down: mask
+	 * before starting; the HID device stays registered.
+	 */
+	thc_interrupt_enable(idev->thc, false);
+
+	ret = thc_ipts_start(idev);
+	if (ret)
+		thc_ipts_stop(idev);
+
+	return ret;
+}
+
+/*
+ * Mask as soon as configuration space is back: the line may already be
+ * asserted.
+ */
+static int thc_ipts_resume_noirq(struct device *dev)
+{
+	struct thc_ipts *idev = dev_get_drvdata(dev);
+
+	thc_interrupt_enable(idev->thc, false);
+
+	return 0;
+}
+
+static const struct dev_pm_ops thc_ipts_pm_ops = {
+	.suspend	= thc_ipts_suspend,
+	.resume		= thc_ipts_resume,
+	.freeze		= thc_ipts_suspend,
+	.thaw		= thc_ipts_resume,
+	.poweroff	= thc_ipts_suspend,
+	.restore	= thc_ipts_resume,
+	.resume_noirq	= thc_ipts_resume_noirq,
+	.restore_noirq	= thc_ipts_resume_noirq,
+};
+
 static void thc_ipts_shutdown(struct pci_dev *pci)
 {
 	struct thc_ipts *idev = pci_get_drvdata(pci);
@@ -513,6 +568,7 @@ static struct pci_driver thc_ipts_driver = {
 	.probe		= thc_ipts_probe,
 	.remove		= thc_ipts_remove,
 	.shutdown	= thc_ipts_shutdown,
+	.driver.pm	= pm_sleep_ptr(&thc_ipts_pm_ops),
 	/* Bring-up waits for the controller, up to a few seconds. */
 	.driver.probe_type = PROBE_PREFER_ASYNCHRONOUS,
 };
