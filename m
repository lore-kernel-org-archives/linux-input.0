Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.70.206.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952959;
	b=BZLcdXCjGY7e0iJMEDCgQ009ARAZIKdgo43gCVRM6UR1nb7YLB4Ag+NBzuuRTObbPISS
	 h/254UY1BQcgUcNNiBhL/W8WeLXfTIFptqcQoWyMQ7OgnZLNASFfZgElrvygTb99lKG20
	 mn7Lr600MJwpq37/20tR4q/2xGVdP/LTzgbaa//WBolbF+BCjDk9G+LFQ/BXisRJLr8Dj
	 +KyxFtLOF5xjKltyB7VLgaany/oebOG/9H7yN4vmPXLC5eQFhO0fu7UvUUUgNIlN9Dfl7
	 oxA8uK7Pnwfn/6QpA7XOMvbi1Fye8mDEI6nI9ClpAcLWE++g/UWya1Jb8g+Z4mDHgqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952959;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=9rrmUzHZ/H2sSxP6VChEZMGd87oAcVgSnqCWl3bvlHk=;
	b=cmRPG5PhcBYNtIZh5VGDAv0vvp8xhi/R0iokkiPg/rcmIon83qET1i09ufR9QBmA1/oY
	 fbWU/NPmKXhR/fJmf8hQiGqWHBAw3sHgR5JIOfhS7rnXqKpPBPBN12B0C6fjjeQvGqUPQ
	 +vog1jeopeiM5gjGizIJiW4eiXbevVhQ4XjVBqawy8IoHrHZZ4p8nrCOj/ICqy1jagrgr
	 l9LD00Bm88r1BZ7G67OayMKlxZKxIb9421NY4bhIcYTUXZhe0QTOntmephUkZjSWANRiO
	 mxwqbDylovpUTnL40XPVhJplF6+f8DXkptQeEkAMSC61OpNZyfqVZMv1xCxmKr7kuXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=honor.com;
	spf=pass smtp.mailfrom=honor.com;
	dkim=pass header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=lcXWbFdi;
	arc=none smtp.remote-ip=81.70.206.69
Received: from mta20.hihonor.com (mta20.hihonor.com [81.70.206.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8CEA606A31D;
	Fri, 11 Dec 2026 01:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8CEA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=honor.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=honor.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=lcXWbFdi
dkim-signature: v=1; a=rsa-sha256; d=honor.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=To:From;
	bh=9rrmUzHZ/H2sSxP6VChEZMGd87oAcVgSnqCWl3bvlHk=;
	b=lcXWbFdiy82e6nTIP5TGEOvBLtMpp6Sc0e1mgziQsK+jyqzuO814HLA8+uzNp+C+45Y+21QRa
	YL1emgTPaJEQ4pCirD6RJ3N5BglNoW2VBIC4CynSK9we5gtnYacrzv/G7bz+d7egwy/ed60ZWK/
	U2Ve2v4pBw/p98Bth7F689Q=
Received: from TW001.hihonor.com (unknown [10.77.229.151])
	by mta20.hihonor.com (SkyGuard) with ESMTPS id 4jlsbT1pHlzYmGYX;
	Fri, 11 Dec 2026 09:35:49 +0800 (CST)
Received: from TA007.hihonor.com (10.77.205.64) by TW001.hihonor.com
 (10.77.229.151) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 09:35:49 +0800
Received: from DESKTOP-DVNRNT3.hihonor.com (10.163.20.60) by TA007.hihonor.com
 (10.77.205.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 09:35:42 +0800
From: Yupeng Jian <jianyupeng@honor.com>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
	David Rheinsberg <david@readahead.eu>
CC: =?UTF-8?q?Filipe=20La=C3=ADns?= <lains@riseup.net>, Bastien Nocera
	<hadess@hadess.net>, <linux-input@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Yupeng Jian <jianyupeng@honor.com>,
	<lihaitao10@honor.com>
Subject: [PATCH 1/2] HID: logitech-hidpp: avoid blocking suspend on HID++ probe queries
Date: Fri, 11 Dec 2026 09:35:01 +0800
Message-ID: <20261211013503.6008-2-jianyupeng@honor.com>
X-Mailer: git-send-email 2.44.0.windows.1
In-Reply-To: <20261211013503.6008-1-jianyupeng@honor.com>
References: <20261211013503.6008-1-jianyupeng@honor.com>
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
Content-Type: text/plain
X-ClientProxiedBy: TW004-1.hihonor.com (10.77.232.85) To TA007.hihonor.com
 (10.77.205.64)

When a Logitech HID++ device reconnects (e.g. a Bluetooth mouse via BLE
HOGP), hidpp_connect_event() issues a series of synchronous HID++
queries from .probe. Each query waits up to 5 seconds for a reply. If
the system suspends within the short window after the reconnect, the
userspace that answers these queries (the Bluetooth stack, via
/dev/uhid) is already frozen and can never reply. hidpp_probe() then
blocks in flush_work() for the full timeout, which in turn blocks
dpm_prepare()->wait_for_device_probe() and stalls system suspend,
potentially leading to a suspend-timeout reboot on systems that enforce
one.

Make the wait suspend-aware: wait in short slices and give up as soon
as a suspend is in progress, then let the PM notifier reschedule the
initialization after resume. hidpp_connect_event() clears the flag on
entry, so the work is only redone when it was actually interrupted.
During normal operation the total timeout stays 5s; only the suspend
path reacts quickly, at the cost of deferring device initialization to
the next connect event or to resume.

For devices with HIDPP_QUIRK_FORCE_OUTPUT_REPORTS the blocking point is
exactly hidpp->wait, so this patch alone fixes those devices; the
raw-request path is handled by a follow-up change to uhid.

Signed-off-by: Yupeng Jian <jianyupeng@honor.com>
---
 drivers/hid/hid-logitech-hidpp.c | 54 ++++++++++++++++++++++++++++++--
 1 file changed, 52 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index 9f62926..05ed2f1 100644
--- a/drivers/hid/hid-logitech-hidpp.c
+++ b/drivers/hid/hid-logitech-hidpp.c
@@ -13,10 +13,12 @@
 #include <linux/input.h>
 #include <linux/usb.h>
 #include <linux/hid.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/slab.h>
 #include <linux/sched.h>
 #include <linux/sched/clock.h>
+#include <linux/suspend.h>
 #include <linux/kfifo.h>
 #include <linux/input/mt.h>
 #include <linux/workqueue.h>
@@ -189,6 +191,7 @@ struct hidpp_device {
 	wait_queue_head_t wait;
 	int very_long_report_length;
 	bool answer_available;
+	bool init_interrupted;
 	u8 protocol_major;
 	u8 protocol_minor;
 
@@ -214,6 +217,7 @@ struct hidpp_device {
 	u8 hires_wheel_feature_index;
 
 	bool connected_once;
+	struct notifier_block pm_notifier;
 };
 
 /* HID++ 1.0 error codes */
@@ -291,6 +295,31 @@ static int __hidpp_send_report(struct hid_device *hdev,
  * - negative error means transport error
  * - positive value means protocol error
  */
+static int hidpp_wait_for_answer(struct hidpp_device *hidpp)
+{
+	unsigned long deadline = jiffies + 5 * HZ;
+
+	while (time_before(jiffies, deadline)) {
+		unsigned long now = jiffies;
+		unsigned long left;
+
+		if (time_after_eq(now, deadline))
+			break;
+		left = deadline - now;
+
+		if (wait_event_timeout(hidpp->wait, hidpp->answer_available,
+				       min_t(unsigned long, left, HZ / 10)))
+			return 0;
+
+		if (pm_suspend_in_progress()) {
+			hidpp->init_interrupted = true;
+			break;
+		}
+	}
+
+	return -ETIMEDOUT;
+}
+
 static int __do_hidpp_send_message_sync(struct hidpp_device *hidpp,
 	struct hidpp_report *message,
 	struct hidpp_report *response)
@@ -315,8 +344,7 @@ static int __do_hidpp_send_message_sync(struct hidpp_device *hidpp,
 		goto out;
 	}
 
-	if (!wait_event_timeout(hidpp->wait, hidpp->answer_available,
-				5*HZ)) {
+	if (hidpp_wait_for_answer(hidpp)) {
 		dbg_hid("%s:timeout waiting for response\n", __func__);
 		memset(response, 0, sizeof(struct hidpp_report));
 		ret = -ETIMEDOUT;
@@ -4454,6 +4482,21 @@ static struct input_dev *hidpp_allocate_input(struct hid_device *hdev)
 	return input_dev;
 }
 
+static int hidpp_pm_notifier(struct notifier_block *nb, unsigned long action,
+			     void *data)
+{
+	struct hidpp_device *hidpp =
+		container_of(nb, struct hidpp_device, pm_notifier);
+
+	if (action != PM_POST_SUSPEND)
+		return NOTIFY_DONE;
+
+	if (hidpp->init_interrupted)
+		schedule_work(&hidpp->work);
+
+	return NOTIFY_DONE;
+}
+
 static void hidpp_connect_event(struct work_struct *work)
 {
 	struct hidpp_device *hidpp = container_of(work, struct hidpp_device, work);
@@ -4462,6 +4505,9 @@ static void hidpp_connect_event(struct work_struct *work)
 	char *name, *devm_name;
 	int ret;
 
+	/* A suspend may have interrupted the initialisation; re-run it. */
+	hidpp->init_interrupted = false;
+
 	/* Get device version to check if it is connected */
 	ret = hidpp_root_get_protocol_version(hidpp);
 	if (ret) {
@@ -4768,6 +4814,8 @@ static int hidpp_probe(struct hid_device *hdev, const struct hid_device_id *id)
 
 	/* Check for connected devices now that incoming packets will not be disabled again */
 	hid_device_io_start(hdev);
+	hidpp->pm_notifier.notifier_call = hidpp_pm_notifier;
+	register_pm_notifier(&hidpp->pm_notifier);
 	schedule_work(&hidpp->work);
 	flush_work(&hidpp->work);
 
@@ -4799,6 +4847,8 @@ static void hidpp_remove(struct hid_device *hdev)
 
 	sysfs_remove_group(&hdev->dev.kobj, &ps_attribute_group);
 
+	unregister_pm_notifier(&hidpp->pm_notifier);
+
 	hid_hw_stop(hdev);
 	cancel_work_sync(&hidpp->work);
 	cancel_work_sync(&hidpp->reset_hi_res_work);
-- 
2.44.0.windows.1

