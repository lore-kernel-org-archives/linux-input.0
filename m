Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679705;
	b=Ha3lYIxBZsaUCQs4OrmARGfNBETtC0qJFzVDX9KmKa/md4Htt0EGvYMyvvrxgwlnlGne
	 CguOtf8TZsN7sXbxcHMuPYn49MT/Nk9lgs3JrREZ5DIF7oG5puufmX5dbvcOPPjyRs06v
	 1XOQqlOXlghEjRRjLgA1xIU8N3KVfHwTKDD64K9xx0QMrBhnmNRFoGf405iwkC5Ms9jH3
	 FdrZpO+Nuqkn8EjRP69rqhrSsxQpCovnBJzRICE6Wi5pm+X9RHZaMdfPSsIt7S6FyVGsl
	 QFqRZzrS+1ztMuF3VLRuhS7pInMixPApLmY8V8wkfVuVgpxX1izcGljM9WtMJ2V/sfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679705;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=iYqNsN1fxupAwmRyapvJx1q6zxGb2Hf+xuEoJPO1T0E=;
	b=ndcK45QY1MjITggefogvCpX0nk+anuPZRe5CATmAGqFZCyNbtEnDZnVki7D/XMnlAklE
	 obH6peihx7cSkJEeO9qyLNGC+wumWPAHglCOwXRt49ZaM33ujggDvYI511LFUtRpdX6NU
	 muK2OAYUPZfj+mQ5AwbHIQLD57izXcb94pfHewpXZhhhbyeUIXwBcC5c2fIJZEkZSLCc0
	 y2HW2UmHeBcarD4Wsto5X4Dn0REM0qiV77PwfTzXayW5Qxb/2sQpzdUG2CYuCYYSNsU8a
	 eQP+HowZpy2i7v3J7In2/DbKMBZOJPypiBRqiwTBaJptm7knRRpCx9t//9UKQMcQTXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=RJYXXXcw;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE40606A337;
	Sat, 19 Dec 2026 11:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DE40606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=RJYXXXcw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=iYqNsN1fxupAwmRyapvJx1q6zxGb2Hf+xuEoJPO1T0E=; b=RJYXXXcwCE2d/fbL0asLNJbHvl
	HAqn/lgJ5Ah5jwbW9ujPtb66pCEB1V/tWYtZHATIfFdE1nbiQzW5ij+Pk5wvVobZoPsWdJHQymCVM
	sKXXeOS49sTcUUy72Y43HZrH0oOgxX61ReKM8PnO6x+RlT8OSAn2j/ByjmYXhTfZaE8qSc01M8z/p
	1zd3ILmAY96lVXCMHsYvFUviQGTr5HY/DiAi/1Z7sqLhNtDeqH/U4QEYjvwNbG90/ezzSQcmm76Kp
	24Kt7LJvbe11jaR3HBoMZQcS/bbzY97tA5hVs+/eB5QtVR/51Z9u6fnw6atpVG5gMB0Hdjq38wCtA
	z+4LJdJg==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xesbr-001FHk-13;
	Sat, 19 Dec 2026 11:28:19 +0000
From: Emfox Zhou <emfox@debian.org>
To: Even Xu <even.xu@intel.com>,
	Xinpeng Sun <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH v13 4/6] HID: intel-thc-hid: intel-ipts: Add the HID device
Date: Sat, 19 Dec 2026 19:27:39 +0800
Message-ID: <20261219112741.11-5-emfox@debian.org>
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

Register the HID device in probe and implement its callbacks, with the
descriptor and feature handshakes.

port_start() and port_stop() run on every system sleep; adding and removing
the HID device there wasted work and destroyed the hidraw node each time.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 drivers/hid/intel-thc-hid/Makefile            |   1 +
 .../hid/intel-thc-hid/intel-ipts/ipts-hid.c   | 267 ++++++++++++++++++
 .../hid/intel-thc-hid/intel-ipts/ipts-hid.h   |  10 +
 .../intel-thc-hid/intel-ipts/ipts-protocol.c  |   4 +
 .../hid/intel-thc-hid/intel-ipts/pci-ipts.c   |  12 +
 5 files changed, 294 insertions(+)
 create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.c
 create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.h

diff --git a/drivers/hid/intel-thc-hid/Makefile b/drivers/hid/intel-thc-hid/Makefile
index a3d6f8b187..34e8aaeb2f 100644
--- a/drivers/hid/intel-thc-hid/Makefile
+++ b/drivers/hid/intel-thc-hid/Makefile
@@ -23,5 +23,6 @@ intel-quicki2c-objs += intel-quicki2c/quicki2c-protocol.o
 obj-$(CONFIG_INTEL_IPTS) += intel-ipts.o
 intel-ipts-objs += intel-ipts/pci-ipts.o
 intel-ipts-objs += intel-ipts/ipts-protocol.o
+intel-ipts-objs += intel-ipts/ipts-hid.o
 
 ccflags-y += -I $(src)/intel-thc
diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.c b/drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.c
new file mode 100644
index 0000000000..b3df7b4484
--- /dev/null
+++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.c
@@ -0,0 +1,267 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * HID device for THC ports in IPTS mode.
+ */
+
+#include <linux/hid.h>
+#include <linux/string.h>
+
+#include "ipts-hid.h"
+#include "ipts.h"
+
+static bool thc_ipts_idle(const struct thc_ipts *idev)
+{
+	return !test_bit(THC_IPTS_RECOVER_PENDING, &idev->recover_state) &&
+	       !test_bit(THC_IPTS_RECOVER_RUNNING, &idev->recover_state) &&
+	       !test_bit(THC_IPTS_RECOVER_STOPPING, &idev->recover_state);
+}
+
+static int thc_ipts_hid_parse(struct hid_device *hdev)
+{
+	unsigned long timeout = msecs_to_jiffies(THC_IPTS_REQ_TIMEOUT_MS);
+	struct thc_ipts *idev = hdev->driver_data;
+	unsigned int retries = 0;
+	u64 zero = 0;
+	int try = 0;
+	int ret;
+
+	WRITE_ONCE(idev->have_desc, false);
+
+	while (try < THC_IPTS_REQ_TRIES) {
+		/* An answer that landed after a wait expired is taken here. */
+		if (smp_load_acquire(&idev->have_desc))
+			break;
+
+		/* The controller ignores the eight byte argument. */
+		ret = thc_ipts_send(idev, THC_IPTS_TX_GET_DESC, &zero,
+				    sizeof(zero), NULL);
+		if (ret == -EAGAIN || ret == -ETIMEDOUT) {
+			if (++retries > THC_IPTS_REQ_TRIES ||
+			    !wait_event_timeout(idev->wq,
+						thc_ipts_idle(idev), timeout))
+				break;
+			continue;
+		}
+		if (ret)
+			return ret;
+
+		try++;
+		wait_event_timeout(idev->wq, READ_ONCE(idev->have_desc),
+				   timeout);
+	}
+
+	/* Pairs with the release in thc_ipts_descriptor(). */
+	if (smp_load_acquire(&idev->have_desc) && idev->desc_len > 0) {
+		if (idev->desc_len > HID_MAX_DESCRIPTOR_SIZE) {
+			dev_err(idev->dev,
+				"report descriptor of %zu bytes is too large\n",
+				idev->desc_len);
+			return -EINVAL;
+		}
+
+		return hid_parse_report(hdev, idev->desc, idev->desc_len);
+	}
+
+	dev_err(idev->dev, "controller did not return a report descriptor\n");
+
+	return -ETIMEDOUT;
+}
+
+static int thc_ipts_get_feature(struct thc_ipts *idev, unsigned char reportnum,
+				u8 *buf, size_t len)
+{
+	unsigned long timeout = msecs_to_jiffies(THC_IPTS_REQ_TIMEOUT_MS);
+	unsigned int seq = 0;
+	int ret;
+
+	/*
+	 * One request at a time, and the wait happens without the lock: a request
+	 * from the handler thread would wait for itself.
+	 */
+	mutex_lock(&idev->feature_lock);
+
+	/*
+	 * The answer carries only the ID, so a late one cannot be told from the
+	 * next: after a timeout the channel stays shut.
+	 */
+	if (READ_ONCE(idev->feature_state) == THC_IPTS_FEATURE_OFF) {
+		mutex_unlock(&idev->feature_lock);
+		return -EIO;
+	}
+	if (READ_ONCE(idev->feature_state) != THC_IPTS_FEATURE_IDLE) {
+		mutex_unlock(&idev->feature_lock);
+		return -EBUSY;
+	}
+
+	idev->feature_id = reportnum;
+	WRITE_ONCE(idev->feature_state, THC_IPTS_FEATURE_PENDING);
+	mutex_unlock(&idev->feature_lock);
+
+	ret = thc_ipts_send(idev, THC_IPTS_TX_GET_FEATURE, &reportnum, 1, &seq);
+	if (ret) {
+		mutex_lock(&idev->feature_lock);
+		WRITE_ONCE(idev->feature_state,
+			   ret == -ETIMEDOUT ? THC_IPTS_FEATURE_OFF :
+					       THC_IPTS_FEATURE_IDLE);
+		mutex_unlock(&idev->feature_lock);
+
+		if (ret == -ETIMEDOUT)
+			dev_err(idev->dev, "feature report %u not acknowledged\n",
+				reportnum);
+
+		return ret;
+	}
+
+	wait_event_timeout(idev->wq,
+			   READ_ONCE(idev->feature_state) == THC_IPTS_FEATURE_DONE ||
+			   READ_ONCE(idev->recover_seq) != seq ||
+			   test_bit(THC_IPTS_RECOVER_PENDING, &idev->recover_state) ||
+			   test_bit(THC_IPTS_RECOVER_RUNNING, &idev->recover_state) ||
+			   test_bit(THC_IPTS_RECOVER_STOPPING, &idev->recover_state),
+			   timeout);
+
+	mutex_lock(&idev->feature_lock);
+	/* An answer that landed while the wait was expiring counts too. */
+	if (READ_ONCE(idev->feature_state) != THC_IPTS_FEATURE_DONE) {
+		if (READ_ONCE(idev->recover_seq) != seq ||
+		    test_bit(THC_IPTS_RECOVER_PENDING, &idev->recover_state) ||
+		    test_bit(THC_IPTS_RECOVER_RUNNING, &idev->recover_state) ||
+		    test_bit(THC_IPTS_RECOVER_STOPPING, &idev->recover_state))
+			ret = -EIO;
+		else
+			ret = -ETIMEDOUT;
+
+		WRITE_ONCE(idev->feature_state,
+			   ret == -ETIMEDOUT ? THC_IPTS_FEATURE_OFF :
+					       THC_IPTS_FEATURE_IDLE);
+		mutex_unlock(&idev->feature_lock);
+
+		if (ret == -ETIMEDOUT)
+			dev_err(idev->dev, "no feature report %u\n", reportnum);
+
+		return ret;
+	}
+
+	len = min(len, idev->feature_len);
+	if (len)
+		memcpy(buf, idev->feature, len);
+	WRITE_ONCE(idev->feature_state, THC_IPTS_FEATURE_IDLE);
+	mutex_unlock(&idev->feature_lock);
+
+	return len ?: -EPROTO;
+}
+
+static int thc_ipts_hid_raw_request(struct hid_device *hdev,
+				    unsigned char reportnum, __u8 *buf,
+				    size_t len, unsigned char rtype,
+				    int reqtype)
+{
+	struct thc_ipts *idev = hdev->driver_data;
+	u32 code;
+	int ret;
+
+	if (!buf || !len)
+		return -EINVAL;
+
+	if (reqtype == HID_REQ_GET_REPORT && rtype == HID_FEATURE_REPORT)
+		return thc_ipts_get_feature(idev, reportnum, buf, len);
+
+	if (reqtype != HID_REQ_SET_REPORT ||
+	    (rtype != HID_OUTPUT_REPORT && rtype != HID_FEATURE_REPORT))
+		return -EOPNOTSUPP;
+
+	code = rtype == HID_OUTPUT_REPORT ? THC_IPTS_TX_OUTPUT :
+					    THC_IPTS_TX_SET_FEATURE;
+
+	ret = thc_ipts_send(idev, code, buf, len, NULL);
+	if (ret)
+		return ret;
+
+	return (int)len;
+}
+
+static int thc_ipts_hid_start(struct hid_device *hdev)
+{
+	return 0;
+}
+
+static void thc_ipts_hid_stop(struct hid_device *hdev)
+{
+}
+
+static int thc_ipts_hid_open(struct hid_device *hdev)
+{
+	return 0;
+}
+
+static void thc_ipts_hid_close(struct hid_device *hdev)
+{
+}
+
+static const struct hid_ll_driver thc_ipts_ll_driver = {
+	.start		= thc_ipts_hid_start,
+	.stop		= thc_ipts_hid_stop,
+	.open		= thc_ipts_hid_open,
+	.close		= thc_ipts_hid_close,
+	.parse		= thc_ipts_hid_parse,
+	.raw_request	= thc_ipts_hid_raw_request,
+};
+
+/**
+ * thc_ipts_hid_remove - Destroy the HID device of the port
+ * @idev: port to remove the HID device from
+ *
+ * The port is torn down before this, so no frame can reach the device while
+ * it goes away.
+ *
+ * Context: Can sleep.
+ */
+void thc_ipts_hid_remove(struct thc_ipts *idev)
+{
+	if (!READ_ONCE(idev->hid))
+		return;
+
+	hid_destroy_device(idev->hid);
+	WRITE_ONCE(idev->hid, NULL);
+}
+
+/**
+ * thc_ipts_hid_add - Register a HID device for the port
+ * @idev: port to add the HID device to
+ *
+ * hid_add_device() asks the controller for its report descriptor, and that
+ * handshake runs over the DMA engines, so the port has to be up already.
+ *
+ * Context: Can sleep.
+ * Return: 0 on success or a negative error code on failure.
+ */
+int thc_ipts_hid_add(struct thc_ipts *idev)
+{
+	struct hid_device *hdev;
+	int ret;
+
+	hdev = hid_allocate_device();
+	if (IS_ERR(hdev))
+		return PTR_ERR(hdev);
+
+	hdev->ll_driver = &thc_ipts_ll_driver;
+	hdev->bus = BUS_PCI;
+	hdev->vendor = idev->vendor;
+	hdev->product = idev->product;
+	hdev->version = le32_to_cpu(idev->cfg.revision) & 0xffff;
+	hdev->dev.parent = idev->dev;
+	hdev->driver_data = idev;
+	snprintf(hdev->name, sizeof(hdev->name), "intel-ipts %04X:%04X",
+		 idev->vendor, idev->product);
+	strscpy(hdev->phys, dev_name(idev->dev), sizeof(hdev->phys));
+
+	ret = hid_add_device(hdev);
+	if (ret) {
+		hid_destroy_device(hdev);
+		return ret;
+	}
+
+	WRITE_ONCE(idev->hid, hdev);
+
+	return 0;
+}
diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.h b/drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.h
new file mode 100644
index 0000000000..b8944d203d
--- /dev/null
+++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.h
@@ -0,0 +1,10 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _IPTS_HID_H_
+#define _IPTS_HID_H_
+
+struct thc_ipts;
+
+int thc_ipts_hid_add(struct thc_ipts *idev);
+void thc_ipts_hid_remove(struct thc_ipts *idev);
+
+#endif /* _IPTS_HID_H_ */
diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
index f01a626a50..b5f28f4806 100644
--- a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
+++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
@@ -374,6 +374,10 @@ int thc_ipts_start(struct thc_ipts *idev)
 
 	thc_interrupt_enable(idev->thc, true);
 
+	/* A resume starts the port again, the HID device is still there. */
+	if (READ_ONCE(idev->hid))
+		WRITE_ONCE(idev->state, THC_IPTS_UP);
+
 	return 0;
 }
 
diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
index 0a776291f1..8bcec19acf 100644
--- a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
+++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
@@ -14,6 +14,7 @@
 #include <linux/workqueue.h>
 
 #include "intel-thc-dev.h"
+#include "ipts-hid.h"
 #include "ipts.h"
 
 /* One page per PRD entry; a larger frame cannot be received. */
@@ -462,6 +463,16 @@ static int thc_ipts_probe(struct pci_dev *pci, const struct pci_device_id *id)
 		return ret;
 	}
 
+	/* The descriptor handshake needs the port, so the device goes last. */
+	ret = thc_ipts_hid_add(idev);
+	if (ret) {
+		thc_ipts_stop(idev);
+		thc_ipts_buf_free(idev);
+		devm_free_irq(idev->dev, idev->irq, idev);
+		return ret;
+	}
+	WRITE_ONCE(idev->state, THC_IPTS_UP);
+
 	dev_info(idev->dev, "controller %04x:%04x rev %u\n",
 		 idev->vendor, idev->product, le32_to_cpu(idev->cfg.revision));
 	dev_dbg(idev->dev, "spi cfg 0x%08x, rx %zu tx %zu bytes\n",
@@ -475,6 +486,7 @@ static void thc_ipts_remove(struct pci_dev *pci)
 	struct thc_ipts *idev = pci_get_drvdata(pci);
 
 	thc_ipts_stop(idev);
+	thc_ipts_hid_remove(idev);
 	thc_ipts_buf_free(idev);
 
 	/* Free the handler before the vector goes. */
