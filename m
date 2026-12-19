Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679711;
	b=w9eNPHMQssxJ20Z4oSnwVSulR2pu8nKgwxHcnfdX68BIfV+tYaaWlHbw+jst6swNhKSl
	 Oz+rf+DJjNjmKBypanHmgoZBKvDnj+142jsVpKFSQlo/9rGYL5hUWU1dYc5vtA79u20lm
	 ZZw889H68pkGDpcoiXJxw4DwYMH9TTIsn2IMg5fSj2Wiccz3Wl3yhzj8P3p7iZkj/FiHD
	 fKj9Wlk6XmXEvZ026M5cOn2L9rlpY2qNZ5n68loWPvDIWhsaKbxseB7F8KCJsnnirVY6v
	 YIrWMXGd87H8pAku8AUPgIAGSRh9DvkDJlNiTba+RCEc/1WfC55meNVmD9yrLav0lCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679711;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=f9Sp5OXx0FO4q9HT2U1YDZO/cksbn/xIecKWfxRGqek=;
	b=Cm1aF+aDwwaH2Nx+MPBIvQr8AFzzM/XF1HZWLzB7BL8IzN6bcbd8TJOUbuCRRI04fbjU
	 SHWZaWwDx6QTZZbbUOUUm4vgJNJ30lgg1gr/Vth0BoTJMP1eUJj0KupFq983IVDbxHidv
	 0uW50Va6F+gq3/c8+IVC3qTPssS6hBM7+i5K7rmr3eh0dTOKCatBH4qMwzoFneHw9CKNS
	 pwpZhMH1ceuFWn3LWnK3Rkdt/QkIMCgj3yw1HAVbkWRmGohF2uSUMpjkbXWv0UTNq3Tun
	 HOgX/1oAdoubW5PbHyMQNVcINJHe+zY9jQtRmjefmefdQ4UujaHFy3z/AmmHh41Tj6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=vZa+hQf7;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD85606A336;
	Sat, 19 Dec 2026 11:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD85606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=vZa+hQf7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=f9Sp5OXx0FO4q9HT2U1YDZO/cksbn/xIecKWfxRGqek=; b=vZa+hQf7lQNaryWIk9l8aNLZzw
	Q3hs4rM3mwT+WVCTsOw8GUiFI0sdGZpMgDa20mATPJhiZqV+2fyP40xgfcN8iLPpHNVDohEK6xVSF
	87wTMP0YgyiYwLt7OGAuuht3CYbm3LhXfS1tug0920ek47dM0bD5nm2hwiRKt8ss96aEAJYMiYJvj
	LoPXFZrqDDBVuJkPLA2oRmGX/jc5svitvEinEYrJdERGuBSS4Iic57gokNUthV8XEHXXPD3XuaP29
	TZWGHO7EUb49Wurz+AiDLeElGcJ6wLP+7uvZq/wVO94w4OVSpI0XSdiVWGzSGHpnWwqwGyuNMp9bf
	WEqgot3Q==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xesby-001FI5-1V;
	Sat, 19 Dec 2026 11:28:27 +0000
From: Emfox Zhou <emfox@debian.org>
To: Even Xu <even.xu@intel.com>,
	Xinpeng Sun <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH v13 5/6] HID: intel-thc-hid: intel-ipts: Handle system sleep
Date: Sat, 19 Dec 2026 19:27:40 +0800
Message-ID: <20261219112741.11-6-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261219112741.11-1-emfox@debian.org>
References: <20261219112741.11-1-emfox@debian.org>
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
 .../hid/intel-thc-hid/intel-ipts/pci-ipts.c   | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
index 8bcec19acf..eb4c332177 100644
--- a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
+++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
@@ -494,6 +494,53 @@ static void thc_ipts_remove(struct pci_dev *pci)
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
@@ -508,6 +555,7 @@ static struct pci_driver thc_ipts_driver = {
 	.probe		= thc_ipts_probe,
 	.remove		= thc_ipts_remove,
 	.shutdown	= thc_ipts_shutdown,
+	.driver.pm	= pm_sleep_ptr(&thc_ipts_pm_ops),
 	/* Bring-up waits for the controller, up to a few seconds. */
 	.driver.probe_type = PROBE_PREFER_ASYNCHRONOUS,
 };
