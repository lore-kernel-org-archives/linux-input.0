Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.70.160.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952958;
	b=3AGvyuz28A8ooALbqyZdp4rCBGshrmddgUxfDrbMnjXyY/wLIdKVCNp9bpuRPPkip65O
	 gj4ybzNr4rJW/+m7vMgUZTzdfvFv47z1FuUEq5yvmAQKDgBijjN/LCsRcMpQBPhAOJ0y9
	 /go+B2/inJBhBhq1UdEwqeyoEJSlWVqj9lmDgzBuaxNUWkXgtnWur/FwN6ms57lYf2/3G
	 SSYJ6HZkjz6Lh7VRq5p9AJ9DFyKU96dYMVMmKs8ua0pacRHnbBXOXqcwflieu4/Hz5rpb
	 /H0Svu+uPNZFZRpwmFlEw6kqBLrVkTkyhC6gtzKJc8zuooV01HnoJxtl7Q0E3+PVa/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952958;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=htajJ8BKVj6xNmz/V37JJTgBSaG6qG82JfXpI9S9Kwc=;
	b=hHlupwxwbcdJ7A5yPAIFcxxS74vR0rY3id9vYqmiZkHtU7jF1glAipl0IPbCF+h7gkn4
	 YqoxZzSo5QoQZ9lj0F9WG1XBaAOYD0BmZcQ1dBaN4Zc1nNVEFN/E1Lo1XbZzftm8SNmI2
	 fDSJmpTAHpCn2jwtJZVLgUFjUFqJdoVdeTETWSy1n+hqc14EpV3hWqshjy2KIcK1njbNo
	 O7vVYypRSYj3oSOOLW9aMIUFjkqsOJlG/Jh5do8y/lD6tr2S+j4sbJAvYUMw3p6OkF89q
	 SOUQPiv50E9YTlQl5+BhRQ6MaqKWj/g6WPDmuFP62j2pZZQM73Nilrw2q6SfrlHwj5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=honor.com;
	spf=pass smtp.mailfrom=honor.com;
	dkim=pass header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=ajaFYc+7;
	arc=none smtp.remote-ip=81.70.160.142
Received: from mta21.hihonor.com (mta21.hihonor.com [81.70.160.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57671606A31A;
	Fri, 11 Dec 2026 01:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57671606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=honor.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=honor.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=ajaFYc+7
dkim-signature: v=1; a=rsa-sha256; d=honor.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=To:From;
	bh=htajJ8BKVj6xNmz/V37JJTgBSaG6qG82JfXpI9S9Kwc=;
	b=ajaFYc+7t+VOHx3r0DXNZyWNKDkZd+XzXLsH8iryrwcPVaIeZMCAzSmTiC+4FILf6hrdUGYdr
	y+G8G+6rs3uAIOWGVLHcHWwzu9ua8yZzRg232KA46RU9RBLWMRD3tIe8g2mGoWfvpi44HLNV3u8
	Q9FfncWcQYn4aduXZJ8FBYo=
Received: from TW001.hihonor.com (unknown [10.77.229.151])
	by mta21.hihonor.com (SkyGuard) with ESMTPS id 4jlsbT2kqwzYlKNF;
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
Subject: [PATCH 2/2] HID: uhid: make report-queue wait suspend-aware
Date: Fri, 11 Dec 2026 09:35:02 +0800
Message-ID: <20261211013503.6008-3-jianyupeng@honor.com>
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

uhid_hid_get_report() and uhid_hid_set_report() wait synchronously in
__uhid_report_queue_and_wait() for a reply from the userspace driver,
with a hard 5s timeout. For Bluetooth HID (BLE HOGP) the peer is the
userspace BT stack; once suspend starts, that userspace is frozen and
can never deliver the reply. A driver probe issued right before suspend
then blocks here for the full 5s per report, stalling
dpm_prepare()->wait_for_device_probe() and holding up system suspend.

Wait in short slices and return as soon as a suspend is in progress, so
the caller fails fast instead of blocking suspend. The total timeout is
unchanged (5s) during normal operation; only the suspend path reacts
quickly.

Signed-off-by: Yupeng Jian <jianyupeng@honor.com>
---
 drivers/hid/uhid.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/uhid.c b/drivers/hid/uhid.c
index 37b60c3..1f5ff22 100644
--- a/drivers/hid/uhid.c
+++ b/drivers/hid/uhid.c
@@ -20,6 +20,7 @@
 #include <linux/poll.h>
 #include <linux/sched.h>
 #include <linux/spinlock.h>
+#include <linux/suspend.h>
 #include <linux/uhid.h>
 #include <linux/wait.h>
 
@@ -184,6 +185,7 @@ static int __uhid_report_queue_and_wait(struct uhid_device *uhid,
 					__u32 *report_id)
 {
 	unsigned long flags;
+	unsigned long deadline;
 	int ret;
 
 	spin_lock_irqsave(&uhid->qlock, flags);
@@ -193,9 +195,19 @@ static int __uhid_report_queue_and_wait(struct uhid_device *uhid,
 	uhid_queue(uhid, ev);
 	spin_unlock_irqrestore(&uhid->qlock, flags);
 
-	ret = wait_event_interruptible_timeout(uhid->report_wait,
+	deadline = jiffies + 5 * HZ;
+	do {
+		unsigned long left = deadline - jiffies;
+
+		ret = wait_event_interruptible_timeout(uhid->report_wait,
 				!uhid->report_running || !READ_ONCE(uhid->running),
-				5 * HZ);
+				min_t(unsigned long, left, HZ / 10));
+		if (ret)
+			break;
+		if (pm_suspend_in_progress())
+			break;
+	} while (time_before(jiffies, deadline));
+
 	if (!ret || !READ_ONCE(uhid->running) || uhid->report_running)
 		ret = -EIO;
 	else if (ret < 0)
-- 
2.44.0.windows.1

