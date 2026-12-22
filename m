Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928325;
	b=BlaJZFBIEyPVuTV0nFuKoJ+DdwsQbqUk1ONcEExpardG6aKVInae7coqnxI0WKlnooxF
	 dlUDRWR1isxZasIwtiy9tbs/Ey5zKpRHLRIy276z2mON7yDefU7NT6YkVLp3HBCx9UDwL
	 Mj8lnb+jJKoDkjiFqVPxDdLWmn+EoDLbwaBn4+MNmDtjSqNVAIdlRXcnbMR7SFhII94dN
	 zcKZpe5hiwpwyElOTElOBRS3gzeJCMtztDwVHLkZQRhk7XuGfzFXPr5cmaH5HTSBHcNXi
	 MaXMx/YM5EbAyX4c7z/XCHMMZLBG0ZMEoibhXO6A34355nfJvI6euT/qYtfll2MYkqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928325;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=wPi497XIU0X8MewbcTJCE64sWqLuWfEUFaGf6qlp36c=;
	b=BEXRMmi8qzczsoKjLK1hNFyQw1qJKku37WhNYKjAdfbzuBE/YwFnSJumcVuL6IpdEApq
	 n3l6GYgjb/JAbj4v6fM9vTg7fT7Bn+A3+EJ6/CfvuDu6J5I5wDsn6aDU+KclG3//+0cnz
	 rYcpNWw0NK/VgRkTob9j2P4OodwkQe+RTgZjj2WYxFOOcqcxV1yEE5JPehYsQfAKsSsgp
	 ZG809rQ49Fbo+3y55fnbW16PVTP0oq5Irg5zfpLJZ2Gtu+GqokKtt9EEk8mX45Y8WqF4T
	 9STAKbecKSkmphHYqNFSU72x2kdpu2enWPg4l3aH57vB6d1/cUwXol0qI+Bb+ukOESQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=MFJ4hW9C;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 505E4606A33C;
	Tue, 22 Dec 2026 08:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 505E4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=MFJ4hW9C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=wPi497XIU0X8MewbcTJCE64sWqLuWfEUFaGf6qlp36c=; b=MFJ4hW9CgIP/Y41vG5gba7OnRO
	PxUxymVTvFHyazm738Okx3bRWD/t1H53xYjAHOUDdGkRo829fS7VkdzQWAk+zcZ0VJd4qfgquWdjz
	o4fEG9sc+Mt8OjKUmz4lBjyaIQ0RwKKKU4BEuexO7f27adCkBjeECmkE7bmXamyH2qdfYYXHujj+q
	1syJg6f831LmVyttB7ZBmtrkydOv5wxE147lqpXY4K6NVUsYwdyAK8Ho70l88/Lqyt+hzJnw78aAe
	vHIUM8ERiIvVSlx05GTDN2YafK5XBvj823xdtIYpU0MVE/a+VA6F1EoOVt7er5pJFd9NTG9gJ1nki
	PE+vyVYg==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xfvHt-001NjR-05;
	Tue, 22 Dec 2026 08:32:01 +0000
From: Emfox Zhou <emfox@debian.org>
To: Even Xu <even.xu@intel.com>,
	Xinpeng Sun <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH v14 5/6] HID: intel-thc-hid: intel-ipts: Handle system sleep
Date: Tue, 22 Dec 2026 16:31:13 +0800
Message-ID: <20261222083114.4-6-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222083114.4-1-emfox@debian.org>
References: <20261222083114.4-1-emfox@debian.org>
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
Reviewed-by: Even Xu <even.xu@intel.com>
---
 .../hid/intel-thc-hid/intel-ipts/pci-ipts.c   | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
index 3900514c4c..5f6ea164e5 100644
--- a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
+++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
@@ -522,6 +522,53 @@ static void thc_ipts_remove(struct pci_dev *pci)
 	pci_clear_master(pci);
 }
 
+static int thc_ipts_suspend(struct device *dev)
+{
+	struct thc_ipts *idev = dev_get_drvdata(dev);
+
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
@@ -536,6 +583,7 @@ static struct pci_driver thc_ipts_driver = {
 	.probe		= thc_ipts_probe,
 	.remove		= thc_ipts_remove,
 	.shutdown	= thc_ipts_shutdown,
+	.driver.pm	= pm_sleep_ptr(&thc_ipts_pm_ops),
 	/* Bring-up waits for the controller, up to a few seconds. */
 	.driver.probe_type = PROBE_PREFER_ASYNCHRONOUS,
 };
