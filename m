Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358379;
	b=DRcwnkt3fUAoxNykynBL0NYbNFewN9Td9+lDsfcQxnu2PJWDOKLAeflqgHUSkJFOKE+r
	 RaF5sfBlfqTuWRjamspExAzRD1kT5nwapffXlX/Zo2RlKBfd/WlAFHp6ifDbUFWbW1TLH
	 y0zewp6qGCbV95qBNjdtv5vaV3cYw1CmqSVoV8V/n2g9FcaKBhtzjOxk8ZyHIOzYeXdSL
	 fwB9BwWXENujYnht47+SpqsVYpm/RB7GWNK3C1RRerkwOv9zIaw8GPltY6+In3MH8kUia
	 ABNmJkdVZLx9WqAwG9qCubFhljhlZXX/MQ5GqTIEA2KvKQkyPD7FTg+KjU4lL5fUuow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ddLrnZY6GjBimD8aewUQhO1t2VPv6sA++bkTl9PYy6A=;
	b=nutQZAJlvVwe3h0eujciQz9I/hESaYXYkvVkAEGiSiI32QlPUmYdNdpvoIW8i+7d2DA9
	 pzaAo/i9o2VJPg5y7RWnQAxoEpN0HEl5GFYc3eb/nKT2eR6rXgQSxFWJQmF/izwWm+8op
	 kWv6XzE2qBrPcfMfDxTTmVwRFXz0U2NAGMmzx7Ap5+B0CvBXTIveL30j6fCVueHCtMT65
	 pJPkM2dqHxNaZcGbbhLBi+dy4zB1RmeqLHvVP2dBJrRbQP9YuuahEMTZQ+NbtcATh9+cb
	 0L0toz4wsJVZgzW5xsiEI0qQXLJ8J/B0UcHPmUvt85c7DQ8NDe962Mmnsh71NirLL9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CpDhTTTI;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B4FA606A683
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 18:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B4FA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CpDhTTTI
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1259907c88.1
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 10:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358378; x=1797963178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ddLrnZY6GjBimD8aewUQhO1t2VPv6sA++bkTl9PYy6A=;
        b=CpDhTTTI5nZToi9dyCnMAYKeO4WcatmiTufbF5chM4AJ0Jr+r20nApKh0v9mbHWABB
         ewtW6WU4BAR6r96ceoQ5cJlnCrBC2QnnUWEAsTgiPmvviky3oyAjrg+Kz0UQ+EUbvgNt
         RqQz+B6ZmeUj/kpKBaMu1m6Emjw9ZohvJT45uW0YwBEt7sRRXD86KRRfRdDRVGHWsT0A
         I4H7QGjZ3lf6bxxeftOPCvu6vkObLHyiJITW1sATPek5Ce+aO2QJtPTMm1UnsOV/FgqM
         gyfRJ8Xj3NFJSDBGojp3TOwoYskks+a8e7g32UxfhoOQyHacdoL7Ujg7wjNxu4BKJyHT
         nuiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358378; x=1797963178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ddLrnZY6GjBimD8aewUQhO1t2VPv6sA++bkTl9PYy6A=;
        b=iCEYu3bMqAsSNjngeWYKImdjEuTVr0NyOPsonDFdOVt1r+BwCGvaHF6fJHJe632V9S
         NT0gJq7ULps619rlzBvkpEhYhRgBqJCADeIb5r5hYHeGT/8l+AufTuz4otkihxhazJgq
         KhT7kbwlnGDhSmTM+FUMfH8mmoBQA3ZC5SPvITwqJCNw1ygILj1lpDzUcJY+/lPQl/XS
         J9nuk2x8AD8oddgwwgDRXH8WF+CCbqp2km56u2cdfiPzMwHURxDs+1PcPg/Z1AEuZ8HI
         jarVVqB3q72BBQcIMgrvzNj6D3CBukfvwA79Afp2gu1bc06iyaNl2KdUUtR7icM+3mrn
         Rv5Q==
X-Gm-Message-State: AB4q+uFNiPnntW5S+uLl6gtzG6NtY/ff6fT79MsO2cjGW/4aplVFwOKY
	5Ley6Etl+jrfgEffKndHMYQl095hlXVD3TbS76rWsHvb2sG5cU9LIsXZUkcCdUtW
X-Gm-Gg: AZFdTZejKmGSATK41aeDWKk3lCNEQKxWmH3GcZ2eVlxVchCk7pizaWWxqPt+W3e3CVa
	2n8wGoLYs93iq6jq5rc2Wc3LsAu7l3IkuFU4lkZ3F35IbOke2R5KDEgiKLFh1JP6pM4GfmX1idI
	iZjYJVc4rk/9TAbcWgrlc/4zE3H5x6lR5VfQalhuKBXNu7v/LLy8Jemn55uOE3+ZFzVh/Khde4t
	NF7km3jVgVkfInVLbqOYY32vRgWVkzqc9hsYuScLGu+P6R3Gp3lgsX9AdWJ0RTwGrpRPlSPWWJa
	CeXvkeUf0g7q51VGg2vUvsqoWOByUoS456yG9TLm2+o4rO6Hf9yefsbUv/5bbd1Wzdkihp7ITsT
	q+E08SzMRuKWM1ceJP25EvkpcE604M1KBlviHVAzPNfk4djrR0gYsNCMguZ5TMaErbayT2OM3DF
	X71ckYpxYUMD9YO6HLfBbykuVGsKTMyrmDcuuPv58/P+HVcTLv4FCBkxXduqmngrwh0mvONznYj
	UnJ9QVOQIXP0gOCHmayGqbFCHNXwSSTIQvfu7Ijm2MJvLhfH70xK6Hry/zdvYIW7lYnCCVKozoQ
	H30BZgPrP4lt++MbjXLRxDGWNGtmTf7YU428bqH83aFRK6Y98CPRbS2Q8cceay7atRxq6thlosl
	ypAI4wqIMVdV1bw8lc+nh28xledbs7A==
X-Received: by 2002:a05:7023:c9da:20b0:1b7:3ad5:7c45 with SMTP id a92af1059eb24-1b85879394cmr259946c88.15.1797358378042;
        Tue, 15 Dec 2026 10:12:58 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm5156393c88.3.2026.12.15.10.12.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:12:57 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v4 7/9] HID: hid-msi: Drain in-flight MCU traffic before suspend
Date: Tue, 15 Dec 2026 10:12:49 -0800
Message-ID: <20261215181251.742256-8-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215181251.742256-1-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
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
reaches the MCU. claw_apply_rgb_state() also holds rom_mutex, so the locks
cannot be held across cancel_delayed_work_sync().

rom_mutex is taken in claw_apply_rgb_state() across the compose and the
write, not just inside the frame writer. Composition read LED class state
outside the lock, so a commit or a reset re-read could land between the
compose and the frames and persist a mix of old and new state. The frame
writer keeps a best-effort resync check at entry, and the suspended
stores use WRITE_ONCE.

claw_remove() drains cfg_setup and cfg_resume with
disable_delayed_work_sync(). cfg_setup_fn re-arms itself when a read
fails, and a plain cancel lets a racing retry re-arm after remove frees
the driver data.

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
 drivers/hid/hid-msi.c | 85 ++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 80 insertions(+), 5 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 0b67f94bc6a7..33641c3a70e5 100644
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
@@ -591,6 +592,9 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 
 	lockdep_assert_held(&drvdata->cfg_mutex);
 
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	/* If expecting an orphan ack, hold next event until MCU has time to clear it */
 	scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
 		orphaned = drvdata->orphan_ack_pending;
@@ -642,7 +646,7 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 								msecs_to_jiffies(timeout));
 
 		dev_dbg(&hdev->dev, "Remaining timeout: %u\n", ret);
-		ret = ret > 0 ? drvdata->cmd_status : ret ?: -EBUSY;
+		ret = ret > 0 ? drvdata->cmd_status : ret ?: -ETIMEDOUT;
 		if (ret)
 			goto err;
 	}
@@ -898,6 +902,8 @@ static ssize_t commit_store(struct device *dev, struct device_attribute *attr,
 	flush_delayed_work(&drvdata->rgb_queue);
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
 
 	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
 	if (smp_load_acquire(&drvdata->rgb_dirty))
@@ -973,6 +979,9 @@ static int claw_mkey_store(struct device *dev, const char *buf, u8 mkey)
 
 set_buttons:
 	scoped_guard(mutex, &drvdata->rom_mutex) {
+		if (READ_ONCE(drvdata->suspended))
+			return -EBUSY;
+
 		ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 					    (u8 *)&report, sizeof(report), 25);
 		if (ret)
@@ -1102,6 +1111,9 @@ static ssize_t rumble_intensity_left_store(struct device *dev,
 	report.intensity = val;
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 				    (u8 *)&report, sizeof(report), 25);
 	if (ret)
@@ -1167,6 +1179,9 @@ static ssize_t rumble_intensity_right_store(struct device *dev,
 	report.intensity = val;
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 				    (u8 *)&report, sizeof(report), 25);
 	if (ret)
@@ -1327,7 +1342,13 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata, u32 gen)
 		report.brightness = drvdata->rgb_brightness;
 	}
 
-	guard(mutex)(&drvdata->rom_mutex);
+	/* Pairs with smp_store_release from claw_resume. Best effort:
+	 * cfg_mutex nests inside every transfer, so a re-read already in
+	 * flight finishes first. rom_mutex is held by the caller.
+	 */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EBUSY;
+
 	/* Loop through (up to) 8 pages of RGB data */
 	for (f = 0; f < drvdata->rgb_frame_count; f++) {
 		scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
@@ -1524,6 +1545,15 @@ static int claw_apply_rgb_state(struct claw_drvdata *drvdata)
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		gen = drvdata->rgb_gen;
 
+	/* Hold rom_mutex across the compose and the write, not just inside
+	 * the frame writer, so the ROM commit and the reset re-read see the
+	 * whole update or none of it. rom_mutex nests over led_access and
+	 * frame_lock, never under them.
+	 */
+	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	claw_rgb_snapshot_color(drvdata);
 
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
@@ -1987,6 +2017,12 @@ static void cfg_setup_fn(struct work_struct *work)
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
@@ -2025,6 +2061,11 @@ static void cfg_resume_fn(struct work_struct *work)
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
 	bool gp_registered, rgb_registered, resync, rgb_dirty;
 
+	scoped_guard(mutex, &drvdata->rom_mutex)
+		scoped_guard(mutex, &drvdata->cfg_mutex)
+			/* Pairs with the READ_ONCE readers */
+			WRITE_ONCE(drvdata->suspended, false);
+
 	/* Pairs with smp_store_release from claw_resume in process context */
 	resync = smp_load_acquire(&drvdata->resync);
 
@@ -2185,8 +2226,12 @@ static void claw_remove(struct hid_device *hdev)
 	if (!drvdata)
 		return;
 
-	cancel_delayed_work_sync(&drvdata->cfg_resume);
-	cancel_delayed_work_sync(&drvdata->cfg_setup);
+	/* cfg_setup_fn re-arms itself when a read fails, so disable while
+	 * draining: a plain cancel lets a racing retry re-arm and touch
+	 * freed memory after remove returns.
+	 */
+	disable_delayed_work_sync(&drvdata->cfg_resume);
+	disable_delayed_work_sync(&drvdata->cfg_setup);
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -2251,7 +2296,7 @@ static int claw_resume(struct hid_device *hdev, bool resync)
 		smp_store_release(&drvdata->resync, true);
 	}
 
-	/* MCU can take up to 500ms to be ready after resume */
+	/* Give the MCU time to come back, cfg_resume_fn clears the gate */
 	schedule_delayed_work(&drvdata->cfg_resume, msecs_to_jiffies(500));
 	return 0;
 }
@@ -2286,14 +2331,44 @@ static int msi_reset_resume(struct hid_device *hdev)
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
+	 * claw_apply_rgb_state() holds rom_mutex, so the locks must be
+	 * dropped before the cancels.
+	 */
+	{
+		guard(mutex)(&drvdata->rom_mutex);
+		guard(mutex)(&drvdata->cfg_mutex);
+		WRITE_ONCE(drvdata->suspended, true);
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

