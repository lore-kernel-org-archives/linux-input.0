Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958531;
	b=GsJR0BFO0P6HWXY2C2IrjUNQBcMzARz6fJ8HGqQUzrM0mAtQkjSNBUMAYJHKd1Xnmk5e
	 LnM4gbT4DJL5AHFulGTR+TtddU6Bw1twHZ0KWCOpUA3zDjxfCe0k36DT/PqeJtUUV+pws
	 o55QnNNafNneM4iKYgQGXd+AfHSSg1gw18Ut1C4AXXJlbTKt6UTvo4rNO1Yv2A/bs1qk/
	 Tl9Pd1FBfNCnAwulF9CTIZsj3/VCFq9YN8Ml7wM/wFzi7Q/zrvMQxGdzdnG8SYJNOieym
	 b9W9Tx60oADW1vdHf6J4P1tUsVddlyyogojG+U0usYikMkuc9xqR/uzk1iBYRoJd17g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eUpAn0PfHAbm5oICi03h40QHMA7w1N8r0iCP+UY9AAU=;
	b=oYU0sRscHyO7DKZy6B06wkKZmhCsb/HZ3VCTyR87oXnGqyT0C9h+rEgmfCL5CViUPW8x
	 573FguA2DycIB+fML8c+mka5+t31nVUUhrMg2Z2/Jj2sWOEN538HGghm4oGgH/TcOCI5/
	 CSe380UA+mfMxKghB0ifCzVmQIlhquoltxlMewcOjg2uNTqHAvD8rZGPca6NmaKjOAH4O
	 tyC5mx9l3zrBj0sNFLgyDibIHlf4wRZaHdoY+4j1MQ7cuW4dt/nogBmXuniVnTzBXINlj
	 gyrk042rCTHXMmXtvIisqmUjjUroLIkai60XhnrJgyQyT2CO/zBsFz8eJCc63ZTQI7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r1MHynYe;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3610606A6A9
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3610606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r1MHynYe
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3874cf7625cso445488eec.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958530; x=1797563330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eUpAn0PfHAbm5oICi03h40QHMA7w1N8r0iCP+UY9AAU=;
        b=r1MHynYejIDrBlG9RVazLpb12yhuT5wXO3AQiVIoxSAjd++p69KKgUQBKmWe5bMBc3
         Z7WZrPafala38lq001wkjkoV/uJTfNY5BVsOCwU4yaIGYZZAsstrLfGpOQovbklZclhr
         oQnLzidOy/KWqpPQ6XrMFujOZF9wZO1lSUctQfW+lXnIRty/3IobXdVpKKFCTqypvvmI
         Kiw3+gQZb3OrNnRbotgZbLXKAfkBRawW8jQKnKqV6q8eD3kuCf5fWbO3txKIEr7bNeTx
         wm73uj3/mOo4iYDCvyn5I/+k63qk6qIbbgGgkWx9biei9HLGMsSgzDQxj5KxxSS5e675
         XDBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958530; x=1797563330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eUpAn0PfHAbm5oICi03h40QHMA7w1N8r0iCP+UY9AAU=;
        b=cKJ1jKkEl+ukxLYfKdP4r1+sDUB//gnQOj2j17iR6somiTJRd2VFoBKHY63bZvflLY
         5EFlleC1NS9eJWWzoRsPzyH2T5oX2yhUykEI3wf1kTKFezz/DrFedh6Xt9e+8rgp7FCE
         9heR3uT8CFnW+GTA0pNaWAibt9Uyg8CmrsVKos2HjRxoWzCOh2G6DWaBWO6Z1Tf4j207
         jcSLyV2eymG5vnrCIThOvMreipKWtfnEkramUo4WbNtWnXXnQojK9XqQ3iU1xkpTrxac
         VDAjZRlrVZtH2d5l8jvKr6OultFkyWN01ylI/rJoPTFejkKXokF7RyBgBG/1Cuvq1CiO
         6Egg==
X-Gm-Message-State: AB4q+uHz5CVzXSbtUpE8O45uWdInNDUmiewbtSJfMZ+QzxP1Fuk7VuZC
	XSD+m+eJFTU8JkXPpQSaZhLNaFAfCPiNd5guwUi84m+t3YFn1ln9Tk6R
X-Gm-Gg: AZFdTZfqGKTehYinYdQAnhr7zoSs0/koflrD8eGzISzy/Zwymhy3/ewQ66c9j5IYgV/
	N51HD8HhrXZ26ZdyXMzjcgG96C+px12sr3b32nEETsr1L9pe2H4Nv3zpvB0GOHWUGHKXVGwnjec
	JCspNOWiHGm3xPa+n0zHstARnqgObywa6uEVxcjqyDV8oX8l8PvHh93ntMXT9ShpUGq9ulTRw/I
	dTrYcTAeWEphImgMd5KB9l0Y1D3RiNoo5/T5xIkYVyYzg+kFx7wHKtpyyuX427FkyVhhGiybI+1
	M6GksU7bG3Mh27XTC5SqzCA17MySvqeu6TLN+fT7tvywxWaEg9g86mEgHjo7PXCUDfJCXPr2DWt
	CUSqEB6NXwkr+0YiZT0Q5ZlpcNmsZVv3PnQex4EAJLi8pW+jIAm+iB+Q5DQuFZaQKdMGJownxKB
	3ADvUqPsCpYli/VURZL7PXq3MWd2VMZe2JqXq2igx3spV5xCptZ22jzAs0f3j5fY0TvukJUjit7
	qGaoG1saI4YcSNEajrrMiEbUIc3N4e7spxX1rkg88xAvLqX/vc7XaBs9YvTOW9G7RHXiu6pbX4l
	P08aETY7V7PkGoPI2Gh0WD6d05WWfQfFYstHg9xoiMmBFwl+fIZf+7qXEhV3rHD5JXw2GSXbEbI
	o43BtzkVbahkN74jEc+S8L+Z1ASZ/bg==
X-Received: by 2002:a05:7300:1894:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-389e35d8795mr1064977eec.13.1796958529790;
        Thu, 10 Dec 2026 19:08:49 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7797929sm920007eec.19.2026.12.10.19.08.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:08:49 -0800 (PST)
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
Subject: [PATCH v3 6/9] HID: hid-msi: Drain in-flight MCU traffic before suspend
Date: Thu, 10 Dec 2026 19:08:41 -0800
Message-ID: <20261211030844.1379480-7-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
References: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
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

Drain cfg_resume before the gate closes, then set the gate before the
remaining work items are cancelled, and release the locks before the
cancels run. cfg_resume_fn reopens the gate, so cancelling it after the
gate closes lets an in-flight resume undo it. commit_store holds rom_mutex
across a commit, so cancelling first leaves a window where a store still
reaches the MCU. claw_write_rgb_state() also holds rom_mutex, so the locks
cannot be held across cancel_delayed_work_sync().

A cfg_setup retry cut short by the closed gate leaves the resync pending
instead of burning an attempt. Resume reschedules setup and the retry
budget stays whole.

Suspend waits out an outstanding orphan ACK so that no reply expectation
is carried across the transition. That wait covers an ACK the MCU gives
straight away. A device that answers a commit only once its flash write
finishes runs past it.

Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 62 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 60 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 94c9afeb0a28..b68415fe22ec 100644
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
@@ -1304,6 +1319,9 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 	}
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	/* Loop through (up to) 8 pages of RGB data */
 	for (f = 0; f < drvdata->rgb_frame_count; f++) {
 		scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
@@ -1884,6 +1902,12 @@ static void cfg_setup_fn(struct work_struct *work)
 update_kobjects:
 	/* Pairs with smp_store_release from cfg_resume_fn */
 	if (smp_load_acquire(&drvdata->resync)) {
+		/* Suspend cut this pass short; resume reschedules setup,
+		 * so do not burn a retry on -EBUSY.
+		 */
+		if (READ_ONCE(drvdata->suspended))
+			return;
+
 		if (drvdata->resync_attempts < CLAW_RESYNC_MAX_ATTEMPTS) {
 			drvdata->resync_attempts++;
 			schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(1000));
@@ -1912,6 +1936,10 @@ static void cfg_resume_fn(struct work_struct *work)
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
 	bool gp_registered, rgb_registered, resync;
 
+	scoped_guard(mutex, &drvdata->rom_mutex)
+		scoped_guard(mutex, &drvdata->cfg_mutex)
+			drvdata->suspended = false;
+
 	/* Pairs with smp_store_release from claw_resume in process context */
 	resync = smp_load_acquire(&drvdata->resync);
 
@@ -2124,7 +2152,7 @@ static int claw_resume(struct hid_device *hdev, bool resync)
 		smp_store_release(&drvdata->resync, true);
 	}
 
-	/* MCU can take up to 500ms to be ready after resume */
+	/* Give the MCU time to come back, cfg_resume_fn clears the gate */
 	schedule_delayed_work(&drvdata->cfg_resume, msecs_to_jiffies(500));
 	return 0;
 }
@@ -2159,14 +2187,44 @@ static int msi_reset_resume(struct hid_device *hdev)
 static int claw_suspend(struct hid_device *hdev)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
+	bool orphaned;
 
 	if (!drvdata)
 		return -ENODEV;
 
+	/* cfg_resume_fn reopens the gate and sends no MCU traffic, so
+	 * drain it before the close.
+	 */
 	cancel_delayed_work_sync(&drvdata->cfg_resume);
+
+	/* Close the gate before the remaining cancels.
+	 * claw_write_rgb_state() holds rom_mutex, so the locks must be
+	 * dropped before the cancels.
+	 */
+	{
+		guard(mutex)(&drvdata->rom_mutex);
+		guard(mutex)(&drvdata->cfg_mutex);
+		drvdata->suspended = true;
+	}
+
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

