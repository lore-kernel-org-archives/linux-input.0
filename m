Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861856;
	b=H7I8m3Jz9iNG8LWFEQKUCp3HPYuSG6qag2/NlENQAwERKmfdhq0FqGE1E2Z9PDOJjX55
	 AFkySUG4wJH3Jzvq4bRaeeZEy22Fb3My9uRlTJXH5hSZKoLe5wCwhpw8iIJoHUNW+1psl
	 xBpYhqNgvJx4zvS0r14wjHTXOwqsnhO0GzbZUOUHp/WBmrFlMvAoomQHXPQlylSxcIicj
	 G4YZnSDT5OgU78uKyYPusp+FhGuI5dZNz623/YezZ9fA4JtkpELhAzH02xHnJzykxp2Rg
	 RXvDP/JV5JPqeIyzHoGmOqG2OFmprKW7dFC+6TMSniWv0EWhvYbESM4dK+J9DLX+kUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0lLBIHKUDO0s7BUQqJof2xMWstgvSoqQYAwUnvQ6XeE=;
	b=yxQxlW3G84TdUc7R12r0Y2dr46UuPKGTpMH+5uRqX7Wm276B6fFcpmzVSxyjlwjG1dra
	 Sf+HWLiwnHpTgxG/srSQlkhGj5R2ysp5xyX47TzYXdrFGxUnNY40516gOPjd8XL1X2kWl
	 +c0UkpQHS71l7Hypm7gcUpaSPnsOsSUKDAWIfKNKVj10m5LOiiaKMvYgE6xi1hYiouX+U
	 0EkLdD3ZX7wpsExCrB3HVCGHTKda0MXviSiu5kvLN44YwxGuEsPvIlix+qEw954sWiq7G
	 9YOzNNCfybr5LIlxPyuMl9ACdxVXdPX7LV2dC1H5tcPvlpKn0biOHRPdfmBF2paI6gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=06k927Ch;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B36D606A335
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 00:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B36D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=06k927Ch
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387609bc451so389214eec.1
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 16:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861855; x=1797466655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0lLBIHKUDO0s7BUQqJof2xMWstgvSoqQYAwUnvQ6XeE=;
        b=06k927Chd8kCB3r1pvx7L97ri1VbCOvZGqvt4D7FqkuNiQ0uiBjHKTI05wQi63/QAl
         Jh+KzBRDEX4kb3mihGAAoK+OQrJYJBsdmvlgg88lcO4DerUphX9uEFgIR7iJZg0b07PJ
         SNa43njgyP/YsicD2qs7kxT1a36RWNWUA0TJ/3zP1b6qq5xIPOGqElLJyRkNP9VY/Lbq
         9/8XcLjzOAREx8l9YCXk/VY4GgC8YEhRCLLd7iNo32gwchgzVT7/x8pouim4pwzP+Er2
         LWeX3XR/afITmSD3QQkzTfKjy5Ae5skV7fZm0aastA1XUWYTYKnERDIXgxikjmEHbwK7
         ZoIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861855; x=1797466655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0lLBIHKUDO0s7BUQqJof2xMWstgvSoqQYAwUnvQ6XeE=;
        b=QDfK6f3DfN0ZhW2jXluxuk+NtD+gtvfTgGiKQBqnHBdBPxPbNPI3tI/3zR3NzZxZwA
         zBkM+ZgcpwdCVPz8/ss9PZVSQydL0P7ZqMP89G8CRYeXHGYvOL8WeEW+6CHqHMlHMvhy
         2eldqz6QQcVS5EHHGOUzB3+ODzfQVrK7O/ppQL12FhUo84BR2LMzao8sPLW4PT4sNRhq
         ezwUQ6fmAG+B/Hw0knbHLvehWsL85C7y4kM4fdBYmiB4q8Z8wnZaBqx1jentzObyfx8T
         dvlhyvym8KvCUqNOfAs2GPio6jzkW6qIF9Tdz2zl4MRVqCDbtAPwt/pK8wICe2fBO3yu
         RwtA==
X-Gm-Message-State: AB4q+uEiffq+O6cVrSXw0kTiv/YNipqz8H+xXeEWuXjeh1eWb281DufT
	dskswN9oy3qSK85eJ661+yI7SGQWOT11vezD5hXolTEezuf/R6uTpQnr
X-Gm-Gg: AZFdTZeZca/2+Dy4zaGJY5A2H/k4JTIlbq/nLvtaSraNHNuTr4NZ+RVewWsG04+0ZZC
	fKFitBDpatzEFovqEiHfqMyZWgEQdQMWZ2myxZzKD4sKG4gtLFEW3sc4wfnr6i9mWk4GgO6dsVW
	jrYzhohyNKopZw+2SJlhlZhPjiMcsYGKRrCumKJ5j4FWFpGYwtTYbh5XUjhK554zdsZ1JKc6BIk
	Gn0fT9aBJFwRagDYBLlN5fksgNNTv4OzD7E2xw4Dc+6wsWaI1s2TNw0PIQC0uSgj7iywJfqeNwI
	NCePXx8tO4kV9rRRErnV/OKzpYnsEXti5/fxyJXcGeKXdujFqs1PQlcZJ0dSyErH7ivo6EED707
	7DHwfwoqZsBVdFt7s23lFfD0n9SLVJMkX6zjJh1JaGH93oeR68lUEwfi8/BXgb52KOln5X/R/+T
	Em9IKLP5F4uQasTo/PWZjk65kAl0FAfrSDuMlAKLV2keXGSmawsBTGf/xicooa5qrSHP6ryg0Lp
	+4ZQo49S3gjTCBIxlxIO0jmj7aW/xacYdyVQiXY54mC4zNxZBbFTXTTmQE/GxUT7BxyzbEqlK6g
	QglWBbmAUo8nCzKHeug9bYL6Ys0h9UgU6tsT3Bt9iJUeMl8VLYyz+KCU8hdSA/mI2h3iZ52fMNG
	q2YqwLQ+S721gCHkdzu3quJkvkQsOyw==
X-Received: by 2002:a05:7301:2a0d:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-389ccb165b0mr1567206eec.11.1796861855334;
        Wed, 09 Dec 2026 16:17:35 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm15328572eec.29.2026.12.09.16.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:17:35 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2 6/9] HID: hid-msi: Drain in-flight MCU traffic before suspend
Date: Wed,  9 Dec 2026 16:17:25 -0800
Message-ID: <a2050dfbed8600e51bb80fef282d4546ee383046.1796595081.git.derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796595081.git.derekjohn.clark@gmail.com>
References: <cover.1796595081.git.derekjohn.clark@gmail.com>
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

The commit that commit_store sends goes out with no reply timeout, so the
MCU can still owe an ACK at any moment. Suspend only cancelled its work
items. A store issued against the suspending interface armed a command,
waited out the full reply timeout and returned -EBUSY, the same code a
missing reply used. A profile sequence could be cut between two reports,
leaving the MCU working copy and the driver cache describing different
profiles.

Gate commands on a suspended flag. Suspend and resume take rom_mutex
with it, so a write sequence is indivisible with respect to the
transition, and the delay the driver already documents for the MCU to
come back is enforced. Commands fail until cfg_resume_fn opens the gate.
A missing reply now reports -ETIMEDOUT, since -EBUSY means suspended.

Set the gate before the work items are cancelled and release it before
the cancels run. commit_store holds rom_mutex across a commit, so
cancelling first leaves a window where a store still reaches the MCU.
claw_write_rgb_state() also holds rom_mutex, so the locks cannot be held
across cancel_delayed_work_sync().

Suspend waits out an outstanding orphan ACK so that no reply expectation
is carried across the transition. That wait covers an ACK the MCU gives
straight away. A device that answers a commit only once its flash write
finishes runs past it.

Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 51 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 49 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index ecfb179e05f4..7490d8f4f192 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -346,6 +346,7 @@ struct claw_drvdata {
 	spinlock_t cmd_lock; /* Lock for cmd data read/write */
 	u8 waiting_cmd;
 	int cmd_status;
+	bool suspended;
 	u16 bcd_device;
 	bool resync; /* Re-read MCU state, set on resume after a device reset */
 	u8 resync_attempts;
@@ -581,6 +582,9 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 
 	lockdep_assert_held(&drvdata->cfg_mutex);
 
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	/* If expecting an orphan ack, hold next event until MCU has time to clear it */
 	scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
 		orphaned = drvdata->orphan_ack_pending;
@@ -632,7 +636,7 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 								msecs_to_jiffies(timeout));
 
 		dev_dbg(&hdev->dev, "Remaining timeout: %u\n", ret);
-		ret = ret > 0 ? drvdata->cmd_status : ret ?: -EBUSY;
+		ret = ret > 0 ? drvdata->cmd_status : ret ?: -ETIMEDOUT;
 		if (ret)
 			goto err;
 	}
@@ -886,6 +890,8 @@ static ssize_t commit_store(struct device *dev, struct device_attribute *attr,
 	flush_delayed_work(&drvdata->rgb_queue);
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (drvdata->suspended)
+		return -EBUSY;
 
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
 	if (ret)
@@ -957,6 +963,9 @@ static int claw_mkey_store(struct device *dev, const char *buf, u8 mkey)
 
 set_buttons:
 	scoped_guard(mutex, &drvdata->rom_mutex) {
+		if (drvdata->suspended)
+			return -EBUSY;
+
 		ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 					    (u8 *)&report, sizeof(report), 25);
 		if (ret)
@@ -1086,6 +1095,9 @@ static ssize_t rumble_intensity_left_store(struct device *dev,
 	report.intensity = val;
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 				    (u8 *)&report, sizeof(report), 25);
 	if (ret)
@@ -1151,6 +1163,9 @@ static ssize_t rumble_intensity_right_store(struct device *dev,
 	report.intensity = val;
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 				    (u8 *)&report, sizeof(report), 25);
 	if (ret)
@@ -1300,6 +1315,9 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 	}
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	/* Loop through (up to) 8 pages of RGB data */
 	for (f = 0; f < drvdata->rgb_frame_count; f++) {
 		scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
@@ -1884,6 +1902,10 @@ static void cfg_resume_fn(struct work_struct *work)
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
 	bool gp_registered, rgb_registered, resync;
 
+	scoped_guard(mutex, &drvdata->rom_mutex)
+		scoped_guard(mutex, &drvdata->cfg_mutex)
+			drvdata->suspended = false;
+
 	/* Pairs with smp_store_release from claw_resume in process context */
 	resync = smp_load_acquire(&drvdata->resync);
 
@@ -2096,7 +2118,7 @@ static int claw_resume(struct hid_device *hdev, bool resync)
 		smp_store_release(&drvdata->resync, true);
 	}
 
-	/* MCU can take up to 500ms to be ready after resume */
+	/* Give the MCU time to come back, cfg_resume_fn clears the gate */
 	schedule_delayed_work(&drvdata->cfg_resume, msecs_to_jiffies(500));
 	return 0;
 }
@@ -2131,14 +2153,39 @@ static int msi_reset_resume(struct hid_device *hdev)
 static int claw_suspend(struct hid_device *hdev)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
+	bool orphaned;
 
 	if (!drvdata)
 		return -ENODEV;
 
+	/* Close the gate before the cancels. claw_write_rgb_state() holds
+	 * rom_mutex, so the locks must be dropped before the cancels.
+	 */
+	{
+		guard(mutex)(&drvdata->rom_mutex);
+		guard(mutex)(&drvdata->cfg_mutex);
+		drvdata->suspended = true;
+	}
+
 	cancel_delayed_work_sync(&drvdata->cfg_resume);
 	cancel_delayed_work_sync(&drvdata->cfg_setup);
 	cancel_delayed_work_sync(&drvdata->rgb_queue);
 
+	guard(mutex)(&drvdata->rom_mutex);
+	guard(mutex)(&drvdata->cfg_mutex);
+
+	scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
+		orphaned = drvdata->orphan_ack_pending;
+
+	if (orphaned) {
+		if (!wait_for_completion_timeout(&drvdata->orphan_ack_complete,
+						 msecs_to_jiffies(25)))
+			dev_dbg(&hdev->dev, "Timed out waiting for orphan ACK\n");
+
+		scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
+			drvdata->orphan_ack_pending = false;
+	}
+
 	return 0;
 }
 
-- 
2.56.1

