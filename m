Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097777;
	b=w/yA6z/8rz4KkxOc06d2Ybp/Li7rn0nHFtNBmSHfCxrbxTispiP9iTK2mNKFVzU5sPFW
	 H3KivhiA20j0qXcg5VtqOsvpod0pCS58RMX79lNyolqDMtzRLLBjxW7F+WqEilqTYGeOD
	 30Vd8imKMLUyG3Wd10eWbZPBRM3sun3H7iP3246r4Ax5bE0dm/jkWFBOcovnIWagzO7mD
	 HzRp/FrWVVweK202b46erpkwWqzxAlRKRXzzwovZQjXN4FH7sflKuhQV+0vAwdf+Nu5bX
	 LFiTi0gujHAdHU4cAyOnfVmSeMMX/oo/6ViqkmNG/L1wtidLj4poZ6uGB+mW6KMUt0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097777;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=RZfiipnvMSwTtoLNmed9tDppoiZj2C2tRU65ho1yGoA=;
	b=YMqFDw6TA80No3Dkx9FbDgTZtw7c9mqi9Dw5N51WW/icNtLH/r+SRc047/4lCdVqDYng
	 lzlv48OrXa39GDjrp3kR3BO1w0EhL81ZiD1U6FSafbTefkQUolInHNV+aI1CYJzHsh4Nv
	 21O6nsDycifuSuT7MUjTTrirmF0yi1QxiUzgc5elLy4RQ4uJpmCu8KBebxkWblx2fj+QC
	 nyllkOMYht2mfvDpizmJYgcdQOK/CcdsW1uY2Wdah4oyEkdTb/VRowoy68OrJNgrJNQxU
	 dXxytW7PeOFY1Hc25ufMq0WZJBXjC0CqV7T94bMcKUddq1BxZ3AZWyyBTVv2y+tLJPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SCn91+wt;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BA9606A31F
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 07:36:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88BA9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SCn91+wt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=RZ
	fiipnvMSwTtoLNmed9tDppoiZj2C2tRU65ho1yGoA=; b=SCn91+wtwaMAO+MbeB
	3Qc2ORIeRVUQJQYMfXG63Y2PWNNklLfic+LlNFCY+CbsSzjND+dnaQCVot0N+nST
	AmH54aI0dpSqJcTqlMY9ansaDDDKFCGxrmRO5mLi4zurzXm1i3f/DWMTQm6VGYNh
	ZTobW6I+09Vd0MM7SjURGH54Y=
Received: from shaos.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCnJI1cyyxr_0jGNg--.32741S2;
	Thu, 24 Dec 2026 15:35:57 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org
Subject: [PATCH] HID: intel-ish: clear raw report state after wait
Date: Thu, 24 Dec 2026 07:35:56 +0000
Message-Id: <20261224073556.1581806-1-shawnq1@163.com>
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
X-CM-TRANSID:PygvCgCnJI1cyyxr_0jGNg--.32741S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxKFyxXFyDZw1rWr13Jr45GFg_yoWfuw18pF
	W8Wa13Cr1Yqw1xuFyxJF4UZryrtr1xur9F9ayDG34UZF9FkF1vgrZ7tFyUZFy5Zr40q39F
	krW2qFyY9FnrXF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j5KsUUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0B3v-Wssy12oqgAA3M

The ISH HID raw GET_REPORT path stores the caller buffer for the response
handler. If the response does not arrive before hid_hw_wait() times out,
the caller can free the buffer while the request state still points to it. A
later firmware response can then copy into stale memory.

Clear the raw request state under the same lock used by the response copy
before returning from the wait. This makes a late response fall through to
the normal HID input path and bounds active copies by the caller's buffer
length.

The KUnit lifetime test checks both a bounded active copy and a response
after cleanup. The full x86_64 build and KUnit test passed.

Fixes: e19595fcabb5 ("HID: intel-ish: enable raw interface to HID devices on ISH")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: ishtp-hid KUnit: 1/1 under QEMU; full x86_64 build with PCI,
HIDRAW, INTEL_ISH_HID and KUnit; checkpatch; git apply --check. No physical
ISH hardware was available.
Verification summary: https://gist.github.com/shaos26/eea7ad2b3909816fda9fc9d9de9139d1

drivers/hid/intel-ish-hid/Kconfig            |   10 +++++
 drivers/hid/intel-ish-hid/ishtp-hid-client.c |   54 ++++++++++++++++++++------
 drivers/hid/intel-ish-hid/ishtp-hid.c        |   55 ++++++++++++++++++++++++--
 drivers/hid/intel-ish-hid/ishtp-hid.h        |    9 ++++
 4 files changed, 111 insertions(+), 17 deletions(-)

diff --git a/drivers/hid/intel-ish-hid/Kconfig b/drivers/hid/intel-ish-hid/Kconfig
index 568c8688784e7..aeb6844bc769a 100644
--- a/drivers/hid/intel-ish-hid/Kconfig
+++ b/drivers/hid/intel-ish-hid/Kconfig
@@ -16,6 +16,16 @@ config INTEL_ISH_HID
 
 	  Say Y here if you want to support Intel ISH. If unsure, say N.
 
+config INTEL_ISH_HID_KUNIT_TEST
+	bool "KUnit tests for Intel ISH HID" if !KUNIT_ALL_TESTS
+	depends on KUNIT && INTEL_ISH_HID=y
+	default KUNIT_ALL_TESTS
+	help
+	  Test the raw HID report buffer lifecycle for the Intel ISH HID
+	  transport. A delayed report must be ignored after raw_request()
+	  returns, and an active response must copy no more than the caller's
+	  buffer size. These tests run without ISH hardware.
+
 config INTEL_ISH_FIRMWARE_DOWNLOADER
 	tristate "Host Firmware Load feature for Intel ISH"
 	depends on INTEL_ISH_HID
diff --git a/drivers/hid/intel-ish-hid/ishtp-hid-client.c b/drivers/hid/intel-ish-hid/ishtp-hid-client.c
index 47cc2fb71810e..a2d70ae693ee3 100644
--- a/drivers/hid/intel-ish-hid/ishtp-hid-client.c
+++ b/drivers/hid/intel-ish-hid/ishtp-hid-client.c
@@ -9,6 +9,9 @@
 #include <linux/hid.h>
 #include <linux/intel-ish-client-if.h>
 #include <linux/sched.h>
+#if IS_ENABLED(CONFIG_INTEL_ISH_HID_KUNIT_TEST)
+#include <kunit/test.h>
+#endif
 #include "ishtp-hid.h"
 
 /* ISH Transport protocol (ISHTP in short) GUID */
@@ -71,7 +74,7 @@ static void process_recv(struct ishtp_cl *hid_ishtp_cl, void *recv_buf,
 	unsigned char *descr;
 	struct device_info *dev_info;
 	int i, j;
-	size_t	payload_len, total_len, cur_pos, raw_len, msg_len;
+	size_t	payload_len, total_len, cur_pos, msg_len;
 	int report_type;
 	struct report_list *reports_list;
 	struct report *report;
@@ -232,21 +235,12 @@ static void process_recv(struct ishtp_cl *hid_ishtp_cl, void *recv_buf,
 						break;
 
 					hid_data = hid->driver_data;
-					if (hid_data->raw_get_req) {
-						raw_len =
-						  (hid_data->raw_buf_size <
-								payload_len) ?
-						  hid_data->raw_buf_size :
-						  payload_len;
-
-						memcpy(hid_data->raw_buf,
-						       payload, raw_len);
-					} else {
+					if (!ishtp_hid_raw_report_copy(hid_data, payload,
+								       payload_len))
 						hid_input_report
 							(hid, report_type,
 							 payload, payload_len,
 							 0);
-					}
 
 					ishtp_hid_wakeup(hid);
 					break;
@@ -959,3 +953,39 @@ MODULE_AUTHOR("Daniel Drubin <daniel.drubin@intel.com>");
 MODULE_AUTHOR("Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>");
 
 MODULE_LICENSE("GPL");
+
+#if IS_ENABLED(CONFIG_INTEL_ISH_HID_KUNIT_TEST)
+static void ishtp_hid_raw_report_lifetime_test(struct kunit *test)
+{
+	struct ishtp_hid_data hid_data = {};
+	u8 buf[4] = { 0xaa, 0xaa, 0xaa, 0xaa };
+	const u8 payload[] = { 1, 2, 3, 4, 5, 6 };
+	const u8 expected[] = { 1, 2, 3, 4 };
+	const u8 sentinel[] = { 0xaa, 0xaa, 0xaa, 0xaa };
+	bool copied;
+
+	spin_lock_init(&hid_data.raw_buf_lock);
+	ishtp_hid_raw_request_begin(&hid_data, buf, sizeof(buf));
+	copied = ishtp_hid_raw_report_copy(&hid_data, payload, sizeof(payload));
+	KUNIT_EXPECT_TRUE(test, copied);
+	KUNIT_EXPECT_MEMEQ(test, buf, expected, sizeof(expected));
+
+	ishtp_hid_raw_request_end(&hid_data, buf);
+	memset(buf, 0xaa, sizeof(buf));
+	copied = ishtp_hid_raw_report_copy(&hid_data, payload, sizeof(payload));
+	KUNIT_EXPECT_FALSE(test, copied);
+	KUNIT_EXPECT_MEMEQ(test, buf, sentinel, sizeof(sentinel));
+}
+
+static struct kunit_case ishtp_hid_test_cases[] = {
+	KUNIT_CASE(ishtp_hid_raw_report_lifetime_test),
+	{}
+};
+
+static struct kunit_suite ishtp_hid_test_suite = {
+	.name = "ishtp-hid",
+	.test_cases = ishtp_hid_test_cases,
+};
+
+kunit_test_suite(ishtp_hid_test_suite);
+#endif
diff --git a/drivers/hid/intel-ish-hid/ishtp-hid.c b/drivers/hid/intel-ish-hid/ishtp-hid.c
index 6e255b1bc7215..400bebf4dcfad 100644
--- a/drivers/hid/intel-ish-hid/ishtp-hid.c
+++ b/drivers/hid/intel-ish-hid/ishtp-hid.c
@@ -7,6 +7,7 @@
 
 #include <linux/hid.h>
 #include <linux/intel-ish-client-if.h>
+#include <linux/minmax.h>
 #include <uapi/linux/input.h>
 #include "ishtp-hid.h"
 
@@ -63,13 +64,14 @@ static int ishtp_raw_request(struct hid_device *hid, unsigned char reportnum,
 	if (rtype == HID_OUTPUT_REPORT)
 		return -EINVAL;
 
+	if (reqtype == HID_REQ_GET_REPORT)
+		ishtp_hid_raw_request_begin(hid_data, buf, len);
+	else
+		ishtp_hid_raw_request_begin(hid_data, NULL, 0);
+
 	hid_data->request_done = false;
 	switch (reqtype) {
 	case HID_REQ_GET_REPORT:
-		hid_data->raw_buf = buf;
-		hid_data->raw_buf_size = len;
-		hid_data->raw_get_req = true;
-
 		hid_ishtp_get_report(hid, reportnum, rtype);
 		break;
 	case HID_REQ_SET_REPORT:
@@ -89,10 +91,52 @@ static int ishtp_raw_request(struct hid_device *hid, unsigned char reportnum,
 	}
 
 	hid_hw_wait(hid);
+	ishtp_hid_raw_request_end(hid_data, buf);
 
 	return len;
 }
 
+void ishtp_hid_raw_request_begin(struct ishtp_hid_data *hid_data, u8 *buf,
+				 size_t len)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&hid_data->raw_buf_lock, flags);
+	hid_data->raw_get_req = !!buf;
+	hid_data->raw_buf = buf;
+	hid_data->raw_buf_size = len;
+	spin_unlock_irqrestore(&hid_data->raw_buf_lock, flags);
+}
+
+void ishtp_hid_raw_request_end(struct ishtp_hid_data *hid_data, u8 *buf)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&hid_data->raw_buf_lock, flags);
+	if (hid_data->raw_buf == buf) {
+		hid_data->raw_get_req = false;
+		hid_data->raw_buf = NULL;
+		hid_data->raw_buf_size = 0;
+	}
+	spin_unlock_irqrestore(&hid_data->raw_buf_lock, flags);
+}
+
+bool ishtp_hid_raw_report_copy(struct ishtp_hid_data *hid_data,
+			       const u8 *payload, size_t payload_len)
+{
+	unsigned long flags;
+	bool raw_get_req;
+
+	spin_lock_irqsave(&hid_data->raw_buf_lock, flags);
+	raw_get_req = hid_data->raw_get_req;
+	if (raw_get_req)
+		memcpy(hid_data->raw_buf, payload,
+		       min(hid_data->raw_buf_size, payload_len));
+	spin_unlock_irqrestore(&hid_data->raw_buf_lock, flags);
+
+	return raw_get_req;
+}
+
 /**
  * ishtp_hid_request() - hid-core .request() callback
  * @hid:	hid device instance
@@ -112,10 +156,10 @@ static void ishtp_hid_request(struct hid_device *hid, struct hid_report *rep,
 
 	len += header_size;
 
+	ishtp_hid_raw_request_begin(hid_data, NULL, 0);
 	hid_data->request_done = false;
 	switch (reqtype) {
 	case HID_REQ_GET_REPORT:
-		hid_data->raw_get_req = false;
 		hid_ishtp_get_report(hid, rep->id, rep->type);
 		break;
 	case HID_REQ_SET_REPORT:
@@ -222,6 +266,7 @@ int ishtp_hid_probe(unsigned int cur_hid_dev,
 
 	hid_data->index = cur_hid_dev;
 	hid_data->client_data = client_data;
+	spin_lock_init(&hid_data->raw_buf_lock);
 	init_waitqueue_head(&hid_data->hid_wait);
 
 	hid->driver_data = hid_data;
diff --git a/drivers/hid/intel-ish-hid/ishtp-hid.h b/drivers/hid/intel-ish-hid/ishtp-hid.h
index 2bc19e8ba13e4..80ed2867c86c0 100644
--- a/drivers/hid/intel-ish-hid/ishtp-hid.h
+++ b/drivers/hid/intel-ish-hid/ishtp-hid.h
@@ -7,6 +7,8 @@
 #ifndef ISHTP_HID__H
 #define	ISHTP_HID__H
 
+#include <linux/spinlock.h>
+
 /* The fixed ISH product and vendor id */
 #define	ISH_HID_VENDOR	0x8086
 #define	ISH_HID_PRODUCT	0x22D8
@@ -162,11 +164,18 @@ struct ishtp_hid_data {
 	wait_queue_head_t hid_wait;
 
 	/* raw request */
+	spinlock_t raw_buf_lock;
 	bool raw_get_req;
 	u8 *raw_buf;
 	size_t raw_buf_size;
 };
 
+void ishtp_hid_raw_request_begin(struct ishtp_hid_data *hid_data, u8 *buf,
+				 size_t len);
+void ishtp_hid_raw_request_end(struct ishtp_hid_data *hid_data, u8 *buf);
+bool ishtp_hid_raw_report_copy(struct ishtp_hid_data *hid_data,
+			       const u8 *payload, size_t payload_len);
+
 /* Interface functions between HID LL driver and ISH TP client */
 void hid_ishtp_set_feature(struct hid_device *hid, char *buf, unsigned int len,
 			   int report_id);

